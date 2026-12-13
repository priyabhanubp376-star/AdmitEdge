# AdmitEdge – Project Analysis Report

## 1. Project Overview
AdmitEdge is an engineering admission and cut-off intelligence project based on official JoSAA 2025 Round 5 opening and closing rank data.

## 2. Business Problem
Students face difficulty comparing engineering institutes and academic programs using admission cut-off data. This project organizes and analyzes cutoff information to support better admission research.

## 3. Dataset Details
- Source: Official JoSAA Opening and Closing Rank Archive
- Year: 2025
- Round: 5
- Total records: 11,821
- Columns: Institute, Academic Program Name, Quota, Seat Type, Gender, Opening Rank, Closing Rank.

## 4. Tools Used
- MySQL: Data storage, validation and analysis.
- Power BI: Interactive dashboard and visualization.
- Excel: Initial data verification.
- VS Code: SQL scripts and documentation.

## 5. Data Validation
- Checked missing values in the available fields.
- Checked duplicate records.
- Verified opening and closing rank fields.
- Imported the dataset into MySQL.

## 6. Key Analytical Findings
- Minimum closing rank: 1
- Maximum closing rank: 1,314,967
- Average closing rank: 16,192.83
- Median closing rank: 5,484
- Total records: 11,821

The mean is higher than the median, indicating that high rank values influence the average.

## 7. Analysis Performed
- Institute-wise average closing rank
- Course-wise average closing rank
- Quota-wise comparison
- Seat type analysis
- Gender-wise analysis
- Opening versus closing rank gap
- IIT Bombay Computer Science cutoff analysis
- Institute-wise CSE comparison

## 8. Dashboard
The Power BI dashboard contains KPI cards, analytical charts and interactive slicers for Institute, Quota, Seat Type and Gender.

## 9. Limitations
This report covers only JoSAA 2025 Round 5 data. It does not establish multi-year admission trends. Average ranks across different categories and rank pools should not be directly compared as college rankings.

## 10. Future Scope
- Add JoSAA data for previous years.
- Perform round-wise cutoff comparisons.
- Analyze year-wise admission trends.
- Develop more detailed admission insights.

