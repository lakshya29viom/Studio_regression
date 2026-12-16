Feature: login

@login
Scenario: First scenario
  # Start typing steps below.
  And click "LOG IN" with exact phrase
  And wait 5 secs
  And check that screen contains "Log in to Emirates"
  And wait 5 secs
  And check that screen contains "Log in to Emirates" and save it as "flag" and continue
  And if (flag Equals true)
    And enter "aaaa" into field on the above of "Forgot your email or account number?" with exact phrase
    And enter "aaaa" into field on the above of "Forgot/Create password" with exact phrase
    And wait 2 secs
    And click "Log in" with exact phrase
    And check that screen contains "Sorry, the email address, Emirates Skywards number, or password you entered is incorrect. Please check and try again." with exact phrase
  And endif

  
  

