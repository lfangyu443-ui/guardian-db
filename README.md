# GUARDIAN Database

A MySQL relational database for GUARDIAN — a multimodal machine learning system for adolescent suicide and self-harm risk prediction in Singapore school settings.

## Background

GUARDIAN was proposed as part of SPH5104 (Analytics for Better Health) at NUS Saw Swee Hock School of Public Health. It combines social media NLP, wearable physiological data, and smartphone usage metadata to generate weekly 7-day risk forecasts for school counsellors.

## Database Schema

| Table | Description |
|---|---|
| school | MOE schools in the pilot |
| student | Student demographics and consent status |
| consent_log | PDPA-compliant consent audit trail |
| feature_snapshot | Weekly aggregated features per student |
| risk_output | Three-tier model scores and SHAP explanations |
| counsellor_alert | Alerts sent to school counsellors |
| referral | REACH and IMH referral outcomes |

## Analytical Queries

- `03_high_risk_students.sql` — Students flagged as high or moderate risk with key features
- `04_counsellor_workload.sql` — Counsellor response times and alert volume
- `05_consent_coverage.sql` — Consent rates by school
- `06_risk_by_school.sql` — Risk distribution across schools

## How to Run

1. Import schema files from `schema/` in order
2. Run seed data from `data/`
3. Execute queries from `queries/`

## Tools Used

- MySQL 8.0
- MySQL Workbench
