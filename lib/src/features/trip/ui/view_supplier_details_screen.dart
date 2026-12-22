
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';

import 'package:gl_mobile_app/src/core/session/session_manager.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_bloc.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_event.dart';
import 'package:gl_mobile_app/src/features/trip/bloc/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_state.dart';
import 'package:gl_mobile_app/src/features/trip/model/supplier_document_mapping_details/get_all_trip_supplier_document_mapping_req.dart';

class ViewSupplierDetailsScreen extends StatefulWidget {
  final String supplierDetailsId;
  final String supplierName;

  const ViewSupplierDetailsScreen({
    super.key,
    required this.supplierDetailsId,
    required this.supplierName,
  });

  @override
  State<ViewSupplierDetailsScreen> createState() =>
      _ViewSupplierDetailsScreenState();
}

class _ViewSupplierDetailsScreenState
    extends State<ViewSupplierDetailsScreen> {
  static const Color primaryBlue = Color(0xFF10466B);

  static const MethodChannel _documentChannel =
      MethodChannel('com.example.gl_mobile_app/document');

  @override
  void initState() {
    super.initState();
    _fetchSupplierDocuments();
  }

  Future<void> _fetchSupplierDocuments() async {
    try {
      final sessionId = await SessionManager.getSession();

      if (!mounted) return;

      if (sessionId == null || sessionId.isEmpty) {
        return;
      }

      final filter = jsonEncode([
        {
          'sKey': 'suidSupplierDetails',
          'sValue': widget.supplierDetailsId,
          'liValue': null,
        }
      ]);

      context.read<GetAllTripSupplierDocumentMappingBloc>().add(
            FetchTripSupplierDocumentMappingEvent(
              request: GetAllTripSupplierDocumentMappingReq(
                sTag: 'SupplierDocumentMapping',
                sTimeZone: 'Asia/Kolkata',
                suidSession: sessionId,
                fPagination: false,
                sFilter: filter,
                jPageNumber: 1,
                jCount: 100,
                sSorting: '',
                fWithOutDispatched: false,
              ),
            ),
          );
    } catch (e) {
      debugPrint('Fetch supplier documents error: $e');
    }
  }

  String _getFileName(String? filePath) {
    if (filePath == null || filePath.isEmpty) {
      return 'Document';
    }

    final path = filePath.split('||').first;
    return path.split('/').last;
  }

  String _getUploadDate(String? filePath) {
    if (filePath == null || !filePath.contains('||')) {
      return '';
    }

    return filePath.split('||').last.trim();
  }

  // Create complete document URL
  String _getDocumentUrl(String filePath) {
    const baseUrl = 'https://glplkmilkrun.giplapp.in';

    // Remove upload date
    final actualPath = filePath.split('||').first.trim();

    // Remove starting //
    final path = actualPath.replaceFirst('//', '');

    return '$baseUrl/Uploads/$path';
  }

  // Open PDF or Image using Android native intent
  Future<void> _openDocument(String filePath) async {
    if (filePath.isEmpty) return;

    try {
      final documentUrl = _getDocumentUrl(filePath);
      final fileName = _getFileName(filePath);

      final isPdf = fileName.toLowerCase().endsWith('.pdf');

      final mimeType = isPdf ? 'application/pdf' : 'image/*';

      debugPrint('Document URL: $documentUrl');
      debugPrint('Document File Name: $fileName');
      debugPrint('Document MIME Type: $mimeType');

      await _documentChannel.invokeMethod<bool>(
        'openDocument',
        {
          'url': documentUrl,
          'fileName': fileName,
          'mimeType': mimeType,
        },
      );
    } on PlatformException catch (e) {
      debugPrint('Open document error: ${e.message}');


      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message ?? 'Unable to open document'),
          ),
        );
      }
    } catch (e) {
      debugPrint('Document error: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open document'),
          ),
        );
      }
    }
  }

  Widget _buildDocumentCard(document) {
    final filePath = document.sFilePath ?? '';

    return InkWell(
      onTap: () => _openDocument(filePath),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                filePath.toLowerCase().contains('.pdf')
                    ? Icons.picture_as_pdf_outlined
                    : Icons.image_outlined,
                color: primaryBlue,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.sDocumentType ?? 'Document',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _getFileName(filePath),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  if (_getUploadDate(filePath).isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Text(
                      'Uploaded: ${_getUploadDate(filePath)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_open_outlined,
            size: 55,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            'No documents available',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        title: const Text(
          'View Documents',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Supplier Details',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Supplier Name: ${widget.supplierName}',
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Uploaded Documents',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: primaryBlue,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: BlocBuilder<
                  GetAllTripSupplierDocumentMappingBloc,
                  GetAllTripSupplierDocumentMappingState>(
                builder: (context, state) {
                  if (state is GetAllTripSupplierDocumentMappingLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (state is GetAllTripSupplierDocumentMappingFailure) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _fetchSupplierDocuments,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is GetAllTripSupplierDocumentMappingSuccess) {
                    final documents = state.response.data ?? [];

                    if (documents.isEmpty) {
                      return _buildEmptyState();
                    }

                    return ListView.builder(
                      itemCount: documents.length,
                      itemBuilder: (context, index) {
                        return _buildDocumentCard(documents[index]);
                      },
                    );
                  }

                  return _buildEmptyState();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
