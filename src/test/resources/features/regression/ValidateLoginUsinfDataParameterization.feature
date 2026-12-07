Feature: To validate login functionality 

Scenario Outline: To validate login 

Given user starts "chrome" browser
And user launch app using url "https://adactinhotelapp.com/"
When user enters text "<username>" in textbox using xpath "//input[@name='username']"
And user enters text "<password>" in textbox using xpath "//input[@name='password']"
And user clicks button using xpath "//input[@name='login']"
Then user validates title to be "<expTitle>"

Examples:
|username|password|expTitle|
|Prasannaaa|649K07|Adactin.com - Search Hotel|
|Prasannaaa|Quixy@123|Adactin.com - Hotel Reservation System|
|Prasannaaa123|649K07|Adactin.com - Hotel Reservation System|
|Prasannaaa123|Quixy@123|Adactin.com - Hotel Reservation System|