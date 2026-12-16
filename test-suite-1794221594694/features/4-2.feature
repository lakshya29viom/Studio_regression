Feature: 4-2

@start_4-2
Scenario: 4-2
  And click "Elements" with exact phrase
  And click "Web Tables" with exact phrase

@4-2
Scenario: 4-2
  And click in web table "Web Tables" where column 1 contains "Cierra" then column 7
