import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookmarksHistoryState {
  const BookmarksHistoryState({
    this.bookmarkedIds = const {'n1'},
    this.recentlyViewedIds = const ['n1', 'n2'],
    this.searchHistory = const ['scholarship', 'property tax', 'group 4'],
  });

  final Set<String> bookmarkedIds;
  final List<String> recentlyViewedIds;
  final List<String> searchHistory;

  BookmarksHistoryState copyWith({
    Set<String>? bookmarkedIds,
    List<String>? recentlyViewedIds,
    List<String>? searchHistory,
  }) {
    return BookmarksHistoryState(
      bookmarkedIds: bookmarkedIds ?? this.bookmarkedIds,
      recentlyViewedIds: recentlyViewedIds ?? this.recentlyViewedIds,
      searchHistory: searchHistory ?? this.searchHistory,
    );
  }
}

class BookmarksHistoryNotifier extends StateNotifier<BookmarksHistoryState> {
  BookmarksHistoryNotifier() : super(const BookmarksHistoryState());

  void toggleBookmark(String noticeId) {
    final updated = Set<String>.from(state.bookmarkedIds);
    if (updated.contains(noticeId)) {
      updated.remove(noticeId);
    } else {
      updated.add(noticeId);
    }
    state = state.copyWith(bookmarkedIds: updated);
  }

  void recordView(String noticeId) {
    final updated = [
      noticeId,
      ...state.recentlyViewedIds.where((id) => id != noticeId),
    ].take(15).toList();
    state = state.copyWith(recentlyViewedIds: updated);
  }

  void addSearch(String query) {
    final q = query.trim();
    if (q.isEmpty) return;
    final updated = [q, ...state.searchHistory.where((e) => e != q)]
        .take(10)
        .toList();
    state = state.copyWith(searchHistory: updated);
  }

  void clearHistory() {
    state = state.copyWith(
      recentlyViewedIds: const [],
      searchHistory: const [],
    );
  }
}

final bookmarksHistoryProvider =
    StateNotifierProvider<BookmarksHistoryNotifier, BookmarksHistoryState>(
  (ref) => BookmarksHistoryNotifier(),
);
