# Changelog
All notable changes to this project will be documented in this file.

## [3.2.0] - 2026-12-15

IMPORTANT:
- [iOS] Minimum deployment target is changed to iOS 15.0 (required by the native iOS SDK 6.2.0). Xcode 27 does not support deployment targets lower than iOS 15.0, and from April 2027 the App Store will not accept apps with a deployment target lower than iOS 15.0. Set the deployment target of your app and its extensions to iOS 15.0 or higher (and `platform :ios` in `ios/Podfile`, if it's set).
- [iOS] CocoaPods trunk became read-only on December 2, 2026. From this version, apps that use CocoaPods get the native SDK from the plugin, not from CocoaPods trunk. Apps that use Swift Package Manager are not affected. If your `Podfile` declares `pod 'SyneriseSDK'`:
  - In the `Runner` target, remove it.
  - In notification extension targets, replace it with `pod 'SyneriseSDK', :path => '.symlinks/plugins/synerise_flutter_sdk/ios'`.

See README or documentation for details.

### Changed
- [iOS] Update of the native iOS SDK to 6.2.0.
- [iOS] Increased time limits in the notification service extension, so that operations and network requests are more likely to complete on slow connections.
- [iOS] Optimization of the notification service extension processing.
- [iOS] Optimization of the in-app messaging module.


## [3.1.1] - 2026-12-01

### Fixed
- [iOS] Issue with in-app messages that are triggered by more than one event. After the in-app messaging data was read again (for example, after the application restart, sign-in or definitions refresh), only one random event trigger was kept for each campaign. The problem occurred since version 3.0.0.
- [iOS] Issue with inline in-app messages that are assigned to more than one placement. After the in-app messaging data was read again, only one random placement was kept for each campaign. The problem occurred since version 3.0.0.

### Changed
- Update of native SDK's dependencies.
- [iOS] Optimization of the in-app messaging module.
- Improvements to stability.


## [3.1.0] - 2026-11-26

### Added
- [iOS] Swift Package Manager support (Flutter 3.41 or later, enabled by default since Flutter 3.44). CocoaPods is still supported. On Flutter older than 3.41, keep Swift Package Manager disabled (`flutter config --no-enable-swift-package-manager`). Apps that use Swift Package Manager and have `pod 'SyneriseSDK'` in `ios/Podfile` need to migrate. See Migrating to version 3.1.0 in the documentation.

### Changed
- [iOS] Internal plugin headers are no longer public. Only `FSynerisePlugin.h` is exposed.


## [3.0.1] - 2026-11-17

### Fixed
- [iOS] Issue with sending the control group event (`inApp.controlGroup`) for in-app messages with a global control group and a segment checked in real time. The event was sent to every client assigned to the global control group, even when the client did not match the campaign segment. The problem occurred since version 0.8.3.
- [iOS] Issue with displaying in-app messages that use global control groups when the backend did not recognize the client yet (for example, a new anonymous profile). The problem occurred since version 3.0.0.
- [iOS] Issue with missing additional parameters (`additionalParameters`) and the test message flag (`test_message`) in events of overlay in-app messages. The problem occurred since version 3.0.0.
- [iOS] Potential issue with in-app messaging database execute operations which caused crash when the SDK could not open persistent store for the database.
- [iOS] Potential issue with in-app messaging database when the application was launched in the background while the device was locked and the files were protected by Data Protection. The database is now opened again when protected data becomes available, without restarting the application.
- [iOS] Potential issue with high memory usage and long processing time on the main thread when the `screen.content` event was created for a large screen view response. The problem could cause a crash.
- [Android] Build failure on Gradle 9 (`Could not find method jcenter()`). The plugin no longer declares the removed JCenter repository.

### Changed
- Update of native SDK's dependencies.
- [iOS] Optimization of the in-app messaging module.
- Improvements to stability.


## [3.0.0] - 2026-10-05

IMPORTANT:
- [iOS] Notification content extensions are no longer supported in Objective-C. Use Swift instead.

### Fixed
- `Synerise.injector.inAppContext` is cleared when the API key changes, so context from a previous workspace is not passed.
- [Android] Crash (`NullPointerException`) when an in-app message was shown, dismissed, opened a URL or a deep link, or invoked a custom action or custom method while the `synerise_dart_channel` method channel was not configured. The channel is now configured by the plugin itself and all in-app listener callbacks are skipped instead of crashing when no Flutter engine is attached.

### Added
- We added inline in-app messages. It's a new in-app type rendered inside your own layout instead of over it.
- `InlineInAppView` widget to place and render inline in-app messages in the host app. It takes the `placementKey` parameter (and optional `identifier` and `controller` parameters).
- `InlineInAppView` callbacks for controlling the state and handling the widget lifecycle: `onLoaded(data)`, `onUpdated(data)`, `onFailed(data, error)`, `onRemove(data)`, `onSizeChanged(data, size)`, and `onProcessingStarted()`.
- `InlineInAppViewController` class with the `render()`, `release()`, `isRendered()`, and `getData()` methods. Pass it as the `controller` parameter of `InlineInAppView` to render an on-demand campaign, tear the inline in-app message down while the widget stays mounted, or query the currently shown campaign.
- `Synerise.injector.inlineInAppMessageListener(listenerFunction)` method to set a listener for inline in-app message campaigns, and `Synerise.injector.removeInlineInAppListener()` method to remove it.
- `InjectorInlineInAppMessageListener` class for handling inline in-app message campaigns. It's analogous to `InjectorInAppMessageListener`, but handles inline in-app messages. It provides the `onInlineInAppAvailable(view, data)` callback, invoked when the SDK creates an inline in-app message view on its own (for example, for a campaign triggered by an event) and hands it over as a ready-to-place `InlineInAppView` widget, and the optional `onOpenUrl(data, url)`, `onDeepLink(data, deepLink)`, `onCustomAction(data, name, parameters)`, and `onCustomMethod(data, name, parameters, completion)` callbacks. The `completion` is the same `InAppCustomMethodCompletion` used by `InjectorInAppMessageListener`.
- `InAppContextKey` class with well-known keys of `Synerise.injector.inAppContext` (`InAppContextKey.jinjavaContext`). The value stored under this key is sent to the backend for server-side Jinja evaluation when a campaign with a dynamic variant is rendered.
- `InlineInAppMessageData` model with the `campaignHash`, `variantIdentifier`, `placementKey`, `additionalParameters`, and `isTest` properties.
- `InlineInAppSize` model with the `width`, `height`, `widthPx`, `heightPx`, `widthScreenRatio`, and `heightScreenRatio` properties.
- `SyneriseSource.inlineInAppMessage` value. It is passed to `InjectorListener.onOpenUrl(url, source)` and `InjectorListener.onDeepLink(deepLink, source)` for actions from inline in-app messages.
- `SRInApp.setComponentSize(width, height)` method to the JS interface in the in-app messaging module. This method allows reporting the content size to change the component view size in the host app.
- `SRInApp.getComponentSize()` method to the JS interface in the in-app messaging module. This method allows getting the current size of the component view containing the web view with the in-app message.

### Changed
- [Android] Updated the native Synerise Android SDK to 6.16.1.
- [iOS] Updated the native Synerise iOS SDK to 6.0.6.
- [Android] Configuring `SyneriseMethodChannel.configureChannel(flutterEngine)` in `MainActivity` is no longer required. Existing integrations that still call it are not affected.
- Improvements to stability.

### Removed
- `SyneriseSource.banner` and `SyneriseSource.walkthrough`.

## [2.11.0] - 2026-07-28

### Added
- `Synerise.injector.inAppContext` property to set the context for use in JS interface in the in-app messaging module.
- `Synerise.injector.notifyInAppContextChange()` method to trigger JS interface callback function in the in-app messaging module (`SRInApp.onContextFromApp(context)`).
- `SRInApp.onContextFromApp(context)` callback function to JS interface in the in-app messaging module. This callback function allows notifying about the context change after `Injector.notifyInAppContextChange()` is invoked.  
- `SRInApp.getContextFromApp()` method to JS interface in the in-app messaging module. This method allows to get the context from the host app available in JS interface in the in-app messaging module.
- `SRInApp.handleCustomMethod(name, params, timeoutMs)` method to JS interface in the in-app messaging module. This method allows communicating with your host app.
- `onCustomMethod(data, name, parameters, completion:)` callback method to `InjectorInAppMessageListener`. This method is invoked when the JS interface of the in-app messaging module invokes the `SRInApp.handleCustomMethod(name, params, timeoutMs)` method. Notice, that it is required to invoke `completion.success(_:)` or `completion.failure(_:)` to resolve the pending in-app message JS Promise.

To learn how to use the new methods and properties, see https://hub.synerise.com/docs/campaign/in-app-messages/creating-inapp-templates/creating-inapp-template#receive-context-from-the-application

## [2.10.0] - 2026-06-01

### Fixed
- [iOS] Issue with invoking helper methods for notifications (for example, `Synerise.isSyneriseNotification(_:)`) in notification service and content extensions.
- [iOS] Issue that could have caused problems with re-authorizing anonymous tokens when the app was removed and installed again. The problem occurred since version 5.12.1.

### Added
- `Client/destroySession` method available in the `SRInApp.internalMethod` method in the JS interface in the in-app messaging module. This method is equivalent to the `Synerise.client.destroySession()` method in in-app messaging.
- [iOS] More debug logs.

### Removed
- [iOS] Client recovery mechanism that allowed recovering an UUID for an anonymous client after the app was reinstalled while the client was logged in.

### Changed
- [iOS] Optimization of the in-app messaging module.
- Improvements to stability.


## [2.9.0] - 2026-04-07

### Fixed
- [Android] ANR issues: key generation on main thread, possible ANR when creating WorkerManager and when getting definitions during push registration.
- [Android] Crash when dismissing in-app dialog after Activity destruction.
- [Android] Token refresh retry mechanism now clears cached errors to prevent poisoning subsequent retry attempts.
- [iOS] Potential issue that could have caused a freeze in rare cases when use `Synerise.settings.sdk.doNotTrack`.
- [iOS] Issue that could have caused crash during SDK reinitialization.
- [iOS] Potential issues with mapping event triggers in in-app messaging.

### Added
- The `presentOnly` property in `PromotionsApiQuery` model to set a param that indicates if only currently active promotions should be returned.

### Changed
- [iOS] Management token optimalizations.
- Improvements to stability.


## [2.8.1] - 2026-02-25

### Fixed
- Issue with mapping `attributes` property in `Recommendation` model.


## [2.8.0] - 2026-02-20

### Fixed
- [Android] Samsung issue with client.applicationStarted. Event was not sent properly due to wrong state of runningProcess on Samsung only.
- [Android] Issue with mapping errors from promotions. Now it should correctly map to ApiErrorBody.
- [Android] Issue with double OnDismissed callbacks in OnInAppListener.

### Added
- `SRInApp.getItem`, `SRInApp.setItem`, `SRInApp.removeItem` and `SRInApp.clear` methods to the JS interface in the in-app messaging module, allowing you to manage storage for the in-app message scoped to the current client context. You can read more in the documentation.


## [2.7.0] - 2026-01-02

### Fixed
- [iOS] Optimization of the registration for push notifications process. The cache for that request is more efficient.

### Added
- We added a new `Synerise.promotions.activatePromotion(options, onSuccess, onError)` method. It's analogous to `Synerise.promotions.activatePromotionByUUID(uuid, onSuccess, onError)` and `Synerise.promotions.activatePromotionByCode(code, onSuccess, onError:)`. The new method activates the promotion that is defined for the provided options and fetches the promotion as a response.
- The `includeVouchers` property in `PromotionsApiQuery` model to set a param that indicates if the promotion should contain vouchers.
- The `checkGlobalActivationLimits` property in `PromotionsApiQuery` model to set param that checks if the promotion is available considering how many times it was activated.
- The `vouchers` property in `Promotion` model that contains vouchers as an array with the `PromotionVoucherData` models.
- `PromotionVoucherData` model representing a voucher that can be included in the `Promotion` model.
- `DigitalCashback` in `PromotionDiscountType` enumeration type.


## [2.6.3] - 2025-12-15

### Fixed
- [iOS] Potential issue with destroyinh a session after a manual API key change (`Synerise.settings.sdk.shouldDestroySessionOnApiKeyChange` on `true`).
- [iOS] Potential issues with authentication requests with a slow internet connection.
- [iOS] Issue that could have caused a freeze when deleting an account.

### Changed
- Improvements to stability.


## [2.6.2] - 2025-12-10

### Fixed
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Potential issue with the incorrect anonymous session after app reinstall.
- [iOS] Potential issues with synchronizing data for shared storage when data was deleted.

### Changed
- Improvements to stability.


## [2.6.1] - 2025-11-24

### Fixed
- [iOS] Issue with the `sortParamerters` key of the `Promotions/getPromotions` input when using the `SRInApp.internalMethod` method in the JS interface in the in-app messaging module. It was not mapped correctly.
- [iOS] Issue that could have caused crash in the SDK reinitialization.
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Issue with mapping `descriptionText` property in `Promotion` model.

### Changed
- Improvements to stability.


## [2.6.0] - 2025-10-29

### Fixed
- [iOS] Potential issues with registering and updating accounts (also with Simple Authentication) when the `sex` property was set to `ClientSex.notSpecified`. This caused a `Bad Request` error. The problem occurred since version 2.4.0.
- [iOS] Issue with the `sex` property in the `ClientAccountUpdateContext` model. It could not be updated. The problem occurred since version 2.4.0.
- [iOS] Issue with the `agreements` property while registering, authenticating, and updating accounts (also with Simple Authentication). The property could not be updated. The problem occurred since version 2.4.0.

### Added
- The `Synerise.content.generateBrickworks(apiQuery, onSuccess, onError)` method. The new method generates a Brickworks record for the parameters provided in the query object.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [2.5.0] - 2025-10-15

!!! THIS VERSION HAS POTENTIAL ISSUES WITH MANAGING ACCOUNT. USE VERSION 2.6.0 !!!

### Added
- The `Synerise.injector.closeInAppMessage(campaignHash)` method to programmaticaly close a currently opened inapp from the application.


## [2.4.1] - 2025-09-26

!!! THIS VERSION HAS POTENTIAL ISSUES WITH MANAGING ACCOUNT. USE VERSION 2.6.0 !!!

### Fixed
- The `SRInApp.trackCustomEvent` method in the JS interface in the in-app messaging module. The method didn't work correctly since version 2.4.0.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [2.4.0] - 2025-09-24

!!! THIS VERSION HAS POTENTIAL ISSUES WITH MANAGING ACCOUNT. USE VERSION 2.6.0 !!!

### Added
- `SRInApp.internalMethod` method to JS interface in the in-app messaging module. This method allows to invoke the native SDK method from predefined methods. You can read more in the documentation about available methods and params you may use. 
- `SRInApp.resize` method to the JS interface in the in-app messaging module, allowing you resize an in-app message. You can read more in the documentation.
- `SRInApp.getDeviceData` method to the JS interface in the in-app messaging module. This method allows fetching device info (operating system, if dark mode is enabled, etc.). You can read more in the documentation.
- [Android] Support for camera permissions inside in-app message. Please note that before showing the in-app message you have to be sure that application has got camera permission.

### Changed
- Update of native SDK's dependencies.


## [2.3.3] - 2025-08-31

### Fixed
- [Android] Issue with anonymous login after the SDK 2.3.0 update.

### Changed
- Update of native SDK's dependencies.


## [2.3.2] - 2025-07-28

### Fixed
- [Android] `Attributes` class (used in `UpdateAccount` and `UpdateBasicAccount`) from now will support any Object not just String.

### Changed
- [Android] Upgraded version of `com.facebook.fresco:fresco` to 3.4.0

## [2.3.1] - 2025-06-23

### Fixed
- [iOS] The issue with vouchers api methods.
- [iOS] Potential issues with URL and deeplink actions when the delegate is set after SDK initialization.


## [2.3.0] - 2025-06-18

### Fixed
- [iOS] InAppMessage deeplink action.
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.

### Changed
- Properties in `Promotion` model: `currentRedeemedQuantity`, `currentRedeemLimit`, `activationCounter`, `possibleRedeems`, `requireRedeemedPoints` and `discountValue` are nullable now.

### Added
- `Synerise.settings.sdk.doNotTrack` option to fully disable tracking customer's activity in SDK. When enabled, the SDK stops sending tracking events and replaces the UUID with a random one, preventing profile creation and blocking some functionalities (e.g. authentication).

## [2.2.0] - 2025-05-13

### Added
- `params` property in `DocumentApiQuery` model to set custom params for fetching Documents.
- `params` property in `ScreenViewApiQuery` model to set custom params for fetching Screen Views.


## [2.1.0] - 2025-04-15

### Fixed
- [Android] Empty payload in NotificationInfo after clicking on push.

### Added
- In-app campaigns can now use the safe area of the screen, allowing you to display full-screen in-app messages. This option is called "Safe area" in the "Display type" option group in the campaign creator. If switched on, it allows the in-app message to extend into system UI. If switched off, it avoids system bars, notches, and other UI elements.


## [2.0.2] - 2025-03-25
 
 ### Fixed
 - [Android] NPE when clicking on notification with killed app.


## [2.0.1] - 2025-03-13

### Fixed
- [iOS] Issue with authentication (all types): when a customer wanted to authenticate another account, the UUID was not regenerated. The problem occurred in version 2.0.0.


## [2.0.0] - 2025-03-10

IMPORTANT:
- This major version is NOT backwards compatible.
- Update of native SDK's dependencies to 6.0.0 (Android) and 5.0.0 (iOS).
- [iOS] Support for older iOS versions ends. Minimum deployment target is changed to iOS 13.
- [iOS] Bitcode is not supported in SDK version 5.0.0 and higher. Xcode ignores bitcode.

### Added
- `appVersion` parameter for `client.applicationStarted` event. It is the same as `version`. `version` is deprecated.
- `sdkPreviousVersion` parameter for `client.applicationStarted` event. It is the version of the SDK before the current version in the application.

### Removed
- `InjectorWalkthroughListener` for handling actions from Walkthrough campaigns.
- `InjectorBannerListener` for handling actions from Banner campaigns.
- `Synerise.content.getDocument(slugName, onSuccess, onError)` method. You should use `Synerise.content.generateDocument(slug, onSuccess, onError:)` method.
- `Synerise.content.getDocuments(apiQuery, onSuccess, onError)` method.
- `Synerise.content.getRecommendations(options, onSuccess, onError)` method.
- `Synerise.content.getScreenView(onSuccess, onError)` method and correlated models (`screen_view_response`, `screen_view_audience`). You should use the `Synerise.content.generateScreenView(feedSlug, onSuccess, onError)` or the `Synerise.content.generateScreenView(apiQuery, onSuccess, onError)` method.
- `Synerise.notifications.isSyneriseBanner(payload:)`
- `Synerise.injector.getWalkthrough()` method.
- `Synerise.injector.showWalkthrough()` method.
- `Synerise.injector.isWalkthroughLoaded()` method.
- `Synerise.injector.isLoadedWalkthroughUnique()` method.
- [iOS] `deviceID` parameter from `client.applicationStarted` event. It was redundant with the `deviceId` parameter.

### Changed
- Synerise initialization builder method `withClientApiKey(clientApiKey)` to `withApiKey(apiKey)`.
- `Synerise.changeClientApiKey(clientApiKey, config)` to `Synerise.changeApiKey(apiKey, config)`.
- `Synerise.client.activateAccount(email, onSuccess, onError)` to `Synerise.client.requestAccountActivation(email, onSuccess, onError)`.
- `Synerise.client.confirmAccount(token:onSuccess:failure:)` to `Synerise.client.confirmAccountActivation(token, onSuccess, onError)`.
- Property `identifier` in the `Document` model changed to `uuid`.
- Improvements to stability.


## [1.5.1] - 2025-03-25
 
 ### Fixed
 - [Android] NPE when clicking on notification with killed app.


## [1.5.0] - 2025-01-30

### Fixed
- [Android] We fixed issue with mapping of the `ClientAccountInformation` model. 

### Added
[Android] We added HMS support. It can be enabled using the new `setMessagingServiceType(messagingServiceType)` method in `SyneriseInitializer`. You can pass `MessagingServiceType.hms` to this method to enable notification processing for HMS payloads.

### Changed
- Nullability of the `tags` property in the `ClientAccountInformation` model.


## [1.4.3] - 2024-11-12

### Fixed
- [iOS] Potential issues with checking if the app is launched in the background. The SDK set the background mode to true on UIScene and SwiftUI based apps. It could cause the app to freeze.


## [1.4.2] - 2024-10-15

### Fixed
- [iOS] Optimization of the registration for push notifications process. The cache for that request was erroneously removed in version 4.23.0 of the native SDK.


## [1.4.1] - 2024-10-14

### Fixed
- [Android] workManager npe - for android api lower than 24

### Changed
- Update of native SDK's dependencies.


## [1.4.0] - 2024-10-09

### Fixed
- [iOS] Some potential issues with possible database corruption.
- [Android] Notification callback issue when app was in foreground.

### Added
- `Synerise.settings.inAppMessaging.contentBaseUrl` option in settings to let you set the base URL to use for all relative URLs in an in-app message's creation.
- `Synerise.client.updateAccountBasicInformation(context, onSuccess, onError)` method. The new method updates anonymous users.
- `ClientAccountUpdateBasicInformationContext` model correlated with the new `Synerise.Client.updateAccountBasicInformation(context, onSuccess, onError)` method.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [1.3.1] - 2024-09-16

### Fixed
- [Android] Null pointer exception while launching callback from push notification in some cases.


## [1.3.0] - 2024-08-05

### Fixed
- [iOS] Potential issue with slow SDK initialization.
- [iOS] Potential issues with Simple Authentication requests.

### Added
- We extended a `Synerise.changeClientApiKey(apiKey, config)` method and added new parameter (`config`) that allows adding some initialization parameters.
- We added new parameters to the push.click event: `clickSource`, `actionType`, `url` and `actionButtonTitle`.

### Changed
- `requestValidationSalt` (Simple Auth) is cleared when  `Synerise.changeClientApiKey(apiKey, config)` is invoked without suitable config.
- Update of native SDK's dependencies.
- Improvements to stability.

## [1.2.0] - 2024-07-15

### Added
- We added a`testDelivery` and `journeyId` parameters to tracked notification events (`push.view`, `push.click`, and so on). It describes if the notification was sent as a test notification from a campaign.
- We added a new `Synerise.content.generateDocumentWithApiQuery(apiQuery, onSuccess, onError)` method. It is analogous to `Synerise.content.generateDocument(slug, onSuccess, onError)`, but can contain more context parameters provided in a query object.
- We added a new `Synerise.content.generateScreenViewWithApiQuery(apiQuery, onSuccess, onError)` method. It is analogous to `Synerise.content.generateScreenView(feedSlug, onSuccess, onError)`, but can contain more context parameters provided in a query object.
- Anchors from Drag & Drop Builder in the In-App editor are interpreted as URL or as deeplink depending on the value.

### Changed
- We added validation of reserved parameters in events. Now, if a parameter is forbidden, it is removed from the parameters and a log is printed.
- Improvements to stability.

### Changed
- Stability improvements.


## [1.1.1] - 2024-06-17

### Changed
- Stability improvements.


## [1.1.0] - 2024-06-17

### Fixed
- [iOS] Some potential issues with retrieving system push consent by the SDK.

### Added
- `Synerise.settings.tracker.eventsTriggeringFlush` option in settings to let you set the list of event actions which will trigger instant sending of all events in the queue. The default array contains only push event's actions.

### Changed
- All events connected with push campaigns will flush the queue and send events immediately.
- Improvements to push notifications registration.
- Stability improvements.


## [1.0.2] - 2024-05-06

### Fixed
- [android] NPE on registerForPush while SDK was not initialized yet.

### Added
- `Synerise.onReady` callback to properly handle Synerise SDK initialization state.

### Changed
- Stability improvements.


## [1.0.1] - 2024-04-05

### Fixed
- [android] NPE on getClientId after apiKey changes.
- [android] registerForPushCache was not passing request after client context change within 24h.

### Changed
- Stability improvements.


## [1.0.0] - 2024-04-04

IMPORTANT: 
We've introduced significant improvements to our method invocation patterns to enhance error handling and simplify success callbacks. This change requires updates to existing method calls in your applications.

- **API Call Pattern Changes**: Previously, asynchronous API calls were structured to use await along with catchError for error handling. Now, we've shifted to a more structured callback approach using onSuccess and onError parameters, providing clearer control over success and error handling.

- **Simplification of Data Retrieval Methods**: For methods that retrieve data from native SDKs, such as obtaining a UUID, the pattern has been simplified to use .then for handling successful outcomes. This change promotes cleaner code and more intuitive success handling. Now, the new pattern is more streamlined and focused on the success case.

### Added
- [iOS] `Synerise.settings.sdk.localizable` option in settings to let you localize some strings displayed by the SDK.
- `clientId` property in the `Token` model.

### Fixed
- Improved mechanism for checking capping in in-app messages. The number of views no longer resets when the account's UUID changes.

### Changed
- Stability improvements.


## [0.8.3] - 2024-03-08

### Added
- Global Control Group support for in-app messages. From now on, you can use this feature in in-app messaging communication. This lets you take your marketing efforts to the next level and provides a solid foundation for accurate measurement of campaign effectiveness. Read more at https://hub.synerise.com/docs/settings/configuration/global-control-group/.

### Fixed
- [iOS] Issue with non-scrolling in-app messages.

### Changed
- Stability improvements.


## [0.8.2] - 2024-02-02

### Fixed
- [android] Deeplink action when clicking on push notification will directly open in app instead of prompt between app/browser. We set packageName to intent.


## [0.8.1] - 2024-01-15

### Fixed
- [iOS] In-app message did not hide automatically after invoking `SRInapp.openUrl(url)` or `SRInapp.openDeeplink(deeplink)` the action as it should


## [0.8.0] - 2024-01-11

IMPORTANT: 
Due to changes in the handling of actions for URLs and deep links in Synerise campaigns, we strongly recommend comparing your configuration with the SDK documentation. Review the changes from the previous SDK version integrated into your application here: 
https://hub.synerise.com//developers/mobile-sdk/campaigns/action-handling/

### Fixed
- [iOS] Running example by `flutter run` command.

### Added
- New methods for dealing with encrypted notifications: `Synerise.notifications.decryptNotification` and `Synerise.notifications.isNotificationEncrypted`.

### Changed
- Changes in handling actions from campaigns (read important note above).
- Update of native SDK's dependencies.


## [0.7.4] - 2023-12-19

### Fixed
- Resolved the issue of SDK initializing multiple times in a specific scenario and implemented a prevention mechanism.

### Changed
- Example app project files refinements.


## [0.7.3] - 2023-12-05

### Fixed
- [iOS] Potential issues with Simple Authentication requests.
- [iOS] Issue with location of some SDK files in the Documents directory. The old location caused the SDK files to be visible in the shared documents directory if the host application file sharing was enabled.
- [iOS] Potential issue with native notification buttons when Simple Push campaign contained Rich Media (Single Media) or had a custom notification category identifier.

### Changed
- Update of native SDK's dependencies.


## [0.7.2] - 2023-11-13

### Added
- `setRequestValidationSalt` is now optional. Salt is not required for simpleAuthentication, but we recommend using it for improved security (it needs to be enabled in the Synerise portal first).
- `Synerise.settings.inAppMessaging.shouldSendInAppCappingEvent` option in settings to enable or disable sending `inApp.capping` event by the SDK.

### Fixed
- iOS example app project files refinements.

### Changed
- Stability improvements.


## [0.7.1] - 2023-10-26

### Added
- **Notifications Methods**: Introduced new methods for notification payload verification, including `isSyneriseNotification`, `isSyneriseSimplePush`, `isSyneriseBanner`, `isSilentCommand`, and `isSilentSDKCommand`.

### Fixed
- Addressed issues with inApp listeners handling in the Android platform.
- Improved the handling of the `activateAccount` method in the Android portion.
- Enhanced the architecture of the `events` classes in the Dart part.
- Corrected the field name in the `IdentityProvider` class.

### Changed
- Stability improvements.


## [0.7.0] - 2023-08-04

### Added
- New authentication mechanism - **Simple Authentication**. It allows identification of customers without implementing more complicated processes such as RaaS, OAuth, or authenticating by third party services, for example Facebook or Apple. Simple Authentication needs only two methods - `client.simpleAuthentication` to recognize a customer and `client.isSignedInViaSimpleAuthentication` to check if the customer is signed in and uses the Simple Authentication feature. The `client.signOut` method and similar methods are a common way to sign out and clear the user context.
- **Client Methods**: Added several client methods, including `pinCodeMethods` (request and confirm), conditional authentication and sign-in, `changeApiKey`, `phone/EmailChange`, `regenerateWithUUID`, and `signOutWithMode`.
- Added the `Apple` value to the `identityProvider` enum.

### Fixed
- Implemented minor fixes to improve the handling of channel method results.

### Changed
- Stability improvements.


## [0.6.3] - 2023-07-13

### Added
- Included iOS native push extensions to the example app.

### Fixed
- Resolved issues with iOS tracker params mapping.
- Enhanced the handling of channel methods result.


## [0.6.2] - 2023-06-28

### Fixed
- Removed redundant code from the example app.
- Fixed parameter mapping for custom events in the iOS native part.


## [0.6.1] - 2023-06-28

### Fixed
- Addressed a bug related to Android push notifications banners.

### Changed
- Stability improvements.


## [0.6.0] - 2023-06-16

### Added
- We added a new `content.generateDocument` method. It's analogous to `Content.getDocument``. The old method is deprecated. The new method generates the document that is defined for the provided slug.
- We added a new `content.getRecommendationsV2` method. It's analogous to `content.getRecommendations`. The old method is deprecated. The new method gets recommendations that are defined for the options provided.
- We added a new `content.generateScreenView` method. It's analogous to `content.getScreenView`. The old method is deprecated. The new method generates a customer's highest-priority screen view campaign that is defined for the provided slug.
- We added models correlating with new methods: `ScreenView`, `Document`.
- Introduced predefined `Events`. Full list is available in the documentation.

### Fixed
- Clarified the terminology related to the API key.

### Removed
- Deprecated old methods in the `Content` module.


## [0.5.0] - 2023-05-10

### Added
- Introduced the `Promotions` module.

### Fixed
- Made minor fixes to improve mapping.

### Changed
- Stability improvements.


## [0.4.1] - 2023-04-21

### Added
- Updated SSL pins for all domains.

### Removed
- Removed the `QUERY_ALL_PACKAGES` permission in Android.


## [0.4.0] - 2023-03-28

### Added 
- Extended and polished the example app.

### Fixed
- Enhanced object mappings for `Content` methods.
- Adjusted project structure to align with the preferred pattern on pub.dev.


## [0.3.0] - 2023-03-15

### Added 
- Implemented `Inapp` and `Push` notifications handling.
- Enhanced native listeners handling.
- Introduced several methods in the `Client` module for client account management.

### Fixed
- Improved the project structure.

### Changed
- Stability improvements.


## [0.2.0] - 2023-02-03

### Added
- Added the `Settings` module.
- Introduced the `Tracker` module with custom events.
- Implemented the `Content` module with several methods.

### Fixed
- Enhanced the project structure.


## [0.1.0] - 2023-01-24

### Added
- Initiated the SDK with basic configuration options.
- Introduced the `Client` module with several methods for user authorization and session management.
