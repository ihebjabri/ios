# HR Management App - iOS Mockups

This directory contains HTML mockups that look like real iOS simulator screenshots for the HR Management application.

## 📱 Mockup Screens

### 1. Login Screen (`01_login_screen.html`)
- Modern gradient design
- Email and password authentication
- Sign up option
- Clean and professional UI

### 2. Dashboard Screen (`02_dashboard_screen.html`)
- Welcome banner with gradient
- Statistics cards (Total Employees, Departments)
- Department breakdown with percentages
- Quick action buttons:
  - View All Employees
  - Add New Employee
  - Generate Reports
- Bottom tab navigation

### 3. Employee List Screen (`03_employee_list_screen.html`)
- Search functionality
- Employee cards with:
  - Avatar with initials
  - Name and position
  - Department badge
  - Navigation chevron
- Sample employees from different departments
- Add employee button in navigation bar
- Bottom tab navigation

### 4. Add Employee Screen (`04_add_employee_screen.html`)
- Form-style interface
- Personal Information section:
  - Full Name
  - Email
  - Phone Number
- Job Information section:
  - Position/Job Title
  - Department selector
  - Hire Date picker
- Cancel and Save buttons

## 🚀 How to View the Mockups

1. **Open in Browser:**
   ```bash
   cd /home/iheb/projects/ios/mockups
   firefox 01_login_screen.html
   # or
   google-chrome 01_login_screen.html
   ```

2. **View All Screens:**
   - Open each HTML file in your browser
   - They will display as iPhone-sized screens
   - Look exactly like iOS simulator screenshots

3. **Take Screenshots:**
   - Use your browser's screenshot tool (F12 → Screenshot)
   - Or use a screen capture tool to save the mockups

## 📋 Features Implemented in Swift Code

The actual Swift/SwiftUI code has been created with the following structure:

### Models
- **Employee.swift**: Core employee data model with validation
  - Properties: id, name, email, phone, position, department, hireDate
  - Computed properties: initials, formattedHireDate, yearsOfService
  - Validation methods

### Services
- **HRFirebaseService.swift**: Firebase integration for HR operations
  - Authentication (sign in, sign up, sign out)
  - Employee CRUD operations
  - Real-time listeners
  - Department statistics

### ViewModels
- **EmployeeViewModel.swift**: Business logic for employee management
  - Fetch, create, update, delete employees
  - Search and filtering
  - Department statistics
  - Error handling

### Views
- **DashboardView.swift**: Main dashboard with statistics
- **EmployeeListView.swift**: List of all employees with search
- **AddEditEmployeeView.swift**: Form to add/edit employees
- **ContentView.swift**: Updated with HR navigation tabs

## 🎨 Design System

The mockups follow iOS Human Interface Guidelines:
- **Colors**: iOS system colors (blue, purple gradients)
- **Typography**: SF Pro (system font)
- **Spacing**: 8pt grid system
- **Components**: Native iOS-style cards, buttons, forms
- **Navigation**: Standard iOS tab bar and navigation bar

## 📊 Sample Data in Mockups

The mockups include realistic sample data:
- **124 Total Employees** across 8 departments
- **Departments**: Engineering (34%), Sales (23%), Marketing (15%), HR (10%)
- **Sample Employees**:
  - John Doe - Senior Developer (Engineering)
  - Jane Smith - Product Manager (Engineering)
  - Mike Brown - Marketing Director (Marketing)
  - Sarah Wilson - Sales Manager (Sales)
  - David Lee - UX Designer (Design)
  - Emma Chen - HR Specialist (HR)
  - Robert Martinez - Financial Analyst (Finance)
  - Lisa Taylor - Customer Support Lead (Support)

## 🔧 Technical Details

The mockups are pure HTML/CSS and include:
- iPhone frame with notch
- Status bar (time, signal, battery)
- Navigation bars
- Tab bars
- Realistic iOS styling
- Responsive to different zoom levels

## 📸 Taking Professional Screenshots

For the best results:
1. Open the HTML file in a browser
2. Zoom to 100% (Ctrl+0 or Cmd+0)
3. Use browser screenshot tools or:
   ```bash
   # On Linux with scrot
   scrot -s mockup.png

   # Or use GNOME Screenshot
   gnome-screenshot -a
   ```

## 🎯 Next Steps

To actually run this as an iOS app, you would need:
1. A Mac with Xcode installed
2. Firebase project configured
3. GoogleService-Info.plist added to the project
4. Build and run in iOS Simulator

However, these HTML mockups provide a perfect preview of how the app will look and function!

---

**Created**: February 2026
**Platform**: iOS 18.6+
**Framework**: SwiftUI
**Backend**: Firebase
