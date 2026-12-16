Feature: 2

@start_2
Scenario: start enter
  And click "Elements" with exact phrase
  And click "Text Box" with exact phrase


@2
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
  And check that "aaaa" appears 2 times on screen
  And check that "aaa@example.com" appears 2 times on screen
  And check that "bbbb" appears 2 times on screen
  And check that "cccc" appears 2 times on screen
