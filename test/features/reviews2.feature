Feature: Rate and see reviews on a certain fair

Background: I wanna rate or see the ratings on a certain fair.

Scenario: User wants to rate a fair
	Given that i clicked on a fair on the map
	When i click “reviews” and then “add review”
	Then it will show me a prompt to write my review and give a number of stars (1/5)

Scenario: User wants to see the ratings
	Given that i clicked on a fair on the map
	When i click “reviews”
	Then it will show me the recent reviews and the overall rating (up to 5 stars)