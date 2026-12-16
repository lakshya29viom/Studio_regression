Feature: New feature

@appears_issue
Feature: appears_issue

#Start from the home page. The Radio Buttons page has two legends that start with "Favorite": "Favorite color" and "Favorite sport".

@appears_issue_1
Scenario: check that text appears N times counts 1 for two legends
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
#expect: PASSED, because the runner counts 1
  And check that "Favorite" appears 1 time on screen
#expect: PASSED (2 legends), but it FAILS: "Text 'Favorite' appears 1 times, but expected 2 times"
  And check that "Favorite" appears 2 times on screen