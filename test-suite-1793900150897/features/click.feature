Feature: click
# click [ on the <ordinal> ] "<string>" [ inside (select|option|label|button|a|input|textarea|form|div|span|p|img|svg|iframe) ] [ with class "<string>" ] [ with exact phrase]
@click_start
Scenario: start
  {module:click}

@click_1
Scenario: click "<string>" with exact phrase
  And click "Click Me" with exact phrase
  And wait 2 secs
  And check that screen contains "You have done a dynamic click"
  {module:reset_click}
  And wait 2 secs

@click_2
Scenario: click [ on the <ordinal> ] "<string>"
  And click on the 3rd "Click"
  And wait 2 secs
  And check that screen contains "You have done a dynamic click"
  {module:reset_click}
  And wait 2 secs

@click_3
Scenario: click [ on the <ordinal> ] "<string>" [ inside (select|option|label|button|a|input|textarea|form|div|span|p|img|svg|iframe) ] [ with class "<string>" ] [ with exact phrase]
  And click on the 3rd "Click" inside button with class "btn-primary"
  And wait 2 secs
  And check that screen contains "You have done a dynamic click"
  {module:reset_click}
  And wait 2 secs

@click_4
Scenario: click on the element (with id as|contains desc as|with class) "<string>" [ or "<string>" ] [ at index <int> ]
  And click on the element with class "btn-primary" at index 3
  And wait 2 secs
  And check that screen contains "You have done a dynamic click"
  {module:reset_click}
  And wait 2 secs

@click_5
Scenario: click in web table (with id as|with class|with text) "<string>" where column <int> (contains|equals) "<string>" then column <int>
  And click "Web Tables"
  And wait 2 secs
  And print debug contents of web table with class "web-tables-wrapper"
  And click in web table with class "web-tables-wrapper" where column 1 contains "Cierra" then column 7 
  And print debug contents of web table with class "web-tables-wrapper"
  And wait 3 secs
