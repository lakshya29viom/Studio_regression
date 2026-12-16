@errors
Feature: errors

@click_1
Scenario: click on the element to the left of "<string>"
  And click on the element to the left of "Dropdown"
  And wait 2 secs
  And check that screen contains "A/B Test"
  And go back
  And wait 2 secs

@click_2
Scenario: click on the element to the left of "<string>" with exact phrase
  And click on the element to the left of "Shadow DOM" with exact phrase
  And wait 2 secs
  And check that screen contains "Deep DOM"
  And go back
  And wait 2 secs

@click_3
Scenario: #click "<string>" inside button
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click "Login" inside button
  And wait 2 secs

@read_1
Scenario: read screen fails on web (only supported for mainframe or IBM i)
  And read screen and save it as "screenContent"
  And print value of "screenContent"

@list_1
Scenario: select the first Languages option by index and confirm it on the submitted form
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Large Form"
  And wait 2 secs
  And check that screen contains "Large Form"
  And select index 1 from list "Languages"
  And wait 4 secs
  And click "Submit"
  And wait 2 secs
  And check that screen contains "Form Submitted"
  And check that screen contains "English"
  And go back
  And wait 2 secs
  And go back
  And wait 2 secs

@list_2
Scenario: select from the Dropdown page using the text
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Dropdown" with exact phrase
  And wait 2 secs
  And check that screen contains "Dropdown List"
#select "<string>" from list "<string>"
  And select "Option 1" from list "Please select an option"
  And wait 2 secs
  And read value from the element with id as "dropdown" and save it as "dropdownShown"
  And print value of "dropdownShown"
  And check that variable {dropdownShown} is equals to "1" and continue
  And go back
  And wait 2 secs

@app_handeling_1
Scenario: restore the app to the foreground (app already in front)
  And click on the element with class "home-link"
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"
#restore the app to the foreground
  And restore the app to the foreground
  And wait 2 secs
#the page is unchanged and still works
  And check that screen contains "Welcome to the-internet"
  And click "Multiple Windows"
  And wait 2 secs
  And check that screen contains "Opening a new window"
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@slide_1
Scenario: slide the "<string>" by <int> points? to the (right|left)
  And click on the element with class "home-link"
  And wait 2 secs
  And wait 3 secs
  And click "Horizontal Slider"
  And wait 2 secs
  And check that screen contains "Set the focus on the slider"
#read the value before sliding
  And read value from the element with id as "range" and save it as "sliderBefore"
  And print value of "sliderBefore"
#slide the "<string>" by <int> points to the right
  And slide the "Horizontal Slider" by 50 points to the right
  And wait 2 secs
  And read value from the element with id as "range" and save it as "sliderAfterRight"
  And print value of "sliderAfterRight"

@wait_1
Scenario: wait for "<string>"
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Dynamic Loading"
  And wait 2 secs
  And click "Example 1: Element on page that is hidden"
  And wait 2 secs
  And click "Start"
#wait for "<string>"
  And wait for "Hello World!"
  And check that screen contains "Hello World!"

@type_1
Scenario: type "<string>" into "<string>" 
  And click on the element with class "home-link"
  And wait 2 secs
And click "Form Authentication"
  And wait 2 secs
  And check that screen contains "Login Page"
#type "<string>" into "<string>" (username)
  And type "tomsmith" into "Username"
  And wait 2 secs
#type "<string>" into "<string>" (password)
  And type "SuperSecretPassword!" into "Password"
  And wait 2 secs
  And read value from the element with id as "username" and save it as "typedUsername"
  And print value of "typedUsername"
  And check that variable {typedUsername} is equals to "tomsmith" and continue
  And click "Login"
  And wait 2 secs
  And check that screen contains "Secure Area"
  And go back

@check_1
Scenario: check that checkbox with text next to the box and no label element (warning)
#the text "checkbox 1" is plain text next to the box, not a <label>. "checkbox 2" is checked on the page but the step reports it as not checked (warning).
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Checkboxes" with exact phrase
  And wait 2 secs
  And check that screen contains "checkbox 1"
  And check that checkbox "checkbox 1" is unchecked
  And check that checkbox "checkbox 2" is checked
  And check that checkbox "checkbox 1" is unchecked with exact phrase
  And check that checkbox "checkbox 2" is checked with exact phrase
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@check_2
Scenario: check that variable contains either of the following (error)
#check that variable <string> contains either of the following [ with exact phrase] [ and continue]
#the first step throws UnsupportedOperationException (AssertSteps line 657), so the other three are skipped and have not been tested
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And read value from "Radio Buttons" and save it as "pageTitleList"
  And print value of "pageTitleList"
  And check that variable {pageTitleList} contains either of the following and continue
    | Radio |
    | Checkbox |
  And check that variable {pageTitleList} contains either of the following with exact phrase and continue
    | Radio Buttons |
    | Checkboxes |
  And check that variable {pageTitleList} contains either of the following
    | Radio |
    | Checkbox |
  And check that variable {pageTitleList} contains either of the following with exact phrase
    | Radio Buttons |
    | Checkboxes |

@check_3
Scenario: check that screen contains or does not contain following with and save it as (saves null)
#the list form with "and save it as" saves null, the single text form saves true or false
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains following and save it as "listResult" and continue
    | Radio Buttons |
    | Favorite color |
  And print value of "listResult"
  And check that variable {listResult} is equals to "true" and continue
  And check that screen does not contain following and save it as "listResultMissing" and continue
    | Basketball |
    | Golf |
  And print value of "listResultMissing"
  And check that variable {listResultMissing} is equals to "false" and continue
  And go back
  And wait 2 secs
  And check that screen contains "Welcome to the-internet"

