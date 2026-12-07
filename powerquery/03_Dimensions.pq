// Staging + conform of the two dimension tables (agents, queues).
// Pattern: Csv -> promote headers -> strict types -> trim/clean text -> defensive defaults.
let
    // ---------- dim_agent ----------
    AgentRaw    = Csv.Document(File.Contents(pDataFolder & "dim_agent.csv"),
                    [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    AgentHead   = Table.PromoteHeaders(AgentRaw, [PromoteAllScalars = true]),
    AgentTyped  = Table.TransformColumnTypes(AgentHead, {
        {"agent_id", type text}, {"agent_name", type text}, {"team", type text},
        {"site", type text}, {"primary_queue", type text}, {"hire_date", type date},
        {"skill_level", type text}}),
    AgentClean  = Table.TransformColumns(AgentTyped, {{"agent_name", Text.Trim}, {"team", Text.Trim}}),
    AgentTenure = Table.AddColumn(AgentClean, "Tenure Band", each
        let y = Duration.Days(DateTime.Date(DateTime.LocalNow()) - [hire_date]) / 365.0
        in if y < 1 then "< 1 yr" else if y < 3 then "1-3 yrs" else if y < 5 then "3-5 yrs" else "5+ yrs", type text),

    // ---------- dim_queue ----------
    QueueRaw    = Csv.Document(File.Contents(pDataFolder & "dim_queue.csv"),
                    [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    QueueHead   = Table.PromoteHeaders(QueueRaw, [PromoteAllScalars = true]),
    QueueTyped  = Table.TransformColumnTypes(QueueHead, {
        {"queue_id", type text}, {"queue_name", type text},
        {"service_level_target_pct", type number}, {"asa_target_sec", Int64.Type},
        {"aht_target_sec", Int64.Type}, {"abandon_target_pct", type number}}),

    // One query per dimension in the real model: split these two at the end
    Agents = AgentTenure,
    Queues = QueueTyped
in
    // Load pattern: right-click each staging query -> "Reference" to build
    // dim_agent and dim_queue as separate load-ready queries.
    [Agents = Agents, Queues = Queues]
