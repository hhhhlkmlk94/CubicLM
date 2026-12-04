import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';


import '../../core/app_translations.dart';
/// Termux/ANSI-inspired dark ink used throughout the converter workspace.
abstract final class DocInk {
  static const bg = Color(0xFF0D1117);
  static const panel = Color(0xFF161B22);
  static const raised = Color(0xFF1C2128);
  static const border = Color(0xFF30363D);
  static const text = Color(0xFFE6EDF3);
  static const muted = Color(0xFF8B949E);
  static const green = Color(0xFF3FB950);
  static const cyan = Color(0xFF39C5CF);
  static const blue = Color(0xFF58A6FF);
  static const purple = Color(0xFFBC8CFF);
  static const yellow = Color(0xFFD29922);
  static const orange = Color(0xFFF0883E);
  static const red = Color(0xFFF85149);
}

enum DocCategory { organize, convert, edit, security, ai, automata }

enum DocToolKind { flow, editor, signer, automata }

class DocToolSpec {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final DocCategory category;
  final List<String> extensions;
  final bool multiple;
  final DocToolKind kind;

  const DocToolSpec({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.extensions,
    this.multiple = false,
    this.kind = DocToolKind.flow,
  });

  bool get acceptsImages => extensions.contains('jpg');

  String get fileHint => multiple
      ? '${extensions.take(4).join(' · ')} (multiple)'
      : extensions.join(' · ');
}

const pdfOnly = ['pdf'];
const imageTypes = ['jpg', 'jpeg', 'png', 'bmp', 'tiff', 'tif', 'gif', 'webp'];
const officeTypes = ['docx', 'rtf', 'odt'];
const sheetTypes = ['xlsx', 'xlsm', 'ods', 'csv'];
const slideTypes = ['pptx', 'odp'];
const summaryTypes = [
  'pdf',
  'docx',
  'xlsx',
  'pptx',
  'odt',
  'ods',
  'odp',
  'txt',
  'md',
  'rtf',
  'html',
  'csv'
];

