# Operating profit | Power BI source

[![Power BI: monthly operating profit versus budget, the shortfall and its volume, price and cost drivers](../screenshots/Rolling_Forecast.png)](../screenshots/Rolling_Forecast.png?raw=true)

Open [the standalone PBIX](Rolling_Forecast.pbix) in Power BI Desktop to view the revised report with data loaded. The PBIP files below are the original editable source.

Independent simulation by Sreenath Suman. Extract the entire project before opening Plan.pbip in Power BI Desktop with project and enhanced report support. Keep both sibling folders. Select Refresh to load the synthetic snapshot; no service account or external file path is required.

The snapshot agrees to Excel Summary for July 2026 to June 2027. To take changes from Excel, use the separate Workbook.pq query in place of the CSV query.

The imported Plan table embeds a compressed copy of ../forecast.csv. For repeat refreshes, create a text parameter named SourcePath pointing to that CSV and replace the query in Advanced Editor with Refresh-from-CSV.pq. Measures.dax is a DAX query for inspecting totals, not a single measure. The four visuals share one table and can cross-filter. Dates used as chart labels are ISO text for chronological sorting.

After changing the source, refresh and reconcile the results before saving a new PBIX. The standalone file does not update automatically.
