class ChatModel{
  String? name;
  String? icon;
  bool isGroup;
  String? time;
  String? currentMessage;
  String? status;
  bool isSelect;
  int? id;

  ChatModel({ this.name,this.isSelect=false,  this.icon,   this.isGroup=false,this.status='',  this.time,  this.currentMessage, this.id});

}