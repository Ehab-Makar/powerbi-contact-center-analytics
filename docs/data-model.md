# Data Model - Contact Center Analytics

Classic star schema: two fact tables at different grains, three conformed dimensions.
Single-direction relationships only; the Date table is marked as a date table for
time intelligence.

```mermaid
erDiagram
    Date ||--o{ fact_queue_interval : "date"
    Date ||--o{ fact_agent_day : "date"
    dim_queue ||--o{ fact_queue_interval : "queue_id"
    dim_agent ||--o{ fact_agent_day : "agent_id"
    dim_queue ||--o{ dim_agent : "primary_queue -> queue_name (inactive or snowflake)"

    Date {
        date Date PK
        int Year
        text Month
        text Quarter
        date Week_Starting
        int Day_of_Week
        bool Is_Workday
    }
    dim_queue {
        text queue_id PK
        text queue_name
        number service_level_target_pct
        int asa_target_sec
        int aht_target_sec
        number abandon_target_pct
    }
    dim_agent {
        text agent_id PK
        text agent_name
        text team
        text site
        text primary_queue
        date hire_date
        text skill_level
        text Tenure_Band
    }
    fact_queue_interval {
        date date FK
        text queue_id FK
        time interval_start
        int calls_offered
        int calls_handled
        int calls_abandoned
        int handled_within_sl
        number avg_speed_answer_sec
        number aht_sec
    }
    fact_agent_day {
        date date FK
        text agent_id FK
        number login_hours
        int calls_handled
        int talk_sec_total
        int hold_sec_total
        int acw_sec_total
        int aux_sec_total
        int fcr_resolved_count
        int csat_responses
        number csat_avg
        number staffed_sec
    }
```

## Design notes

- **Two grains, two facts.** Queue traffic lives at the half-hour interval grain
  (staffing, heatmaps, intraday SL). Agent performance lives at the agent-day grain
  (occupancy, FCR, CSAT). Never force both into one table.
- **Weighted rates, not averages of averages.** ASA, AHT and CSAT are computed in DAX
  with `SUMX` weighting (see `dax/measures.dax`), which stays correct at any filter.
- **Targets as data.** SL / ASA / AHT / abandon targets are columns on `dim_queue`,
  so a KPI-vs-target visual works without hard-coded constants.
- **No calculated columns for ratios.** Only grain-native columns land in the model;
  every ratio is a measure.
- `dim_agent -> dim_queue` is a descriptive attribute (`primary_queue`). Filter it
  through the queue dimension or keep the relationship inactive.
