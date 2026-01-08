import 'package:flutter/material.dart';
import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';
import '../../../core/network/local/cachHelper.dart';

class AttachmentsComponent extends StatelessWidget {
  final List<dynamic> attachments;

  const AttachmentsComponent({super.key, required this.attachments});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CacheHelper.getData(key: "isDarkMode")? myBlack : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: myGold.withOpacity(0.6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title row
            Row(
              children: [
                Icon(Icons.attach_file, color: myBlack.withOpacity(0.7)),
                const SizedBox(width: 8),
                Text(
                  localizer.translate("attachments"),
                  style:Theme.of(context).textTheme.bodyLarge,
                )
              ],
            ),
            const SizedBox(height: 14),
            // If empty
            if (attachments.isEmpty)
              Text(
                localizer.translate("no_attachments"),
                style: TextStyle(color: Colors.grey[600]),
              ),

            // If not empty
            if (attachments.isNotEmpty)
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: attachments.map((att) {
                  final mime = att.mimeType ?? "";
                  final url = att.url ?? "";
                  final fileName = att.fileName ?? "";

                  if (mime.startsWith("image/")) {
                    return _buildImage(url);
                  } else if (mime == "application/pdf") {
                    return _buildPdf(fileName, url);
                  } else {
                    return _buildFileOther(fileName);
                  }
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  // Preview IMAGE
  Widget _buildImage(String url) {
    return Container(
      width: 95,
      height: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Preview PDF
  Widget _buildPdf(String fileName, String url) {
    return GestureDetector(
      onTap: () {
        // TODO: open pdf viewer
      },
      child: Container(
        width: 95,
        height: 95,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: myGold1,
          border: Border.all(color: myGold.withOpacity(0.6)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 32),
            const SizedBox(height: 4),
            Text(
              fileName.length > 12
                  ? "${fileName.substring(0, 10)}..."
                  : fileName,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }

  // Other file types
  Widget _buildFileOther(String fileName) {
    return Container(
      width: 95,
      height: 95,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.insert_drive_file, size: 32, color: Colors.black54),
          const SizedBox(height: 4),
          Text(
            fileName.length > 12
                ? "${fileName.substring(0, 10)}..."
                : fileName,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
