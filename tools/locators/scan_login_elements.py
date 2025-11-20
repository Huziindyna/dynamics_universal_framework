#!/usr/bin/env python3
"""
Login Screen Element Scanner
Finds login form elements (username, password, login button) for Dynamics apps
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
import json
import time
import sys

# App configuration
APPS = {
    "lucy": {
        "package": "com.dynamicspluscustomer",
        "activity": ".MainActivity",
        "name": "Lucy"
    },
    "leo": {
        "package": "com.dynamicsplusresource",
        "activity": ".MainActivity",
        "name": "Leo"
    },
    "leopplus": {
        "package": "com.dynamicsplussupervisor",
        "activity": ".MainActivity",
        "name": "LeoPlus"
    },
    "max": {
        "package": "com.dynamicsplusvendor",
        "activity": ".MainActivity",
        "name": "Max"
    },
    "support": {
        "package": "com.dynamicsplussupport",
        "activity": ".MainActivity",
        "name": "Support"
    }
}

APPIUM_SERVER = "http://localhost:4723"

def get_element_info(element):
    """Extract useful info from an element"""
    try:
        info = {
            "tag": element.tag_name,
            "text": element.text,
            "content-desc": element.get_attribute("content-desc"),
            "hint": element.get_attribute("hint"),
            "resource-id": element.get_attribute("resource-id"),
            "xpath": get_xpath(element)
        }
        return {k: v for k, v in info.items() if v}
    except:
        return {}

def get_xpath(element):
    """Get XPath of an element"""
    try:
        return element.location
    except:
        return None

def scan_login_screen(app_key, app_config):
    """Scan login screen for elements"""
    print(f"\n{'='*60}")
    print(f"Scanning {app_config['name']} App Login Screen")
    print(f"Package: {app_config['package']}")
    print(f"{'='*60}\n")
    
    try:
        # Setup options
        options = UiAutomator2Options()
        options.platform_name = "Android"
        options.device_name = "emulator-5554"
        options.app_package = app_config["package"]
        options.app_activity = app_config["activity"]
        options.automation_name = "UiAutomator2"
        options.auto_grant_permissions = True
        options.no_reset = True
        
        # Create driver
        driver = webdriver.Remote(APPIUM_SERVER, options=options)
        print("✓ App launched successfully")
        
        # Wait for app to load
        time.sleep(3)
        
        # Find EditText fields (usually for username/password)
        print("\n--- EditText Fields (Input Fields) ---")
        try:
            edittexts = driver.find_elements(AppiumBy.XPATH, "//android.widget.EditText")
            print(f"Found {len(edittexts)} EditText field(s):\n")
            for i, field in enumerate(edittexts, 1):
                text = field.text or field.get_attribute("hint") or field.get_attribute("content-desc") or "No text/hint"
                print(f"  {i}. Text/Hint: {text}")
                print(f"     XPath: //android.widget.EditText[{i}]")
                print(f"     Hint: {field.get_attribute('hint')}")
                print(f"     Text: {field.text}")
                print(f"     Resource-ID: {field.get_attribute('resource-id')}")
                print()
        except Exception as e:
            print(f"Error scanning EditText: {e}\n")
        
        # Find Buttons
        print("--- Buttons ---")
        try:
            buttons = driver.find_elements(AppiumBy.XPATH, "//android.widget.Button")
            print(f"Found {len(buttons)} Button(s):\n")
            for i, btn in enumerate(buttons, 1):
                text = btn.text or btn.get_attribute("content-desc") or "No text"
                print(f"  {i}. Text: {text}")
                print(f"     XPath: //android.widget.Button[@text='{text}']")
                print()
        except Exception as e:
            print(f"Error scanning Buttons: {e}\n")
        
        # Find clickable views
        print("--- Clickable Views ---")
        try:
            clickables = driver.find_elements(AppiumBy.XPATH, "//*[@clickable='true' and (@text != '' or @content-desc != '')]")
            print(f"Found {len(clickables)} clickable element(s):\n")
            for i, elem in enumerate(clickables[:5], 1):  # Show first 5
                text = elem.text or elem.get_attribute("content-desc") or "No text"
                tag = elem.tag_name
                print(f"  {i}. [{tag}] Text: {text}")
                print()
        except Exception as e:
            print(f"Error scanning clickables: {e}\n")
        
        # Close app
        driver.quit()
        print("✓ App closed\n")
        
    except Exception as e:
        print(f"✗ Error: {e}\n")

def main():
    print("\n" + "="*60)
    print("DYNAMICS APPS LOGIN ELEMENT SCANNER")
    print("="*60)
    print("\nThis tool scans each app's login screen to find element locators.")
    print("Results will help update the login test files.\n")
    
    # Scan all apps
    for app_key, app_config in APPS.items():
        try:
            scan_login_screen(app_key, app_config)
        except Exception as e:
            print(f"Failed to scan {app_config['name']}: {e}\n")
        
        # Wait between apps
        time.sleep(2)
    
    print("="*60)
    print("SCAN COMPLETE")
    print("="*60)
    print("\nUse the discovered locators to update your test files:")
    print("  - tests/Lucy/login.robot")
    print("  - tests/Leo/login.robot")
    print("  - tests/LeoPlus/login.robot")
    print("  - tests/Max/login.robot")
    print("  - tests/DynamicsSupport/login.robot")
    print("\n")

if __name__ == "__main__":
    main()
