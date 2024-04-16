Feature: Creating a new booth on existing fair

As a registered producer
I want to be able to create a new booth on a existing fair
So that I can promote information about my organic products, including photos, descriptions, organic certifications, and cultivation methods, so that potential customers can learn more about the quality and sustainability of my offerings.

Background: I clicked on a local fair

Scenario: Producer clicks "Create new booth"
               Given that I filled all the required information about my booth
               When i click "Create booth"
               Then when a user clicks on that fair and then my booth he see all infomation related to my booth.