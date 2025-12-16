enum SortOption { newest, priceLowHigh, priceHighLow }

class ProductQuery {
  final String? category;
  final String? brand;
  final double? minPrice;
  final double? maxPrice;
  final String searchText;
  final SortOption sort;

  const ProductQuery({
    this.category,
    this.brand,
    this.minPrice,
    this.maxPrice,
    this.searchText = '',
    this.sort = SortOption.newest,
  });

  ProductQuery copyWith({
    String? category,
    String? brand,
    double? minPrice,
    double? maxPrice,
    String? searchText,
    SortOption? sort,
  }) {
    return ProductQuery(
      category: category ?? this.category,
      brand: brand ?? this.brand,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      searchText: searchText ?? this.searchText,
      sort: sort ?? this.sort,
    );
  }
}
