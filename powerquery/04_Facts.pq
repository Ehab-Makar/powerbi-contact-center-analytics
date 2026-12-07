// Fact tables: interval-level queue traffic and agent-day performance.
// Senior practices shown: strict typing, error-tolerant numerics, surrogate keys,
// no row-level calculations that belong in DAX (columns here are grain-native only).
let
    // ---------- fact_queue_interval (queue x date x half-hour) ----------
    IntRaw   = Csv.Document(File.Contents(pDataFolder & "fact_queue_interval.csv"),
                 [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    IntHead  = Table.PromoteHeaders(IntRaw, [PromoteAllScalars = true]),
    IntTyped = Table.TransformColumnTypes(IntHead, {
        {"date", type date}, {"queue_id", type text}, {"interval_start", type text},
        {"calls_offered", Int64.Type}, {"calls_handled", Int64.Type},
        {"calls_abandoned", Int64.Type}, {"handled_within_sl", Int64.Type},
        {"avg_speed_answer_sec", type number}, {"aht_sec", type number}}),
    // Defensive: a bad row should never kill the refresh
    IntSafe  = Table.TransformColumns(IntTyped, {
        {"calls_offered", each try _ otherwise 0},
        {"avg_speed_answer_sec", each try _ otherwise null}}),
    IntTime  = Table.AddColumn(IntSafe, "Interval Time", each Time.FromText([interval_start]), type time),
    IntHour  = Table.AddColumn(IntTime, "Hour", each Time.Hour([Interval Time]), Int64.Type),

    // ---------- fact_agent_day (agent x date) ----------
    AgtRaw   = Csv.Document(File.Contents(pDataFolder & "fact_agent_day.csv"),
                 [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    AgtHead  = Table.PromoteHeaders(AgtRaw, [PromoteAllScalars = true]),
    AgtTyped = Table.TransformColumnTypes(AgtHead, {
        {"date", type date}, {"agent_id", type text}, {"login_hours", type number},
        {"calls_handled", Int64.Type}, {"talk_sec_total", Int64.Type},
        {"hold_sec_total", Int64.Type}, {"acw_sec_total", Int64.Type},
        {"aux_sec_total", Int64.Type}, {"fcr_resolved_count", Int64.Type},
        {"csat_responses", Int64.Type}, {"csat_avg", type number}}),
    // Grain-native helper: staffed seconds (used by the Occupancy measure)
    AgtStaff = Table.AddColumn(AgtTyped, "staffed_sec", each [login_hours] * 3600 - [aux_sec_total], type number),

    QueueInterval = IntHour,
    AgentDay      = AgtStaff
in
    // Split into two load-ready queries via Reference; disable load on this one.
    [QueueInterval = QueueInterval, AgentDay = AgentDay]
