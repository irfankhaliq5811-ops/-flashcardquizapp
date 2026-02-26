class Flashcard {
  String id;
  String question;
  String answer;

  Flashcard({required this.id, required this.question, required this.answer});

  Map<String, dynamic> toMap() {
    return {'question': question, 'answer': answer};
  }

  factory Flashcard.fromMap(Map<String, dynamic> map, String docId) {
    return Flashcard(
      id: docId,
      question: map['question'] ?? '',
      answer: map['answer'] ?? '',
    );
  }
}
