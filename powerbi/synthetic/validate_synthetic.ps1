# Verifica a fixture sintética com checagens estáticas e aritmética independente.
# Validates the synthetic fixture with static checks and independent arithmetic.
$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$csvPath = Join-Path $root 'SyntheticSupportCases.csv'
$dimensionPath = Join-Path $root 'dAtendimento.csv'
$mPath = Join-Path $root 'synthetic_transform.m'
$daxPath = Join-Path $root 'synthetic_measures.dax'

foreach ($path in @($csvPath, $dimensionPath, $mPath, $daxPath)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Entrada sintética obrigatória ausente / Required synthetic validation input is missing: $([IO.Path]::GetFileName($path))"
    }
}

$rows = @(Import-Csv -LiteralPath $csvPath -Encoding UTF8)
$dimensionRows = @(Import-Csv -LiteralPath $dimensionPath -Delimiter ';' -Encoding UTF8)
$m = Get-Content -LiteralPath $mPath -Raw
$dax = Get-Content -LiteralPath $daxPath -Raw

if ($rows.Count -ne 12) { throw "Esperadas 12 linhas sintéticas; encontradas $($rows.Count) / Expected 12 synthetic rows; found $($rows.Count)." }
if ($dimensionRows.Count -ne 2) { throw "Esperadas 2 linhas da dAtendimento sintética; encontradas $($dimensionRows.Count) / Expected 2 synthetic dAtendimento rows; found $($dimensionRows.Count)." }
if (@($dimensionRows[0].PSObject.Properties.Name) -notcontains 'Tipo' -or @($dimensionRows[0].PSObject.Properties.Name) -notcontains 'Ordem') {
    throw 'A dAtendimento sintética deve conter as colunas Tipo e Ordem / Synthetic dAtendimento must contain Tipo and Ordem columns.'
}
if ($dimensionRows[0].Tipo -ne 'Humano' -or [int]$dimensionRows[0].Ordem -ne 1 -or
    $dimensionRows[1].Tipo -ne 'BOT' -or [int]$dimensionRows[1].Ordem -ne 2) {
    throw 'A dAtendimento sintética deve conter Humano/1 seguido de BOT/2 / Synthetic dAtendimento must contain Humano/1 followed by BOT/2.'
}

$requiredColumns = @(
    'chat_id', 'data_chat_inicio', 'tipo_atendimento_dc', 'chat_valido',
    'csat_nota', 'pos_resolvido', 'chat_duracao_total', 'primeira_resposta_seg'
)
$actualColumns = @($rows[0].PSObject.Properties.Name)
foreach ($column in $requiredColumns) {
    if ($column -notin $actualColumns) { throw "Coluna obrigatória ausente na fixture: $column / Required fixture column is missing: $column" }
}

$parsed = foreach ($row in $rows) {
    $date = [datetime]::Parse($row.data_chat_inicio, [Globalization.CultureInfo]::InvariantCulture)
    $duration = [double]::Parse($row.chat_duracao_total, [Globalization.CultureInfo]::InvariantCulture)
    $firstResponse = [double]::Parse($row.primeira_resposta_seg, [Globalization.CultureInfo]::InvariantCulture)
    $csat = $null
    if (-not [string]::IsNullOrWhiteSpace($row.csat_nota)) {
        $csat = [double]::Parse($row.csat_nota, [Globalization.CultureInfo]::InvariantCulture)
    }
    [pscustomobject]@{
        Id = $row.chat_id
        Date = $date.Date
        Type = $row.tipo_atendimento_dc
        Valid = ($row.chat_valido -match '^(?i:true|1|sim)$')
        Csat = $csat
        Resolution = $row.pos_resolvido
        Duration = $duration
        FirstResponse = $firstResponse
    }
}

