from selenium.webdriver.common.by import By
from selenium.webdriver.common.action_chains import ActionChains
from selenium.common.exceptions import NoSuchElementException, TimeoutException, WebDriverException
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from robot.api.deco import keyword
import os,time
import logging


logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


class CustomSeleniumActions:
    def __init__(self):
        self.driver = None

    def _get_driver(self):
        """Fetch the WebDriver instance from SeleniumLibrary."""
        if not self.driver:
            from robot.libraries.BuiltIn import BuiltIn
            self.driver = BuiltIn().get_library_instance('SeleniumLibrary').driver

    @keyword("Click And Hold And Drop")
    def click_and_hold_and_drop(self, source_locator, target_locator, strategy="xpath", timeout=10, retries=3):
        """
        Performs a click-and-hold action on the source element and moves it to the target element.

        Args:
            source_locator (str): Locator for the source element.
            target_locator (str): Locator for the target element.
            strategy (str): Locator strategy (default is 'xpath'). Options: 'css', 'id', etc.
            timeout (int): Maximum time to wait for elements to become interactable.
            retries (int): Number of retries in case of intermittent failures.
        """
        self._get_driver()

        strategies = {
            "xpath": By.XPATH,
            "css": By.CSS_SELECTOR,
            "id": By.ID,
            "name": By.NAME,
            "class": By.CLASS_NAME,
            "tag": By.TAG_NAME,
            "link": By.LINK_TEXT,
            "partial_link": By.PARTIAL_LINK_TEXT
        }

        if strategy not in strategies:
            raise ValueError(f"Invalid strategy '{strategy}'. Supported strategies: {list(strategies.keys())}")

        attempt = 0
        while attempt < retries:
            try:
                # Wait for elements to be visible and interactable
                wait = WebDriverWait(self.driver, timeout)
                source_element = wait.until(
                    EC.presence_of_element_located((strategies[strategy], source_locator))
                )
                target_element = wait.until(
                    EC.presence_of_element_located((strategies[strategy], target_locator))
                )

                # Perform drag-and-drop
                actions = ActionChains(self.driver)
                actions.click_and_hold(source_element).move_to_element(target_element).release().perform()

                print(f"Successfully dragged element from {source_locator} to {target_locator}.")
                return

            except (NoSuchElementException, TimeoutException) as e:
                print(f"Attempt {attempt + 1}/{retries} failed: {e}")
                if attempt == retries - 1:
                    raise
            except WebDriverException as e:
                print(f"WebDriver error occurred: {e}")
                raise
            except Exception as e:
                print(f"Unexpected error: {e}")
                raise
            finally:
                attempt += 1
    
    @keyword("Drag And Drop Into Folder")
    def drag_and_drop_into_folder(self, source_locator, folder_locator, strategy="xpath", timeout=10):
        """
        Drag and drop a source element into a folder element.

        Args:
            source_locator (str): Locator for the source element.
            folder_locator (str): Locator for the folder element.
            strategy (str): Locator strategy (default is 'xpath').
            timeout (int): Maximum time to wait for elements to be interactable.
        """
        self._get_driver()

        strategies = {
            "xpath": By.XPATH,
            "css": By.CSS_SELECTOR,
            "id": By.ID,
            "name": By.NAME,
            "class": By.CLASS_NAME,
            "tag": By.TAG_NAME,
            "link": By.LINK_TEXT,
            "partial_link": By.PARTIAL_LINK_TEXT
        }

        if strategy not in strategies:
            raise ValueError(f"Invalid strategy '{strategy}'. Supported strategies: {list(strategies.keys())}")

        wait = WebDriverWait(self.driver, timeout)

        # Locate elements
        source_element = wait.until(
            EC.presence_of_element_located((strategies[strategy], source_locator))
        )
        folder_element = wait.until(
            EC.presence_of_element_located((strategies[strategy], folder_locator))
        )

        # Perform drag-and-drop
        actions = ActionChains(self.driver)
        actions.click_and_hold(source_element).move_to_element(folder_element).release().perform()
        print(f"Successfully dragged {source_locator} into folder {folder_locator}.")

    @keyword("Get Last Part From Path")  
    def get_last_part_from_path(path):  
        """  
        Returns the last part of the file path.  
        
        :param path: Full file path (string)  
        :return: Last part of the path (string)  
        """  
        # parts = path.split(os.sep) 
        parts = path.split("\\")  
        return parts[-1]  # Return the last part  
    
    @keyword("Get Template Path")
    def get_template_path(self, template="PerformanceTestsuite.xml"):
        """
        Returns the absolute path of the template file.
        
        :param template: Name of the template file (default is 'PerformanceTestsuite.xml')
        :return: Absolute path to the template file
        """
        path = os.path.dirname(os.path.abspath(__file__))
        path = os.path.dirname(path)  
        template_file_path = os.path.join(path, template)
        logger.info(f"Template file path: {template_file_path}")
        return template_file_path

    @keyword("Upload File")
    def upload_file(self, locator_type, locator_value, file_path, wait_for_element=None, timeout=10):
        """
        Uploads a file to a webpage and optionally waits for a confirmation element.

        :param locator_type: Locator type (e.g., 'id', 'name', 'xpath')
        :param locator_value: Locator value for the file input element
        :param file_path: Absolute path to the file to upload
        :param wait_for_element: Optional element locator to wait for after uploading (e.g., confirmation message)
        :param timeout: Timeout duration for waiting (default is 10 seconds)
        :return: None
        """
        try:
            # Ensure the file exists before proceeding
            if not os.path.isfile(file_path):
                logger.error(f"File not found: {file_path}")
                raise ValueError(f"File not found: {file_path}")

            # Wait for the file input element to be visible
            self._get_driver()  # Assuming _get_driver is a method to get WebDriver
            element = WebDriverWait(self.driver, timeout).until(
                EC.presence_of_element_located((getattr(By, locator_type.upper()), locator_value))
            )
            # Upload the file by sending the file path to the file input element
            element.send_keys(file_path)
            logger.info(f"Send File '{file_path}' path .")
            
            # Optionally wait for a success element (confirmation message, etc.)
            time.sleep(2)
            if wait_for_element:
                logger.info(f"Waiting for element: {wait_for_element}")
                # Always assume XPath for wait_for_element
                waited_element = WebDriverWait(self.driver, timeout).until(
                    EC.visibility_of_element_located((By.XPATH, wait_for_element))
                )
                if waited_element.is_displayed():
                    logger.info(f"Upload confirmed by element: {wait_for_element}")
                else:
                    logger.warning(f"Element found but not visible: {wait_for_element}")

        except FileNotFoundError:
            logger.error(f"File '{file_path}' not found.")
            raise
        except Exception as e:
            logger.error(f"Failed to upload file '{file_path}' to element '{locator_value}': {e}")
            raise RuntimeError(f"Failed to upload file '{file_path}' to element '{locator_value}': {e}")
        