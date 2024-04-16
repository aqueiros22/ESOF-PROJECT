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