$total = $parsed.Count
$human = @($parsed | Where-Object Type -eq 'Humano')
$bot = @($parsed | Where-Object Type -match '^(?i:bot)$')
$days = @($parsed | Select-Object -ExpandProperty Date -Unique).Count
$validCsat = @($parsed | Where-Object { $_.Valid -and $null -ne $_.Csat -and $_.Csat -ge 1 })
$satisfied = @($parsed | Where-Object { $_.Valid -and $null -ne $_.Csat -and $_.Csat -ge 4 })
$noResolutionLabel = 'N' + [char]0x00E3 + 'o'
$resolutionLabels = @('Sim', $noResolutionLabel)
$resolutionAnswers = @($parsed | Where-Object { $_.Valid -and $_.Resolution -in $resolutionLabels })
$resolved = @($parsed | Where-Object { $_.Valid -and $_.Resolution -eq 'Sim' })
$tma = ($human | Measure-Object -Property Duration -Average).Average
$tpr = ($human | Measure-Object -Property FirstResponse -Average).Average
$validHuman = @($human | Where-Object Valid)
$validTma = ($validHuman | Measure-Object -Property Duration -Average).Average
$validTpr = ($validHuman | Measure-Object -Property FirstResponse -Average).Average
$byType = foreach ($type in @('Humano', 'Bot')) {
    $group = @($parsed | Where-Object Type -eq $type)
    $groupCsat = @($group | Where-Object { $_.Valid -and $null -ne $_.Csat -and $_.Csat -ge 1 })
    $groupSatisfied = @($group | Where-Object { $_.Valid -and $null -ne $_.Csat -and $_.Csat -ge 4 })
    $groupResolutionAnswers = @($group | Where-Object { $_.Valid -and $_.Resolution -in $resolutionLabels })
    $groupResolved = @($group | Where-Object { $_.Valid -and $_.Resolution -eq 'Sim' })
    $groupTma = $null
    $groupTpr = $null
    if ($type -eq 'Humano') {
        $groupTma = [math]::Round(($group | Measure-Object -Property Duration -Average).Average, 2)
        $groupTpr = [math]::Round(($group | Measure-Object -Property FirstResponse -Average).Average, 2)
    }
    [pscustomobject]@{
        type = $type
        chats = $group.Count
        validCsatResponses = $groupCsat.Count
        satisfiedCsat = $groupSatisfied.Count
        csatSharePct = if ($groupCsat.Count -gt 0) { [math]::Round(100 * $groupSatisfied.Count / $groupCsat.Count, 2) } else { $null }
        resolutionAnswers = $groupResolutionAnswers.Count
        resolved = $groupResolved.Count
        resolutionRatePct = if ($groupResolutionAnswers.Count -gt 0) { [math]::Round(100 * $groupResolved.Count / $groupResolutionAnswers.Count, 2) } else { $null }
        tmaSecondsAsCoded = $groupTma
        tprSecondsAsCoded = $groupTpr
    }
}

$expectedByType = @(
    [pscustomobject]@{ type = 'Humano'; chats = 7; validCsatResponses = 5; satisfiedCsat = 4; csatSharePct = 80.0; resolutionAnswers = 5; resolved = 3; resolutionRatePct = 60.0 }
    [pscustomobject]@{ type = 'Bot'; chats = 5; validCsatResponses = 4; satisfiedCsat = 2; csatSharePct = 50.0; resolutionAnswers = 4; resolved = 3; resolutionRatePct = 75.0 }
)
foreach ($expectedRow in $expectedByType) {
    $observedRow = @($byType | Where-Object type -eq $expectedRow.type)[0]
    foreach ($property in @('chats', 'validCsatResponses', 'satisfiedCsat', 'csatSharePct', 'resolutionAnswers', 'resolved', 'resolutionRatePct')) {
        if ($observedRow.$property -ne $expectedRow.$property) {
            throw "Valor inesperado para $property em $($expectedRow.type): esperado $($expectedRow.$property), obtido $($observedRow.$property) / Unexpected $property for $($expectedRow.type): expected $($expectedRow.$property), got $($observedRow.$property)."
        }
    }
}

