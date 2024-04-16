Feature: List new fairs

As a admin
I want to create new fairs
So that users and producers can use the features associated with the fair

Background: I'm on the "admin backboard page"

Scenario: Admin wants to list a new fair
               Given that I click on "List new fair"
               When I fill all details about the new fair  
               Then a message will pop up "New fair created" and the fair will be listed among the other fairs