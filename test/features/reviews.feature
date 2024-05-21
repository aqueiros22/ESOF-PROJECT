Feature: Check my own booth ratings and reviews

As a registered producer
I want to check the ratings and reviews of my booths
So that i can see how well my booth is seen inside the fair

Background: I clicked on "My profile"

Scenario: I clicked on "My booths"
               Given that have booths created on local fairs
               When i click on a certain booth
               Then it will show all reviews left by users as the overall rating of my booth