import SwiftUI
import Playgrounds

let apiKey = Secrets.apiKey

var easyCountriesList: Array<String> = ["Iceland", "Brazil", "Canada", "Mexico", "Germany", "Argentina"]

var hardCountriesList: Array<String> = ["Jamaica", "Bangladesh", "Bolivia", "Finland", "Kenya", "Taiwan", "Qatar"]

var countriesFound: Array<String> = []

class Service {
    static func fetchInfo(hard: Bool) async throws -> (String,  Array<CountryObject>) {
        var randomcountry: String = ""
        
        if hard == true {
            randomcountry = hardCountriesList.randomElement() ?? "error"
        } else {
            randomcountry = easyCountriesList.randomElement() ?? "error"
        }
        
        guard let url = URL(string: "https://api.restcountries.com/countries/v5?q=\(randomcountry)") else {
            return ("", [])
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer " + apiKey, forHTTPHeaderField: "Authorization")
            
        let (data, _) = try await URLSession.shared.data(for: request)
            
        var decoded_words = try JSONDecoder().decode(Country.self, from:data)
        
        
        return (randomcountry, decoded_words.data.objects ?? [])
        
        
        }
        
        
    }

    

struct CountryName: Codable {
    let common: String
}

struct CountryArea: Codable {
    let kilometers: Double
    let miles: Double
}

struct CountryFlag: Codable {
    let emoji: String
}

struct CountryObject: Codable, Identifiable {
    let id = UUID()
    let names: CountryName
    let region: String?
    let area: CountryArea?
    let subregion: String?
    let population: Int?
    let flag: CountryFlag?
    let borders: Array<String>?
}

struct CountryData: Codable {
    let objects: Array<CountryObject>?
}

struct Country: Codable {
    let data: CountryData
}

struct Guessing: View {
    @State private var guess: String = ""
    @Binding var country_name: String
    @Binding var hints: Int
    @Binding var correct: String
    @Binding var country_list: Array<CountryObject>
    @Binding var isHardMode: Bool
    @Binding var num_guess: Int
    @Binding var total_guessed: Int
    
    var body: some View {
        VStack {
            TextField("Enter Guess", text: $guess)
                .padding(30)
            HStack {
                VStack {
                    
                    Button {
                        if guess.lowercased() == country_name.lowercased() {
                            hints = 0
                            total_guessed += 1
                            correct = "true"
                            guess = ""
                            num_guess += 1
                            
                            num_guess = 0
                            
                        } else if guess.lowercased() != "" {
                            num_guess += 1
                            hints += 1
                            correct = "false"
                        }
                    } label: {
                        Text("Submit")                        .bold()
                            .frame(maxWidth: 150, maxHeight: 75)
                            .foregroundStyle(.white)
                            .background(.blue,in:
                                            RoundedRectangle(cornerRadius: 20))
                            .padding(10)
                    }
                }
                
                
                    if correct == "true" {
                        Button {
                            correct = "N/A"
                            Task {
                                do {
                                    (country_name, country_list) =
                                    try await Service.fetchInfo(hard: isHardMode)
                                } catch {
                                    print(error)
                                }
                            }
                        } label: {
                            Text("Next")
                                .bold()
                                .frame(maxWidth: 150, maxHeight: 75)
                                .foregroundStyle(.white)
                                .background(.blue,in:
                                                RoundedRectangle(cornerRadius: 20))
                                .padding(10)
                        }
                        
                    }
            }
                
                VStack {
                    
                    if correct == "true" {
                        Text("Correct")
                            .foregroundStyle(Color.green)
                            .bold()
                    } else if correct == "false" {
                        Text("Incorrect")
                            .foregroundStyle(Color.red)
                            .bold()
                    }
                }
                    
                    
                }
            }
        }

struct HintView: View {
    var countries: CountryObject
    var hints: Int
    
    var body: some View {
        VStack {
            List {
                if hints >= 0 {
                    Text("Primary Region: \(countries.region ?? "none")").bold()
                    Text("Subregion: \(countries.subregion ?? "none")").bold()
                    Text("Area: \( countries.area?.kilometers ?? 0) kilometers \(countries.area?.miles ?? 0) miles").bold()
                    Text("Population: \(countries.population ?? 0)").bold()
                }
                
                if hints >= 1 {
                    Text("Borders: \(countries.borders ?? [])").bold()
                    
                }
                
                
                if hints >= 2 {
                    Text("Flag: \(countries.flag?.emoji ?? "none")").bold()
                }
                
            }
        }
    }
}

struct GameView: View {
    @Binding var country_list: Array<CountryObject>
    @Binding var hints: Int

    var body: some View {
        VStack{
                ForEach (country_list) {countries in
                    HintView(countries: countries, hints: hints)
                
                
            }
        }
    }

    
}


struct ContentView: View {
    @State var country_list: Array<CountryObject> = []
    @State var country_name: String = ""
    @State private var hints: Int = 0
    @State private var correct: String = "n/a"
    @State var isHardMode: Bool = false
    @State var num_guess: Int = 0
    @State var total_guessed: Int = 0
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Total Number of Countries Guessed: \(total_guessed)").bold()
                Text("Number of Guesses: \(num_guess)").bold()
                Toggle("Hard Mode", isOn: $isHardMode)
                    .bold()
                    .padding(30)
                    .foregroundStyle(Color.red)
                GameView(country_list: $country_list, hints: $hints)
                Guessing(country_name: $country_name, hints: $hints, correct: $correct, country_list: $country_list, isHardMode: $isHardMode, num_guess: $num_guess, total_guessed: $total_guessed)
                
                
            }
            
            
            .onAppear {
                Task {
                    do {
                        (country_name, country_list) =
                        try await Service.fetchInfo(hard: isHardMode)
                    } catch {
                        print(error)
                    }
                }
                
                
            }
            
            
        }
    }
}




#Preview {
    ContentView()
}
