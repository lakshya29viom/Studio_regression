@compare
Feature: compare enter and type

#All scenarios write tomsmith into the Username field of the Form Authentication page, then read the field value and check it is tomsmith.
#Each scenario uses one way only, so the reports can be compared. Each one ends with go back to return to the home page, so they can run together with @compare.

@compare_1
Scenario: enter at the current focus (click the field by id first)
#enter "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click on the element with id as "username"
  And enter "tomsmith"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value1"
  And print value of "value1"
  And check that variable {value1} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_2
Scenario: enter into the text, partial
#enter "<string>" into "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into "Username"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value2"
  And print value of "value2"
  And check that variable {value2} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_3
Scenario: enter into the text with exact phrase
#enter "<string>" into "<string>" with exact phrase
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into "Username" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value3"
  And print value of "value3"
  And check that variable {value3} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_4
Scenario: enter into the 2nd match of the text
#enter "<string>" into the <ordinal> "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into the 2nd "Username"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value4"
  And print value of "value4"
  And check that variable {value4} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_5
Scenario: enter into the field on the right of the text, exact phrase
#enter "<string>" into field on the right of "<string>" with exact phrase
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into field on the right of "Username" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value5"
  And print value of "value5"
  And check that variable {value5} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_6
Scenario: enter into the field below the text, exact phrase
#enter "<string>" into field on the below of "<string>" with exact phrase
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And enter "tomsmith" into field on the below of "Username" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value6"
  And print value of "value6"
  And check that variable {value6} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_7
Scenario: type at the current focus (click the field by id first)
#type "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click on the element with id as "username"
  And type "tomsmith"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value7"
  And print value of "value7"
  And check that variable {value7} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_8
Scenario: type into the text, partial
#type "<string>" into "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And type "tomsmith" into "Username"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value8"
  And print value of "value8"
  And check that variable {value8} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_9
Scenario: type into the text with exact phrase
#type "<string>" into "<string>" with exact phrase
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And type "tomsmith" into "Username" with exact phrase
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value9"
  And print value of "value9"
  And check that variable {value9} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs

@compare_10
Scenario: type into the 2nd match of the text
#type "<string>" into the <ordinal> "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And type "tomsmith" into the 2nd "Username"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "value10"
  And print value of "value10"
  And check that variable {value10} is equals to "tomsmith" and continue
  And go back
  And wait 2 secs