$measureNames = @([regex]::Matches($dax, '(?m)^\s*(DC .+?)\s*=\s*$') | ForEach-Object { $_.Groups[1].Value.Trim() })
if ($measureNames.Count -ne 16) { throw "Esperadas 16 declarações DAX; encontradas $($measureNames.Count) / Expected 16 DAX declarations; found $($measureNames.Count)." }

# Verifica o balanceamento dos delimitadores, ignorando strings e comentários //. É uma
# checagem léxica; o Power BI Desktop ainda precisa compilar e avaliar o DAX.
# Check delimiter balance while ignoring quoted strings and // comments. This is a
# lexical sanity check only; Power BI Desktop must still compile and evaluate DAX.
$delimiterStack = [System.Collections.Generic.List[char]]::new()
$inString = $false
$inLineComment = $false
for ($i = 0; $i -lt $dax.Length; $i++) {
    $ch = $dax[$i]
    $next = if ($i + 1 -lt $dax.Length) { $dax[$i + 1] } else { [char]0 }
    if ($inLineComment) {
        if ($ch -eq "`n") { $inLineComment = $false }
        continue
    }
    if ($inString) {
        if ($ch -eq '"') {
            if ($next -eq '"') { $i++; continue }
            $inString = $false
        }
        continue
    }
    if ($ch -eq '/' -and $next -eq '/') { $inLineComment = $true; $i++; continue }
    if ($ch -eq '"') { $inString = $true; continue }
    if ($ch -eq '(' -or $ch -eq '{' -or $ch -eq '[') {
        $delimiterStack.Add($ch)
        continue
    }
    if ($ch -eq ')' -or $ch -eq '}' -or $ch -eq ']') {
        if ($delimiterStack.Count -eq 0) { throw "Delimitador de fechamento DAX sem par: '$ch' / Unmatched DAX closing delimiter '$ch'." }
        $open = $delimiterStack[$delimiterStack.Count - 1]
        $matches = ($open -eq '(' -and $ch -eq ')') -or ($open -eq '{' -and $ch -eq '}') -or ($open -eq '[' -and $ch -eq ']')
        if (-not $matches) { throw "Delimitadores DAX incompatíveis: '$open' e '$ch' / Mismatched DAX delimiters '$open' and '$ch'." }
        $delimiterStack.RemoveAt($delimiterStack.Count - 1)
    }
}
if ($inString) { throw 'Literal de texto DAX sem fechamento / Unterminated DAX string literal.' }
if ($delimiterStack.Count -ne 0) { throw 'Foi encontrado delimitador DAX sem fechamento / Unclosed DAX delimiter found.' }

$mColumns = @('Data', 'Hora_chat', 'Hora_inicio', 'Minutos_inicio', 'Segundos_inicio', 'dia_semana_nome', 'Semana_ano', 'mes_nome', 'Ano_Mês')
foreach ($column in $mColumns) {
    if ($m -notmatch [regex]::Escape('"' + $column + '"')) { throw "Coluna derivada M ausente: $column / Expected derived M column is missing: $column" }
}
if ($m -notmatch '(?m)^\s*in\s+AddedYearMonth\s*$') { throw 'A consulta M não retorna a etapa final esperada AddedYearMonth / M query does not return the expected final step AddedYearMonth.' }

