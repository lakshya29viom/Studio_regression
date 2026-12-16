Feature: right_click

@start_right_click
Scenario: start right click
  {module:right_click}

@right_click_1
Scenario:Right click "<string>" [ with exact phrase]
  And right click "Right Click Me" with exact phrase
  And wait 2 secs
  And check that screen contains "You have done a right click"
  {module:reset_right_click}
  And wait 2 secs

@right_click_2
Scenario: Right click [ on the <ordinal> ] "<string>"
  And right click on the 2nd "Click"
  And wait 2 secs
  And check that screen contains "You have done a right click"
  {module:reset_right_click}
  And wait 2 secs

@right_click_3
Scenario: Right click [ on the <ordinal> ] "<string>" [ inside (select|option|label|button|a|input|textarea|form|div|span|p|img|svg|iframe) ] [ with class "<string>" ] [ with exact phrase]
  And right click on the 2nd "Click" inside button with class "btn-primary"
  And wait 2 secs
  And check that screen contains "You have done a Right click"
  {module:reset_right_click}
  And wait 2 secs

@right_click_4
Scenario: Right click on the element (with id as|contains desc as|with class) "<string>" [ or "<string>" ] [ at index <int> ]
  And right click on the element with class "btn-primary" at index 2
  And wait 2 secs
  And check that screen contains "You have done a Right click"
  {module:reset_right_click}
  And wait 2 secs
  