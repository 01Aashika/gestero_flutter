package com.example.handsign_app

import android.content.Context
import android.os.Handler
import android.os.Looper

class RealTimeDetector(private val context: Context) {

    private var isRunning = false
    private var handler = Handler(Looper.getMainLooper())

    fun startDetection(callback: (String) -> Unit) {
        isRunning = true
        handler.post(object : Runnable {
            override fun run() {
                if (isRunning) {
                    callback("Hand Detected (Simulation)")
                    handler.postDelayed(this, 500)
                }
            }
        })
    }

    fun stopDetection() {
        isRunning = false
    }
}
