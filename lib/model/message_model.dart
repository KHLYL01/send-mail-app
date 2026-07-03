class MessageModel {
  final String email;
  final String sender;
  final String textReceived;
  final String date;
  final int simNumber;

  MessageModel({
    required this.email,
    required this.sender,
    required this.textReceived,
    required this.simNumber,
    required this.date,
  });
}
