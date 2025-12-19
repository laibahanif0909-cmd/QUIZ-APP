class Question {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String category;
  final String difficulty;

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.category,
    required this.difficulty,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswerIndex: json['correctAnswerIndex'] ?? 0,
      category: json['category'] ?? '',
      difficulty: json['difficulty'] ?? 'Easy',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'category': category,
      'difficulty': difficulty,
    };
  }

  String get correctAnswer => options[correctAnswerIndex];
}

class QuestionBank {
  static List<Question> getQuestionsByCategory(String categoryId) {
    switch (categoryId) {
      case '1': // General Knowledge
        return [
          Question(id: '1', question: 'What is the capital of France?', options: ['London', 'Berlin', 'Paris', 'Madrid'], correctAnswerIndex: 2, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '2', question: 'Which planet is known as the Red Planet?', options: ['Venus', 'Mars', 'Jupiter', 'Saturn'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '3', question: 'What is the largest continent?', options: ['Africa', 'Asia', 'Europe', 'North America'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '4', question: 'How many days are in a leap year?', options: ['365', '366', '364', '367'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '5', question: 'What is the smallest country in the world?', options: ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Medium'),
          Question(id: '6', question: 'Which ocean is the largest?', options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'], correctAnswerIndex: 3, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '7', question: 'What is the tallest mountain in the world?', options: ['K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '8', question: 'How many continents are there?', options: ['5', '6', '7', '8'], correctAnswerIndex: 2, category: 'General Knowledge', difficulty: 'Easy'),
          Question(id: '9', question: 'What is the currency of Japan?', options: ['Yuan', 'Won', 'Yen', 'Ringgit'], correctAnswerIndex: 2, category: 'General Knowledge', difficulty: 'Medium'),
          Question(id: '10', question: 'Which country is known as the Land of the Rising Sun?', options: ['China', 'Japan', 'Thailand', 'South Korea'], correctAnswerIndex: 1, category: 'General Knowledge', difficulty: 'Easy'),
        ];
      case '2': // Science
        return [
          Question(id: '11', question: 'What is the chemical symbol for water?', options: ['H2O', 'CO2', 'O2', 'N2'], correctAnswerIndex: 0, category: 'Science', difficulty: 'Easy'),
          Question(id: '12', question: 'What is the speed of light?', options: ['300,000 km/s', '150,000 km/s', '450,000 km/s', '600,000 km/s'], correctAnswerIndex: 0, category: 'Science', difficulty: 'Medium'),
          Question(id: '13', question: 'What is the atomic number of Carbon?', options: ['4', '6', '8', '12'], correctAnswerIndex: 1, category: 'Science', difficulty: 'Medium'),
          Question(id: '14', question: 'What is the hardest natural substance?', options: ['Gold', 'Iron', 'Diamond', 'Platinum'], correctAnswerIndex: 2, category: 'Science', difficulty: 'Easy'),
          Question(id: '15', question: 'What gas do plants absorb from the atmosphere?', options: ['Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen'], correctAnswerIndex: 2, category: 'Science', difficulty: 'Easy'),
          Question(id: '16', question: 'What is the center of an atom called?', options: ['Electron', 'Proton', 'Nucleus', 'Neutron'], correctAnswerIndex: 2, category: 'Science', difficulty: 'Medium'),
          Question(id: '17', question: 'How many bones are in the human body?', options: ['196', '206', '216', '226'], correctAnswerIndex: 1, category: 'Science', difficulty: 'Medium'),
          Question(id: '18', question: 'What is the chemical symbol for Gold?', options: ['Go', 'Gd', 'Au', 'Ag'], correctAnswerIndex: 2, category: 'Science', difficulty: 'Medium'),
          Question(id: '19', question: 'What planet is closest to the Sun?', options: ['Venus', 'Earth', 'Mercury', 'Mars'], correctAnswerIndex: 2, category: 'Science', difficulty: 'Easy'),
          Question(id: '20', question: 'What is the boiling point of water?', options: ['90°C', '100°C', '110°C', '120°C'], correctAnswerIndex: 1, category: 'Science', difficulty: 'Easy'),
        ];
      case '3': // Mathematics
        return [
          Question(id: '21', question: 'What is 15 × 8?', options: ['100', '110', '120', '130'], correctAnswerIndex: 2, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '22', question: 'What is the square root of 144?', options: ['10', '11', '12', '13'], correctAnswerIndex: 2, category: 'Mathematics', difficulty: 'Medium'),
          Question(id: '23', question: 'What is 25% of 200?', options: ['25', '50', '75', '100'], correctAnswerIndex: 1, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '24', question: 'What is the value of π (pi) approximately?', options: ['2.14', '3.14', '4.14', '5.14'], correctAnswerIndex: 1, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '25', question: 'What is 7³ (7 cubed)?', options: ['343', '49', '21', '147'], correctAnswerIndex: 0, category: 'Mathematics', difficulty: 'Medium'),
          Question(id: '26', question: 'What is the sum of angles in a triangle?', options: ['90°', '180°', '270°', '360°'], correctAnswerIndex: 1, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '27', question: 'What is 144 ÷ 12?', options: ['10', '11', '12', '13'], correctAnswerIndex: 2, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '28', question: 'What is the next prime number after 7?', options: ['9', '10', '11', '13'], correctAnswerIndex: 2, category: 'Mathematics', difficulty: 'Medium'),
          Question(id: '29', question: 'What is 20% of 150?', options: ['20', '25', '30', '35'], correctAnswerIndex: 2, category: 'Mathematics', difficulty: 'Easy'),
          Question(id: '30', question: 'What is the area of a square with side 5?', options: ['20', '25', '30', '35'], correctAnswerIndex: 1, category: 'Mathematics', difficulty: 'Easy'),
        ];
      case '4': // History
        return [
          Question(id: '31', question: 'In which year did World War II end?', options: ['1943', '1944', '1945', '1946'], correctAnswerIndex: 2, category: 'History', difficulty: 'Medium'),
          Question(id: '32', question: 'Who was the first President of USA?', options: ['Abraham Lincoln', 'George Washington', 'Thomas Jefferson', 'John Adams'], correctAnswerIndex: 1, category: 'History', difficulty: 'Easy'),
          Question(id: '33', question: 'When did the Titanic sink?', options: ['1910', '1911', '1912', '1913'], correctAnswerIndex: 2, category: 'History', difficulty: 'Medium'),
          Question(id: '34', question: 'Who discovered America?', options: ['Christopher Columbus', 'Amerigo Vespucci', 'Ferdinand Magellan', 'Vasco da Gama'], correctAnswerIndex: 0, category: 'History', difficulty: 'Easy'),
          Question(id: '35', question: 'In which year did World War I begin?', options: ['1912', '1913', '1914', '1915'], correctAnswerIndex: 2, category: 'History', difficulty: 'Medium'),
          Question(id: '36', question: 'Who was the first man on the moon?', options: ['Buzz Aldrin', 'Neil Armstrong', 'Yuri Gagarin', 'John Glenn'], correctAnswerIndex: 1, category: 'History', difficulty: 'Easy'),
          Question(id: '37', question: 'Which ancient wonder is still standing?', options: ['Colossus of Rhodes', 'Hanging Gardens', 'Great Pyramid of Giza', 'Lighthouse of Alexandria'], correctAnswerIndex: 2, category: 'History', difficulty: 'Medium'),
          Question(id: '38', question: 'Who painted the Mona Lisa?', options: ['Michelangelo', 'Leonardo da Vinci', 'Raphael', 'Donatello'], correctAnswerIndex: 1, category: 'History', difficulty: 'Easy'),
          Question(id: '39', question: 'When did the Berlin Wall fall?', options: ['1987', '1988', '1989', '1990'], correctAnswerIndex: 2, category: 'History', difficulty: 'Medium'),
          Question(id: '40', question: 'Who was the first female Prime Minister of UK?', options: ['Theresa May', 'Margaret Thatcher', 'Queen Elizabeth', 'Angela Merkel'], correctAnswerIndex: 1, category: 'History', difficulty: 'Medium'),
        ];
      case '5': // Geography
        return [
          Question(id: '41', question: 'What is the largest ocean on Earth?', options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'], correctAnswerIndex: 3, category: 'Geography', difficulty: 'Easy'),
          Question(id: '42', question: 'Which country has the most population?', options: ['India', 'China', 'USA', 'Indonesia'], correctAnswerIndex: 1, category: 'Geography', difficulty: 'Easy'),
          Question(id: '43', question: 'What is the capital of Australia?', options: ['Sydney', 'Melbourne', 'Canberra', 'Brisbane'], correctAnswerIndex: 2, category: 'Geography', difficulty: 'Medium'),
          Question(id: '44', question: 'Which is the longest river in the world?', options: ['Amazon', 'Nile', 'Yangtze', 'Mississippi'], correctAnswerIndex: 1, category: 'Geography', difficulty: 'Medium'),
          Question(id: '45', question: 'What is the smallest continent?', options: ['Europe', 'Australia', 'Antarctica', 'South America'], correctAnswerIndex: 1, category: 'Geography', difficulty: 'Easy'),
          Question(id: '46', question: 'Which country is known as the Land of Thousand Lakes?', options: ['Sweden', 'Norway', 'Finland', 'Iceland'], correctAnswerIndex: 2, category: 'Geography', difficulty: 'Medium'),
          Question(id: '47', question: 'What is the capital of Canada?', options: ['Toronto', 'Vancouver', 'Montreal', 'Ottawa'], correctAnswerIndex: 3, category: 'Geography', difficulty: 'Medium'),
          Question(id: '48', question: 'Which desert is the largest in the world?', options: ['Gobi', 'Sahara', 'Arabian', 'Kalahari'], correctAnswerIndex: 1, category: 'Geography', difficulty: 'Easy'),
          Question(id: '49', question: 'How many countries are in Africa?', options: ['48', '52', '54', '58'], correctAnswerIndex: 2, category: 'Geography', difficulty: 'Hard'),
          Question(id: '50', question: 'Which country has the most time zones?', options: ['USA', 'Russia', 'China', 'France'], correctAnswerIndex: 3, category: 'Geography', difficulty: 'Hard'),
        ];
      case '6': // Sports
        return [
          Question(id: '51', question: 'How many players are in a football team?', options: ['9', '10', '11', '12'], correctAnswerIndex: 2, category: 'Sports', difficulty: 'Easy'),
          Question(id: '52', question: 'Which country won FIFA World Cup 2018?', options: ['Brazil', 'Germany', 'France', 'Argentina'], correctAnswerIndex: 2, category: 'Sports', difficulty: 'Medium'),
          Question(id: '53', question: 'How many rings are on the Olympic flag?', options: ['4', '5', '6', '7'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Easy'),
          Question(id: '54', question: 'In which sport is the term "love" used?', options: ['Cricket', 'Tennis', 'Football', 'Basketball'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Medium'),
          Question(id: '55', question: 'How many players are in a cricket team?', options: ['10', '11', '12', '13'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Easy'),
          Question(id: '56', question: 'Which country hosted the 2016 Olympics?', options: ['China', 'UK', 'Brazil', 'Russia'], correctAnswerIndex: 2, category: 'Sports', difficulty: 'Medium'),
          Question(id: '57', question: 'What is the national sport of Canada?', options: ['Ice Hockey', 'Lacrosse', 'Basketball', 'Baseball'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Hard'),
          Question(id: '58', question: 'How many Grand Slam tournaments are there in tennis?', options: ['3', '4', '5', '6'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Medium'),
          Question(id: '59', question: 'Which footballer has won the most Ballon d\'Or awards?', options: ['Cristiano Ronaldo', 'Lionel Messi', 'Neymar', 'Ronaldinho'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Medium'),
          Question(id: '60', question: 'In which year were the first modern Olympics held?', options: ['1892', '1896', '1900', '1904'], correctAnswerIndex: 1, category: 'Sports', difficulty: 'Hard'),
        ];
      case '7': // Technology
        return [
          Question(id: '61', question: 'What does CPU stand for?', options: ['Central Process Unit', 'Central Processing Unit', 'Computer Personal Unit', 'Central Processor Unit'], correctAnswerIndex: 1, category: 'Technology', difficulty: 'Easy'),
          Question(id: '62', question: 'Who is the founder of Microsoft?', options: ['Steve Jobs', 'Bill Gates', 'Mark Zuckerberg', 'Elon Musk'], correctAnswerIndex: 1, category: 'Technology', difficulty: 'Easy'),
          Question(id: '63', question: 'What does HTML stand for?', options: ['Hyper Text Markup Language', 'High Tech Modern Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language'], correctAnswerIndex: 0, category: 'Technology', difficulty: 'Medium'),
          Question(id: '64', question: 'Who founded Apple Inc.?', options: ['Bill Gates', 'Steve Jobs', 'Mark Zuckerberg', 'Jeff Bezos'], correctAnswerIndex: 1, category: 'Technology', difficulty: 'Easy'),
          Question(id: '65', question: 'What year was the first iPhone released?', options: ['2005', '2006', '2007', '2008'], correctAnswerIndex: 2, category: 'Technology', difficulty: 'Medium'),
          Question(id: '66', question: 'What does AI stand for?', options: ['Automated Intelligence', 'Artificial Intelligence', 'Advanced Intelligence', 'Automatic Integration'], correctAnswerIndex: 1, category: 'Technology', difficulty: 'Easy'),
          Question(id: '67', question: 'Which company owns YouTube?', options: ['Facebook', 'Microsoft', 'Google', 'Amazon'], correctAnswerIndex: 2, category: 'Technology', difficulty: 'Easy'),
          Question(id: '68', question: 'What is the name of Amazon\'s virtual assistant?', options: ['Siri', 'Alexa', 'Cortana', 'Google Assistant'], correctAnswerIndex: 1, category: 'Technology', difficulty: 'Easy'),
          Question(id: '69', question: 'What does USB stand for?', options: ['Universal Serial Bus', 'United System Bus', 'Universal System Board', 'United Serial Board'], correctAnswerIndex: 0, category: 'Technology', difficulty: 'Medium'),
          Question(id: '70', question: 'Who is the CEO of Tesla?', options: ['Jeff Bezos', 'Bill Gates', 'Elon Musk', 'Mark Zuckerberg'], correctAnswerIndex: 2, category: 'Technology', difficulty: 'Easy'),
        ];
      case '8': // Entertainment
        return [
          Question(id: '71', question: 'Who directed the movie Titanic?', options: ['Steven Spielberg', 'James Cameron', 'Christopher Nolan', 'Martin Scorsese'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Medium'),
          Question(id: '72', question: 'Which band sang Bohemian Rhapsody?', options: ['The Beatles', 'Led Zeppelin', 'Queen', 'Pink Floyd'], correctAnswerIndex: 2, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '73', question: 'Who played Iron Man in the Marvel movies?', options: ['Chris Evans', 'Chris Hemsworth', 'Robert Downey Jr.', 'Mark Ruffalo'], correctAnswerIndex: 2, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '74', question: 'Which movie won the Oscar for Best Picture in 2020?', options: ['1917', 'Joker', 'Parasite', 'Once Upon a Time in Hollywood'], correctAnswerIndex: 2, category: 'Entertainment', difficulty: 'Hard'),
          Question(id: '75', question: 'Who is known as the King of Pop?', options: ['Elvis Presley', 'Michael Jackson', 'Prince', 'Madonna'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '76', question: 'Which TV series features the character Walter White?', options: ['The Sopranos', 'Breaking Bad', 'Better Call Saul', 'Ozark'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Medium'),
          Question(id: '77', question: 'Who wrote the Harry Potter series?', options: ['J.R.R. Tolkien', 'J.K. Rowling', 'George R.R. Martin', 'C.S. Lewis'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '78', question: 'Which movie features the quote "May the Force be with you"?', options: ['Star Trek', 'Star Wars', 'Guardians of the Galaxy', 'Avatar'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '79', question: 'Who played Jack in the movie Titanic?', options: ['Brad Pitt', 'Leonardo DiCaprio', 'Tom Cruise', 'Johnny Depp'], correctAnswerIndex: 1, category: 'Entertainment', difficulty: 'Easy'),
          Question(id: '80', question: 'Which streaming service created Stranger Things?', options: ['Amazon Prime', 'Hulu', 'Netflix', 'Disney+'], correctAnswerIndex: 2, category: 'Entertainment', difficulty: 'Easy'),
        ];
      default:
        return [
          Question(id: '1', question: 'What is the capital of France?', options: ['London', 'Berlin', 'Paris', 'Madrid'], correctAnswerIndex: 2, category: 'General Knowledge', difficulty: 'Easy'),
        ];
    }
  }
}