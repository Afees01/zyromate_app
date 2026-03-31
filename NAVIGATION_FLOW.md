# Navigation Flow - Zyromate App

## Screen Routes

### 1. **Login Screen** → Dashboard
- User enters mobile number and password
- Click "Login" button (shows loading spinner)
- On success → Navigate to Dashboard
- On error → Show error snackbar

### 2. **Create Account** (from Login)
- Click "Create Account" button
- Navigate to Register Screen

### 3. **Register Screen** → Back to Login
- Fill all registration fields
- Click "Register" button (shows loading spinner)
- On success → Show success snackbar + back to Login
- On error → Show error snackbar

### 4. **Dashboard Screen** → Features
Has 4 navigation cards:
- **Mark Attendance** → Attendance Screen
- **Apply Leave** → Apply Leave Screen
- **My Leaves** → Leave List Screen
- **Route List** → Route Screen

### 5. **Attendance Screen** → Success Screen
- Shows current attendance status
- Click "Check In" or "Check Out" button (shows loading spinner)
- On success → Navigate to Success Screen
- Success Screen has "Back to Dashboard" button

### 6. **Apply Leave Screen** → Success Screen
- Fill leave details (type, mode, reason)
- Click "Apply Leave" button (shows loading spinner)
- On success → Navigate to Success Screen
- Success Screen has "Back to Dashboard" button

### 7. **Leave List Screen**
- Shows all submitted leave requests
- No actions required (display only)

### 8. **Route Screen**
- Displays route information
- Fetched from API on screen load

## Loading States
- Buttons are disabled while loading
- Loading spinner shown inside button during operation
- All input fields remain accessible

## Success Handling
- Success screens display with:
  - Check mark icon
  - Success title
  - Detailed message
  - "Back to Dashboard" button
