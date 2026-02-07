# 🔄 Renaming Project from ToDoList to HRManagement

## ⚠️ Important Notice

**The code is 100% HR-focused**, but some folders still have "ToDoList" names. This guide shows how to rename everything to "HRManagement".

**⚠️ WARNING:** Renaming should ideally be done in Xcode on macOS to avoid breaking project references.

---

## 📋 What Needs to be Renamed

### Current Structure:
```
/home/iheb/projects/ios/
├── HRManagement/                     # → HRManagement/
│   ├── App/
│   │   └── HRManagementApp.swift     # → HRManagementApp.swift
│   └── ToDoList.entitlements     # → HRManagement.entitlements
├── ToDoList.icon/                # → HRManagement.icon/
└── ToDoList.xcodeproj/           # → HRManagement.xcodeproj/
```

### Target Structure:
```
/home/iheb/projects/ios/
├── HRManagement/
│   ├── App/
│   │   └── HRManagementApp.swift
│   └── HRManagement.entitlements
├── HRManagement.icon/
└── HRManagement.xcodeproj/
```

---

## 🚀 Option 1: Rename on macOS with Xcode (RECOMMENDED)

This is the **safest** method as Xcode will handle all references automatically.

### Steps in Xcode:

1. **Open project in Xcode**
   ```bash
   open ToDoList.xcodeproj
   ```

2. **Rename the project**
   - Click on "ToDoList" project in the navigator (blue icon at top)
   - In the right panel, click on "ToDoList" under "Identity and Type"
   - Change name to "HRManagement"
   - Xcode will prompt to rename targets and schemes - click "Rename"

3. **Rename the main folder**
   - In Finder, rename `HRManagement/` to `HRManagement/`
   - In Xcode, select the folder reference
   - In File Inspector (right panel), update the location

4. **Rename HRManagementApp.swift**
   - In Xcode, right-click `HRManagementApp.swift`
   - Choose "Rename"
   - Change to `HRManagementApp.swift`

5. **Clean and rebuild**
   ```
   Product → Clean Build Folder (Shift+Cmd+K)
   Product → Build (Cmd+B)
   ```

6. **Update bundle identifier** (Optional)
   - Select project → Target → General
   - Change Bundle Identifier from `com.example.todolist` to `com.example.hrmanagement`

---

## 🐧 Option 2: Rename on Ubuntu (Manual)

⚠️ **WARNING:** This may break Xcode project references. Use only if you understand the risks.

### Step 1: Backup Everything
```bash
cd /home/iheb/projects/ios
cp -r ../ios ../ios_backup_$(date +%Y%m%d)
```

### Step 2: Rename Folders and Files
```bash
cd /home/iheb/projects/ios

# Rename main folder
mv ToDoList HRManagement

# Rename icon folder
mv ToDoList.icon HRManagement.icon

# Rename app file
mv HRManagement/App/HRManagementApp.swift HRManagement/App/HRManagementApp.swift

# Rename entitlements file
mv HRManagement/ToDoList.entitlements HRManagement/HRManagement.entitlements

# Rename Xcode project (RISKY - may break references)
# mv ToDoList.xcodeproj HRManagement.xcodeproj
```

### Step 3: Update File Contents

**Update HRManagementApp.swift:**
```bash
sed -i 's/HRManagementApp/HRManagementApp/g' HRManagement/App/HRManagementApp.swift
sed -i 's/HRManagement/HRManagement/g' HRManagement/App/HRManagementApp.swift
```

**Update entitlements references:**
```bash
find HRManagement -type f -name "*.swift" -exec sed -i 's/ToDoList\.entitlements/HRManagement.entitlements/g' {} +
```

**Update project references (if you renamed .xcodeproj):**
```bash
# WARNING: This modifies Xcode project file - may break project!
# find HRManagement.xcodeproj -type f -exec sed -i 's/HRManagement/HRManagement/g' {} +
```

### Step 4: Update README and Documentation
```bash
cd /home/iheb/projects/ios
find . -name "*.md" -type f -exec sed -i 's/\/ToDoList\//\/HRManagement\//g' {} +
```

---

## 🔍 Verification Checklist

After renaming, verify:

- [ ] Folder structure updated
- [ ] App file renamed to `HRManagementApp.swift`
- [ ] Entitlements file renamed
- [ ] Code compiles without errors (requires Xcode on macOS)
- [ ] App runs successfully (requires Xcode on macOS)
- [ ] Bundle identifier updated (optional)
- [ ] README and documentation updated

---

## 📝 What to Update in Code

### Files that reference "ToDoList":

1. **HRManagementApp.swift** (formerly HRManagementApp.swift)
   ```swift
   // Change this:
   struct HRManagementApp: App {

   // To this:
   struct HRManagementApp: App {
   ```

2. **ContentView.swift** - May have comments referring to ToDoList
3. **Any documentation files** - Update references

---

## 🎯 Current Status

### ✅ Already HR-Focused (No Changes Needed):
- All Models (Employee.swift, Country.swift)
- All Services (HRFirebaseService.swift, CountryService.swift)
- All Views (DashboardView, EmployeeListView, AddEditEmployeeView)
- All ViewModels (EmployeeViewModel, AuthViewModel)
- All functionality is HR-focused

### ⚠️ Names Only (Need Renaming):
- Folder: `HRManagement/` → `HRManagement/`
- Folder: `ToDoList.icon/` → `HRManagement.icon/`
- File: `HRManagementApp.swift` → `HRManagementApp.swift`
- File: `ToDoList.entitlements` → `HRManagement.entitlements`
- Project: `ToDoList.xcodeproj/` → `HRManagement.xcodeproj/`

---

## 💡 Recommendation

**Best Approach:**
1. ✅ **Keep current folder names for now** - They work fine!
2. ✅ **Focus on functionality** - All code is HR-focused (what matters)
3. ⏳ **Rename later on macOS** - When you have access to Xcode

**Why?**
- The code is already 100% HR-focused
- Folder names don't affect functionality
- Xcode handles renaming safely and updates all references
- Manual renaming on Ubuntu risks breaking the project

---

## 🔧 Alternative: Quick Fix for README

If you just want documentation to reflect proper names:

```bash
cd /home/iheb/projects/ios

# Update README references
sed -i 's/ToDoList\/App/HRManagement\/App/g' README.md
sed -i 's/ToDoList folder/HRManagement folder/g' README.md

# Update other docs
find . -name "*.md" -exec sed -i 's/ToDoList folder/HRManagement folder/g' {} +
```

This updates documentation without touching the actual code structure.

---

## 📞 Need Help?

If you encounter issues after renaming:
1. Restore from backup: `cp -r ../ios_backup_* ../ios`
2. Open in Xcode on macOS to fix references
3. Use "Clean Build Folder" in Xcode

---

**Summary:** The project is fully functional and HR-focused in code. Folder names are cosmetic and can be changed later when you have Xcode on macOS. No rush! 🚀
