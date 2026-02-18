// This is a generated file - do not edit.
//
// Generated from chat.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use chatMessageDescriptor instead')
const ChatMessage$json = {
  '1': 'ChatMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'sender_id', '3': 2, '4': 1, '5': 9, '10': 'senderId'},
    {'1': 'receiver_id', '3': 3, '4': 1, '5': 9, '10': 'receiverId'},
    {'1': 'content', '3': 4, '4': 1, '5': 9, '10': 'content'},
    {'1': 'timestamp', '3': 5, '4': 1, '5': 3, '10': 'timestamp'},
    {
      '1': 'type',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.chat.ChatMessage.Type',
      '10': 'type'
    },
    {
      '1': 'status',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.chat.ChatMessage.Status',
      '10': 'status'
    },
  ],
  '4': [ChatMessage_Type$json, ChatMessage_Status$json],
};

@$core.Deprecated('Use chatMessageDescriptor instead')
const ChatMessage_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'TEXT', '2': 0},
    {'1': 'IMAGE', '2': 1},
    {'1': 'SYSTEM', '2': 2},
  ],
};

@$core.Deprecated('Use chatMessageDescriptor instead')
const ChatMessage_Status$json = {
  '1': 'Status',
  '2': [
    {'1': 'SENDING', '2': 0},
    {'1': 'SENT', '2': 1},
    {'1': 'DELIVERED', '2': 2},
    {'1': 'READ', '2': 3},
    {'1': 'FAILED', '2': 4},
  ],
};

/// Descriptor for `ChatMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List chatMessageDescriptor = $convert.base64Decode(
    'CgtDaGF0TWVzc2FnZRIOCgJpZBgBIAEoCVICaWQSGwoJc2VuZGVyX2lkGAIgASgJUghzZW5kZX'
    'JJZBIfCgtyZWNlaXZlcl9pZBgDIAEoCVIKcmVjZWl2ZXJJZBIYCgdjb250ZW50GAQgASgJUgdj'
    'b250ZW50EhwKCXRpbWVzdGFtcBgFIAEoA1IJdGltZXN0YW1wEioKBHR5cGUYBiABKA4yFi5jaG'
    'F0LkNoYXRNZXNzYWdlLlR5cGVSBHR5cGUSMAoGc3RhdHVzGAcgASgOMhguY2hhdC5DaGF0TWVz'
    'c2FnZS5TdGF0dXNSBnN0YXR1cyInCgRUeXBlEggKBFRFWFQQABIJCgVJTUFHRRABEgoKBlNZU1'
    'RFTRACIkQKBlN0YXR1cxILCgdTRU5ESU5HEAASCAoEU0VOVBABEg0KCURFTElWRVJFRBACEggK'
    'BFJFQUQQAxIKCgZGQUlMRUQQBA==');

@$core.Deprecated('Use messageAckDescriptor instead')
const MessageAck$json = {
  '1': 'MessageAck',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'sender_id', '3': 2, '4': 1, '5': 9, '10': 'senderId'},
    {'1': 'receiver_id', '3': 3, '4': 1, '5': 9, '10': 'receiverId'},
    {'1': 'timestamp', '3': 4, '4': 1, '5': 3, '10': 'timestamp'},
    {
      '1': 'type',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.chat.MessageAck.AckType',
      '10': 'type'
    },
  ],
  '4': [MessageAck_AckType$json],
};

@$core.Deprecated('Use messageAckDescriptor instead')
const MessageAck_AckType$json = {
  '1': 'AckType',
  '2': [
    {'1': 'DELIVERED', '2': 0},
    {'1': 'READ', '2': 1},
  ],
};

/// Descriptor for `MessageAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List messageAckDescriptor = $convert.base64Decode(
    'CgpNZXNzYWdlQWNrEh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZBIbCglzZW5kZXJfaW'
    'QYAiABKAlSCHNlbmRlcklkEh8KC3JlY2VpdmVyX2lkGAMgASgJUgpyZWNlaXZlcklkEhwKCXRp'
    'bWVzdGFtcBgEIAEoA1IJdGltZXN0YW1wEiwKBHR5cGUYBSABKA4yGC5jaGF0Lk1lc3NhZ2VBY2'
    'suQWNrVHlwZVIEdHlwZSIiCgdBY2tUeXBlEg0KCURFTElWRVJFRBAAEggKBFJFQUQQAQ==');
