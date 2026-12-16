Feature: enter_2

@start_enter
Scenario: start enter
  And click "Elements" with exact phrase
  And click "Text Box" with exact phrase


@enter_1
Scenario: enter "<string>" into field on the (left|right|above|below) of [ <ordinal> ] "<string>" [ with exact phrase]
  And wait 2 secs
  And enter "{FullName}" into field on the right of "Full Name" with exact phrase
  And wait 2 secs
  And enter "{Email}" into field on the right of "Email" with exact phrase 
  And wait 2 secs
  And enter "{Current Address}" into field on the right of "Current Address" with exact phrase 
  And wait 2 secs
  And enter "{Permanent Address}" into field on the right of "Permanent Address" with exact phrase
  And wait 2 secs
  And click "Submit" with exact phrase
  And wait 2 secs
  And check that screen contains "{FullName}"
  And check that screen contains "{Email}"
  And check that screen contains "{Current Address}"
  And check that screen contains "{Permanent Address}"