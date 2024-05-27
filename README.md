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
* [Project Management](#Project-Management)
  * [Sprint 1](#Sprint-1)
  * [Sprint 2](#Sprint-2)
  * [Sprint-3](#Sprint-3)
  * [Conclusion](#Conclusion)
    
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

Register Users: Allow users to create accounts on the platform. 

Create New Fairs: Enable organizers to create new fair events. 

Creating a Booth: Exhibitors can set up their booths within the fairs.

See Own Booth Ratings and Reviews: Exhibitors can view feedback and ratings for their booths.

Search for Local Fairs: Users can search for fairs happening in their local area.

Search for Fairs: Users can search for fairs.

Rate and See Reviews on a Certain Fair: Users can rate and read reviews for specific fairs.

See Information About the Fair: Access details about each fair, including location, date, and participating vendors.


Save Fairs in My Favorite List: Users can bookmark their favorite fairs for easy access.

Create Promotions on My Booth: Exhibitors can run promotions or special offers for their booths within the platform.

See Transportation Options to a Fair: Provide information on available transportation methods to reach each fair, including brief descriptions of each option.


### Elevator Pitch



Introducing our groundbreaking app for local fair engagement! Our platform seamlessly connects organizers, attendees, and vendors, empowering users to discover, share, and attend enriching fair experiences. With features like creating and searching for fairs, booth setup for exhibitors, and personalized notifications, our app fosters inclusivity and community cohesion. Users can rate and review fairs, access event details. Plus, exhibitors can run promotions on their booths, and users can easily save their favorite fairs. Join us in revolutionizing the way we engage with local fairs!

## Requirements

In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

### User stories

Already on the board

### Domain model

![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/28a0797c-285f-40bb-8c01-c1758d28beb8)


## Architecture and Design

### Logical architecture

![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/146127122/b9e787f5-846d-4345-b0c2-faf5995d4ede)


### Physical architecture

![PhysicalArquitecture.drawio.png](PhysicalArquitecture.drawio.png)

### Vertical prototype

In vertical prototype we can to log in and open the map.

## Project Management

### Sprint 1

The tasks we set out to accomplish have all been successfully completed, with only the implementation of the logic for fairs appearing on the map remaining outstanding.

Communication within the group was suboptimal, which hindered the project's development.

The initial testing phase proved challenging, as we struggled to recall the procedures, thus impeding our progress.

The implementation of the database in the project also presented challenges, as we encountered errors during its implementation and were unable to discern the root cause, thereby causing delays.

To address these issues, we intend to schedule meetings on Tuesdays to review the project's status and improve our communication.

Additionally, we aim to enhance our Git organization to prevent conflicts arising from simultaneous work on the same branch.

![image](https://github.com/FEUP-LEIC-ES-2023-24/2LEIC14T2/assets/145542732/2bb4c782-0e17-4d1a-bd3c-d2e4b05f7d3a)


### Sprint 2


The tasks we set out to accomplish have all been successfully completed, with only the implementation of the logic for adding fairs and booths, showing the fairs on the map with a user choose radius, with better layout and desing, including a user profile page.

The group divided the tasks in a better way, and the communication was improved, though we still have some issues with reviews and ratings.

The creation of the database was successful, and we were able to implement it in the project, the desing improving was a sucess, it became more user friendly.

To address the issues with reviews and ratings, we will try to work in pair programming, to improve the code quality and the communication between the group, and we will try to improve the testing phase, to avoid the same issues we had in the first sprint.

![img.png](img.png)

### Sprint 3

This sprint focused on enhancing what was already implemented. The app's design improved significantly; images were added to the fairs, nearby fairs are now displayed in order of proximity, and when a user is deleted, all their booths are also deleted.

Additionally, users can now save fairs to their favorites list, an "About Us" section was added, users can now create and view booth reviews, and owners can edit their booths, create promotions, and see reviews for all their booths, with a rating corresponding to the average of all their booth reviews.

This was the sprint where the team was the best organized and everything went smoothly.


### Conclusion

The Feira Finder project has made significant progress through each sprint, culminating in a well-organized and efficient final sprint. Our focus on improving communication, task division, and code quality has resulted in a user-friendly application that meets our initial vision and requirements. Thank you for following our development journey!
