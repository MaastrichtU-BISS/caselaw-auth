# Aud2sem Keycloak Theme

Login, Account, and Email themes for the `aud2sem` realm (`auth.aicoustics.org`).

## Visual direction

- Inherits the full Case Law login/OTP and PatternFly account coverage (`parent=caselaw`), then layers Aud2sem's `opal` palette (`#F6FFFF` to `#062E2E`), soft radial acoustic arcs, and circular play mark (`aud2sem-mark.svg`, matching `public/favicon.svg` in `MaastrichtU-BISS/aud2sem`).
- Includes an opal-branded table-based HTML + plain-text email theme (`email/`) for 6-digit OTP sign-in codes and realm notifications.

## Enabling in Keycloak

1. Open **Realm settings → Themes** in the `aud2sem` realm:
   - **Login theme:** `aud2sem`
   - **Account theme:** `aud2sem`
   - **Email theme:** `aud2sem`
2. When cutting over from `next.aicoustics.org` to `app.aicoustics.org`, set:
   - `AUD2SEM_AUTH_FOOTER_PRODUCT_URL=https://app.aicoustics.org/`
   - `AUD2SEM_AUTH_TERMS_URL=https://app.aicoustics.org/terms-of-service`
   - `AUD2SEM_AUTH_PRIVACY_URL=https://app.aicoustics.org/privacy-policy`
   - `AUD2SEM_EMAIL_PRODUCT_URL=https://app.aicoustics.org`
   - `AUD2SEM_EMAIL_PRODUCT_HOST=app.aicoustics.org`
