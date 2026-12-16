Feature: double_click

@start_double_click
Scenario: start double click
  {module:double_click}

@double_click_1
Scenario:Double click "<string>" [ with exact phrase]
  And double click "Double Click Me" with exact phrase
  And wait 2 secs
  And check that screen contains "You have done a double click"
  {module:reset_double_click}
  And wait 2 secs

@double_click_2
Scenario: Double click [ on the <ordinal> ] "<string>"
  And double click on the 1st "Click"
  And wait 2 secs
  And check that screen contains "You have done a double click"
  {module:reset_double_click}
  And wait 2 secs

@double_click_3
Scenario: Double click [ on the <ordinal> ] "<string>" [ inside (select|option|label|button|a|input|textarea|form|div|span|p|img|svg|iframe) ] [ with class "<string>" ] [ with exact phrase]
  And double click on the 1st "Click" inside button with class "btn-primary"
  And wait 2 secs
  And check that screen contains "You have done a double click"
  {module:reset_double_click}
  And wait 2 secs

@double_click_4
Scenario: Double click on the element (with id as|contains desc as|with class) "<string>" [ or "<string>" ] [ at index <int> ]
  And double click on the element with class "btn-primary" at index 1
  And wait 2 secs
  And check that screen contains "You have done a double click"
  {module:reset_double_click}
  And wait 2 secs
  