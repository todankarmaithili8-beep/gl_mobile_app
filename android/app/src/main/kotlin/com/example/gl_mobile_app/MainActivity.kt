
package com.example.gl_mobile_app

import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.example.gl_mobile_app/document"
    private val executor = Executors.newSingleThreadExecutor()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            if (call.method == "openDocument") {
                val documentUrl = call.argument<String>("url")
                val fileName = call.argument<String>("fileName")
                val mimeType = call.argument<String>("mimeType")

                if (documentUrl.isNullOrEmpty() ||
                    fileName.isNullOrEmpty() ||
                    mimeType.isNullOrEmpty()
                ) {
                    result.error("INVALID_ARGUMENT", "Invalid document details", null)
                    return@setMethodCallHandler
                }

                executor.execute {
                    try {
                        val connection =
                            URL(documentUrl).openConnection() as HttpURLConnection

                        connection.connectTimeout = 30000
                        connection.readTimeout = 60000
                        connection.requestMethod = "GET"
                        connection.connect()

                        if (connection.responseCode !in 200..299) {
                            throw Exception("Download failed: ${connection.responseCode}")
                        }

                        val directory = File(cacheDir, "documents")
                        if (!directory.exists()) {
                            directory.mkdirs()
                        }

                        val file = File(directory, fileName)

                        connection.inputStream.use { input ->
                            file.outputStream().use { output ->
                                input.copyTo(output)
                            }
                        }

                        connection.disconnect()

                        val contentUri: Uri = FileProvider.getUriForFile(
                            this,
                            "$packageName.fileprovider",
                            file
                        )

                        Handler(Looper.getMainLooper()).post {
                            try {
                                val intent = Intent(Intent.ACTION_VIEW).apply {
                                    setDataAndType(contentUri, mimeType)
                                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                                }

                                startActivity(intent)
                                result.success(true)

                            } catch (e: Exception) {
                                result.error(
                                    "OPEN_ERROR",
                                    e.message,
                                    null
                                )
                            }
                        }

                    } catch (e: Exception) {
                        Handler(Looper.getMainLooper()).post {
                            result.error(
                                "DOWNLOAD_ERROR",
                                e.message,
                                null
                            )
                        }
                    }
                }
            } else {
                result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        executor.shutdown()
        super.onDestroy()
    }
}
