@checkbox
Feature: checkbox

#Run each scenario by its own tag (@checkbox_1 to @checkbox_5), starting from the home page, or run @checkbox for all of them.
#Each scenario ends with go back, which returns to the home page. The page reloads with box 1 unticked and box 2 ticked every time.
#The checkbox checks seem to be soft by default: your report showed "SOFT ASSERTION" without "and continue". A failed check marks a warning and the scenario goes on.
#Long waits are in so you can watch the browser: the real state of each box is on screen.

@checkbox_1
Scenario: check that checkbox before any toggle (the starting state, with a control)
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
#control: checkbox 2 is ticked on screen, so this "unchecked" check should FAIL
#a PASS here means the runner reads checkbox 1 (the first box) when you give it the text "checkbox 2"
  And check that checkbox "checkbox 2" is unchecked
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_2
Scenario: toggle both checkboxes with the keyboard, then check
  And switch to app "app-1"
  And click "Checkboxes" with exact phrase
  And wait 4 secs
  And check that screen contains "checkbox 1"
#click the heading so the next Tab starts from there
  And click "Checkboxes"
  And wait 3 secs
#go to next element (presses Tab, the focus should land on checkbox 1)
  And go to next element
  And wait 3 secs
#press SPACE (toggles the focused box: checkbox 1 becomes ticked)
  And press SPACE
  And wait 4 secs
#expect: checkbox 1 is now ticked (it was unticked) and checkbox 2 is still ticked
  And check that checkbox "checkbox 1" is checked
  And wait 3 secs
  And check that checkbox "checkbox 2" is checked
  And wait 3 secs
#go to next element (the focus should move to checkbox 2)
  And go to next element
  And wait 3 secs
#press SPACE (checkbox 2 becomes unticked)
  And press SPACE
  And wait 4 secs
#expect: checkbox 1 ticked and checkbox 2 unticked, the opposite of the starting state
#if the runner reads the first box for any text, the second check fails
#if the runner reads the last box for any text, the first check fails
  And check that checkbox "checkbox 1" is checked
  And wait 3 secs
  And check that checkbox "checkbox 2" is unchecked
  And wait 3 secs
#with exact phrase
  And check that checkbox "checkbox 1" is checked with exact phrase
  And wait 3 secs
  And check that checkbox "checkbox 2" is unchecked with exact phrase
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_3
Scenario: toggle checkbox 1 using the heading as the anchor, then check
  And switch to app "app-2"
  And click "Checkboxes" with exact phrase
  And wait 4 secs
  And check that screen contains "checkbox 1"
  And wait 3 secs
#click on the element to the <direction> of "<string>" (the nearest control below the heading should be checkbox 1)
  And click on the element to the below of "Checkboxes"
  And wait 4 secs
#expect: checkbox 1 ticked, checkbox 2 still ticked (watch the browser to see which box changed)
  And check that checkbox "checkbox 1" is checked
  And wait 3 secs
  And check that checkbox "checkbox 2" is checked
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_4
Scenario: toggle checkbox 1 by clicking its text, then check
  And switch to app "app-3"
  And click "Checkboxes" with exact phrase
  And wait 4 secs
  And check that screen contains "checkbox 1"
  And wait 3 secs
#click the text next to the box (it is not a label element, so this may not toggle anything)
  And click "checkbox 1"
  And wait 4 secs
#expect: checkbox 1 ticked, only if clicking the text toggled it
  And check that checkbox "checkbox 1" is checked
  And wait 5 secs
  And go back
  And wait 3 secs

@checkbox_5
Scenario: toggle the Terms checkbox on the Large Form page (a real label), then check
  And switch to app "app-4"
  And click "Large Form" with exact phrase
  And wait 4 secs
  And check that screen contains "A long form with many kinds of fields"
  And wait 3 secs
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