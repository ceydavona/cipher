import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/news.dart';
import '../theme/colors.dart';
import '../widgets/news_card.dart';
import '../l10n/app_strings.dart';
import '../main.dart';
import 'detail_screen.dart';
import 'vault_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  List<News> _newsList = [];
  bool _isLoading = true;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  late TabController _tabController;
  int _currentIndex = 0;

  // Sonsuz kaydırma
  final ScrollController _scrollController = ScrollController();
  int _page = 1;
  bool _isFetchingMore = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _loadNews();

    // Kullanıcı sayfanın sonuna geldiğinde yeni haberleri çeker
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !_isLoading &&
          !_isFetchingMore) {
        _fetchMoreNews();
      }
    });
  }

  void _handleTabSelection() {
    if (_tabController.index != _currentIndex &&
        !_tabController.indexIsChanging) {
      setState(() => _currentIndex = _tabController.index);
      _loadNews(query: _getQueryForTab(_currentIndex));
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String? _getQueryForTab(int index) {
    if (index == 1) return 'data breach OR leak';
    if (index == 2) return 'malware OR ransomware';
    return null;
  }

  // İlk yükleme veya yenileme
  Future<void> _loadNews({String? query}) async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _page = 1;
    }); // Sayfayı sıfırla

    final results = await ApiService.fetchCyberNews(
      userQuery: query,
      page: _page,
    );

    if (!mounted) return;
    setState(() {
      _newsList = results;
      _isLoading = false;
    });
  }

  // Sayfanın en altına inince çağrılan fonksiyon
  Future<void> _fetchMoreNews() async {
    setState(() => _isFetchingMore = true);
    _page++; // Sayfa numarasını artır

    final query = _searchController.text.isNotEmpty
        ? _searchController.text
        : _getQueryForTab(_currentIndex);
    final moreNews = await ApiService.fetchCyberNews(
      userQuery: query,
      page: _page,
    );

    if (!mounted) return;
    setState(() {
      _newsList.addAll(moreNews); // Eski listeye yeni haberleri ekle
      _isFetchingMore = false;
    });
  }

  void _showLanguageDialog(BuildContext context) {
    final s = AppStrings.of(context);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: CipherColors.surface,
        title: Text(
          s.languageLabel,
          style: const TextStyle(color: CipherColors.accent, letterSpacing: 2),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _langOption(s.langTurkish, const Locale('tr')),
            const SizedBox(height: 8),
            _langOption(s.langEnglish, const Locale('en')),
          ],
        ),
      ),
    );
  }

  Widget _langOption(String label, Locale locale) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: CipherColors.accent),
          foregroundColor: CipherColors.textPrimary,
        ),
        onPressed: () {
          CipherApp.setLocale(locale);
          Navigator.pop(context);
        },
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return Scaffold(
      backgroundColor: CipherColors.background,
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                cursorColor: CipherColors.accent,
                style: const TextStyle(color: CipherColors.textPrimary),
                decoration: InputDecoration(
                  hintText: s.searchHint,
                  hintStyle: const TextStyle(color: CipherColors.textSecondary),
                  border: InputBorder.none,
                ),
                onSubmitted: (value) => _loadNews(query: value),
              )
            : Text(s.appTitle, style: const TextStyle(letterSpacing: 4)),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: CipherColors.accent,
            ),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchController.clear();
                  _loadNews(query: _getQueryForTab(_currentIndex));
                }
                _isSearching = !_isSearching;
              });
            },
          ),
          if (!_isSearching) ...[
            IconButton(
              icon: const Icon(Icons.language, color: CipherColors.accent),
              onPressed: () => _showLanguageDialog(context),
            ),
            IconButton(
              icon: const Icon(
                Icons.folder_special,
                color: CipherColors.accent,
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VaultScreen()),
              ),
            ),
          ],
        ],
        bottom: _isSearching
            ? null
            : TabBar(
                controller: _tabController,
                indicatorColor: CipherColors.accent,
                labelColor: CipherColors.accent,
                unselectedLabelColor: CipherColors.textSecondary,
                indicatorWeight: 3,
                tabs: [
                  Tab(text: s.tabAllLogs),
                  Tab(text: s.tabBreaches),
                  Tab(text: s.tabMalware),
                ],
              ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: CipherColors.accent,
                strokeWidth: 2,
              ),
            )
          : RefreshIndicator(
              color: CipherColors.accent,
              backgroundColor: CipherColors.surface,
              onRefresh: () => _loadNews(
                query: _searchController.text.isNotEmpty
                    ? _searchController.text
                    : null,
              ),
              child: Stack(
                children: [
                  GridView.builder(
                    controller:
                        _scrollController, // Controller'ı GridView'a bağladık
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 60),
                    itemCount: _newsList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.65,
                        ),
                    itemBuilder: (context, index) {
                      final news = _newsList[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(news: news),
                          ),
                        ),
                        child: NewsCard(news: news),
                      );
                    },
                  ),
                  if (_isFetchingMore)
                    const Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: CipherColors.accent,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
