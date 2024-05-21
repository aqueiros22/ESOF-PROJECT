Feature: See information about the possible ways to reach the fair i’m searching

As a registered user
I want to check information and possibilities about the trip to the fair
So that i can plan my visit efficiently.

Background: I clicked on a certain fair on the map

Scenario: User wants to see information about the trip to the fair
	Given that i clicked on a fair
	When i click “See more travel and weather info”
	Then it will show me public transportation options, parking availability and the weather near that fair.