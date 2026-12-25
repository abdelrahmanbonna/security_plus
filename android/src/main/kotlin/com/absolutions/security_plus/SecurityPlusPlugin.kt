    } catch (e: Exception) {
            true
        }
    }

    private fun checkSuspiciousFiles(): Boolean {
        val suspiciousFiles = arrayOf(
            "/system/bin/su",
            "/system/xbin/su",
            "/system/sd/xbin/su",
            "/data/local/tmp/su",
            "/data/local/bin/su",
            "/data/local/app-arm64/su",
            "/data/local/app-arm64/xbin/su",
            "/data/local/bin/magisk",
            "/data/local/app-arm64/bin/magisk",
            "/data/local/tmp/magisk",
            "/data/local/app-arm64/tmp/magisk",
        )

        for (file in suspiciousFiles) {
            val f = File(file)
            if (f.exists()) {
                println("[SecurityPlus] Suspicious file found at: $file")
                return true
            }
        }
        return false
    }

    private fun checkSuPaths(): Boolean {
        val paths = arrayOf(
            "/system/bin",
            "/system/sbin",
            "/system/xbin",
            "/data/local/tmp",
            "/data/local/app-arm64",
            "/data/local/bin",
        )

        for (path in paths) {
            if (File(path).exists()) {
                val pathContent = File(path).listFiles()?.map { it.name } ?: emptyList()
                if (pathContent.any { it.contains("su") }) {
                    println("[SecurityPlus] Su path found at: $path")
                    return true
                }
            }
        }
        return false
    }

    private fun isSuperuserAppInstalled(): Boolean {
        val superuserPackages = arrayOf(
            "eu.chainfire.supersu",
            "com.thefreedesktop.mageddon",
            "com.topjohnwu.magisk",
            "com.koushikdutta.superuser",
            "com.dimonvideo.luckysuper",
            "com.ikdev.lucky",
            "com.silicoid.androidx",
            "com.silicoid.android",
        )

        val packageManager = context.packageManager
        for (pkg in superuserPackages) {
            try {
                packageManager.getPackageInfo(pkg, 0)
                println("[SecurityPlus] Superuser app installed: $pkg")
                return true
            } catch (e: PackageManager.NameNotFoundException) {
                // Ignore
            }
        }
        return false
    }

    private fun isOnExternalStorage(context: Context): Boolean {
        return context.externalStorageDirectory != null
    }

    private fun developmentModeCheck(context: Context): Boolean {
        return BuildConfig.DEBUG
    }

    private fun isMockLocationEnabled(context: Context): Boolean {
        val locationManager = context.getSystemService(Context.LOCATION_SERVICE) as LocationManager
        return locationManager.isProviderEnabled(LocationManager.MOCK_PROVIDER)
    }
}