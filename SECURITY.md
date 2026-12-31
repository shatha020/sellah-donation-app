# Security and publication notes

This portfolio copy is separated from the original academic project and its Firebase resources.

## Publication changes

- Removed the original Firebase configuration, service-account credentials, hard-coded messaging device token, original APK, local IDE configuration and build caches.
- Removed client-side privileged push notification dispatch. The remaining notification receiving components do not implement secure server-side delivery.
- Updated registration to obtain a device registration token through Firebase Messaging rather than obtaining a privileged access token. The user profile serializer no longer persists passwords; removing this behavior from the source does not delete data previously stored in any database.
- Removed the template counter test, added a focused password-serialization regression test, and excluded unreferenced experimental source copies.
- Replaced a third-party placeholder image with the original project logo, omitted an unused externally sourced image, and replaced missing prototype assets with neutral icons. Sample partner entries are explicitly illustrative.
- Included selected presentation pages in place of the full presentation, which contains team member names.

## Before any real use

The original project owner's credentials must be handled separately: disable/delete any exposed service-account key and rotate credentials where applicable. A Firebase project owner should also review old database records, remove plaintext password fields if they exist, and coordinate appropriate account recovery or password reset as needed.

Use a new dedicated test project. Review and enforce Firebase Authentication, Firestore/Storage rules, data privacy, roles, and authorization. Any server-side notification dispatch must be implemented in a trusted backend; the public-facing mobile code must never contain privileged credentials.

The original architecture and application workflows have not undergone a production security assessment. Application compilation and runtime tests have not been executed for this public copy.
