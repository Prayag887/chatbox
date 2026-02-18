// This is a generated file - do not edit.
//
// Generated from chat.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class ChatMessage_Type extends $pb.ProtobufEnum {
  static const ChatMessage_Type TEXT =
      ChatMessage_Type._(0, _omitEnumNames ? '' : 'TEXT');
  static const ChatMessage_Type IMAGE =
      ChatMessage_Type._(1, _omitEnumNames ? '' : 'IMAGE');
  static const ChatMessage_Type SYSTEM =
      ChatMessage_Type._(2, _omitEnumNames ? '' : 'SYSTEM');

  static const $core.List<ChatMessage_Type> values = <ChatMessage_Type>[
    TEXT,
    IMAGE,
    SYSTEM,
  ];

  static final $core.List<ChatMessage_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ChatMessage_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChatMessage_Type._(super.value, super.name);
}

/// Optional: For later use with read receipts
class ChatMessage_Status extends $pb.ProtobufEnum {
  static const ChatMessage_Status SENDING =
      ChatMessage_Status._(0, _omitEnumNames ? '' : 'SENDING');
  static const ChatMessage_Status SENT =
      ChatMessage_Status._(1, _omitEnumNames ? '' : 'SENT');
  static const ChatMessage_Status DELIVERED =
      ChatMessage_Status._(2, _omitEnumNames ? '' : 'DELIVERED');
  static const ChatMessage_Status READ =
      ChatMessage_Status._(3, _omitEnumNames ? '' : 'READ');
  static const ChatMessage_Status FAILED =
      ChatMessage_Status._(4, _omitEnumNames ? '' : 'FAILED');

  static const $core.List<ChatMessage_Status> values = <ChatMessage_Status>[
    SENDING,
    SENT,
    DELIVERED,
    READ,
    FAILED,
  ];

  static final $core.List<ChatMessage_Status?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ChatMessage_Status? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChatMessage_Status._(super.value, super.name);
}

class MessageAck_AckType extends $pb.ProtobufEnum {
  static const MessageAck_AckType DELIVERED =
      MessageAck_AckType._(0, _omitEnumNames ? '' : 'DELIVERED');
  static const MessageAck_AckType READ =
      MessageAck_AckType._(1, _omitEnumNames ? '' : 'READ');

  static const $core.List<MessageAck_AckType> values = <MessageAck_AckType>[
    DELIVERED,
    READ,
  ];

  static final $core.List<MessageAck_AckType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static MessageAck_AckType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MessageAck_AckType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
