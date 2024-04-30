Feature:  Search for local fairs

As a registered user
I want to be able to search for local fairs,
so that i can plan my attendance in time.

Background: I clicked “Search for nearby fairs”

Scenario: User wants to search for a local fair
	Given that the user has previously set the distance
	When I clicked search for nearby fairs
	Then it will show me the local fairs within the radius i have previously set.