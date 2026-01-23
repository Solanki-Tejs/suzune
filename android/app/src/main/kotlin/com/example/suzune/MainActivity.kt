package com.example.suzune

import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.chaquo.python.Python
import com.chaquo.python.android.AndroidPlatform
import kotlin.concurrent.thread

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.suzune/python"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        if (!Python.isStarted()) {
            Python.start(AndroidPlatform(this))
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->

                // val query = call.argument<String>("query") ?: ""

                thread {
                    try {
                        val py = Python.getInstance()
                        val module = py.getModule("data")

                        val output = when (call.method) {
       
                            "exprole" ->                    
                                module.callAttr("exprole")
                        
                            else -> null
                        }

                        Handler(Looper.getMainLooper()).post {
                            if (output != null)
                                result.success(output.toString())
                            else
                                result.notImplemented()
                        }

                    } catch (e: Exception) {
                        Handler(Looper.getMainLooper()).post {
                            result.error("PY_ERROR", e.message, null)
                        }
                    }
                }
            }
    }
}