@check_4
Scenario: check that text appears a number of times on screen (error)
#"Favorite color" and "Favorite sport" are both on the page, but the step counts "Favorite" 1 time, not 2
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Favorite" appears 2 times on screen

@check_5
Scenario: check color with exact phrase on the error message (error)
#the message element also holds the close mark, so with exact phrase the element is "not visible". The same check without exact phrase passes in assertions_1.
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Form Authentication" with exact phrase
  And wait 2 secs
  And check that screen contains "Login Page"
  And click "Login" with exact phrase
  And wait 2 secs
  And check that screen contains "Your username is invalid!"
  And check that "Your username is invalid!" background color is "red" with exact phrase

@check_6
Scenario: check that text appears 1 time with exact phrase and save it as (error)
#"Red" is on the page (radio label) but with exact phrase the count is 0
  And click on the element with class "home-link"
  And wait 2 secs
  And click "Radio Buttons" with exact phrase
  And wait 2 secs
  And check that screen contains "Favorite color"
  And check that "Red" appears 1 time on screen with exact phrase and save it as "redCount"
  And print value of "redCount"

@check_7
Scenario: check that API response contains a substring on a 404 response (skipped, warning)
  And compose a get request to "https://dummyjson.com/products/0" with headers
    | Accept | application/json |
  And execute and save the response as "missingResponse1"
  And print value of "missingResponse1"
  And check that response {missingResponse1} has "404" as status code
  And check that API response {missingResponse1} contains "Product with id '0' not found" at "$.message"
  And check that API response {missingResponse1} contains "not found" at "$.message"
  And check that response {missingResponse1} has "404" as status code

@check_8
Scenario: check that API response contains a substring or a wrong value on a 200 response (skipped, warning)
  And compose a get request to "https://dummyjson.com/users/1" with headers
    | Accept | application/json |
  And execute and save the response as "userResponseControl"
  And check that response {userResponseControl} has "200" as status code
  And check that API response {userResponseControl} contains "emilys" at "$.username"
  And check that API response {userResponseControl} contains "emil" at "$.username"
  And check that API response {userResponseControl} contains "wrongname" at "$.username"
  And check that response {userResponseControl} has "200" as status code

@tabs_1
Scenario: switch to the <ordinal> frame (iframe page)
  And click on the element with class "home-link"
  And wait 2 secs
#switch to the 2nd frame failed: "Frame index 1 is not available. Available frames: 0 to 0". This page has only one frame
  And enable auto close for new tabs
#exact phrase, because "Frames" alone also matches the link "Advanced iFrames"
  And click "Frames" with exact phrase
  And click "iFrame" with exact phrase
#switch to the <ordinal> frame
  And switch to the 1st frame
  And check that screen contains "Your content goes here."

@tabs_2
Scenario: switch to last opened frame (nested frames page)
  And click on the element with class "home-link"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Nested Frames"
#switch to last opened frame
  And switch to last opened frame
  And check that screen contains "BOTTOM" and continue
  And check that screen contains "LEFT" and continue
  And check that screen contains "MIDDLE" and continue
  And check that screen contains "RIGHT" and continue
  And go back
  And wait 2 secs

@tabs_3
Scenario: switch to child frame and switch to parent frame (nested frames page)
  And click on the element with class "home-link"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Nested Frames"
#switch to the <ordinal> frame
  And switch to the 1st frame
  And check that screen contains "BOTTOM" and continue
  And check that screen contains "LEFT" and continue
#switch to (parent|child) frame
  And switch to child frame
  And check that screen contains "BOTTOM" and continue
  And check that screen contains "LEFT" and continue
  And switch to parent frame
  And check that screen contains "BOTTOM" and continue
  And check that screen contains "LEFT" and continue
  And go back
  And wait 2 secs

@tabs_4
Scenario: which text the screen check sees after a frame switch (iframe page)
  And click on the element with class "home-link"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Frames" with exact phrase
  And click "iFrame" with exact phrase
  And check that screen contains "An iFrame containing the TinyMCE WYSIWYG Editor" and continue
  And check that screen contains "Your content goes here." and continue
  And switch to the 1st frame
  And check that screen contains "An iFrame containing the TinyMCE WYSIWYG Editor" and continue
  And check that screen contains "Your content goes here." and continue
  And switch to parent frame
  And check that screen contains "An iFrame containing the TinyMCE WYSIWYG Editor" and continue
  And check that screen contains "Your content goes here." and continue

@tabs_5
Scenario: click and type in the editor frame (iframe page)
  And click on the element with class "home-link"
  And wait 2 secs
  And enable auto close for new tabs
  And click "Frames" with exact phrase
  And click "iFrame" with exact phrase
  And switch to the 1st frame
  And click on the element with id as "tinymce"
  And type "Hello frame"
  And check that screen contains "Hello frame" and continue

@api_1
Scenario: check that API response contains a substring on a 404 response 
  And compose a get request to "https://dummyjson.com/products/0" with headers
    | Accept | application/json |
  And execute and save the response as "missingResponse1"
  And print value of "missingResponse1"
  And check that response {missingResponse1} has "404" as status code
  And check that API response {missingResponse1} contains "Product with id '0' not found" at "$.message"
  And check that API response {missingResponse1} contains "not found" at "$.message"
  And check that response {missingResponse1} has "404" as status code

@api_2
Scenario: check that API response contains a substring or a wrong value on a 200 response 
  And compose a get request to "https://dummyjson.com/users/1" with headers
    | Accept | application/json |
  And execute and save the response as "userResponseControl"
  And check that response {userResponseControl} has "200" as status code
  And check that API response {userResponseControl} contains "emilys" at "$.username"
  And check that API response {userResponseControl} contains "emil" at "$.username"
  And check that API response {userResponseControl} contains "wrongname" at "$.username"
  And check that response {userResponseControl} has "200" as status code
