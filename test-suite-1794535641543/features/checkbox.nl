@checkbox
Feature: checkbox

#Run each scenario by its own tag (@checkbox_1 to @checkbox_3), starting from the home page, or run @checkbox for all three.
#Each scenario ends with go back, which returns to the home page.
#The checkbox checks seem to be soft by default: your report showed "SOFT ASSERTION" without "and continue". A failed check marks a warning and the scenario goes on.
#Watch the browser during the waits: the real state of each box is on screen.

@checkbox_1
Scenario: check that checkbox on the Checkboxes page (text next to the box, two boxes)
  And click "Checkboxes" with exact phrase
  And wait 4 secs
  And check that screen contains "checkbox 1"
  And wait 3 secs
#the page loads with checkbox 1 unticked and checkbox 2 ticked: look at the browser to confirm
#check that checkbox "<string>" is (checked|unchecked)
#expect: PASSED (passed in your run)
  And check that checkbox "checkbox 1" is unchecked
  And wait 3 secs
#expect: PASSED, because checkbox 2 is ticked (this one failed in your run: "Checkbox 'checkbox 2' is not checked but should be")
  And check that checkbox "checkbox 2" is checked
  And wait 3 secs
#with exact phrase
  And check that checkbox "checkbox 1" is unchecked with exact phrase
  And wait 3 secs
  And check that checkbox "checkbox 2" is checked with exact phrase
  And wait 3 secs
#control: checkbox 2 is ticked on screen, so this "unchecked" check should FAIL
#a PASS here means the runner reads checkbox 1 (the first box) when you give it the text "checkbox 2"
  And check that checkbox "checkbox 2" is unchecked
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_2
Scenario: check that checkbox on the Dynamic Controls page (text next to the box, one box)
  And click "Dynamic Controls" with exact phrase
  And wait 4 secs
  And check that screen contains "This example demonstrates when elements"
  And wait 3 secs
#the Remove/add block has one checkbox with the text "A checkbox", and it starts unticked
#check that checkbox "<string>" is (checked|unchecked)
#expect: PASSED. If this passes, text next to a box works when there is only one box in the form.
  And check that checkbox "A checkbox" is unchecked
  And wait 3 secs
#with exact phrase
  And check that checkbox "A checkbox" is unchecked with exact phrase
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_3
Scenario: check that checkbox on the Large Form page (a real label, clicked to toggle)
  And click "Large Form" with exact phrase
  And wait 4 secs
  And check that screen contains "A long form with many kinds of fields"
  And wait 3 secs
#the Terms checkbox has a real label element: "I accept the terms"
#check that checkbox "<string>" is (checked|unchecked)
#expect: unchecked at the start
  And check that checkbox "I accept the terms" is unchecked
  And wait 3 secs
#click the label: watch the box get ticked
  And click "I accept the terms"
  And wait 4 secs
  And check that checkbox "I accept the terms" is checked
  And wait 3 secs
#with exact phrase
  And check that checkbox "I accept the terms" is checked with exact phrase
  And wait 3 secs
#click the label again: watch the box get unticked
  And click "I accept the terms"
  And wait 4 secs
  And check that checkbox "I accept the terms" is unchecked with exact phrase
  And wait 5 secs
  And go back
  And wait 3 secs