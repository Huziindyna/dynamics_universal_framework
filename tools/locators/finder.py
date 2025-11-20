#!/usr/bin/env python3
"""
Appium Element Locator Finder
Automatically inspects the Android app and finds element locators
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
import json
import time
from pathlib import Path

def load_config():
    """Load configuration from variables.robot"""
    config_file = Path(__file__).parent / "resources" / "variables.robot"
    config = {
        "appium_url": "http://localhost:4723",
        "platform": "Android",
        "device": "emulator-5554",
        "package": "com.dynamicsplusresource",
        "activity": ".MainActivity",
    }
    return config

def find_elements_by_text(driver, text):
    """Find elements by visible text"""
    try:
        xpath = f"//*[contains(@text, '{text}')]"
        elements = driver.find_elements(AppiumBy.XPATH, xpath)
        return elements
    except:
        return []

def find_editable_fields(driver):
    """Find all editable text fields in the current screen"""
    try:
        fields = driver.find_elements(AppiumBy.XPATH, "//android.widget.EditText")
        return fields
    except:
        return []

def find_buttons(driver):
    """Find all buttons in the current screen"""
    try:
        buttons = driver.find_elements(AppiumBy.XPATH, "//android.widget.Button")
        # Also find clickable elements that might act as buttons
        clickables = driver.find_elements(AppiumBy.XPATH, "//*[@clickable='true']")
        return buttons + clickables
    except:
        return []

def get_element_info(element):
    """Extract useful information from an element"""
    try:
        info = {
            "tag": element.tag_name,
            "text": element.text,
            "resource_id": element.get_attribute("resource-id"),
            "class": element.get_attribute("class"),
            "content_desc": element.get_attribute("content-desc"),
            "enabled": element.is_enabled(),
            "visible": element.is_displayed(),
        }
        return info
    except Exception as e:
        return {"error": str(e)}

def generate_xpath(element_info):
    """Generate XPath for an element"""
    # Try resource ID first
    if element_info.get("resource_id") and element_info.get("resource_id") != "null":
        resource_id = element_info["resource_id"]
        return f"//*[@resource-id='{resource_id}']"
    
    # Try by text
    if element_info.get("text"):
        text = element_info["text"]
        class_name = element_info.get("class", "")
        if class_name:
            return f"//{class_name}[@text='{text}']"
        else:
            return f"//*[@text='{text}']"
    
    # Try by content description
    if element_info.get("content_desc"):
        content_desc = element_info["content_desc"]
        class_name = element_info.get("class", "")
        if class_name:
            return f"//{class_name}[@content-desc='{content_desc}']"
        else:
            return f"//*[@content-desc='{content_desc}']"
    
    return None

def find_login_elements(driver):
    """Scan the app and find login-related elements"""
    print("\n" + "="*60)
    print("Scanning for UI Elements")
    print("="*60 + "\n")
    
    results = {
        "edit_fields": [],
        "buttons": [],
        "all_elements": []
    }
    
    # Find all EditText fields (input fields)
    print("📝 Searching for input fields (EditText)...")
    edit_fields = find_editable_fields(driver)
    for i, field in enumerate(edit_fields, 1):
        info = get_element_info(field)
        xpath = generate_xpath(info)
        print(f"\n  Field {i}:")
        print(f"    Text: {info.get('text', 'N/A')}")
        print(f"    Resource ID: {info.get('resource_id', 'N/A')}")
        print(f"    XPath: {xpath}")
        print(f"    Content Desc: {info.get('content_desc', 'N/A')}")
        
        results["edit_fields"].append({
            "index": i,
            "info": info,
            "xpath": xpath
        })
    
    # Find all buttons
    print("\n\n🔘 Searching for buttons...")
    buttons = find_buttons(driver)
    for i, button in enumerate(buttons, 1):
        info = get_element_info(button)
        xpath = generate_xpath(info)
        print(f"\n  Button {i}:")
        print(f"    Text: {info.get('text', 'N/A')}")
        print(f"    Resource ID: {info.get('resource_id', 'N/A')}")
        print(f"    XPath: {xpath}")
        print(f"    Content Desc: {info.get('content_desc', 'N/A')}")
        
        results["buttons"].append({
            "index": i,
            "info": info,
            "xpath": xpath
        })
    
    return results

def identify_login_fields(edit_fields):
    """Try to identify which fields are username and password"""
    print("\n\n" + "="*60)
    print("Element Identification")
    print("="*60 + "\n")
    
    username_field = None
    password_field = None
    
    for field in edit_fields:
        info = field["info"]
        resource_id = info.get("resource_id", "").lower()
        content_desc = info.get("content_desc", "").lower()
        
        # Try to identify username field
        if any(keyword in resource_id or keyword in content_desc 
               for keyword in ["username", "user", "email", "login"]):
            username_field = field
            print(f"✓ Username Field Found:")
            print(f"  XPath: {field['xpath']}")
            print(f"  Resource ID: {info.get('resource_id')}")
        
        # Try to identify password field
        if any(keyword in resource_id or keyword in content_desc 
               for keyword in ["password", "pass", "pwd"]):
            password_field = field
            print(f"\n✓ Password Field Found:")
            print(f"  XPath: {field['xpath']}")
            print(f"  Resource ID: {info.get('resource_id')}")
    
    return username_field, password_field

def save_recommendations(edit_fields, buttons, username_field, password_field):
    """Save recommendations to a file"""
    recommendations = {
        "timestamp": time.strftime("%Y-%m-%d %H:%M:%S"),
        "identified_fields": {
            "username": username_field,
            "password": password_field
        },
        "all_edit_fields": edit_fields,
        "all_buttons": buttons,
        "next_steps": [
            "1. Review the identified fields above",
            "2. Update resources/variables.robot with correct locators",
            "3. Re-run the smoke tests",
            "4. If tests still fail, manually inspect in Appium Inspector"
        ]
    }
    
    output_file = Path(__file__).parent / "locator_findings.json"
    with open(output_file, 'w') as f:
        # Custom JSON encoder for complex objects
        def default_handler(obj):
            return str(obj)
        
        json.dump(recommendations, f, indent=2, default=default_handler)
    
    print(f"\n✓ Recommendations saved to: {output_file}")
    return output_file

def main():
    """Main execution"""
    print("\n" + "="*60)
    print("Appium Element Locator Finder")
    print("="*60)
    
    config = load_config()
    
    print(f"\nConnecting to Appium Server...")
    print(f"  URL: {config['appium_url']}")
    print(f"  Package: {config['package']}")
    print(f"  Activity: {config['activity']}\n")
    
    try:
        # Setup Appium options
        options = UiAutomator2Options()
        options.app_package = config['package']
        options.app_activity = config['activity']
        options.platform_name = config['platform']
        options.device_name = config['device']
        options.auto_grant_permissions = True
        options.new_command_timeout = 60
        
        # Create driver
        driver = webdriver.Remote(config['appium_url'], options=options)
        
        print("✓ Connected to Appium Server")
        print("✓ App launched successfully\n")
        
        # Wait for app to load
        time.sleep(3)
        
        # Find elements
        results = find_login_elements(driver)
        
        # Identify login fields
        username_field, password_field = identify_login_fields(results["edit_fields"])
        
        # Save recommendations
        output_file = save_recommendations(
            results["edit_fields"],
            results["buttons"],
            username_field,
            password_field
        )
        
        print("\n" + "="*60)
        print("Next Steps:")
        print("="*60)
        print("1. Review the findings above")
        print("2. Update resources/variables.robot with the correct XPaths")
        print("3. Run: python -m robot tests/Lucy/smoke.robot")
        print(f"4. Detailed findings saved to: {output_file}\n")
        
        # Cleanup
        driver.quit()
        print("✓ Session closed")
        
    except Exception as e:
        print(f"\n✗ Error: {str(e)}")
        print("\nTroubleshooting:")
        print("1. Ensure Appium Server is running: appium")
        print("2. Ensure emulator is running: emulator -avd emulator-5554")
        print("3. Ensure Lucy APK is installed: adb install apps/Lucy.apk")
        print("4. Check port 4723 is not in use")

if __name__ == "__main__":
    main()
