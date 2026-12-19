# Sakshi – Excel data cleaning notes

## Work completed
A practice workbook has been prepared with 602 raw rows and 600 cleaned rows.

## Cleaning actions represented in the workbook
- Missing Department values: replaced with `Unknown`
- Missing Region values: replaced with `Unknown`
- Provider spelling/spacing: standardized
- Service spelling/spacing: standardized
- Usage_Date: converted to a consistent date type
- Duplicate Record_ID rows: removed, keeping the first occurrence

## Validation to perform before using results
1. Confirm that Record_ID is unique in `Cleaned_Data`.
2. Check that `Total_Cost_USD` is not negative.
3. Check that `Usage_Quantity` and `Unit_Rate_USD` are not negative.
4. Verify that `Total_Cost_USD` equals gross cost minus discounts and credits.
5. Check whether the `Unknown` categories need source clarification.

## Important
This is simulated practice data. Do not present it as real cloud-provider billing data. Validate all formulas and results in Excel before using them in the final report.
