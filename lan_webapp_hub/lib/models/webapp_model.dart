import 'package:flutter/material.dart';

/// Represents a local web application that can be accessed via LAN.
class WebApp {
  /// Unique identifier for the web app
  final String id;
  
  /// Display name of the web app
  final String name;
  
  /// Port number the web app is running on
  final int port;
  
  /// Material icon name for display
  final IconData icon;
  
  /// Short description of the web app
  final String description;
  
  /// Primary color for the app card
  final Color color;
  
  /// Secondary/gradient color (optional)
  final Color? gradientColor;

  /// Whether this is an external link (not based on IP:port)
  final bool isExternal;

  /// External URL for external links (used when isExternal is true)
  final String? externalUrl;

  const WebApp({
    required this.id,
    required this.name,
    required this.port,
    required this.icon,
    required this.description,
    required this.color,
    this.gradientColor,
    this.isExternal = false,
    this.externalUrl,
  });

  /// Generates the full URL for the web app given a base IP address
  /// For apps with externalUrl, returns that URL instead of IP:port
  String getUrl(String baseIp) {
    // If externalUrl is set, use it (for embedded content like Looker Studio)
    if (externalUrl != null && externalUrl!.isNotEmpty) {
      return externalUrl!;
    }
    return 'http://$baseIp:$port';
  }

  /// Creates a copy of this WebApp with modified properties
  WebApp copyWith({
    String? id,
    String? name,
    int? port,
    IconData? icon,
    String? description,
    Color? color,
    Color? gradientColor,
    bool? isExternal,
    String? externalUrl,
  }) {
    return WebApp(
      id: id ?? this.id,
      name: name ?? this.name,
      port: port ?? this.port,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      color: color ?? this.color,
      gradientColor: gradientColor ?? this.gradientColor,
      isExternal: isExternal ?? this.isExternal,
      externalUrl: externalUrl ?? this.externalUrl,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebApp && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'WebApp(id: $id, name: $name, port: $port, isExternal: $isExternal)';
  }
}

