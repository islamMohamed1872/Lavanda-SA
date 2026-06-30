class PaymentGatewayModel {
  final String id;
  final String title;
  final String? description;
  final int order;
  final bool enabled;

  final String methodTitle;
  final String methodDescription;
  final List<String> methodSupports;

  final bool needsSetup;
  final String? settingsUrl;
  final String? connectionUrl;

  PaymentGatewayModel({
    required this.id,
    required this.title,
    required this.description,
    required this.order,
    required this.enabled,
    required this.methodTitle,
    required this.methodDescription,
    required this.methodSupports,
    required this.needsSetup,
    required this.settingsUrl,
    required this.connectionUrl,
  });

  factory PaymentGatewayModel.fromJson(Map<String, dynamic> json) {
    return PaymentGatewayModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      order: json['order'] ?? 0,
      enabled: json['enabled'] ?? false,
      methodTitle: json['method_title'] ?? '',
      methodDescription: json['method_description'] ?? '',
      methodSupports: List<String>.from(
        json['method_supports'] ?? [],
      ),
      needsSetup: json['needs_setup'] ?? false,
      settingsUrl: json['settings_url'],
      connectionUrl: json['connection_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "order": order,
      "enabled": enabled,
      "method_title": methodTitle,
      "method_description": methodDescription,
      "method_supports": methodSupports,
      "needs_setup": needsSetup,
      "settings_url": settingsUrl,
      "connection_url": connectionUrl,
    };
  }
}
