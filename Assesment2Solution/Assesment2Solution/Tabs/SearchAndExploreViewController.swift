

import UIKit
import SnapKit

class SearchAndExploreViewController: UIViewController {
    
    private var filteredNames: [String] = []
    private var allNames: [String] = []
    private var searchTimer: Timer?
    
    private let searchTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Search 1000 names..."
        textField.textColor = .black
        textField.borderStyle = .roundedRect
        textField.clearButtonMode = .whileEditing
        return textField
    }()
    
    private let resultsTextField: UITextView = {
        let textField = UITextView()
        textField.isEditable = false
        textField.textColor = .gray
        return textField
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        self.navigationItem.title = "Search"
        
        dummyData()
        setupLayout()
        
        searchTextField.addTarget(self, action: #selector(textDidChange), for: .editingChanged)
    }
    
    @objc private func textDidChange() {
        
        searchTimer?.invalidate()
        
        guard let searchText = searchTextField.text, !searchText.isEmpty else {
            self.filteredNames = []
            resultsTextField.text = ""
            return
        }
        
        searchTimer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: false) { [weak self] _ in
            guard let self = self else { return }
            
            let lowercasedSearch = searchText.lowercased()
            self.filteredNames = self.allNames.filter { $0.lowercased().contains(lowercasedSearch) }
            
            if self.filteredNames.isEmpty {
                self.resultsTextField.text = "No results found"
            } else {
                self.resultsTextField.text = self.filteredNames.joined(separator: "\n")
            }
        }
    }
    
    private func dummyData(){
        let baseNames: [String] = [
                    "Aaron Smith", "Abhishek Sharma", "Adam Johnson", "Alex Williams", "Alice Brown",
                    "Alejandro Jones", "Albert Garcia", "Ben Miller", "Charlie Davis", "Chloe Rodriguez",
                    "Daniel Martinez", "David Hernandez", "Emily Lopez", "Emma Gonzalez", "Ethan Wilson",
                    "Grace Anderson", "Hannah Thomas", "Ian Taylor", "Isabella Moore", "Jacob Jackson",
                    "Liam Martin", "Lucas Lee", "Mia Perez", "Noah Thompson", "Olivia White",
                    "Ryan Harris", "Sophia Sanchez", "William Clark", "Zoe Ramirez", "Aaliyah Lewis",
                    "Abigail Robinson", "Aditi Walker", "Adrian Young", "Aidan Allen", "Aisha King",
                    "Alan Wright", "Alana Scott", "Alisha Torres", "Amara Nguyen", "Amir Hill",
                    "Amy Flores", "Ananya Green", "Andrew Adams", "Angel Nelson", "Anita Baker",
                    "Anjali Hall", "Anna Rivera", "Anthony Campbell", "Arjun Mitchell", "Aria Carter",
                    "Ariana Roberts", "Arnav Gomez", "Arthur Phillips", "Asher Evans", "Ashley Turner",
                    "Audrey Diaz", "Austin Parker", "Ava Cruz", "Avery Edwards", "Ayush Collins",
                    "Beatrice Reyes", "Benjamin Stewart", "Blake Morris", "Bradley Nguyen", "Brandon Murphy",
                    "Brianna Rivera", "Brooke Cook", "Caleb Rogers", "Cameron Morgan", "Carlos Peterson",
                    "Caroline Cooper", "Catherine Reed", "Charles Bailey", "Charlotte Bell", "Christian Gomez",
                    "Christina Kelly", "Christopher Howard", "Claire Ward", "Connor Cox", "Daniel Diaz",
                    "Daniela Richardson", "Dev Patel", "Diana Wood", "Diego Watson", "Dominic Brooks",
                    "Dylan Bennett", "Edward Gray", "Elena James", "Eli Reyes", "Elijah Cruz",
                    "Eliana Hughes", "Elizabeth Price", "Ella Myers", "Ellie Long", "Elliot Foster",
                    "Elsie Sanders", "Ember Ross", "Emilio Morales", "Emily Powell", "Emma Sullivan",
                    "Emmanuel Russell", "Eric Ortiz", "Erica Jenkins", "Ethan Gutierrez", "Eva Perry",
                    "Evan Butler", "Evelyn Barnes", "Ezra Fisher", "Faith Henderson", "Felix Coleman",
                    "Finley Simmons", "Fiona Patterson", "Francesca Reynolds", "Gabriel Hamilton", "Gabriella Graham",
                    "Gavin Kim", "Gemma Gonzales", "George Alexander", "Georgia Ramos", "Giselle Castro",
                    "Grace Vargas", "Grayson Bowman", "Gregory Wu", "Hailey Mendez", "Hamza Flores",
                    "Hannah Salazar", "Harley Chang", "Harper Gillespie", "Harrison Khan", "Harry Singh",
                    "Hayden Malik", "Hazel Benson", "Henry Webb", "Hollie Todd", "Hudson Vance",
                    "Hunter Hunter", "Ian Barrett", "Ibrahim Snyder", "Imani Porter", "Imogen Knight",
                    "Irene Marshall", "Iris Mendoza", "Isaac Salazar", "Isabel Delgado", "Isabella Vega",
                    "Isaiah Pena", "Ishaan Roy", "Isla Ruiz", "Ivan Jimenez", "Ivy Castillo",
                    "Jack Blackburn", "Jackson Golden", "Jacob O'Connor", "Jacqueline Joyce", "Jade Callahan",
                    "Jaden Shannon", "Jake Higgins", "Jameson Mcgee", "Jamie Williamson", "Jane Fitzpatrick",
                    "Jared Adkins", "Jasmin Chang", "Jason Delaney", "Jasper Mcguire", "Javier Velasquez",
                    "Jayden Blankenship", "Jeanne Bradshaw", "Jeffrey Connolly", "Jenna Hensley", "Jennifer Allison",
                    "Jeremiah Massey", "Jeremy O'Donnell", "Jesse Villanueva", "Jessica Blackburn", "Jesus Golden",
                    "Jillian O'Connor", "Joanna Joyce", "Jocelyn Callahan", "Joel Shannon", "John Higgins",
                    "Johnathan Mcgee", "Jonah Williamson", "Jonathan Fitzpatrick", "Jordan Adkins", "Jorge Chang",
                    "Jose Delaney", "Joseph Mcguire", "Josephine Velasquez", "Joshua Blankenship", "Josiah Bradshaw",
                    "Josie Connolly", "Joy Hensley", "Juan Allison", "Judah Massey", "Julia O'Donnell",
                    "Julian Villanueva", "Juliana Blackburn", "Julianna Golden", "Julie O'Connor", "Juliet Joyce",
                    "Julio Callahan", "Julius Shannon", "Justin Higgins", "Justine Mcgee", "Kaden Williamson",
                    "Kai Fitzpatrick", "Kaia Adkins", "Kaitlyn Chang", "Kaleb Delaney", "Kameron Mcguire",
                    "Karina Velasquez", "Karl Blankenship", "Karla Bradshaw", "Karter Connolly", "Katarina Hensley",
                    "Kate Allison", "Katelyn Massey", "Katherine O'Donnell", "Kathleen Villanueva", "Kathryn Blackburn",
                    "Katie Golden", "Katrina O'Connor", "Kayla Joyce", "Kaylee Callahan", "Kayleigh Shannon",
                    "Keanu Higgins", "Keira Mcgee", "Keith Williamson", "Kelly Fitzpatrick", "Kelsey Adkins",
                    "Kendall Chang", "Kendra Delaney", "Kenneth Mcguire", "Kevin Velasquez", "Khloe Blankenship",
                    "Kian Bradshaw", "Kiara Connolly", "Kieran Hensley", "Kimberly Allison", "Kira Massey",
                    "Kirsten O'Donnell", "Kobe Villanueva", "Kody Blackburn", "Kora Golden", "Kourtney O'Connor",
                    "Krista Joyce", "Kristen Callahan", "Kristina Shannon", "Kristopher Higgins", "Krystal Mcgee",
                    "Kyle Williamson", "Kylee Fitzpatrick", "Kyler Adkins", "Kylie Chang", "Kyra Delaney",
                    "Lachlan Mcguire", "Laila Velasquez", "Lana Blankenship", "Lance Bradshaw", "Landon Connolly",
                    "Lara Hensley", "Laura Allison", "Laurel Massey", "Lauren O'Donnell", "Laurence Villanueva",
                    "Laurie Blackburn", "Lawrence Golden", "Layla O'Connor", "Lea Joyce", "Leah Callahan",
                    "Leandra Shannon", "Leandro Higgins", "Leanna Mcgee", "Lee Williamson", "Leia Fitzpatrick",
                    "Leigh Adkins", "Leila Chang", "Leilani Delaney", "Lena Mcguire", "Leo Velasquez",
                    "Leon Blankenship", "Leona Bradshaw", "Leonard Connolly", "Leonardo Hensley", "Leonel Allison",
                    "Leopold Massey", "Leroy O'Donnell", "Leslie Villanueva", "Lesly Blackburn", "Lester Golden",
                    "Levi O'Connor", "Levon Joyce", "Lewis Callahan", "Lexi Shannon", "Lexie Higgins",
                    "Liam Mcgee", "Liana Williamson", "Libby Fitzpatrick", "Liberty Adkins", "Lila Chang",
                    "Lilah Delaney", "Lilian Mcguire", "Liliana Velasquez", "Lilianna Blankenship", "Lilith Bradshaw",
                    "Lillian Connolly", "Lilliana Hensley", "Lillie Allison", "Lilly Massey", "Lily O'Donnell",
                    "Lina Villanueva", "Lincoln Blackburn", "Linda Golden", "Lindsay O'Connor", "Lindsey Joyce",
                    "Linus Callahan", "Lionel Shannon", "Lisa Higgins", "Lisandro Mcgee", "Liv Williamson",
                    "Olivia Fitzpatrick", "Logan Adkins", "Lola Chang", "London Delaney", "Lorenzo Mcguire",
                    "Lorelei Velasquez", "Louie Blankenship", "Louis Bradshaw", "Louisa Connolly", "Louise Hensley",
                    "Lourdes Allison", "Loxley Massey", "Luca O'Donnell", "Lucas Villanueva", "Lucia Blackburn",
                    "Lucian Golden", "Luciana O'Connor", "Luciano Joyce", "Lucien Callahan", "Lucille Shannon",
                    "Lucy Higgins", "Luigi Mcgee", "Luis Williamson", "Luisa Fitzpatrick", "Luka Adkins",
                    "Lukas Chang", "Luke Delaney", "Lulu Mcguire", "Luna Velasquez", "Lydia Blankenship",
                    "Lyla Bradshaw", "Lyle Connolly", "Lyra Hensley", "Lyric Allison", "Mabel Massey",
                    "Mac O'Donnell", "Macey Villanueva", "Macie Blackburn", "Mackenzie Golden", "Macy O'Connor",
                    "Madalyn Joyce", "Madelyn Callahan", "Madisyn Shannon", "Madison Higgins", "Mae Mcgee",
                    "Maeve Williamson", "Mafalda Fitzpatrick", "Magdalena Adkins", "Maggie Chang", "Magnolia Delaney",
                    "Mahi Mcguire", "Mahmoud Velasquez", "Maja Blankenship", "Major Bradshaw", "Makai Connolly",
                    "Makayla Hensley", "Makena Allison", "Malachi Massey", "Malakai O'Donnell", "Malcolm Villanueva",
                    "Malia Blackburn", "Malik Golden", "Mallory O'Connor", "Manish Joyce", "Manuel Callahan",
                    "Mara Shannon", "Marc Higgins", "Marcel Mcgee", "Marcela Williamson", "Marcelo Fitzpatrick",
                    "Marcia Adkins", "Marco Chang", "Marcos Delaney", "Marcus Mcguire", "Marcy Velasquez",
                    "Margaret Blankenship", "Margarita Bradshaw", "Margot Connolly", "Maria Hensley", "Mariah Allison",
                    "Mariam Massey", "Mariana O'Donnell", "Marianna Villanueva", "Maribel Blackburn", "Marie Golden",
                    "Mariela O'Connor", "Marilyn Joyce", "Marina Callahan", "Mario Shannon", "Marion Higgins",
                    "Marisa Mcgee", "Marisol Williamson", "Marissa Fitzpatrick", "Marjorie Adkins", "Mark Chang",
                    "Markus Delaney", "Marlee Mcguire", "Marlen Velasquez", "Marlene Blankenship", "Marley Bradshaw",
                    "Marlon Connolly", "Marlowe Hensley", "Marta Allison", "Martha Massey", "Martin O'Donnell",
                    "Martina Villanueva", "Marvin Blackburn", "Mary Golden", "Maryann O'Connor", "Maryjane Joyce",
                    "Mateo Callahan", "Mathew Shannon", "Mathias Higgins", "Matilda Mcgee", "Matson Williamson",
                    "Matt Fitzpatrick", "Matthew Adkins", "Matthias Chang", "Mattie Delaney", "Maureen Mcguire",
                    "Maurice Velasquez", "Mauricio Blankenship", "Maverick Bradshaw", "Mavis Connolly", "Max Hensley",
                    "Maxim Allison", "Maximilian Massey", "Maximiliano O'Donnell", "Maximo Villanueva", "Maximus Blackburn",
                    "Maxwell Golden", "May O'Connor", "Maya Joyce", "Mayra Callahan", "Mckenna Shannon",
                    "Mckenzie Higgins", "Mckinley Mcgee", "Meadow Williamson", "Megan Fitzpatrick", "Meghan Adkins",
                    "Meilani Chang", "Mekhi Delaney", "Melanie Mcguire", "Melany Velasquez", "Melina Blankenship",
                    "Melinda Bradshaw", "Melissa Connolly", "Melody Hensley", "Melvin Allison", "Memphis Massey",
                    "Mercedes O'Donnell", "Mercy Villanueva", "Meredith Blackburn", "Mia Golden", "Miah O'Connor",
                    "Micah Joyce", "Michael Callahan", "Michaela Shannon", "Micheal Higgins", "Michelle Mcgee",
                    "Michio Williamson", "Mick Fitzpatrick", "Miguel Adkins", "Mikael Chang", "Mikaela Delaney",
                    "Mikayla Mcguire", "Mike Velasquez", "Mila Blankenship", "Milana Bradshaw", "Milani Connolly",
                    "Milania Hensley", "Milas Allison", "Miles Massey", "Miley O'Donnell", "Milton Villanueva",
                    "Mina Blackburn", "Mira Golden", "Miracle O'Connor", "Miranda Joyce", "Miriam Callahan",
                    "Misael Shannon", "Misty Higgins", "Mitchel Mcgee", "Mitchell Williamson", "Miya Fitzpatrick",
                    "Moises Adkins", "Mollie Chang", "Molly Delaney", "Monet Mcguire", "Monica Velasquez",
                    "Monique Blankenship", "Monroe Bradshaw", "Montana Connolly", "Montserrat Hensley", "Morgan Allison",
                    "Mose Massey", "Moses O'Donnell", "Moshe Villanueva", "Muriel Blackburn", "Murphy Golden",
                    "Mustafa O'Connor", "Mya Joyce", "Myah Callahan", "Mylan Shannon", "Myles Higgins",
                    "Myra Mcgee", "Myron Williamson", "Nadia Fitzpatrick", "Nadine Adkins", "Nael Chang",
                    "Naima Delaney", "Nala Mcguire", "Nalani Velasquez", "Nancy Blankenship", "Naomi Bradshaw",
                    "Napoleon Connolly", "Nash Hensley", "Nasir Allison", "Natalia Massey", "Natalie O'Donnell",
                    "Nataly Villanueva", "Natasha Blackburn", "Nathael Golden", "Nathalia O'Connor", "Nathalie Joyce",
                    "Nathaly Callahan", "Nathan Shannon", "Nathanael Higgins", "Nathaniel Mcgee", "Nativdad Williamson",
                    "Naya Fitzpatrick", "Nayeli Adkins", "Nazareth Chang", "Nehemiah Delaney", "Neil Mcguire",
                    "Nela Velasquez", "Nellie Blankenship", "Nels Bradshaw", "Nelson Connolly", "Nemo Hensley",
                    "Nena Allison", "Neo Massey", "Neri O'Donnell", "Nestor Villanueva", "Eva Blackburn",
                    "Nia Golden", "Niall O'Connor", "Nicholas Joyce", "Nichole Callahan", "Nick Shannon",
                    "Nickolas Higgins", "Nico Mcgee", "Nicolas Williamson", "Nicole Fitzpatrick", "Nicolette Adkins",
                    "Niel Chang", "Nigel Delaney", "Nika Mcguire", "Nikita Velasquez", "Nikolai Blankenship",
                    "Nikolas Bradshaw", "Nila Connolly", "Nils Hensley", "Nina Allison", "Nisha Massey",
                    "Nixon O'Donnell", "Noah Villanueva", "Noam Blackburn", "Noe Golden", "Noel O'Connor",
                    "Noelia Joyce", "Noemi Callahan", "Nola Shannon", "Nolan Higgins", "Nona Mcgee",
                    "Noor Williamson", "Nora Fitzpatrick", "Norah Adkins", "Norbert Chang", "Noreen Delaney",
                    "Norma Mcguire", "Norman Velasquez", "Nova Blankenship", "Novah Bradshaw", "Novalee Connolly",
                    "Nya Hensley", "Nyah Allison", "Nyla Massey", "Nylah O'Donnell", "Oakley Villanueva",
                    "Oasis Blackburn", "Obadiah Golden", "Oceana O'Connor", "Octavia Joyce", "Octavio Callahan",
                    "Oden Shannon", "Odin Higgins", "Odessa Mcgee", "Odette Williamson", "Ofelia Fitzpatrick",
                    "Oisin Adkins", "Ola Chang", "Olaf Delaney", "Olin Mcguire", "Olina Velasquez",
                    "Olive Blankenship", "Oliver Bradshaw", "Olivia Connolly", "Ollie Hensley", "Olwyn Allison",
                    "Oma Massey", "Omar O'Donnell", "Omari Villanueva", "Omer Blackburn", "Omer Shah",
                    "Onika O'Connor", "Onyx Joyce", "Opal Callahan", "Ophelia Shannon", "Ora Higgins",
                    "Oran Mcgee", "Orion Williamson", "Orla Fitzpatrick", "Orlando Adkins", "Orson Chang",
                    "Osiris Delaney", "Osman Mcguire", "Oswald Velasquez", "Otis Blankenship", "Otto Bradshaw",
                    "Owen Connolly", "Ozzy Hensley", "Pablo Allison", "Paige Massey", "Paisley O'Donnell",
                    "Paloma Villanueva", "Pamela Blackburn", "Paola Golden", "Paris O'Connor", "Parker Joyce",
                    "Patricia Callahan", "Patrick Shannon", "Patty Higgins", "Paul Mcgee", "Paula Williamson",
                    "Paulina Fitzpatrick", "Pauline Adkins", "Paxton Chang", "Payton Delaney", "Pearl Mcguire",
                    "Pedro Velasquez", "Peggy Blankenship", "Penelope Bradshaw", "Penny Connolly", "Percival Hensley",
                    "Percy Allison", "Perry Massey", "Peter O'Donnell", "Petra Villanueva", "Peyton Blackburn",
                    "Philip Golden", "Phillip O'Connor", "Phoebe Joyce", "Phoenix Callahan", "Phyllis Shannon",
                    "Pierce Higgins", "Pierre Mcgee", "Piper Williamson", "Pippa Fitzpatrick", "Pius Adkins",
                    "Pixie Chang", "Plato Delaney", "Polly Mcguire", "Porter Velasquez", "Prakash Blankenship",
                    "Pranav Bradshaw", "Precious Connolly", "Presley Hensley", "Preston Allison", "Price Massey",
                    "Prince O'Donnell", "Princesa Villanueva", "Princess Blackburn", "Priscila Golden", "Priscilla O'Connor",
                    "Priya Joyce", "Promise Callahan", "Prudence Shannon", "Prue Higgins", "Priya Mcgee",
                    "Quentin Williamson", "Quincy Fitzpatrick", "Quinlan Adkins", "Quinn Chang", "Quinten Delaney",
                    "Quintin Mcguire", "Quinton Velasquez", "Quincy Blankenship", "Rachael Bradshaw", "Rachel Connolly",
                    "Radhika Hensley", "Raegan Allison", "Rafael Massey", "Rafaela O'Donnell", "Raheem Villanueva",
                    "Rahil Blackburn", "Rahul Golden", "Raiden O'Connor", "Raina Joyce", "Raine Callahan",
                    "Raisa Shannon", "Rajan Higgins", "Rajesh Mcgee", "Ralph Williamson", "Ram Fitzpatrick",
                    "Ramiro Adkins", "Ramon Chang", "Ramona Delaney", "Randal Mcguire", "Randall Velasquez",
                    "Randolph Blankenship", "Randy Bradshaw", "Rani Connolly", "Rania Hensley", "Ranjit Allison",
                    "Raphael Massey", "Raquel O'Donnell", "Rashad Villanueva", "Rashida Blackburn", "Rasmus Golden",
                    "Raul O'Connor", "Raven Joyce", "Ravi Callahan", "Ray Shannon", "Rayan Higgins",
                    "Rayden Mcgee", "Raylan Williamson", "Raymond Fitzpatrick", "Rayna Adkins", "Rayne Chang",
                    "Reagan Delaney", "Reanna Mcguire", "Reba Velasquez", "Rebecca Blankenship", "Rebekah Bradshaw",
                    "Redmond Connolly", "Reece Hensley", "Reed Allison", "Reese Massey", "Reggie O'Donnell",
                    "Regina Villanueva", "Reginald Blackburn", "Reid Golden", "Reika O'Connor", "Reilly Joyce",
                    "Reina Callahan", "Reinald Shannon", "Remi Higgins", "Remington Mcgee", "Remy Williamson",
                    "Ren Fitzpatrick", "Rena Adkins", "Renae Chang", "Renata Delaney", "Rene Mcguire",
                    "Renee Velasquez", "Renz Blankenship", "Reuben Bradshaw", "Rex Connolly", "Reya Hensley",
                    "Reynaldo Allison", "Rhea Massey", "Rhett O'Donnell", "Rhianna Villanueva", "Rhiannon Blackburn",
                    "Rhoda Golden", "Rhodes O'Connor", "Rhonda Joyce", "Rhys Callahan", "Ria Shannon",
                    "Ricardo Higgins", "Richelle Mcgee", "Richie Williamson", "Richmond Fitzpatrick", "Rick Adkins",
                    "Rickey Chang", "Ricki Delaney", "Rickie Mcguire", "Ricky Velasquez", "Rico Blankenship",
                    "Rider Bradshaw", "Rihanna Connolly", "Riker Hensley", "Riley Allison", "Rina Massey",
                    "Rio O'Donnell", "Riona Villanueva", "Ripley Blackburn", "Rishi Golden", "Ritchie O'Connor",
                    "River Joyce", "Rivka Callahan", "Riya Shannon", "Rizwan Higgins", "Robbie Mcgee",
                    "Robert Williamson", "Roberta Fitzpatrick", "Roberto Adkins", "Robin Chang", "Robyn Delaney",
                    "Rocco Mcguire", "Rochelle Velasquez", "Rocio Blankenship", "Rockwell Bradshaw", "Rocky Connolly",
                    "Rodney Hensley", "Rodrigo Allison", "Roger Massey", "Rohan O'Donnell", "Rohit Villanueva",
                    "Roland Blackburn", "Rolando Golden", "Roman O'Connor", "Romina Joyce", "Romulus Callahan",
                    "Romy Shannon", "Ron Higgins", "Ronald Mcgee", "Ronaldo Williamson", "Ronan Fitzpatrick",
                    "Ronda Adkins", "Roni Chang", "Ronin Delaney", "Ronnie Mcguire", "Ronny Velasquez",
                    "Rooney Blankenship", "Roosevelt Bradshaw", "Rory Connolly", "Rosa Hensley", "Rosalie Allison",
                    "Rosalind Massey", "Rosalinda O'Donnell", "Rosalynn Villanueva", "Rosamund Blackburn", "Rosanna Golden",
                    "Rosario O'Connor", "Rose Joyce", "Roseanne Callahan", "Roselyn Shannon", "Rosemarie Higgins",
                    "Rosemary Mcgee", "Rosetta Williamson", "Rosie Fitzpatrick", "Rosina Adkins", "Roslyn Chang",
                    "Ross Delaney", "Rowan Mcguire", "Rowena Velasquez", "Roxana Blankenship", "Roxanne Bradshaw",
                    "Roxie Connolly", "Roy Hensley", "Royal Allison", "Royce Massey", "Ruben O'Donnell",
                    "Rubi Villanueva", "Ruby Blackburn", "Rudolph Golden", "Rudy O'Connor", "Rufus Joyce",
                    "Rumi Callahan", "Rupert Shannon", "Russ Higgins", "Russell Mcgee", "Rusty Williamson",
                    "Ruth Fitzpatrick", "Ruthie Adkins", "Ryan Chang", "Ryann Delaney", "Ryder Mcguire",
                    "Ryker Velasquez", "Rylan Blankenship", "Ryland Bradshaw", "Rylee Connolly", "Ryleigh Hensley",
                    "Ryler Allison", "Rylie Massey", "Sabina O'Donnell", "Sabine Villanueva", "Sabrina Blackburn",
                    "Sacha Golden", "Sachin O'Connor", "Sadie Joyce", "Saffron Callahan", "Sage Shannon",
                    "Sahil Higgins", "Said Mcgee", "Saige Williamson", "Saira Fitzpatrick", "Sajid Adkins",
                    "Sakura Chang", "Sal Delaney", "Salma Mcguire", "Salmon Velasquez", "Salomon Blankenship",
                    "Salvador Bradshaw", "Salvatore Connolly", "Sam Hensley", "Samanth Allison", "Samantha Massey",
                    "Samara O'Donnell", "Samir Villanueva", "Samira Blackburn", "Sammy Golden", "Samson O'Connor",
                    "Samuel Joyce", "Samy Callahan", "Sana Shannon", "Sanaa Higgins", "Sanjay Mcgee",
                    "Santiago Williamson", "Santino Fitzpatrick", "Santos Adkins", "Sanya Chang", "Sapphire Delaney",
                    "Sara Mcguire", "Sarah Velasquez", "Sarahi Blankenship", "Saria Bradshaw", "Sariyah Connolly",
                    "Sasha Hensley", "Saskia Allison", "Satoshi Massey", "Saul O'Donnell", "Savanna Villanueva",
                    "Savannah Blackburn", "Savion Golden", "Sawyer O'Connor", "Scarlet Joyce", "Scarlett Callahan",
                    "Schuyler Shannon", "Scotty Higgins", "Seamus Mcgee", "Sean Williamson", "Sebastian Fitzpatrick",
                    "Sebastien Adkins", "Selah Chang", "Selena Delaney", "Selene Mcguire", "Selina Velasquez",
                    "Selma Blankenship", "Semaj Bradshaw", "Senon Connolly", "Seona Hensley", "Sephora Allison",
                    "Seraphina Massey", "Serena O'Donnell", "Serenity Villanueva", "Sergio Blackburn", "Seth Golden",
                    "Severin O'Connor", "Seymour Joyce", "Shady Callahan", "Shae Shannon", "Shaelyn Higgins",
                    "Shahid Mcgee", "Shaila Williamson", "Shaina Fitzpatrick", "Shakir Adkins", "Shakira Chang",
                    "Shalon Delaney", "Shamar Mcguire", "Shamus Velasquez", "Shana Blankenship", "Shanda Bradshaw",
                    "Shane Connolly", "Shani Hensley", "Shania Allison", "Shanice Massey", "Shaniya O'Donnell",
                    "Shankar Villanueva", "Shanks Blackburn", "Shannon Golden", "Shanta O'Connor", "Shantel Joyce",
                    "Shanti Callahan", "Shaon Shannon", "Shari Higgins", "Sharif Mcgee", "Sharon Williamson",
                    "Sharpy Fitzpatrick", "Sharyl Adkins", "Shaswat Chang", "Shaun Delaney", "Shauna Mcguire",
                    "Shawn Velasquez", "Shawna Blankenship", "Shawnee Bradshaw", "Shay Connolly", "Shaya Hensley",
                    "Shayla Allison", "Shaylee Massey", "Shayne O'Donnell", "Shazia Villanueva", "Shea Blackburn",
                    "Sheba Golden", "Sheena O'Connor", "Sheila Joyce", "Shelbi Callahan", "Shelbie Shannon",
                    "Shelby Higgins", "Sheldon Mcgee", "Shelia Williamson", "Shelley Fitzpatrick", "Shelly Adkins",
                    "Shelton Chang", "Shemar Delaney", "Shenandoah Mcguire", "Sheri Velasquez", "Sheridan Blankenship",
                    "Sherie Bradshaw", "Sherman Connolly", "Sherred Hensley", "Sherri Allison", "Sherrie Massey",
                    "Sherry O'Donnell", "Sheryl Villanueva", "Sherwin Blackburn", "Shianne Golden", "Shields O'Connor",
                    "Shila Joyce", "Shiloh Callahan", "Shira Shannon", "Shirl Higgins", "Shirley Mcgee",
                    "Shiv Williamson", "Shiva Fitzpatrick", "Shivam Adkins", "Shizuka Chang", "Shlomo Delaney",
                    "Shona Mcguire", "Shon Velasquez", "Shreya Blankenship", "Shreyas Bradshaw", "Shruti Connolly",
                    "Shubh Hensley", "Shyann Allison", "Shyanne Massey", "Shyla O'Donnell", "Sia Villanueva",
                    "Sian Blackburn", "Siana Golden", "Siddharth O'Connor", "Sidney Joyce", "Siegfried Callahan",
                    "Sienna Shannon", "Sierrah Higgins", "Sierra Mcgee", "Sigi Williamson", "Sigrid Fitzpatrick",
                    "Silas Adkins", "Silvia Chang", "Silvestre Delaney", "Silvia Mcguire", "Silvio Velasquez",
                    "Sima Blankenship", "Simeon Bradshaw", "Simona Connolly", "Simone Hensley", "Simpson Allison",
                    "Sincere Massey", "Sindy O'Donnell", "Sing Villanueva", "Siobhan Blackburn", "Sira Golden",
                    "Siren O'Connor", "Siri Joyce", "Siro Callahan", "Sirus Shannon", "Sisko Higgins",
                    "Sivan Mcgee", "Skaadi Williamson", "Skye Fitzpatrick", "Skyla Adkins", "Skylar Chang",
                    "Skyler Delaney", "Slade Mcguire", "Sloan Velasquez", "Sloane Blankenship", "Smith Bradshaw",
                    "Snape Connolly", "Sneed Hensley", "Sofia Allison", "Sofie Massey", "Soledad O'Donnell",
                    "Solomon Villanueva", "Solomon Blackburn", "Sona Golden", "Sonia O'Connor", "Sonja Joyce",
                    "Sonny Callahan", "Sonya Shannon", "Sophia Higgins", "Sophie Mcgee", "Sora Williamson",
                    "Soraya Fitzpatrick", "Soren Adkins", "Sorin Chang", "Soya Delaney", "Spencer Mcguire",
                    "Spenser Velasquez", "Spike Blankenship", "Stacey Bradshaw", "Stacy Connolly", "Stafford Hensley",
                    "Stallone Allison", "Stan Massey", "Stanislaus O'Donnell", "Stanley Villanueva", "Stark Blackburn",
                    "Starr Golden", "Stas O'Connor", "Stefan Joyce", "Stefani Callahan", "Stefanie Shannon",
                    "Stefano Higgins", "Steffan Mcgee", "Steffi Williamson", "Stella Fitzpatrick", "Stepan Adkins",
                    "Stephanie Chang", "Stephen Delaney", "Sterling Mcguire", "Steve Velasquez", "Steven Blankenship",
                    "Stevenson Bradshaw", "Stevie Connolly", "Stewart Hensley", "Stieg Allison", "Stone Massey",
                    "Storm O'Donnell", "Stuart Villanueva", "Subhash Blackburn", "Sue Golden", "Suhail O'Connor",
                    "Suiz Joyce", "Sujit Callahan", "Suki Shannon", "Sullivan Higgins", "Sully Mcgee",
                    "Sultan Williamson", "Sumit Fitzpatrick", "Summer Adkins", "Sumner Chang", "Sunny Delaney",
                    "Susan Mcguire", "Susana Velasquez", "Susanna Blankenship", "Susannah Bradshaw", "Susie Connolly",
                    "Sutton Hensley", "Suzy Allison", "Sven Massey", "Svetlana O'Donnell", "Sy Villanueva",
                    "Sydnee Blackburn", "Sydney Golden", "Sydni O'Connor", "Sydnie Joyce", "Syed Callahan",
                    "Sykes Shannon", "Sylva Higgins", "Sylvan Mcgee", "Sylvester Williamson", "Sylvia Fitzpatrick",
                    "Sylvie Adkins", "Symon Chang", "Syrus Delaney", "Tabatha Mcguire", "Tabitha Velasquez",
                    "Tacy Blankenship", "Tad Bradshaw", "Tadashi Connolly", "Tadeo Hensley", "Tadhg Allison",
                    "Taft Massey", "Taggart O'Donnell", "Tahira Villanueva", "Tai Blackburn", "Taichi Golden",
                    "Tait O'Connor", "Tala Joyce", "Talbot Callahan", "Talia Shannon", "Taliah Higgins",
                    "Talisa Mcgee", "Talitha Williamson", "Talon Fitzpatrick", "Talulla Adkins", "Talullah Chang",
                    "Tam Delaney", "Tama Mcguire", "Tamara Velasquez", "Tamati Blankenship", "Tameka Bradshaw",
                    "Tamia Connolly", "Tamika Hensley", "Tamiko Allison", "Tamina Massey", "Tamir O'Donnell",
                    "Tamisha Villanueva", "Tammar Blackburn", "Tammi Golden", "Tammie O'Connor", "Tammy Joyce"
        ]
        self.allNames = baseNames
    }
    
    private func setupLayout(){
        view.addSubview(searchTextField)
        view.addSubview(resultsTextField)
        
        searchTextField.snp.makeConstraints{ make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(10)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(50)
        }
        
        resultsTextField.snp.makeConstraints{ make in
            make.top.equalTo(searchTextField.snp.bottom).offset(15)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-10)
        }
    }
}
