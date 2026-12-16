Feature: test_run

@register
Scenario: Register
  And click "Register" with exact phrase
  And wait 2 secs
  And enter "{First Name}" into field on the right of "First Name:" with exact phrase
  And enter "{Last Name}" into field on the right of "Last Name:" with exact phrase
  And enter "{Address}" into field on the right of "Address:" with exact phrase
  And enter "{City}" into field on the right of "City:" with exact phrase
  And enter "{State}" into field on the right of "State:" with exact phrase
  And enter "{Zip Code}" into field on the right of "Zip Code:" with exact phrase
  And enter "{Phone #}" into field on the right of "Phone #:" with exact phrase
  And enter "{SSN}" into field on the right of "SSN:" with exact phrase
  And enter "{Username}" into field on the right of "Username:" with exact phrase
  And enter "{Password}" into field on the right of "Password:" with exact phrase
  And enter "{Confirm}" into field on the right of "Confirm:" with exact phrase
  And wait 2 secs
  And click on the element with class "button" at index 3
  And wait 5 secs

@logout
Scenario: Logout after registeration
  And click "Log Out"

@login
Scenario: Login after logout
  And enter "{Username}" into field on the below of "Username:" with exact phrase
  And enter "{Password}" into field on the below of "Password:" with exact phrase
  And click on the element with class "button" at index 2

@open_new_account
Scenario: Open a new account after login
  And click "Open New Account" with exact phrase
