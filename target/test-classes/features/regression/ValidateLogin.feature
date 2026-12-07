Feature: To validate login functionality 

Background: To start browser and launch app

Given user starts "chrome" browser
And user launch app using url "https://adactinhotelapp.com/"

Scenario: To validate login using valid credentials

When user enters text "Prasannaaa" in textbox using xpath "//input[@name='username']"
And user enters text "649K07" in textbox using xpath "//input[@name='password']"
And user clicks button using xpath "//input[@name='login']"
Then user validates title to be "Adactin.com - Search Hotel"

Scenario: To validate login using Invalid credentials

When user enters text "Prasanna123" in textbox using xpath "//input[@name='username']"
And user enters text "649xcv" in textbox using xpath "//input[@name='password']"
And user clicks button using xpath "//input[@name='login']"
Then user validates title to be "Adactin.com - Hotel Reservation System"

Scenario: To validate login using Invalid username credentials

And user launch app using url "https://adactinhotelapp.com/"
When user enters text "Prasanna123" in textbox using xpath "//input[@name='username']"
And user enters text "649K07" in textbox using xpath "//input[@name='password']"
And user clicks button using xpath "//input[@name='login']"
Then user validates title to be "Adactin.com - Hotel Reservation System"

Scenario: To validate login using Invalid password credentials

When user enters text "Prasannaaa" in textbox using xpath "//input[@name='username']"
And user enters text "6497" in textbox using xpath "//input[@name='password']"
And user clicks button using xpath "//input[@name='login']"
Then user validates title to be "Adactin.com - Hotel Reservation System"