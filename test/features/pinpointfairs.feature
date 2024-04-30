Feature: Pinpoint fairs on the map

As a admin
I want to be able to specify the location of the fair i'm creating
so that users can easily attend them.

Background: I clicked "Create new fair"

Scenario: Admin wants to input the exact location of the fair
	Given that the admin is on the "Ceate new fair" page
	When i click on "Location"
	Then it will show me map where i can pinpoint the exact location.