# Fixture sintética do Power BI / Synthetic Power BI fixture

Todos os registros e identificadores desta pasta são sintéticos. Nenhum nome, e-mail, telefone, IP, login, identificador real ou dado de produção é usado.

All records and identifiers in this folder are synthetic. No real name, email, phone number, IP address, login, identifier, or production data is used.

| Arquivo / File | Conteúdo / Contents |
|---|---|
| `SyntheticSupportCases.csv` | Fixture sintética de 12 linhas / 12-row synthetic fixture |
| `dAtendimento.csv` | Dimensão sintética de tipo / Synthetic type dimension |
| `synthetic_transform.m` | Transformação Power Query / Power Query transformation |
| `synthetic_measures.dax` | Medidas DAX demonstrativas / Demonstration DAX measures |
| `validate_synthetic.ps1` | Verificações estáticas e aritmética independente / Static checks and independent arithmetic |

As fórmulas são exemplos e não representam definições de negócio aprovadas. As quatro fórmulas segmentadas corrigidas foram compiladas e avaliadas em um PBIX local usando somente a fixture sintética; os valores por tipo coincidiram com os cálculos independentes. O PBIX local continua fora do pacote público. O verificador PowerShell faz checagens estáticas e não substitui a execução no Power BI. A simultaneidade não foi concluída antes do encerramento da empresa.

The formulas are examples and are not approved business definitions. The four corrected segmented formulas were compiled and evaluated in a local PBIX using only the synthetic fixture; by-type values matched the independent calculations. The local PBIX remains outside the public package. The PowerShell validator performs static checks and does not replace execution in Power BI. Concurrency was not completed before the company closed.

