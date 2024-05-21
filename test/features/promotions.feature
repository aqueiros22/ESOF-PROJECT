Feature: Create promotions for specific produts on my booth

As a registered producer
I want to create promotions for specific produts on my booth
So that I can attract more attention from potential customers.

Background: I've clicked on a certain booth i've created

Scenario: Producer clicks on a certain product.
               Given that i clicked on "Promotions"
               When i filled the prompt with valid information about the promotion
               Then my products with promotions will be displayed as such.