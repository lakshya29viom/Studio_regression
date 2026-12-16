Feature: twfo

@twfo_start
Scenario: start twfo
  And scroll down until screen contains "Book Store Application" with exact phrase
  And click "Book Store Application" with exact phrase
  And click "Git Pocket Guide" with exact phrase

@twfo_1
Scenario: enable auto close for new tabs
  And enable auto close for new tabs
  And click on the element with id as "userName-value"
  And wait 10 secs

@twfo_2
Scenario: disable auto close for new tabs
  And disable auto close for new tabs
  And click on the element with id as "userName-value"
  And wait 10 secs

@twfo_3
Scenario: disable auto close for new tabs
  And disable auto close for new tabs
  And click "http://chimera.labs.oreilly.com/books/1230000000561/index.html" with exact phrase
  And wait 10 secs
  