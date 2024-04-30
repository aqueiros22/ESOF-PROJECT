Feature: See detailed information about a fair

As a registered user
I want to be able to see detailed information about a fair,
so that i can decide if i want to attend that fair.

Background: I clicked “Search for nearby fairs”

Scenario: User wants information about a certain fair
	Given that the user has the map with local fairs open
	When i click on a certain fair
	Then it will show me the information about the fair (location, date, time, booths, etc.)