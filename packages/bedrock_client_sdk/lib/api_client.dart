//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiClient {
  ApiClient({this.basePath = 'http://localhost', this.authentication,});

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
     _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType, {
    Future<void>? abortTrigger,
  }) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty ? '?${urlEncodedQueryParams.join('&')}' : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (
        body is MultipartFile && (contentType == null ||
        !contentType.toLowerCase().startsWith('multipart/form-data'))
      ) {
        final request = AbortableStreamedRequest(method, uri, abortTrigger: abortTrigger);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
          request.sink.add,
          onDone: request.sink.close,
          // ignore: avoid_types_on_closure_parameters
          onError: (Object error, StackTrace trace) => request.sink.close(),
          cancelOnError: true,
        );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = AbortableMultipartRequest(method, uri, abortTrigger: abortTrigger);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
        ? formParams
        : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      final request = AbortableRequest(method, uri, abortTrigger: abortTrigger);
      if (nullableHeaderParams != null) {
        request.headers.addAll(nullableHeaderParams);
      }
      if (msgBody is String && msgBody.isNotEmpty) {
        request.body = msgBody;
      } else if (msgBody is List<int> && msgBody.isNotEmpty) {
        request.bodyBytes = msgBody;
      } else if (msgBody is Map<String, String>) {
        request.bodyFields = msgBody;
      }
      final response = await _client.send(request);
      return Response.fromStream(response);
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }
  }

  Future<dynamic> deserializeAsync(String value, String targetType, {bool growable = false,}) async =>
    // ignore: deprecated_member_use_from_same_package
    deserialize(value, targetType, growable: growable);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(String value, String targetType, {bool growable = false,}) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType = targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
      ? value
      : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(dynamic value, String targetType, {bool growable = false,}) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'ABExperiment':
          return ABExperiment.fromJson(value);
        case 'ABExperimentRequest':
          return ABExperimentRequest.fromJson(value);
        case 'ABVariant':
          return ABVariant.fromJson(value);
        case 'ABVariantRequest':
          return ABVariantRequest.fromJson(value);
        case 'APIKey':
          return APIKey.fromJson(value);
        case 'APIKeyEnvironmentEnum':
          return APIKeyEnvironmentEnumTypeTransformer().decode(value);
        case 'APIKeyRequest':
          return APIKeyRequest.fromJson(value);
        case 'APIKeyStatusEnum':
          return APIKeyStatusEnumTypeTransformer().decode(value);
        case 'APIUsageLog':
          return APIUsageLog.fromJson(value);
        case 'Announcement':
          return Announcement.fromJson(value);
        case 'AnnouncementTypeEnum':
          return AnnouncementTypeEnumTypeTransformer().decode(value);
        case 'AuditLog':
          return AuditLog.fromJson(value);
        case 'AutomationAction':
          return AutomationAction.fromJson(value);
        case 'AutomationActionRequest':
          return AutomationActionRequest.fromJson(value);
        case 'AutomationWorkflow':
          return AutomationWorkflow.fromJson(value);
        case 'AutomationWorkflowRequest':
          return AutomationWorkflowRequest.fromJson(value);
        case 'BugReport':
          return BugReport.fromJson(value);
        case 'BugReportRequest':
          return BugReportRequest.fromJson(value);
        case 'CustomDomain':
          return CustomDomain.fromJson(value);
        case 'CustomDomainRequest':
          return CustomDomainRequest.fromJson(value);
        case 'CustomDomainStatusEnum':
          return CustomDomainStatusEnumTypeTransformer().decode(value);
        case 'CustomRole':
          return CustomRole.fromJson(value);
        case 'CustomRoleRequest':
          return CustomRoleRequest.fromJson(value);
        case 'CustomizationCategory':
          return CustomizationCategory.fromJson(value);
        case 'CustomizationCategoryRequest':
          return CustomizationCategoryRequest.fromJson(value);
        case 'CustomizationOption':
          return CustomizationOption.fromJson(value);
        case 'CustomizationOptionRequest':
          return CustomizationOptionRequest.fromJson(value);
        case 'DeliveryStatusEnum':
          return DeliveryStatusEnumTypeTransformer().decode(value);
        case 'Department':
          return Department.fromJson(value);
        case 'DepartmentRequest':
          return DepartmentRequest.fromJson(value);
        case 'EcosystemArticle':
          return EcosystemArticle.fromJson(value);
        case 'EcosystemArticleCategoryEnum':
          return EcosystemArticleCategoryEnumTypeTransformer().decode(value);
        case 'EmailAttachment':
          return EmailAttachment.fromJson(value);
        case 'EmailAttachmentRequest':
          return EmailAttachmentRequest.fromJson(value);
        case 'ErrorCorrectionEnum':
          return ErrorCorrectionEnumTypeTransformer().decode(value);
        case 'Feedback':
          return Feedback.fromJson(value);
        case 'FeedbackRequest':
          return FeedbackRequest.fromJson(value);
        case 'GatewayRequestLog':
          return GatewayRequestLog.fromJson(value);
        case 'GatewayRequestLogRequest':
          return GatewayRequestLogRequest.fromJson(value);
        case 'ImageFormatEnum':
          return ImageFormatEnumTypeTransformer().decode(value);
        case 'Incident':
          return Incident.fromJson(value);
        case 'IncidentStatusEnum':
          return IncidentStatusEnumTypeTransformer().decode(value);
        case 'InstalledApp':
          return InstalledApp.fromJson(value);
        case 'InstalledAppRequest':
          return InstalledAppRequest.fromJson(value);
        case 'IntegrationApp':
          return IntegrationApp.fromJson(value);
        case 'IntegrationAppOauthUrl':
          return IntegrationAppOauthUrl.fromJson(value);
        case 'IntegrationAppRequest':
          return IntegrationAppRequest.fromJson(value);
        case 'InvitationStatusEnum':
          return InvitationStatusEnumTypeTransformer().decode(value);
        case 'LeenksWorkspace':
          return LeenksWorkspace.fromJson(value);
        case 'LeenksWorkspaceRequest':
          return LeenksWorkspaceRequest.fromJson(value);
        case 'MarketingIntegration':
          return MarketingIntegration.fromJson(value);
        case 'MarketingIntegrationRequest':
          return MarketingIntegrationRequest.fromJson(value);
        case 'Notification':
          return Notification.fromJson(value);
        case 'NotificationRequest':
          return NotificationRequest.fromJson(value);
        case 'NotificationTypeEnum':
          return NotificationTypeEnumTypeTransformer().decode(value);
        case 'Organization':
          return Organization.fromJson(value);
        case 'OrganizationRequest':
          return OrganizationRequest.fromJson(value);
        case 'OutfitCategory':
          return OutfitCategory.fromJson(value);
        case 'OutfitCategoryRequest':
          return OutfitCategoryRequest.fromJson(value);
        case 'PaginatedABExperimentList':
          return PaginatedABExperimentList.fromJson(value);
        case 'PaginatedAPIUsageLogList':
          return PaginatedAPIUsageLogList.fromJson(value);
        case 'PaginatedAnnouncementList':
          return PaginatedAnnouncementList.fromJson(value);
        case 'PaginatedAuditLogList':
          return PaginatedAuditLogList.fromJson(value);
        case 'PaginatedAutomationWorkflowList':
          return PaginatedAutomationWorkflowList.fromJson(value);
        case 'PaginatedBugReportList':
          return PaginatedBugReportList.fromJson(value);
        case 'PaginatedCustomDomainList':
          return PaginatedCustomDomainList.fromJson(value);
        case 'PaginatedCustomRoleList':
          return PaginatedCustomRoleList.fromJson(value);
        case 'PaginatedCustomizationCategoryList':
          return PaginatedCustomizationCategoryList.fromJson(value);
        case 'PaginatedCustomizationOptionList':
          return PaginatedCustomizationOptionList.fromJson(value);
        case 'PaginatedDepartmentList':
          return PaginatedDepartmentList.fromJson(value);
        case 'PaginatedEcosystemArticleList':
          return PaginatedEcosystemArticleList.fromJson(value);
        case 'PaginatedFeedbackList':
          return PaginatedFeedbackList.fromJson(value);
        case 'PaginatedGatewayRequestLogList':
          return PaginatedGatewayRequestLogList.fromJson(value);
        case 'PaginatedIncidentList':
          return PaginatedIncidentList.fromJson(value);
        case 'PaginatedInstalledAppList':
          return PaginatedInstalledAppList.fromJson(value);
        case 'PaginatedIntegrationAppList':
          return PaginatedIntegrationAppList.fromJson(value);
        case 'PaginatedLeenksWorkspaceList':
          return PaginatedLeenksWorkspaceList.fromJson(value);
        case 'PaginatedMarketingIntegrationList':
          return PaginatedMarketingIntegrationList.fromJson(value);
        case 'PaginatedNotificationList':
          return PaginatedNotificationList.fromJson(value);
        case 'PaginatedOrganizationList':
          return PaginatedOrganizationList.fromJson(value);
        case 'PaginatedOutfitCategoryList':
          return PaginatedOutfitCategoryList.fromJson(value);
        case 'PaginatedProjectList':
          return PaginatedProjectList.fromJson(value);
        case 'PaginatedQRCodeList':
          return PaginatedQRCodeList.fromJson(value);
        case 'PaginatedSecretItemList':
          return PaginatedSecretItemList.fromJson(value);
        case 'PaginatedSmartLinkList':
          return PaginatedSmartLinkList.fromJson(value);
        case 'PaginatedSmartRedirectRuleList':
          return PaginatedSmartRedirectRuleList.fromJson(value);
        case 'PaginatedSupportCategoryList':
          return PaginatedSupportCategoryList.fromJson(value);
        case 'PaginatedSupportTicketList':
          return PaginatedSupportTicketList.fromJson(value);
        case 'PaginatedUserDeviceSessionList':
          return PaginatedUserDeviceSessionList.fromJson(value);
        case 'PaginatedWebhookLogList':
          return PaginatedWebhookLogList.fromJson(value);
        case 'PaginatedWorkspaceBrandingList':
          return PaginatedWorkspaceBrandingList.fromJson(value);
        case 'PaginatedWorkspaceInvitationList':
          return PaginatedWorkspaceInvitationList.fromJson(value);
        case 'PaginatedWorkspaceMemberList':
          return PaginatedWorkspaceMemberList.fromJson(value);
        case 'PatchedABExperimentRequest':
          return PatchedABExperimentRequest.fromJson(value);
        case 'PatchedAPIKeyRequest':
          return PatchedAPIKeyRequest.fromJson(value);
        case 'PatchedAutomationWorkflowRequest':
          return PatchedAutomationWorkflowRequest.fromJson(value);
        case 'PatchedBugReportRequest':
          return PatchedBugReportRequest.fromJson(value);
        case 'PatchedCustomDomainRequest':
          return PatchedCustomDomainRequest.fromJson(value);
        case 'PatchedCustomRoleRequest':
          return PatchedCustomRoleRequest.fromJson(value);
        case 'PatchedCustomizationCategoryRequest':
          return PatchedCustomizationCategoryRequest.fromJson(value);
        case 'PatchedCustomizationOptionRequest':
          return PatchedCustomizationOptionRequest.fromJson(value);
        case 'PatchedDepartmentRequest':
          return PatchedDepartmentRequest.fromJson(value);
        case 'PatchedFeedbackRequest':
          return PatchedFeedbackRequest.fromJson(value);
        case 'PatchedInstalledAppRequest':
          return PatchedInstalledAppRequest.fromJson(value);
        case 'PatchedLeenksWorkspaceRequest':
          return PatchedLeenksWorkspaceRequest.fromJson(value);
        case 'PatchedMarketingIntegrationRequest':
          return PatchedMarketingIntegrationRequest.fromJson(value);
        case 'PatchedNotificationRequest':
          return PatchedNotificationRequest.fromJson(value);
        case 'PatchedOrganizationRequest':
          return PatchedOrganizationRequest.fromJson(value);
        case 'PatchedOutfitCategoryRequest':
          return PatchedOutfitCategoryRequest.fromJson(value);
        case 'PatchedProjectRequest':
          return PatchedProjectRequest.fromJson(value);
        case 'PatchedQRCodeRequest':
          return PatchedQRCodeRequest.fromJson(value);
        case 'PatchedSecretItemRequest':
          return PatchedSecretItemRequest.fromJson(value);
        case 'PatchedSmartLinkRequest':
          return PatchedSmartLinkRequest.fromJson(value);
        case 'PatchedSmartRedirectRuleRequest':
          return PatchedSmartRedirectRuleRequest.fromJson(value);
        case 'PatchedSmartRedirectRuleRequestDestinationUrl':
          return PatchedSmartRedirectRuleRequestDestinationUrl.fromJson(value);
        case 'PatchedSupportCategoryRequest':
          return PatchedSupportCategoryRequest.fromJson(value);
        case 'PatchedSupportTicketRequest':
          return PatchedSupportTicketRequest.fromJson(value);
        case 'PatchedSupportTicketRequestCustomerEmail':
          return PatchedSupportTicketRequestCustomerEmail.fromJson(value);
        case 'PatchedUserDeviceSessionRequest':
          return PatchedUserDeviceSessionRequest.fromJson(value);
        case 'PatchedWebhookEndpointRequest':
          return PatchedWebhookEndpointRequest.fromJson(value);
        case 'PatchedWorkspaceBrandingRequest':
          return PatchedWorkspaceBrandingRequest.fromJson(value);
        case 'PatchedWorkspaceInvitationRequest':
          return PatchedWorkspaceInvitationRequest.fromJson(value);
        case 'PatchedWorkspaceMemberRequest':
          return PatchedWorkspaceMemberRequest.fromJson(value);
        case 'PriorityEnum':
          return PriorityEnumTypeTransformer().decode(value);
        case 'Project':
          return Project.fromJson(value);
        case 'ProjectEnvironmentEnum':
          return ProjectEnvironmentEnumTypeTransformer().decode(value);
        case 'ProjectRequest':
          return ProjectRequest.fromJson(value);
        case 'QRCode':
          return QRCode.fromJson(value);
        case 'QRCodeRequest':
          return QRCodeRequest.fromJson(value);
        case 'Register':
          return Register.fromJson(value);
        case 'RegisterRequest':
          return RegisterRequest.fromJson(value);
        case 'RoleEnum':
          return RoleEnumTypeTransformer().decode(value);
        case 'SafetyStatusEnum':
          return SafetyStatusEnumTypeTransformer().decode(value);
        case 'SecretItem':
          return SecretItem.fromJson(value);
        case 'SecretItemRequest':
          return SecretItemRequest.fromJson(value);
        case 'SenderTypeEnum':
          return SenderTypeEnumTypeTransformer().decode(value);
        case 'SeverityEnum':
          return SeverityEnumTypeTransformer().decode(value);
        case 'SmartLink':
          return SmartLink.fromJson(value);
        case 'SmartLinkRequest':
          return SmartLinkRequest.fromJson(value);
        case 'SmartLinkStatusEnum':
          return SmartLinkStatusEnumTypeTransformer().decode(value);
        case 'SmartRedirectRule':
          return SmartRedirectRule.fromJson(value);
        case 'SmartRedirectRuleRequest':
          return SmartRedirectRuleRequest.fromJson(value);
        case 'SourceEnum':
          return SourceEnumTypeTransformer().decode(value);
        case 'SslStatusEnum':
          return SslStatusEnumTypeTransformer().decode(value);
        case 'Status3aeEnum':
          return Status3aeEnumTypeTransformer().decode(value);
        case 'SupportCategory':
          return SupportCategory.fromJson(value);
        case 'SupportCategoryRequest':
          return SupportCategoryRequest.fromJson(value);
        case 'SupportMessage':
          return SupportMessage.fromJson(value);
        case 'SupportMessageRequest':
          return SupportMessageRequest.fromJson(value);
        case 'SupportTicket':
          return SupportTicket.fromJson(value);
        case 'SupportTicketCategoryEnum':
          return SupportTicketCategoryEnumTypeTransformer().decode(value);
        case 'SupportTicketRequest':
          return SupportTicketRequest.fromJson(value);
        case 'SupportTicketStatusEnum':
          return SupportTicketStatusEnumTypeTransformer().decode(value);
        case 'TokenObtainPair':
          return TokenObtainPair.fromJson(value);
        case 'TokenObtainPairRequest':
          return TokenObtainPairRequest.fromJson(value);
        case 'TokenRefresh':
          return TokenRefresh.fromJson(value);
        case 'TokenRefreshRequest':
          return TokenRefreshRequest.fromJson(value);
        case 'UserDeviceSession':
          return UserDeviceSession.fromJson(value);
        case 'UserDeviceSessionRequest':
          return UserDeviceSessionRequest.fromJson(value);
        case 'VerificationMethodEnum':
          return VerificationMethodEnumTypeTransformer().decode(value);
        case 'WebhookEndpoint':
          return WebhookEndpoint.fromJson(value);
        case 'WebhookEndpointRequest':
          return WebhookEndpointRequest.fromJson(value);
        case 'WebhookEndpointStatusEnum':
          return WebhookEndpointStatusEnumTypeTransformer().decode(value);
        case 'WebhookLog':
          return WebhookLog.fromJson(value);
        case 'WorkspaceBranding':
          return WorkspaceBranding.fromJson(value);
        case 'WorkspaceBrandingRequest':
          return WorkspaceBrandingRequest.fromJson(value);
        case 'WorkspaceInvitation':
          return WorkspaceInvitation.fromJson(value);
        case 'WorkspaceInvitationRequest':
          return WorkspaceInvitationRequest.fromJson(value);
        case 'WorkspaceMember':
          return WorkspaceMember.fromJson(value);
        case 'WorkspaceMemberRequest':
          return WorkspaceMemberRequest.fromJson(value);
        default:
          dynamic match;
          if (value is List && (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toList(growable: growable);
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toSet();
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,)),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(HttpStatus.internalServerError, 'Exception during deserialization.', error, trace,);
    }
    throw ApiException(HttpStatus.internalServerError, 'Could not find a suitable class for deserialization',);
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : ApiClient.fromJson(
        json.decode(message.json),
        targetType,
        growable: message.growable,
      );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async => value == null ? '' : json.encode(value);
