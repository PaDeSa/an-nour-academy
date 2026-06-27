import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pdfx/pdfx.dart';

import '../models/khassida.dart';

class KhassidaDetailScreen extends StatefulWidget {
  const KhassidaDetailScreen({super.key, required this.khassida});

  final Khassida khassida;

  @override
  State<KhassidaDetailScreen> createState() => _KhassidaDetailScreenState();
}

class _KhassidaDetailScreenState extends State<KhassidaDetailScreen> {
  PdfControllerPinch? _pdfController;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final khassida = widget.khassida;
      final pdfAsset = khassida.pdfAsset;
      final document = pdfAsset != null
          ? await PdfDocument.openAsset(pdfAsset)
          : await _openFromUrl(khassida.pdfUrl!);
      if (!mounted) return;
      setState(() {
        _pdfController = PdfControllerPinch(document: Future.value(document));
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
      });
    }
  }

  Future<PdfDocument> _openFromUrl(String url) async {
    final response = await http.get(Uri.parse(url));
    return PdfDocument.openData(response.bodyBytes);
  }

  @override
  void dispose() {
    _pdfController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_error != null) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                'Erreur de chargement du PDF : $_error',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    } else if (_pdfController == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = PdfViewPinch(controller: _pdfController!);
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.khassida.title)),
      body: body,
    );
  }
}
