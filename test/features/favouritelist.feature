Feature: Save fairs in my favorite list

Background: I’ve found a fair that i wanna save to my favorites list.

Scenario: User wants to add a fair to the favorites list
	Given that i clicked on a fair on the map
	When i click “Add to my favorites”
	Then it will add that fair to the personalized favorite list 

Scenario: User wants to see the fairs on the favorites list
	Given that i am on the home page
	When i click “Favorites”
	Then it will show me the list of all the fairs i’ve previously added.