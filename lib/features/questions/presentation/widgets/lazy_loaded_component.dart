import 'package:flutter/material.dart';
import '../../../../core/widgets/shimmer_loading.dart';

/// A component that lazy-loads heavy widgets or deferred libraries dynamically.
/// It renders a placeholder/shimmer until the asynchronous resource is loaded.
class LazyLoadedComponent extends StatefulWidget {
  /// The future that triggers the loading of the deferred library/widget.
  /// Example: () => heavy_library.loadLibrary()
  final Future<void> Function() loadFuture;

  /// Builder function called once the resource has been loaded.
  final WidgetBuilder builder;

  /// Optional widget displayed while loading. Defaults to a Shimmer loader.
  final Widget? placeholder;

  const LazyLoadedComponent({
    super.key,
    required this.loadFuture,
    required this.builder,
    this.placeholder,
  });

  @override
  State<LazyLoadedComponent> createState() => _LazyLoadedComponentState();
}

class _LazyLoadedComponentState extends State<LazyLoadedComponent> {
  bool _isLoaded = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadComponent();
  }

  Future<void> _loadComponent() async {
    try {
      // Execute the deferred import load or the heavy calculation future
      await widget.loadFuture();
      if (mounted) {
        setState(() {
          _isLoaded = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load dynamic component: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      );
    }

    if (!_isLoaded) {
      return widget.placeholder ??
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Shimmer(width: 150, height: 16, borderRadius: 4),
                  SizedBox(height: 12),
                  CircularProgressIndicator.adaptive(),
                ],
              ),
            ),
          );
    }

    return widget.builder(context);
  }
}
