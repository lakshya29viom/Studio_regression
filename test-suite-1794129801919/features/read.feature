Feature: read

@read_1
Scenario: read value from the element with id as "<string>" [ at index <int> ] and save it as "<string>"
  And read value from the element with id as "mp-left" and save it as "storedValue"
  And print value of "storedValue"

@read_2
Scenario: read value from the element with id as "<string>" [ or "<string>" ] [ at index <int> ] and save it as "<string>"
  And read value from the element with id as "do-not-exist" or "mp-right" and save it as "storedValue"
  And print value of "storedValue"
