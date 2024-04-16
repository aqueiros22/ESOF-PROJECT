<!-- Template file for README.md for LEIC-ES-2023-24 -->



# _Feira Finder_ Development Report

Welcome to the documentation pages of the _Feira Finder_!

You can find here details about the _Feira Finder_, from a high-level vision to low-level implementation decisions, a kind of Software Development Report, organized by type of activities: 

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Project management](#Project-Management)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!

António Pereira - up202205501@fe.up.pt <br/> 
Lucas Greco -  up202208296@fe.up.pt <br/> 
João Nogueira - up201606507@fe.up.pt <br/> 
Guilherme Ribeiro - up202108731@fe.up.pt  <br/> 

---
## Business Modelling

### Product Vision

Our app revolutionizes local fair engagement, connecting organizers, attendees, and vendors seamlessly. Empowering users to discover, share, and attend enriching fair experiences, fostering inclusivity and community cohesion.

### Features and Assumptions

Register Users: Allow users to create accounts on the platform. <br/> 
Create New Fairs: Enable organizers to create new fair events. <br/> 
Creating a Booth: Exhibitors can set up their booths within the fairs. <br/> 
See Own Booth Ratings and Reviews: Exhibitors can view feedback and ratings for their booths. <br/> 
Search for Local Fairs: Users can search for fairs happening in their local area.<br/> 
Rate and See Reviews on a Certain Fair: Users can rate and read reviews for specific fairs.<br/> 
See Information About the Fair: Access details about each fair, including location, date, and participating vendors.<br/> 
Receive Notifications About Upcoming Fairs: Users receive alerts about upcoming fairs matching their preferences.<br/> 
Change to Dark Mode: Option to switch interface to a darker color scheme for improved visibility in low-light conditions.<br/> 
Save Fairs in My Favorite List: Users can bookmark their favorite fairs for easy access.<br/> 
Set Filter for Local Fairs to My Preference: Customizable filters to refine search results based on user preferences, such as location, date, or type of fair.<br/> 
Create Promotions on My Booth: Exhibitors can run promotions or special offers for their booths within the platform.<br/> 
See Transportation Options to a Fair: Provide information on available transportation methods to reach each fair, including brief descriptions of each option.<br/> 


### Elevator Pitch
Draft a small text to help you quickly introduce and describe your product in a short time (lift travel time ~90 seconds) and a few words (~800 characters), a technique usually known as elevator pitch.

Take a look at the following links to learn some techniques:
* [Crafting an Elevator Pitch](https://www.mindtools.com/pages/article/elevator-pitch.htm)
* [The Best Elevator Pitch Examples, Templates, and Tactics - A Guide to Writing an Unforgettable Elevator Speech, by strategypeak.com](https://strategypeak.com/elevator-pitch-examples/)
* [Top 7 Killer Elevator Pitch Examples, by toggl.com](https://blog.toggl.com/elevator-pitch-examples/)


## Requirements

In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

### User stories
Feature: Register a new account

As a new user
I want to create a new account,
So that i can use all the features a registered user can use from the app.

Background: I'm new on the app and i want to register a new account.

Scenario: User fills in his information
      Given that I fill it with valid information
      When I click create new account
      Then a message will pop up saying “New account registered”

Scenario: User fills in his information
     Given that I fill it with invalid information (Full name with numbers, current date in date of birth, etc.)
     When I click create new account
     Then a message will pop up saying “Error: please fill your information with valid data”
![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/427766f8-e58f-4fe2-b8cc-5f2db4a167df)

Feature: List new fairs

As a admin
I want to create new fairs
So that users and producers can use the features associated with the fair

Background: I'm on the "admin backboard page"

Scenario: Admin wants to list a new fair
               Given that I click on "List new fair"
               When I fill all details about the new fair  
               Then a message will pop up "New fair created" and the fair will be listed among the other fairs
![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/7441df49-0020-4e97-97d5-fac6080b3413)

Feature: Creating a new booth on existing fair

As a registered producer
I want to be able to create a new booth on a existing fair
So that I can promote information about my organic products, including photos, descriptions, organic certifications, and cultivation methods, so that potential customers can learn more about the quality and sustainability of my offerings.

Background: I clicked on a local fair

Scenario: Producer clicks "Create new booth"
               Given that I filled all the required information about my booth
               When i click "Create booth"
               Then when a user clicks on that fair and then my booth he see all infomation related to my booth.

Feature: Check my own booth ratings and reviews

As a registered producer
I want to check the ratings and reviews of my booths
So that i can see how well my booth is seen inside the fair

Background: I clicked on "My profile"

Scenario: I clicked on "My booths"
               Given that have booths created on local fairs
               When i click on a certain booth
               Then it will show all reviews left by users as the overall rating of my booth

Feature:  Search for local fairs

As a registered user
I want to be able to search for local fairs,
so that i can plan my attendance in time.

Background: I clicked “Search for nearby fairs”

Scenario: User wants to search for a local fair
	Given that the user has previously set the distance
	When I clicked search for nearby fairs
	Then it will show me the local fairs within the radius i have previously set.
 ![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/81272b27-c4ec-4b36-8f09-019518dd2f4e)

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

 Feature: See detailed information about a fair

As a registered user
I want to be able to see detailed information about a fair,
so that i can decide if i want to attend that fair.

Background: I clicked “Search for nearby fairs”

Scenario: User wants information about a certain fair
	Given that the user has the map with local fairs open
	When i click on a certain fair
	Then it will show me the information about the fair (location, date, time, booths, etc.)

 ![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/8ef03d81-cd9d-4b43-bed8-10e6598f830b)

 Feature: Receive notifications about upcoming fairs in my area

As a registered producer
I want to receive a notification when a new fair is listed
So i can determine if i'm gonna set up a booth on this fair.

Scenario: A new fair is listed by a admin
              Given that the new fair is within the radius i've established to receive notifications from
              When the fair is listed
              Then a notification pops up on my phone warning me that new fairs was created.

Feature: Change to dark mode

Background: I wanna be comfortable utilizing the app in the dark

Scenario: User wants to change the theme mode of the app
	Given that i clicked in configurations button
	When i click the theme option
	Then it will change the theme for me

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

 Feature: Details about the app
Background: I wanna know some information about the app
Scenario: User wants to get information about the app
	GIven that i clicked in the logo on the main page
	When i open the app the first thing that appears is the Logo 
	When i click on the logo
	Then the page will update showing some information about the app (objectives, creation data, creators names and contact info, small introduction)

 Feature: Set the filter for local fairs to my preference

As a registered user
I want to change my filter for local fairs
so that i can see only the fairs that fills my requirements to visit.

Background: I clicked “Search for nearby fairs”

Scenario: User wants to see specific fairs
	Given that the user has the map with the local fairs open
	When i click on “Filter”
	Then it will show me the filter settings that I can alter to my preferences.

 Feature: Frequently asked questions

Background: I need some information that might be a common question among users

Scenario : User wants to view the most frequently asked questions
	Given that i’m on the home page
	When i click in the button “FQA”
	Then it will show me the most frequently asked questions about the app.

 Feature: See information about the possible ways to reach the fair i’m searching

As a registered user
I want to check information and possibilities about the trip to the fair
So that i can plan my visit efficiently.

Background: I clicked on a certain fair on the map

Scenario: User wants to see information about the trip to the fair
	Given that i clicked on a fair
	When i click “See more travel and weather info”
	Then it will show me public transportation options, parking availability and the weather near that fair.

### Domain model

![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/28a0797c-285f-40bb-8c01-c1758d28beb8)


## Architecture and Design
The architecture of a software system encompasses the set of key decisions about its overall organization. 

A well written architecture document is brief but reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the overall components of the project and their interrelations. You should also describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.

### Logical architecture
![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/5137dd33-550e-48f5-8bd4-f9a4bb095ba0)

### Physical architecture
![image](LogicModel.png)

### Vertical prototype

In vertical prototype we can to log in and open the map.



 