$referencedColumns = @([regex]::Matches($dax, 'SyntheticSupportCases\[([^\]]+)\]') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
$knownColumns = @($requiredColumns + $mColumns)
foreach ($column in $referencedColumns) {
    if ($column -notin $knownColumns) { throw "DAX referencia uma coluna fora da fixture sintética/saída M / DAX references a column outside the synthetic fixture/M output: $column" }
}
if ($dax -match '(?i)\b(?:\d{1,3}(?:\.\d{1,3}){3}|@[A-Z0-9.-]+\.[A-Z]{2,})\b') {
    throw 'Valor inesperado de host, IPv4 ou e-mail encontrado no DAX sintético / Unexpected host, IPv4 address, or email-like value found in synthetic DAX.'
}

$segmentedMeasures = @(
    'DC Resp. CSAT',
    'DC Satisfeitos CSAT',
    'DC Resp. Resolução',
    'DC Resolvidos'
)
foreach ($measureName in $segmentedMeasures) {
    $pattern = '(?ms)^' + [regex]::Escape($measureName) + '\s*=\s*.*?(?=^DC .+?\s*=\s*$|\z)'
    $match = [regex]::Match($dax, $pattern)
    if (-not $match.Success) { throw "Medida DAX segmentada ausente / Segmented DAX measure is missing: $measureName" }
    $block = $match.Value
    if ($block -match '(?i)CALCULATE\s*\(\s*_base\b') {
        throw "A medida '$measureName' aplica filtro a uma variável escalar pré-calculada / Measure '$measureName' applies a filter to a precomputed scalar variable."
    }
    if ($block -notmatch '(?s)"Humano".*?SyntheticSupportCases\[tipo_atendimento_dc\]\s*=\s*"Humano"') {
        throw "A medida '$measureName' não filtra o tipo humano no ramo Humano / Measure '$measureName' lacks a human-type filter in its Human branch."
    }
    if ($block -notmatch '(?s)"BOT".*?SyntheticSupportCases\[tipo_atendimento_dc\]\s*=\s*"Bot"') {
        throw "A medida '$measureName' não filtra o tipo BOT no ramo BOT / Measure '$measureName' lacks a bot-type filter in its BOT branch."
    }
}

$expected = [ordered]@{
    total = 12
    human = 7
    bot = 5
    days = 4
    validCsat = 9
    satisfied = 6
    resolutionAnswers = 9
    resolved = 6
}
$actual = [ordered]@{
    total = $total
    human = $human.Count
    bot = $bot.Count
    days = $days
    validCsat = $validCsat.Count
    satisfied = $satisfied.Count
    resolutionAnswers = $resolutionAnswers.Count
    resolved = $resolved.Count
}
foreach ($key in $expected.Keys) {
    if ($actual[$key] -ne $expected[$key]) { throw "Métrica sintética inesperada '$key': esperado $($expected[$key]), obtido $($actual[$key]) / Unexpected synthetic metric '$key': expected $($expected[$key]), got $($actual[$key])." }
}

$summary = [ordered]@{
    status = 'passed'
    syntheticRows = $total
    syntheticDimensionRows = $dimensionRows.Count
    daxDelimiterBalance = 'passed'
    derivedMColumns = $mColumns.Count
    daxDeclarations = $measureNames.Count
    daxSegmentedMeasuresChecked = $segmentedMeasures.Count
    daxReferencedColumns = $referencedColumns.Count
    metrics = [ordered]@{
        human = $human.Count
        bot = $bot.Count
        botSharePct = [math]::Round(100 * $bot.Count / $total, 2)
        days = $days
        averageChatsPerDay = [math]::Round($total / $days, 2)
        validCsatResponses = $validCsat.Count
        satisfiedCsat = $satisfied.Count
        codedCsatSharePct = [math]::Round(100 * $satisfied.Count / $validCsat.Count, 2)
        validCsatResponseRatePct = [math]::Round(100 * $validCsat.Count / $total, 2)
        resolutionAnswers = $resolutionAnswers.Count
        resolved = $resolved.Count
        resolutionRatePct = [math]::Round(100 * $resolved.Count / $resolutionAnswers.Count, 2)
        tmaSecondsAsCoded = [math]::Round($tma, 2)
        tprSecondsAsCoded = [math]::Round($tpr, 2)
        tmaSecondsValidOnly = [math]::Round($validTma, 2)
        tprSecondsValidOnly = [math]::Round($validTpr, 2)
    }
    expectedByType = @($byType)
    engineValidation = 'Este script PowerShell não compila DAX. As quatro fórmulas corrigidas foram compiladas e avaliadas localmente no Power BI Desktop; veja docs/synthetic-validation.md / This PowerShell script does not compile DAX. The four corrected formulas were compiled and evaluated locally in Power BI Desktop; see docs/synthetic-validation.md.'
}
$summary | ConvertTo-Json -Depth 5

