Feature: read

@start_read
Scenario: First scenario
  And click "Elements" with exact phrase
  And click "Web Tables" with exact phrase

Scenario: read "<string>" from "<string>" and save it as "<string>"
  And read "First Name" from "Web Tables" and save it as "aa"