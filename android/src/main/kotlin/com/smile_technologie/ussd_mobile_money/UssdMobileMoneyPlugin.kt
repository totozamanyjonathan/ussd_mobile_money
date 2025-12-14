package com.smile_technologie.ussd_mobile_money

import android.content.Context
import android.content.Intent
import android.net.Uri
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** UssdMobileMoneyPlugin */
class UssdMobileMoneyPlugin :
    FlutterPlugin,
    MethodCallHandler {
    // The MethodChannel that will the communication between Flutter and native Android
    //
    // This local reference serves to register the plugin with the Flutter Engine and unregister it
    // when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "ussd_mobile_money")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: Result
    ) {
        if (call.method == "getPlatformVersion") {
            result.success("Android ${android.os.Build.VERSION.RELEASE}")
        } else if (call.method == "launchUssd") {
            val ussdCode = call.argument<String>("ussdCode")
            if (ussdCode != null) {
                launchUssd(context, ussdCode)
                result.success(null)
            } else {
                result.error("INVALID_ARGUMENT", "The ussdCode argument is required.", null)
            }
        } else {
            result.notImplemented()
        }
    }

    private fun launchUssd(context: Context, ussdCode: String) {
        try {
            val encoded = Uri.encode(ussdCode)
            val uri = Uri.parse("tel:$encoded")
            val intent = Intent(Intent.ACTION_CALL, uri)
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            context.startActivity(intent)
        }
        catch(e: SecurityException) {
            e.printStackTrace()
            // Fallback to dial if CALL permission is missing
            try {
                val encoded = Uri.encode(ussdCode)
                val uri = Uri.parse("tel:$encoded")
                val dialIntent = Intent(Intent.ACTION_DIAL, uri)
                dialIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                context.startActivity(dialIntent)
            } catch (ex: Exception) {
                ex.printStackTrace()
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
