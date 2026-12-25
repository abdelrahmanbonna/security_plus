log(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Security Plus Demo'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Security Checks', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              _buildSecurityItem(
                label: 'Is Rooted',
                value: _isRooted,
                onTap: isRooted,
              ),
              const SizedBox(height: 8),
              
              _buildSecurityItem(
                label: 'Is on External Storage',
                value: _isExtStorage,
                onTap: isExtStorage,
              ),
              const SizedBox(height: 8),
              
              _buildSecurityItem(
                label: 'Is Emulator',
                value: _isEmulator,
                onTap: isEmulator,
              ),
              const SizedBox(height: 8),
              
              _buildSecurityItem(
                label: 'Is Development Mode Enabled',
                value: _isDev,
                onTap: isDevelopment,
              ),
              const SizedBox(height: 8),
              
              _buildSecurityItem(
                label: 'Is Mock Location Enabled',
                value: _isMockLocationEnabled,
                onTap: isMockLocationEnabled,
              ),
              const SizedBox(height: 8),
              
              _buildSecurityItem(
                label: 'Is Frida/BusyBox Detected',
                value: _isFridaBusyBox,
                onTap: isFridaBusyBoxCheck,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecurityItem({
    required String label,
    required bool value,
    required Future<void> Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: value ? Colors.green.shade100 : Colors.red.shade100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: value ? Colors.green.shade400 : Colors.red.shade400,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              value ? Icons.security : Icons.warning,
              color: value ? Colors.green.shade900 : Colors.red.shade900,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: value ? Colors.green.shade900 : Colors.red.shade900,
                ),
              ),
            ),
            Icon(
              value ? Icons.check_circle : Icons.error,
              color: value ? Colors.green.shade900 : Colors.red.shade900,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}