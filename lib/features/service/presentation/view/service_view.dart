import 'package:am5_home_services_clean_arch_bloc/core/presentation/no_internet_screen.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_state.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/widgets/category_filter_strip.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/widgets/shimmer_grid_or_list.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/view/service_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/di/injection_container.dart';

class ServiceListPage extends StatefulWidget {
  const ServiceListPage({super.key});

  @override
  State<ServiceListPage> createState() => _ServiceListPageState();
}

class _ServiceListPageState extends State<ServiceListPage> {
  final _scrollController = ScrollController();
  late ServiceBloc _serviceBloc;

  @override
  void initState() {
    super.initState();
    _serviceBloc = sl<ServiceBloc>()..add(const FetchServicesEvent());
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom) _serviceBloc.add(const FetchServicesEvent());
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _serviceBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _serviceBloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('All Home Services'),
          actions: [
            BlocBuilder<ServiceBloc, ServiceState>(
              builder: (context, state) =>
                  IconButton(icon: Icon(state.isGridView ? Icons.view_list : Icons.grid_view), onPressed: () => _serviceBloc.add(const ToggleViewModeEvent())),
            ),
            IconButton(icon: const Icon(Icons.filter_list), onPressed: () => _showFilterBottomSheet(context)),
          ],
        ),
        body: Column(
          children: [
            // Search Input Block
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: TextField(
                onChanged: (query) => _serviceBloc.add(SearchServicesEvent(query)),
                decoration: InputDecoration(
                  hintText: 'Search plumbing, AC, cleaning...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            // Horizontal Categories Strip
            const CategoryFilterStrip(),
            // Main Infinite Scroll View Frame
            Expanded(
              child: BlocBuilder<ServiceBloc, ServiceState>(
                builder: (context, state) {
                  if (state.status == ServiceStatus.loading && state.rawServices.isEmpty) {
                    return const ShimmerGridOrList();
                  }

                  if (state.status == ServiceStatus.failure) {
                    if (state.errorMessage.contains('No Internet Connection')) {
                      return NoInternetScreen(
                        onRetry: () {
                          context.read<ServiceBloc>().add(const FetchServicesEvent());
                        },
                      );
                    }
                    return Center(child: Text(state.errorMessage));
                  }

                  if (state.filteredServices.isEmpty) {
                    return const Center(child: Text('No matching services found.'));
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _serviceBloc.add(const FetchServicesEvent(isRefresh: true)),
                    child: state.isGridView ? _buildGridView(state) : _buildListView(state),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(ServiceState state) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.hasReachedMax ? state.filteredServices.length : state.filteredServices.length + 1,
      itemBuilder: (context, index) {
        if (index >= state.filteredServices.length) {
          return const Center(
            child: Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()),
          );
        }
        final item = state.filteredServices[index];
        return InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ServiceDetailPage(serviceId: item.id))),
          child: Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CachedNetworkImage(
                imageUrl: item.images.isNotEmpty ? item.images.first : '',
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const Icon(Icons.broken_image),
              ),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('₹${item.price} • Rating: ★ ${item.rating}'),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridView(ServiceState state) {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12),
      itemCount: state.hasReachedMax ? state.filteredServices.length : state.filteredServices.length + 1,
      itemBuilder: (context, index) {
        if (index >= state.filteredServices.length) {
          return const Center(child: CircularProgressIndicator());
        }
        final item = state.filteredServices[index];
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CachedNetworkImage(imageUrl: item.images.isNotEmpty ? item.images.first : '', width: double.infinity, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, maxLines: 1, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      '₹${item.price}',
                      style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
                    ),
                    Text('★ ${item.rating}', style: const TextStyle(fontSize: 12, color: Colors.amber)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => BlocProvider.value(
        value: _serviceBloc,
        child: BlocBuilder<ServiceBloc, ServiceState>(
          builder: (ctx, state) => Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Sort Options', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                DropdownButton<String>(
                  value: state.sortBy,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: 'none', child: Text('Default')),
                    DropdownMenuItem(value: 'price_asc', child: Text('Price: Low to High')),
                    DropdownMenuItem(value: 'price_desc', child: Text('Price: High to Low')),
                    DropdownMenuItem(value: 'rating_desc', child: Text('Top Rated (Rating)')),
                  ],
                  onChanged: (val) {
                    if (val != null) ctx.read<ServiceBloc>().add(ChangeSortEvent(val));
                  },
                ),
                const SizedBox(height: 20),
                /* Text('Max Price Limit: ₹${state.maxPriceFilter.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Slider(
                  min: 0,
                  max: 2000,
                  divisions: 20,
                  value: state.maxPriceFilter,
                  onChanged: (val) => ctx.read<ServiceBloc>().add(ChangePriceFilterEvent(val, state.maxPriceFilter)),
                ), */
              ],
            ),
          ),
        ),
      ),
    );
  }
}
