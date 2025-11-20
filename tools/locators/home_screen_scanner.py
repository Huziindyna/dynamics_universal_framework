#!/usr/bin/env python3
"""
Advanced Appium Inspector - Captures app state after login
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
import time
from pathlib import Path

def load_config():
    """Load configuration from variables.robot"""
    config = {
        "appium_url": "http://localhost:4723",
        "platform": "Android",
        "device": "emulator-5554",
        "package": "com.dynamicsplusresource",
        "activity": ".MainActivity",
        "username": "aditya",
        "password": "1234567"
    }
    return config

def find_all_clickable_elements(driver):
    """Find all clickable elements on screen"""
    try:
        elements = driver.find_elements(AppiumBy.XPATH, "//*[@clickable='true']")
        return elements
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
    if element_info.get("resource_id") and element_info.get("resource_id") != "null":
        resource_id = element_info["resource_id"]
        return f"//*[@resource-id='{resource_id}']"
    
    if element_info.get("text"):
        text = element_info["text"]
        class_name = element_info.get("class", "")
        if class_name:
            return f"//{class_name}[@text='{text}']"
    
    if element_info.get("content_desc"):
        content_desc = element_info["content_desc"]
        class_name = element_info.get("class", "")
        if class_name:
            return f"//{class_name}[@content-desc='{content_desc}']"
        else:
            return f"//*[@content-desc='{content_desc}']"
    
    return None

def main():
    """Main execution"""
    print("\n" + "="*60)
    print("Advanced Appium Inspector - Post-Login State")
    print("="*60)
    
    config = load_config()
    
    print(f"\nConnecting to Appium Server...")
    
    try:
        options = UiAutomator2Options()
        options.app_package = config['package']
        options.app_activity = config['activity']
        options.platform_name = config['platform']
        options.device_name = config['device']
        options.auto_grant_permissions = True
        options.new_command_timeout = 60
        
        driver = webdriver.Remote(config['appium_url'], options=options)
        
        print("✓ Connected to Appium Server")
        print("✓ App launched\n")
        
        time.sleep(3)
        
        # Enter credentials
        print("📝 Entering login credentials...")
        username_field = driver.find_element(AppiumBy.XPATH, "//android.widget.EditText[@text='Username']")
        password_field = driver.find_element(AppiumBy.XPATH, "//android.widget.EditText[@text='Password']")
        
        username_field.send_keys(config['username'])
        password_field.send_keys(config['password'])
        print("✓ Credentials entered")
        
        # Click login
        print("🔘 Clicking login button...")
        login_button = driver.find_element(AppiumBy.XPATH, "//android.view.ViewGroup[@content-desc='Login']")
        login_button.click()
        
        print("✓ Login button clicked")
        print("⏳ Waiting for home screen to load...")
        
        time.sleep(5)  # Wait for navigation
        
        # Capture post-login elements
        print("\n" + "="*60)
        print("Post-Login Screen Elements")
        print("="*60 + "\n")
        
        elements = find_all_clickable_elements(driver)
        print(f"Found {len(elements)} clickable elements on post-login screen:\n")
        
        for i, element in enumerate(elements, 1):
            info = get_element_info(element)
            xpath = generate_xpath(info)
            
            # Skip empty elements
            if not info.get('text') and not info.get('resource_id') and not info.get('content_desc'):
                continue
            
            print(f"Element {i}:")
            print(f"  Text: {info.get('text', 'N/A')}")
            print(f"  Resource ID: {info.get('resource_id', 'N/A')}")
            print(f"  Content Desc: {info.get('content_desc', 'N/A')}")
            print(f"  Class: {info.get('class', 'N/A')}")
            print(f"  XPath: {xpath}\n")
            
            # Look for home-related elements
            if any(keyword in str(info).lower() for keyword in ['home', 'dashboard', 'main', 'menu']):
                print(f"  ⭐ POTENTIAL HOME SCREEN ELEMENT ⭐")
                print(f"  Recommended XPath: {xpath}\n")
        
        print("\n" + "="*60)
        print("Recommendations:")
        print("="*60)
        print("\n1. Look for home screen elements above")
        print("2. Update resources/variables.robot with the HOME_SCREEN locator")
        print("3. Example:")
        print("   ${HOME_SCREEN}    <XPath from above>")
        print("\n✓ Session closing...\n")
        
        driver.quit()
        
    except Exception as e:
        print(f"\n✗ Error: {str(e)}")
        print("\nTroubleshooting:")
        print("1. Ensure login credentials are correct")
        print("2. Ensure Appium Server is running")
        print("3. Try again with more wait time")

if __name__ == "__main__":
    main()
