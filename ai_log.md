# AI Usage Log

## 1. Prompt Used

**Task:** Help analyse Blinkit delivery SLA performance using SQL, spreadsheet statistics and dashboard specifications.

**Context:** The project uses a dataset of 6,000 orders across 13 stores, covering 5 October to 1 November 2026. The main KPI is the percentage of delivered orders completed within 10 minutes.

**Constraints:**
- Use only the provided project dataset and verified analysis results.
- Do not invent figures, causes, approvals or business explanations.
- Exclude cancelled orders from delivery compliance calculations.
- Use an inclusive 10-minute boundary (≤10 minutes).
- Keep recommendations linked to specific findings.
- Clearly state limitations and assumptions.

**Format:** Provide structured explanations, SQL guidance, spreadsheet formulas, dashboard specifications and concise Markdown documentation.

## 2. AI Draft Problems and Prompt Improvements

**Problem 1: Unsupported explanations**

The initial AI suggestions risked presenting possible operational causes, such as staffing or dispatch issues, as established facts.

**Prompt fix:** Explicitly instructed AI to distinguish observed patterns from possible explanations and use the phrase "cause unknown" where the dataset does not establish a cause.

**Problem 2: Incorrect KPI boundary interpretation**

The initial analysis needed to distinguish between orders delivered within 10 minutes (≤10) and orders delivered strictly under 10 minutes (<10).

**Prompt fix:** Explicitly specified the inclusive ≤10-minute definition and required boundary-sensitive calculations to be checked separately.

## 3. Validation Note

**Title:** Blinkit Delivery SLA Diagnostic — AI Usage and Validation

**Sources:** Project dataset, generated CSV exports, SQLite database, SQL analysis files and spreadsheet calculations.

**AI Usage:** AI was used for understanding requirements and suggesting analysis approaches.

**Manual Checks Performed:** Verified the KPI boundary, checked cluster-hour and category results, reviewed spreadsheet calculations and checked the reported figures against the project outputs.

**Changes Made:** Corrected unsupported causal language, clarified the inclusive 10-minute boundary, and aligned report findings with the verified analysis.

**Analysis Limits:** The dataset identifies performance patterns but does not establish their causes. Daily figures have limited volume, and factors such as staffing, traffic, weather and inventory are not directly measured.
