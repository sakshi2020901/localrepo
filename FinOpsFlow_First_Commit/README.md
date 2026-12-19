# FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine

## Project overview
FinOpsFlow is a Data Analytics internship project focused on understanding cloud spending, comparing cloud services and providers, and calculating unit-economics indicators.

The analysis workflow covers:
1. Dataset preparation and validation
2. Data cleaning
3. SQL-based analysis
4. KPI calculation
5. Interactive Power BI dashboard
6. Documentation and final presentation

## Project objective
Analyze cloud usage and cost records to identify spending patterns, cost drivers, and opportunities for cost optimization. The project also calculates unit economics such as cost per customer and cost per transaction.

## Tools planned
- Microsoft Excel: data inspection, cleaning, validation, and KPI checks
- SQL: aggregation and analytical queries
- Power BI: interactive dashboard and visualizations
- GitHub: version control and project collaboration

## Dataset note
The workbook in `Dataset/` is a **simulated practice dataset** created for learning and project development. It is not an actual export from AWS, Microsoft Azure, or Google Cloud. Any findings from it must be described as sample/demo findings, not real company billing facts.

## Workbook contents
- `Raw_Data`: sample records with deliberately introduced data-quality issues for cleaning practice
- `Cleaned_Data`: standardized dataset after the documented cleaning steps
- `Cleaning_Log`: summary of issues found and actions taken
- `KPI_Summary`: Excel KPI formulas
- `Preview_20_Rows`: small preview for quick inspection

## Initial data-cleaning work
- Standardized provider and service text values
- Trimmed extra spaces in category fields
- Converted usage dates to date format
- Replaced missing region/department labels with `Unknown`
- Removed duplicate records by `Record_ID`, keeping the first occurrence

## Team workstream (proposed)
- Yash: team lead, SQL analysis, GitHub coordination
- Sakshi: dataset preparation, Excel cleaning, KPI analysis
- Member 3: Power BI dashboard and visualizations
- Member 4: documentation, report, and presentation

## Current status
- [x] Starter dataset prepared
- [x] Excel cleaning workbook prepared
- [ ] SQL analysis
- [ ] Power BI dashboard
- [ ] Final report and presentation
- [ ] Final demonstration

## Next steps
1. Review the raw and cleaned data sheets.
2. Validate the cleaning results and KPI calculations.
3. Add SQL queries and document the results.
4. Build the Power BI dashboard from the cleaned dataset.
5. Consolidate the report and presentation.
