# Deploy Firestore Security Rules

**IMPORTANT:** The permission errors you're seeing are because the Firestore security rules need to be deployed to Firebase. This is a critical step that must be completed.

## Quick Fix - Deploy Rules via Firebase Console (Easiest Method)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: **flutter-app-36934**
3. Navigate to **Firestore Database** in the left sidebar
4. Click on the **Rules** tab at the top
5. Open the `firestore.rules` file in your project
6. **Copy ALL the contents** of `firestore.rules`
7. **Paste** into the Firebase Console rules editor (replace any existing rules)
8. Click the **Publish** button
9. Wait for confirmation that rules are published

## Deploy Rules via Firebase CLI (Alternative Method)

If you have Firebase CLI installed:

```bash
# Install Firebase CLI (if not installed)
npm install -g firebase-tools

# Login to Firebase
firebase login

# Set your project
firebase use flutter-app-36934

# Deploy the rules
firebase deploy --only firestore:rules
```

## Verify Rules Are Deployed

After deploying, verify in Firebase Console:
1. Go to **Firestore Database** > **Rules**
2. You should see the rules you just pasted
3. Check the "Last published" timestamp - it should be recent

The rules should allow:
- ✅ Authenticated users to read/write their own user document
- ✅ Authenticated users to read/write their own reminders (even if user doc doesn't exist)
- ✅ Authenticated users to read/write their own transactions
- ✅ Authenticated users to read/write their own categories

## Test After Deployment

1. **Restart your app** (hot reload might not pick up rule changes)
2. Try accessing reminders - should work now
3. Try adding a reminder - should work now
4. Try accessing transactions - should work now

## Troubleshooting

### Still getting permission errors?

1. **Verify you're signed in**: Check that you can see your user info in the app
2. **Check rules are published**: Go to Firebase Console > Firestore > Rules and verify the rules are there
3. **Check project ID**: Make sure you're using the correct Firebase project
4. **Wait a few seconds**: Rules can take 10-30 seconds to propagate
5. **Clear app cache**: Uninstall and reinstall the app, or clear app data

### Rules not saving?

- Make sure you clicked **Publish** (not just Save)
- Check for syntax errors in the rules (Firebase Console will highlight them)
- Try copying the rules again from `firestore.rules` file

## What the Rules Do

The security rules ensure:
- Only authenticated users can access data
- Users can only access their own data (matched by `request.auth.uid`)
- Subcollections (reminders, transactions, etc.) are accessible even if the parent user document doesn't exist yet
- All operations (read, write, list) are allowed for authenticated users on their own data

