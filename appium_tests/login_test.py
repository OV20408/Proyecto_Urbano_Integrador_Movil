from appium import webdriver
from appium.options.android import UiAutomator2Options
from appium.webdriver.common.appiumby import AppiumBy
import time
import os

os.environ['ANDROID_HOME'] = r'C:\Users\Renato\AppData\Local\Android\Sdk'
os.environ['ANDROID_SDK_ROOT'] = r'C:\Users\Renato\AppData\Local\Android\Sdk'

print("=== PRUEBA DE LOGIN ===\n")

options = UiAutomator2Options()
options.platform_name = 'Android'
options.device_name = 'emulator-5554'
options.app = r'C:\Users\Renato\Desktop\AppIntegrador\Proyecto_Urbano_Integrador_Movil\build\app\outputs\flutter-apk\app-debug.apk'

print("Conectando...")
driver = webdriver.Remote('http://localhost:4723', options=options)
time.sleep(5)

try:
    print("App abierta. Buscando campos...")
    
    campos = driver.find_elements(AppiumBy.CLASS_NAME, 'android.widget.EditText')
    print(f"Campos encontrados: {len(campos)}")
    
    print("\n1. Ingresando Email...")
    campos[0].send_keys('usuario@correo.com')
    
    print("2. Ingresando Contraseña...")
    campos[1].send_keys('123456')
    
    print("3. Presionando Ingresar...")
    # Buscar el botón por diferentes métodos
    try:
        boton = driver.find_element(AppiumBy.XPATH, '//android.widget.Button')
    except:
        try:
            boton = driver.find_element(AppiumBy.CLASS_NAME, 'android.widget.Button')
        except:
            boton = driver.find_element(AppiumBy.XPATH, '//*[contains(@text, "INGRESAR") or contains(@content-desc, "INGRESAR")]')
    
    boton.click()
    
    time.sleep(3)
    print("\n✓ LOGIN COMPLETADO\n")
    
except Exception as e:
    print(f"\nERROR: {e}")
    driver.save_screenshot('error.png')
    print("Screenshot guardado en error.png")

finally:
    driver.quit()