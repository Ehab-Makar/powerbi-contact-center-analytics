// =============================================================
// Parameters - Contact Center Analytics
// Create each of these as a Power Query parameter (Manage Parameters)
// or paste this query as-is and reference the record fields.
// =============================================================
[
    // Absolute path to the /data folder of this repo on your machine,
    // e.g. "C:\Portfolio\powerbi-contact-center-analytics\data\"
    // You can also point it at the raw GitHub URL of the data folder.
    pDataFolder = "C:\Portfolio\powerbi-contact-center-analytics\data\",

    // Analysis window (used to trim the Date table)
    pStartDate  = #date(2026, 6, 10),
    pEndDate    = #date(2026, 12, 6)
]
