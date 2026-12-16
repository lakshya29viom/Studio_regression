Feature: enter

@start_enter
Scenario: start enter
  And click "Elements" with exact phrase
  And click "Text Box" with exact phrase


@enter_1
Scenario: enter "<string>" into field on the (left|right|above|below) of "<string>" [ with exact phrase]
  And wait 2 secs
  And enter "aaaa" into field on the right of "Full Name" with exact phrase
  And wait 2 secs
  And enter "aaa@example.com" into field on the right of "Email" with exact phrase 
  And wait 2 secs
  And enter "bbbb" into field on the right of "Current Address" with exact phrase 
  And wait 2 secs
  And enter "cccc" into field on the right of "Permanent Address" with exact phrase
  And wait 2 secs
  And click "Submit" with exact phrase
  And wait 2 secs
  And check that screen contains "Name:aaaa" with exact phrase
  And check that screen contains "Email:aaa@example.com" with exact phrase
  And check that screen contains "Current Address :bbbb" with exact phrase
  And check that screen contains "Permananet Address :cccc" with exact phrase