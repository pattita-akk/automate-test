# Automate Website - Robot Framework Test Automation

A test automation project for website login functionality using [Robot Framework](https://robotframework.org/).

---

## 📁 Project Structure

```
automate-test/
└── automate-website/
    ├── keyword/
    │   ├── common_keyword.robot      # Shared/reusable keywords
    │   └── login_keyword.robot       # Login-specific keywords
    ├── resource/
    │   ├── config/
    │   │   └── setting.robot         # Global settings & configuration
    │   ├── import/
    │   │   └── library_import.robot  # Library imports
    │   ├── locators/
    │   │   ├── login_page.robot      # Login page element locators
    │   │   └── secure_page.robot     # Secure page element locators
    │   ├── testdata/
    │   │   └── testdata.robot        # Test data variables
    │   └── resource.robot            # Main resource file
    └── testcase/
        └── login_testcase.robot      # Login test cases
```

---

## 🧪 Test Cases

The project currently covers the following login scenarios:

| Tag  | Test Case                    | Description                                                          |
|------|------------------------------|----------------------------------------------------------------------|
| TC_1 | Login success                | Verify that users can log in successfully with valid credentials      |
| TC_2 | Login failed – Password incorrect | Verify login fails when a valid username is used with a wrong password |
| TC_3 | Login failed – Username not found | Verify login fails when an invalid username and password are used    |

---

## ⚙️ Prerequisites

- Python 3.8+
- Robot Framework
- SeleniumLibrary (or compatible browser library)

Install dependencies:

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
```

> Make sure you have a compatible WebDriver installed (e.g., ChromeDriver for Google Chrome).

---

## 🚀 Running Tests

Run all test cases:

```bash
robot automate-website/testcase/login_testcase.robot
```

Run a specific test by tag:

```bash
robot --include TC_1 automate-website/testcase/login_testcase.robot
```

Run all tests and generate a report:

```bash
robot --outputdir results automate-website/testcase/login_testcase.robot
```

---

## 📋 Test Case Details

### TC_1 – Login Success
- Opens the website
- Logs in with **valid username** and **valid password**
- Verifies the success message is shown
- Logs out and verifies the logout success message

### TC_2 – Login Failed (Password Incorrect)
- Opens the website
- Logs in with **valid username** and **invalid password**
- Verifies the error message for incorrect password

### TC_3 – Login Failed (Username Not Found)
- Opens the website
- Logs in with **invalid username** and **invalid password**
- Verifies the error message for username not found

---

## 📊 Test Reports

After running tests, Robot Framework generates the following output files in the `results/` directory:

- `output.xml` – Raw test execution data
- `log.html` – Detailed execution log
- `report.html` – High-level test summary

---

## 🔧 Configuration

Test variables such as URLs, usernames, and passwords are managed in:

```
resource/testdata/testdata.robot
resource/config/setting.robot
```

Update these files to match your target environment before running tests.

---

## 📝 Notes

- The project uses the **keyword-driven** testing approach.
- Locators are separated by page for maintainability.
- The browser is automatically closed after each test suite via `Test Teardown   Close Browser`.
