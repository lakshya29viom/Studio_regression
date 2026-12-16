Feature: click

@click
Scenario: click [ on the <ordinal> ] "<string>" [ inside (select|option|label|button|a|input|textarea|form|div|span|p|img|svg|iframe) ] [ with class "<string>" ] [ with exact phrase]
  And click "Elements" with exact phrase
  And click "Buttons" with exact phrase
  
  # Start typing steps below.
  