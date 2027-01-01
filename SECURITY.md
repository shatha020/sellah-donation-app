# Security considerations

Sellah is an academic application prototype, intended for evaluation with a dedicated Firebase test project and fictional data.

## Firebase and notification security

- Configure Firebase Authentication and restrictive Firestore and Storage access rules.
- Enforce role-based authorization and protect personal and donation data.
- Keep privileged credentials, including service-account keys, out of the mobile application.
- Implement outbound push notifications through a trusted backend. The application includes notification-receiving components, not a secure server-side delivery service.
- Before reusing an existing Firebase environment, audit its credentials and data, rotate any exposed credentials, and remove any plaintext password fields if present.

## Production readiness

The application has not undergone a production security assessment, compilation or runtime verification. Review authentication, authorization, privacy and notification handling before considering a real deployment.
