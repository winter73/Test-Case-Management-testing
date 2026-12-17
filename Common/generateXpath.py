from bs4 import BeautifulSoup
import re

def generate_xpath(html_element):
    """Generate possible XPath expressions for a given HTML element."""
    soup = BeautifulSoup(html_element, "html.parser")
    element = soup.find()

    if not element:
        print("Invalid HTML input. Please enter a valid HTML element.")
        return

    tag = element.name
    attrs = element.attrs

    # Basic XPath with tag
    xpath_list = [f"//{tag}"]

    # XPath with class
    if "class" in attrs:
        class_xpath = f"//{tag}[@class='{ ' '.join(attrs['class']) }']"
        xpath_list.append(class_xpath)

    # XPath with id
    if "id" in attrs:
        id_xpath = f"//{tag}[@id='{attrs['id']}']"
        xpath_list.append(id_xpath)

    # XPath with text content (if present)
    if element.text.strip():
        text_xpath = f"//{tag}[contains(text(), '{element.text.strip()}')]"
        xpath_list.append(text_xpath)

    # XPath with all attributes
    attr_conditions = " and ".join([f"@{key}='{value}'" for key, value in attrs.items()])
    if attr_conditions:
        attr_xpath = f"//{tag}[{attr_conditions}]"
        xpath_list.append(attr_xpath)

    # Display generated XPaths
    print("\nGenerated XPath expressions:")
    for xpath in xpath_list:
        print(xpath)

# Run the script with user input
if __name__ == "__main__":
    html_input = input("Enter an HTML element: ")
    generate_xpath(html_input)
