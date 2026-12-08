# Test reports (B8, B10)

One report per connection and per failure test. Use `cookbook/templates/test-report-template.md`.

| ID | Connection / behaviour | Req | Result |
|---|---|---|---|
| T-CON-01 | Ingress to front-end | B5 | _fill in_ |
| T-CON-02 | Ingress to API (`/api`) | B5 | |
| T-CON-03 | API to PostgreSQL (service name) | B4 | |
| T-CON-04 | API to MinIO (service name) | B4 | |
| T-CON-05 | Upload to FFmpeg processor | B7 | |
| T-PER-01 | Data survives DB pod restart | B6 | |
| T-FAIL-01..04 | Restart / failure / large upload / time-outs | B10 | |
