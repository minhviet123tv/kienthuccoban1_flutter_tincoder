class PageInfo {
  //Khai báo private
  String _title;
  String _message;

  PageInfo(this._title, this._message);

  String get message => _message;

  set message(String value) {
    _message = value;
  }

  String get title => _title;

  set title(String value) {
    _title = value;
  }
}