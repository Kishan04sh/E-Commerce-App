class BiddingData {
  final String date;
  final String auctionApprovalId;
  final String bidingId;
  final double amount;
  final String time;
  final String userName;
  final String userId;

  BiddingData({
    required this.date,
    required this.auctionApprovalId,
    required this.bidingId,
    required this.amount,
    required this.time,
    required this.userName,
    required this.userId,
  });

  factory BiddingData.fromJson(Map<String, dynamic> json) {
    return BiddingData(
      date: json['date'],
      auctionApprovalId: json['auctionApprovalId'],
      bidingId: json['bidingId'],
      amount: json['amount'].toDouble(),
      time: json['time'],
      userName: json['userName'],
      userId: json['userId'],
    );
  }
}

class BiddingApiResponse {
  final List<BiddingData> bidingDataList;
  final String message;
  final String status;

  BiddingApiResponse({
    required this.bidingDataList,
    required this.message,
    required this.status,
  });

  factory BiddingApiResponse.fromJson(Map<String, dynamic> json) {
    var list = json['bidingDataList'] as List;
    List<BiddingData> biddingList = list.map((i) => BiddingData.fromJson(i)).toList();

    return BiddingApiResponse(
      bidingDataList: biddingList,
      message: json['message'],
      status: json['status'],
    );
  }
}
