# App Store listing: Important Dates (public edition)

Draft text for App Store Connect. Bundle id `com.kevinaoneill.ImportantDates`.

## Listing

**Name** (30 max): Important Dates

**Subtitle** (30 max): Renewals, expiries & reminders

**Promotional text** (170 max):
Keep passports, insurance, car tax and every other renewal in one place, with reminders before each one is due.

**Keywords** (100 max):
passport,insurance,renew,expiry,licence,car tax,nct,document,travel,deadline,organiser,warranty,bill

**Category**: Productivity (secondary: Utilities)

**Description**:

Important Dates keeps the dates you can't afford to miss in one place: passports, driving licences, insurance, car tax, services and anything else that expires or needs renewing.

REMINDERS BEFORE IT'S DUE
Choose reminders 90, 60, 30 or 7 days ahead for each date.

SEE WHAT'S COMING
• Home shows your next dates and how many are due in 30, 60 and 90 days
• Calendar and timeline views
• Search and filters by item, person or date
• Home Screen and Lock Screen widgets

KEEP THE PAPERWORK WITH THE DATE
Attach photos and PDFs to any record. Mark passports, licences and travel insurance as travel documents to find them together.

REPORTS
Create PDF reports, preview them, then share or save.

PRIVATE BY DESIGN
• Your records are stored on your device
• Lock the app with a passcode, Face ID or Touch ID
• No advertising and no tracking
• Sync is optional and uses a hidden app folder in your own Google Drive
• Back up and restore everything in one file

Important Dates is an organisational aid. Always check dates against the original document or issuing authority.

**What's New**:
A rebuilt Important Dates, with Home Screen and Lock Screen widgets, photo attachments, PDF preview, Face ID and Touch ID unlock, and optional sync through your own Google Drive.

**Support URL**: https://kevinaoneill1-stack.github.io/important-dates-support/support.html
**Privacy Policy URL**: https://kevinaoneill1-stack.github.io/important-dates-support/privacy.html

## App Review notes

> No account is needed. Every feature except Cloud Sync works without signing in.
>
> Cloud Sync (Manage › Cloud Sync) is optional. Google sign-in is used only to reach the user's own Google Drive, where the app keeps its data in the hidden app data folder (scope drive.appdata). It does not create an account with us, and we run no server. Users can remove the synced data and disconnect their Google account with Manage › Cloud Sync › Delete My Google Drive Data.
>
> The Firebase libraries are in the binary because the same code base builds a separate private edition. This edition never starts them.

The notes explain why Sign in with Apple is not offered (guideline 4.8). Apple may still ask for it.

## App Privacy answers

Do not choose "Data Not Collected". The developer receives nothing, but Apple also counts what third-party SDKs in the app collect, and the Google Sign-In library's own privacy manifest declares collection when someone signs in.

What the libraries in the app declare:

| Library | Declared data | Linked to the user | Runs in this edition? |
|---|---|---|---|
| Google Sign-In | Name, Email Address, Phone Number, Coarse Location, User ID, Device ID, Other Usage Data, Other Data Types | Yes | Only if the user turns on Cloud Sync |
| Firebase (Auth, Firestore, Installations) | User ID (Auth only), Other Diagnostic Data | User ID only | No, never started |

Agreed with Kevin on 31 December 2026: declare the Google Sign-In row, linked to the user, not used for tracking, purpose App Functionality. Xcode's Organizer › archive › Generate Privacy Report shows the same list.

## Screenshots

Ready to upload, taken from build 77 with made-up records:

- `screenshots/iphone`: four at 1320 x 2868 (6.9-inch iPhone)
- `screenshots/ipad`: four at 2064 x 2752 (13-inch iPad)
- `screenshots/iphone-medium`: the iPhone four scaled to 1206 x 2622, the size App Store Connect requires; it reuses them for every iPhone

## Which build

Use build 77 or later. Build 76 has an in-app privacy policy that leaves out Google Drive sync, an About page that says nothing is uploaded, and text that mentions Android.

## Other fields (as in Mal-Sandbar)

- **Copyright**: 2026 Kevin O'Neill
- **Marketing URL**: leave empty
- **Age rating**: answer the questionnaire in App Store Connect; Mal-Sandbar came out at 4+

## Status in App Store Connect

31 December 2026: everything above is entered for version 3.0.0 (app 6793989509) with build 77, the iPad and `iphone-medium` screenshots, Content Rights "No" and a 4+ age rating. The App Privacy answers are published.

Price: free at launch (Kevin first chose €5.99, then a free launch). Available in 174 countries and regions: all except mainland China. Release: manual, after Apple approves it.

Submitted to App Review on 31 December 2026 (3.0.0, build 77). After approval it must be released by hand in App Store Connect. Charging later needs the Paid Apps Agreement with bank and tax details, and a decision on EU trader status.

1 January 2027: Apple rejected the submission under guideline 2.1 (Information Needed), asking for answers and a screen recording, with no bug reported. The answers in `APP_REVIEW_REPLY.txt` were sent as a reply with the recording, and saved with it in App Review Information. They replace the App Review notes above. Resubmitted the same day with the same build 77; status Waiting for Review.
