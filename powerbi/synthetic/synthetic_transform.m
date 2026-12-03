// Transforma a fixture sintética para o modelo demonstrativo do Power BI.
// Transforms the synthetic fixture for the Power BI demo model.
let
    Source = #table(
        type table [
            chat_id = text,
            data_chat_inicio = datetime,
            tipo_atendimento_dc = text,
            chat_valido = logical,
            csat_nota = Int64.Type,
            pos_resolvido = text,
            chat_duracao_total = Int64.Type,
            primeira_resposta_seg = Int64.Type
        ],
        {
            {"SYNTH_CHAT_001", #datetime(2026, 1, 1, 9, 5, 30), "Humano", true, 5, "Sim", 300, 30},
            {"SYNTH_CHAT_002", #datetime(2026, 1, 1, 10, 15, 0), "Humano", true, 4, "Sim", 180, 40},
            {"SYNTH_CHAT_003", #datetime(2026, 1, 1, 11, 30, 0), "Humano", true, 2, "Não", 420, 120},
            {"SYNTH_CHAT_004", #datetime(2026, 1, 1, 12, 10, 0), "Bot", true, 5, "Sim", 100, 10},
            {"SYNTH_CHAT_005", #datetime(2026, 1, 1, 13, 45, 0), "Bot", true, 3, "Sim", 90, 12},
            {"SYNTH_CHAT_006", #datetime(2026, 1, 2, 8, 20, 0), "Humano", true, 4, "Sim", 240, 45},
            {"SYNTH_CHAT_007", #datetime(2026, 1, 2, 9, 0, 0), "Bot", true, 1, "Não", 110, 20},
            {"SYNTH_CHAT_008", #datetime(2026, 1, 2, 10, 5, 0), "Humano", false, 5, "Sim", 600, 200},
            {"SYNTH_CHAT_009", #datetime(2026, 1, 3, 14, 0, 0), "Humano", true, null, null, 360, 60},
            {"SYNTH_CHAT_010", #datetime(2026, 1, 3, 15, 30, 0), "Bot", true, 4, "Sim", 80, 8},
            {"SYNTH_CHAT_011", #datetime(2026, 1, 3, 16, 45, 0), "Humano", true, 4, "Não", 300, 90},
            {"SYNTH_CHAT_012", #datetime(2026, 1, 4, 18, 10, 0), "Bot", true, null, null, 70, 0}
        }
    ),
    AddedData = Table.AddColumn(Source, "Data", each Date.From([data_chat_inicio]), type date),
    AddedTime = Table.AddColumn(AddedData, "Hora_chat", each DateTime.Time([data_chat_inicio]), type time),
    AddedHour = Table.AddColumn(AddedTime, "Hora_inicio", each Time.Hour([Hora_chat]), Int64.Type),
    AddedMinute = Table.AddColumn(AddedHour, "Minutos_inicio", each Time.Minute([Hora_chat]), Int64.Type),
    AddedSecond = Table.AddColumn(AddedMinute, "Segundos_inicio", each Time.Second([Hora_chat]), Int64.Type),
    AddedWeekday = Table.AddColumn(AddedSecond, "dia_semana_nome", each Date.DayOfWeekName([data_chat_inicio], "pt-BR"), type text),
    AddedWeekNumber = Table.AddColumn(AddedWeekday, "Semana_ano", each Date.WeekOfYear([data_chat_inicio]), Int64.Type),
    AddedMonthName = Table.AddColumn(AddedWeekNumber, "mes_nome", each Date.MonthName(Date.From([data_chat_inicio]), "pt-BR"), type text),
    AddedYearMonth = Table.AddColumn(AddedMonthName, "Ano_Mês", each Date.ToText([Data], [Format = "yyyy-MM"]), type text)
in
    AddedYearMonth