final docTools = <DocToolSpec>[
  DocToolSpec(
    id: 'merge_pdf',
    title: 'Merge PDF',
    description: AppTranslations.ui('Combine multiple PDFs into one unified document.'),
    icon: LucideIcons.gitMerge,
    category: DocCategory.organize,
    extensions: pdfOnly,
    multiple: true,
  ),
  DocToolSpec(
    id: 'split_pdf',
    title: 'Split PDF',
    description: AppTranslations.ui('Extract pages or split into separate files.'),
    icon: LucideIcons.scissors,
    category: DocCategory.organize,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'delete_pages',
    title: AppTranslations.ui('Delete Pages'),
    description: AppTranslations.ui('Remove unwanted pages from your PDF.'),
    icon: LucideIcons.trash2,
    category: DocCategory.organize,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'rotate_pdf',
    title: 'Rotate PDF',
    description: AppTranslations.ui('Rotate your PDF pages permanently.'),
    icon: LucideIcons.rotateCw,
    category: DocCategory.organize,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'word_to_pdf',
    title: AppTranslations.ui('Word to PDF'),
    description: AppTranslations.ui('Convert DOCX, RTF and ODT documents to PDF.'),
    icon: LucideIcons.fileText,
    category: DocCategory.convert,
    extensions: officeTypes,
  ),
  DocToolSpec(
    id: 'pdf_to_word',
    title: AppTranslations.ui('PDF to Word'),
    description: AppTranslations.ui('Convert PDF to editable Word documents.'),
    icon: LucideIcons.fileOutput,
    category: DocCategory.convert,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'excel_to_pdf',
    title: AppTranslations.ui('Excel to PDF'),
    description: AppTranslations.ui('Convert XLSX, ODS and CSV spreadsheets to PDF.'),
    icon: LucideIcons.table2,
    category: DocCategory.convert,
    extensions: sheetTypes,
  ),
  DocToolSpec(
    id: 'pdf_to_excel',
    title: AppTranslations.ui('PDF to Excel'),
    description: AppTranslations.ui('Extract PDF text into an editable Excel grid (position-based columns).'),
    icon: LucideIcons.table,
    category: DocCategory.convert,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'ppt_to_pdf',
    title: AppTranslations.ui('PowerPoint to PDF'),
    description: AppTranslations.ui('Convert PPTX and ODP slideshows to PDF.'),
    icon: LucideIcons.presentation,
    category: DocCategory.convert,
    extensions: slideTypes,
  ),
  DocToolSpec(
    id: 'pdf_to_ppt',
    title: AppTranslations.ui('PDF to Powerpoint'),
    description: AppTranslations.ui('Turn PDF pages into editable bullet slides.'),
    icon: LucideIcons.fileType2,
    category: DocCategory.convert,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'jpg_to_pdf',
    title: AppTranslations.ui('JPG to PDF'),
    description: AppTranslations.ui('Convert JPG, PNG, BMP, TIFF images to PDF.'),
    icon: LucideIcons.image,
    category: DocCategory.convert,
    extensions: imageTypes,
    multiple: true,
  ),
  DocToolSpec(
    id: 'pdf_to_jpg',
    title: AppTranslations.ui('PDF to JPG'),
    description: AppTranslations.ui('Convert PDF pages to images.'),
    icon: LucideIcons.fileDown,
    category: DocCategory.convert,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'extract_images',
    title: AppTranslations.ui('Extract PDF Images'),
    description: AppTranslations.ui('Scrape all images from a PDF file.'),
    icon: LucideIcons.copy,
    category: DocCategory.convert,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'openoffice_to_pdf',
    title: AppTranslations.ui('OpenOffice to PDF'),
    description: AppTranslations.ui('Convert ODT, ODS, ODP to PDF.'),
    icon: LucideIcons.fileUp,
    category: DocCategory.convert,
    extensions: ['odt', 'ods', 'odp'],
  ),
  DocToolSpec(
    id: 'edit_pdf',
    title: 'Edit PDF',
    description: AppTranslations.ui('Add text, shapes, and annotations to PDF.'),
    icon: LucideIcons.pencil,
    category: DocCategory.edit,
    extensions: pdfOnly,
    kind: DocToolKind.editor,
  ),
  DocToolSpec(
    id: 'ocr_pdf',
    title: 'OCR PDF',
    description: AppTranslations.ui('Make scanned PDFs searchable and selectable (Android / iOS).'),
    icon: LucideIcons.scan,
    category: DocCategory.edit,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'compress_pdf',
    title: 'Compress PDF',
    description: AppTranslations.ui('Reduce file size while maintaining quality.'),
    icon: LucideIcons.minimize2,
    category: DocCategory.edit,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'protect_pdf',
    title: 'Protect PDF',
    description: AppTranslations.ui('Encrypt your PDF with a password.'),
    icon: LucideIcons.lock,
    category: DocCategory.security,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'unlock_pdf',
    title: 'Unlock PDF',
    description: AppTranslations.ui('Remove password security from PDF.'),
    icon: LucideIcons.unlock,
    category: DocCategory.security,
    extensions: pdfOnly,
  ),
  DocToolSpec(
    id: 'sign_pdf',
    title: 'Sign PDF',
    description: AppTranslations.ui('Add your signature to documents (drawn or digital ID).'),
    icon: LucideIcons.penTool,
    category: DocCategory.security,
    extensions: pdfOnly,
    kind: DocToolKind.signer,
  ),
  DocToolSpec(
    id: 'ai_summary',
    title: AppTranslations.ui('AI Summary'),
    description: AppTranslations.ui('Get concise summaries using your configured AI model.'),
    icon: LucideIcons.sparkles,
    category: DocCategory.ai,
    extensions: summaryTypes,
  ),
  DocToolSpec(
    id: 'automata_solver',
    title: AppTranslations.ui('Automata Theory Solver'),
    description: AppTranslations.ui('DFA, NFA, Regex→NFA, NFA→DFA, DFA Minimize — all in one.'),
    icon: LucideIcons.network,
    category: DocCategory.automata,
    extensions: [],
    kind: DocToolKind.automata,
  ),
];

const categoryNames = <DocCategory, ({String label, String sub, Color color})>{
  DocCategory.organize: (
    label: 'Organize',
    sub: 'rearrange documents',
    color: DocInk.cyan
  ),
  DocCategory.convert: (
    label: 'Convert',
    sub: 'between formats',
    color: DocInk.blue
  ),
  DocCategory.edit: (
    label: AppTranslations.ui('Edit'),
    sub: 'change content',
    color: DocInk.purple
  ),
  DocCategory.security: (
    label: 'Security',
    sub: 'protect & sign',
    color: DocInk.orange
  ),
  DocCategory.ai: (
    label: AppTranslations.ui('AI Magic'),
    sub: 'understand documents',
    color: DocInk.green
  ),
  DocCategory.automata: (
    label: AppTranslations.ui('Automata Theory'),
    sub: 'formal language solver',
    color: DocInk.yellow
  ),
};
