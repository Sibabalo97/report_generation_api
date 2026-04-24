# Monthly Report Generation API (Ruby on Rails)

A Ruby on Rails API-only application that generates monthly transaction reports in CSV format based on filters such as branch, report type, and date range.

This project demonstrates backend engineering best practices including service objects, secure parameter handling, clean architecture, and report generation.

---

##  Features

- Rails API-only backend
- PostgreSQL database
- Transaction filtering using ActiveRecord scopes
- Service Object pattern for business logic
- CSV report generation
- Secure parameter handling (Strong Params)
- Clean controller design
- Seed data for testing

---

##  Tech Stack

- Ruby on Rails (API mode)
- SQLLite
- Ruby CSV library
- ActiveRecord ORM

---

##  Project Setup

2. Install dependencies

bundle install

3. Setup database
rails db:create
rails db:migrate
rails db:seed

4. Start the server
rails server

API will run at:

http://localhost:3000/api/reports/generate
 API Endpoint
Generate Report

POST /api/reports/generate

Request Body
{
  "branch": "Cape Town",
  "report_type": "WriteOff"
}
Success Response
{
  "success": true,
  "message": "Report generated successfully",
  "file_path": "/app/tmp/monthly_report.csv"
}