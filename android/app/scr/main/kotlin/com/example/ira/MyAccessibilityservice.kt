package com.example.ira

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo

class MyAccessibilityService : AccessibilityService() {

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        // یہاں سے پورے موبائل کا hold آئے گا
        // جب کوئی غلط ویڈیو یا غلط کنٹینٹ کھلے گا تو یہاں سے اس کو روکا جائے گا
        val node: AccessibilityNodeInfo? = rootInActiveWindow
        if (node != null) {
            // Screen blank کرنے اور Back / Home صرف رکھنے کا کام یہیں سے ہو گا
        }
    }

    override fun onInterrupt() {
    }
}
