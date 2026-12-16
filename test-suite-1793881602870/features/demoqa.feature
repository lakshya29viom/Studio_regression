Feature: New feature

@login
Scenario: enter "<string>" [ into [ the <ordinal> ] "<string>" [ with exact phrase] ]

  # Start typing steps below.
  And scroll down until screen contains "Book Store Application"
  And click "Book Store Application"
  And scroll down until screen contains "Login"
  And click "Login"
  And click "New User"
  And wait 2 secs
  And enter "aaaa" into the 2nd "First Name" with exact phrase
  And wait 2 secs
  And enter "aaaa" into the 2nd "Last Name" with exact phrase
  And wait 2 secs
  And enter "aaaa" into the 2nd "UserName" with exact phrase
  And wait 2 secs
  And enter "aaaa" into the 2nd "Password" with exact phrase
  And wait 2 secs

