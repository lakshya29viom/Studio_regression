Feature: drag_and_drop

@dnd_start
Scenario: Start drag_and_drop
  And click "Interactions"
  And click "Droppable"

@dnd_1
Scenario: drag "<string>" [ with exact phrase] and drop it on "<string>" [ with exact phrase]
  And drag "Drag Me" and drop it on "Drop Here"
  