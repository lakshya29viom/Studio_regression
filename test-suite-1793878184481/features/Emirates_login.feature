Feature: login

@login
Scenario: First scenario
  # Start typing steps below.
  And wait 5 secs
  And check that screen contains "We value your privacy" and save it as "flag1" and continue
  And wait 5 secs
  And if (flag1 Equals true)
    And click "Accept" with exact phrase
  And endif
  And wait 5 secs
  And click "Search for flights" with exact phrase
  And wait 5 secs
  And click "LOG IN" with exact phrase
  And wait 5 secs
  And check that screen contains "Log in to Emirates"
  And wait 5 secs
  And check that screen contains "Log in to Emirates" and save it as "flag2" and continue
  And wait 5 secs
  And if (flag2 Equals true)
    And enter "aaaa" into field on the above of "Forgot your email or account number?" with exact phrase
    And wait 5 secs
    And enter "aaaa" into field on the above of "Forgot/Create password" with exact phrase
    And wait 2 secs
    And click "Log in" with exact phrase
    And wait 5 secs
    And check that screen contains "Sorry, the email address, Emirates Skywards number, or password you entered is incorrect. Please check and try again." with exact phrase
  And endif

  
  

