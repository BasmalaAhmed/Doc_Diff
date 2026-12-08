import 'package:doc_diff_app/core/utils/app_colors.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PdfUploadArea extends StatefulWidget {
  const PdfUploadArea({
    super.key,
    required this.onChoose,
    this.fileName,
    required this.onRemove,
    this.fileSize,
  });
  final VoidCallback onChoose;
  final VoidCallback onRemove;
  final String? fileName;
  final String? fileSize;

  @override
  State<PdfUploadArea> createState() => _PdfUploadAreaState();
}

class _PdfUploadAreaState extends State<PdfUploadArea> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    if (widget.fileName != null) {
      return Container(
        height: 96,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.fileCardBackground,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.pdfIconBackground,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.picture_as_pdf_outlined,
                color: AppColors.pdfIcon,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.fileName!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    widget.fileSize ?? '',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: widget.onChoose,
              icon: const Icon(Icons.refresh),
              tooltip: 'Replace file',
            ),
            IconButton(
              onPressed: widget.onRemove,
              icon: const Icon(Icons.close),
              tooltip: 'Remove file',
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: widget.onChoose,
      child: MouseRegion(
        onEnter: (_) => setState(() => isHovered = true),
        onExit: (_) => setState(() => isHovered = false),
        cursor: SystemMouseCursors.click,
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            color: isHovered ? AppColors.primary : AppColors.border,
            strokeWidth: isHovered ? 2 : 1.5,
            dashPattern: [3, 3],
            radius: const Radius.circular(9),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: double.infinity,
            height: 222,
            color: isHovered ? AppColors.primaryHover : Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: ShapeDecoration(
                    shape: CircleBorder(),
                    color: AppColors.primaryLight,
                  ),
                  child: FaIcon(
                    FontAwesomeIcons.upload,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Choose PDF file',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'PDF only · Up to 50 MB',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
