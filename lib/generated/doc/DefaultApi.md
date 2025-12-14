# openapi.api.DefaultApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *https://v6.exchangerate-api.com/v6/bd0acd989762b6ab8155d6e3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**latestBaseGet**](DefaultApi.md#latestbaseget) | **GET** /latest/{base} | Get latest rates for base currency


# **latestBaseGet**
> Response latestBaseGet(base_)

Get latest rates for base currency

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDefaultApi();
final String base_ = base__example; // String | 

try {
    final response = api.latestBaseGet(base_);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->latestBaseGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **base_** | **String**|  | 

### Return type

[**Response**](Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

