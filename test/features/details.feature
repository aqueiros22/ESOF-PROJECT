Feature: Details about the app
Background: I wanna know some information about the app
Scenario: User wants to get information about the app
	GIven that i clicked in the logo on the main page
	When i open the app the first thing that appears is the Logo 
	When i click on the logo
	Then the page will update showing some information about the app (objectives, creation data, creators names and contact info, small introduction)