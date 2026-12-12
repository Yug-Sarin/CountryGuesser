# **Country Guess**

## Description 
Country Guess is a game made using SwiftUI where you guess a country given hints. The API I used was called [REST Countries](https://restcountries.com/).
I used AI to help me understand and reason through many parts of the project (ex. decoding), but majority of the coding was done by me.

<img width="225" height="500" alt="CountryGuess" src="https://github.com/user-attachments/assets/c106dbe6-c358-468a-adb2-314e260dbf2f" />

## Key Features

https://github.com/user-attachments/assets/6170ca7e-4ba6-4348-9f53-726a0a39e5c9

Once you start the round, you get 4 hints (primary region, subregion, area (in both kilometers and miles), and population) for a random country. Once a guess is wrong the player gets the borders of the country. If they guess wrong again the player gets the flag of the country. This information comes from the REST countries API.
The player gets unlimited guesses, but there is a counter for the number of guesses and the total countries correctly guessed. 

Additionally, there is a toggle for a hard mode you can enable/disable that begins/ends after completing the current round. The difference between normal and hard mode is that hard mode selects "harder" countries to guess.

https://github.com/user-attachments/assets/cb60339d-82be-4468-9019-acb52431bae0

The list of all the countries available for both normal and hard mode are picked by me. There are currently a selection of 6 countries in the normal mode and 7 countries in hard mode.

## Obstacles 

There many obstacles I faced such as creating separate views, displaying the information, and more. 

I was originally going to create a version of this game, but instead of guessing countries players would have to guess words using hints. I switched my idea, because I couldn't figure out how to randomly call a word from the  API and creating a list of handpicked words to call using the API would be very hard. I then pivoted to using REST Countries, and I encountered the same problem, but the API's website had a [list of all the countries] (https://restcountries.com/countries) which I used handpick the countries I wanted. 

Another major obstacle I faced was trying to decode the json as it had a lot information, but used AI to help me reason through it, and once I understood the information and format of the json I was able to easily decode it.


## Future Additions

I want to improve the game by fixing errors such as the "area" hint displaying multiple zeros. 

I also want to add more countries. This would mean fixing/improving the way I decode the API as some countries don't work properly when I call them. 

I also want to improve the way to app looks as currently it looks bland and simple.

Additionally, I want to add many more features such as a shop system where the player would be able to buy backgrounds or other customization items. I would also like to add more hints and to make the game more interesting, instead of unlimited guesses, the player would only get 5 guesses. 
