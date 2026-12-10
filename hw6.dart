class Book {
  String title = 'Чистый код';
  String author = 'Роберт Мартин';
  int year = 2019;
  bool isIssued = false;

  void issue() {
    isIssued = true;
    print('Книга "$title" выдана.');
  }

  void returnToShelf() {
    isIssued = false;
    print('Книга "$title" возвращена на полку.');
  }

  void checkAvailability() {
    print('Книга "$title" выдана: $isIssued.');
  }
}

class Reader {
  String ticketId = 'RB-1042';
  String fullName = 'Анель Кудабай';
  int borrowedCount = 2;
  bool hasDebt = false;

  void takeBook() {
    if (borrowedCount < 5) {
      borrowedCount += 1;
      print('$fullName взял(а) книгу. Книг на руках: $borrowedCount.');
    } else {
      print('Лимит в 5 книг уже достигнут.');
    }
  }

  void returnBook() {
    if (borrowedCount > 0) {
      borrowedCount -= 1;
    }
    print('$fullName вернул(а) книгу. Книг на руках: $borrowedCount.');
  }

  void showBorrowedCount() {
    print('Читатель $fullName (билет $ticketId), книг на руках: $borrowedCount.');
  }
}

class Librarian {
  String name = 'Дарья Сергеевна';
  int experienceYears = 6;
  int operationsToday = 14;
  bool isShiftOpen = true;

  void issueBook(Book book, Reader reader) {
    if (!book.isIssued && reader.borrowedCount < 5) {
      book.issue();
      reader.takeBook();
      operationsToday += 1;
      print('Библиотекарь $name оформил(а) выдачу.');
    } else {
      print('Не удалось выдать книгу.');
    }
  }

  void acceptBook(Book book, Reader reader) {
    book.returnToShelf();
    reader.returnBook();
    operationsToday += 1;
    print('Библиотекарь $name принял(а) книгу обратно.');
  }

  void logRecord() {
    print('Учёт обновлён. Операций за день: $operationsToday.');
  }
}

void main() {
  var book = Book();
  var reader = Reader();
  var librarian = Librarian();

  book.checkAvailability();
  reader.showBorrowedCount();
  librarian.issueBook(book, reader);
  librarian.logRecord();
  librarian.acceptBook(book, reader);
}