#!/usr/bin/env python3
"""
Home Screen Scanner - finds elements after successful login
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
import time

# Credentials
CREDENTIALS = {
    "lucy": {"username": "521613125", "password": "12345678", "package": "com.dynamicspluscustomer"},
    "leo": {"username": "osama", "password": "1234567", "package": "com.dynamicsplusresource"},
    "leopplus": {"username": "aditya", "password": "123456", "package": "com.dynamicsplussupervisor"},
    "max": {"username": "plumbing", "password": "123456789", "package": "com.dynamicsplusvendor"},
    "support": {"username": "osama", "password": "1234567", "package": "com.dynamicsplussupport"}
}

APPIUM_SERVER = "http://localhost:4723"

def login_and_scan(app_name, app_config):
    """Login to app and scan home screen"""
    print(f"\n{'='*60}")
    print(f"Scanning {app_name.upper()} Home Screen")
    print(f"{'='*60}\n")
    
    try:
        options = UiAutomator2Options()
        options.platform_name = "Android"
        options.device_name = "emulator-5554"
        options.app_package = app_config["package"]
        options.app_activity = ".MainActivity"
        options.automation_name = "UiAutomator2"
        options.auto_grant_permissions = True
        options.no_reset = True
        
        driver = webdriver.Remote(APPIUM_SERVER, options=options)
        print("✓ App launched")
        time.sleep(2)
        
        # Find and fill username field
        username_field = driver.find_element(AppiumBy.XPATH, "//android.widget.EditText[@hint='Username' or @hint='Mobile Number' or @hint='User Name']")
        username_field.clear()
        username_field.send_keys(app_config["username"])
        print(f"✓ Username entered: {app_config['username']}")
        
        # Find and fill password field
        password_field = driver.find_element(AppiumBy.XPATH, "//android.widget.EditText[@hint='Password']")
        password_field.clear()
        password_field.send_keys(app_config["password"])
        print(f"✓ Password entered")
        
        # Click login button
        login_btn = driver.find_element(AppiumBy.XPATH, "//*[@text='Login']")
        login_btn.click()
        print("✓ Login clicked")
        
        # Wait for navigation
        time.sleep(3)
        
        # Get page source to analyze home screen
        print("\n--- Home Screen Elements ---")
        try:
            # Try to find common home screen indicators
            textviews = driver.find_elements(AppiumBy.XPATH, "//android.widget.TextView[@text and string-length(@text) > 0]")
            print(f"\nFound {len(textviews)} TextViews with text:\n")
            shown = set()
            for tv in textviews[:10]:
                text = tv.text
                if text and text not in shown:
                    print(f"  • {text}")
                    shown.add(text)
        except Exception as e:
            print(f"Error scanning TextViews: {e}")
        
        try:
            # Look for buttons or navigation elements
            buttons = driver.find_elements(AppiumBy.XPATH, "//*[@clickable='true' and (@text or @content-desc)]")
            print(f"\n\nFound {len(buttons)} clickable elements:\n")
            shown = set()
            for btn in buttons[:8]:
                text = btn.text or btn.get_attribute("content-desc")
                if text and text not in shown:
                    print(f"  • {text}")
                    shown.add(text)
        except Exception as e:
            print(f"Error scanning clickables: {e}")
        
        driver.quit()
        print("\n✓ App closed\n")
        
    except Exception as e:
        print(f"✗ Error: {e}\n")
        try:
            driver.quit()
        except:
            pass

# Main
print("\n" + "="*60)
print("HOME SCREEN SCANNER - POST LOGIN")
print("="*60)

for app_name, app_config in CREDENTIALS.items():
    try:
        login_and_scan(app_name, app_config)
        time.sleep(1)
    except Exception as e:
        print(f"Failed to scan {app_name}: {e}\n")

print("="*60)
print("SCAN COMPLETE")
print("="*60 + "\n")
