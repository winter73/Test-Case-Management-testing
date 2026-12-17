import yaml
import requests
import asyncio
import aiohttp
import itertools
from robot.libraries.BuiltIn import BuiltIn
from robot.api import logger
from urllib.parse import urlencode
import json
from datetime import datetime, timedelta
import os
from dotenv import load_dotenv

try:
    from robot.api.deco import keyword
    ROBOT = False
except Exception:
    ROBOT = False
@keyword("GET IDENTIFIER")
def get_attribute_value(file_name, attribute1, attribute2):
    with open(file_name, 'r') as file:
        yaml_dict = yaml.safe_load(file)
    value = yaml_dict.get(attribute1, {}).get(attribute2)
    return value

# Example usage
file_name = 'tcms_client/src/tests/elementIdentifier.yml'
attribute1 = 'loginPage'
attribute2 = 'userName'
def get_base_url():  
    env = BuiltIn().get_variable_value('${ENV}', default='qa')
    if env == 'dev':  
        return 'https://nta-dev.int.net.nokia.com/api/v1/tcms/'  
    elif env == 'qa':  
        return 'https://nta-qa.int.net.nokia.com/api/v1/tcms/'  
    elif env == 'prod':  
        return 'https://nta.int.net.nokia.com/api/v1/tcms/'  
    else:  
        # raise ValueError(f"Unknown environment: {env}. Please set ENV to 'dev', 'qa', or 'prod'.") 
        return 'https://nta-qa.int.net.nokia.com/api/v1/tcms/'  
    
accessToken = 'dGNtc19hZG1pbjo1YWU0OTc1OC0wNzg1LTQ5MWItYmVkYy05YWQwM2QwYzlmNjIK'
# result = get_attribute_value(file_name, attribute1, attribute2)
# print(f"The value of attribute2 '{attribute2}' is: {result}")
             
async def fetch_data(url, access_token):
    try:
        # async with aiohttp.ClientSession() as session:
        async with aiohttp.ClientSession(connector=aiohttp.TCPConnector(ssl=False)) as session:
            # headers = {'x-token': access_token}
            headers = {'Authorization': 'Bearer ' + access_token}
            print("headers:", headers)
            async with session.get(url, headers=headers) as response:
                print("response:", response)
                response.raise_for_status()
                return await response.json()
    except aiohttp.ClientError as error:
        print(f"An error occurred: {error}")

def load_environment_variables(env_file=".env"):
    """Loads environment variables from a .env file."""
    load_dotenv(env_file)
    return os.environ

# @keyword("GET PROJECTS")
# def get_projects(access_token, owner=None):
#     loop = asyncio.get_event_loop()
#     baseURL = get_base_url()  
#     url = baseURL + 'projects?item_per_page=200&current_page=1&sort_by=name&is_asc_order=true'
    
    
#     data = loop.run_until_complete(fetch_data(url, access_token))
#     # Close the event loop
#     #loop.close()

#     projects = data['data']['content']
#     if owner is not None:
#         projects = [project for project in projects if project.get("owner") == owner]

#     return projects
@keyword("GET PROJECTS")  
def get_projects(access_token, owner=None):  
    loop = asyncio.get_event_loop()  
    baseURL = get_base_url()  
    projects = []  
    current_page = 1  
    items_per_page = 200  

    while True:  
        # Construct the URL with pagination parameters  
        url = f"{baseURL}projects?item_per_page={items_per_page}&current_page={current_page}&sort_by=name&is_asc_order=true"  
        data = loop.run_until_complete(fetch_data(url, access_token))  
        print("data:", data)  

        # Extract total_items from the paging section of the response  
        total_items = data.get('data', {}).get('paging', {}).get('total_items', 0)  # Safely get total_items  
        print("total_items:", total_items)  

        # Verify that there's valid content in the response  
        if not data or 'data' not in data or 'content' not in data['data']:  
            break  # Stop loop if response is empty or malformed  
        
        # Add projects from current page to the projects list  
        projects.extend(data['data']['content'])  
        
        # Calculate total_pages based on total_items and items_per_page  
        total_pages = -(-total_items // items_per_page)  # Ceiling division to get the total number of pages  
        print("total_pages:", total_pages)  

        if current_page >= total_pages:  
            break  # Stop if we've reached the last page  

        current_page += 1  # Move to next page  
        print("current_page:", current_page)  

    # Filter by owner if specified  
    if owner is not None:  
        projects = [project for project in projects if project.get("owner") == owner]  

    return projects  


@keyword("DELETE PROJECT WITH PREFIX")  
def delete_project_with_prefix(prefix, access_token):  
    baseURL = get_base_url()  
    url = f"{baseURL}projects"  
    
    # Build the query parameters  
    params = {  
        'prefix': prefix,  
    }  
    
    # Build the URL with query parameters  
    url_with_params = build_url(url, params)  
    
    # Define the headers with the Authorization token  
    headers = {'Authorization': 'Bearer ' + access_token}  

    # Make the DELETE request with the headers  
    response = requests.delete(url_with_params, headers=headers, verify=False)  
    
    # Optionally, you can log the response status and content for debugging  
    print("Response Status Code:", response.status_code)  
    print("Response Content:", response.content)  

    # Handle the response as needed  
    if response.status_code == 204:  # No Content - Successful deletion  
        print("Project deleted successfully.")  
    else:  
        print("Failed to delete project. Status Code:", response.status_code)  
        print("Response Message:", response.text)  

@keyword("GET TAGS")
def get_tags(owner=None):
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = baseURL + 'tags'
    data = loop.run_until_complete(fetch_data(url, accessToken))
    return_tags=[]
    tags = data['data']
    for tag in tags:
        return_tags.append(tag.get("name"))
    # if owner is not None:
    #     tags = [tags for tag in tags if tag.get("owner") == owner]

    return return_tags

@keyword("CHECK PROJECT")
def check_project_by_name(search_string):
    dictionaries = get_projects()
    for dictionary in dictionaries:
        if dictionary.get("name") == search_string:
            return True
    return False

@keyword("GET PROJECT STATE")
def get_status_by_name(search_string):
    dictionaries = get_projects()
    for dictionary in dictionaries:
        if dictionary.get("name").strip() == search_string.strip():
            return dictionary.get("state")
    return None

# print(get_status_by_name("Test"))
@keyword("GET PROJECTS WITH ACTIVE STATE")
def get_projects_with_active_state(owner=None):
    dictionaries = get_projects()
    active_projects = []
    for dictionary in dictionaries:
        if dictionary.get("state") == "ACTIVE" and (owner is None or dictionary.get("owner") == owner):
            active_projects.append(dictionary)
            if len(active_projects) == 2:
                break
    return active_projects

@keyword("GET PROJECTS WITH INACTIVE STATE")
def get_projects_with_inactive_state(owner=None):
    dictionaries = get_projects()
    inactive_projects = []
    for dictionary in dictionaries:
        if dictionary.get("state") == "INACTIVE" and (owner is None or dictionary.get("owner") == owner):
            inactive_projects.append(dictionary)
            if len(inactive_projects) == 2:
                break
    return inactive_projects

@keyword("GET PROJECTS WITH BLOCKED STATE")
def get_projects_with_blocked_state(owner=None):
    dictionaries = get_projects()
    blocked_projects = []
    for dictionary in dictionaries:
        if dictionary.get("state") == "BLOCKED" and (owner is None or dictionary.get("owner") == owner):
            blocked_projects.append(dictionary)
            if len(blocked_projects) == 2:
                break
    return blocked_projects


@keyword("GET ORDERED PROJECTS")
def get_project_names(attribute="state", order="asc"):
    dictionaries = get_projects()

    # Sort the projects based on the specified attribute and order
    sorted_projects = sorted(dictionaries, key=lambda x: x[attribute], reverse=(order == "desc"))

    # Extract only the project names from the sorted projects
    project_names = [project["name"] for project in sorted_projects]

    return project_names

@keyword("GET PROJECT NAME FOR DATE")
def get_project_name_for_date(attribute="state", order="asc"):
    project_names = get_project_names(attribute, order)
    print(f"Project name: {project_names}")
    for project_name in project_names:
        if(project_name[0:3]=="RAT"):
            date = project_name[3:13]
            # logger.warn(project_name[3:13] )
            return [project_name, date]

@keyword("GET NEXT DAY")
def get_next_day(date_str):
    # Parse the date string into a datetime object
    date_object = datetime.strptime(date_str, '%Y-%m-%d')
    # Add one day
    next_day = date_object + timedelta(days=1)
    # Return the next day as a string in the same format
    return next_day.strftime('%Y-%m-%d')

@keyword("GET NEXT WEEK")
def get_next_week(date_str):
    # Parse the date string into a datetime object
    date_object = datetime.strptime(date_str, '%Y-%m-%d')
    # Add one day
    next_day = date_object + timedelta(days=7)
    # Return the next day as a string in the same format
    return next_day.strftime('%Y-%m-%d')

@keyword("CHECK SEQUENCE")
def check_sequence(arr1, arr2):
    min_length = min(len(arr1), len(arr2))
    
    for i in range(min_length):
        if arr1[i].strip() != arr2[i].strip():
            return False
    
    return True

@keyword("CHECK UNIQUE ELEMENTS")
def check_unique_elements(arrays):
    seen_elements = []

    for array in arrays:
        for element in array:
            if element in seen_elements:
                return False
            seen_elements.append(element)

    return True

@keyword("DATA CLEANING")
def data_cleaning(array1,array2):
    filtered_data = [(element.split('\n', 2)[1], index) for element, index in zip(array1, array2) if element != '']
    # Sort the filtered data based on the indexes
    sorted_data = sorted(filtered_data, key=lambda x: int(x[1]))

    # Extract the elements from the sorted data
    result = [element for element, _ in sorted_data]

    return result

def build_url(base_url, params):
    query_string = urlencode(params)
    full_url = f"{base_url}?{query_string}"
    return full_url


@keyword("GET PROJECT MILESTONES")
def get_project_milestones(project_prefix):
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/milestones"    
    params = {
        'item_per_page': 200,
        'current_page': 1,
        'sort_by': 'name',
        'is_asc_order': 'true',
        'project': project_prefix
    }

    # Build the URL with query parameters
    url_with_params = build_url(url, params)

    # Now pass the constructed URL to your fetch_data function
    data = loop.run_until_complete(fetch_data(url_with_params, accessToken))

    milestones = data['data']['content']
    # logger.warn(milestones)
    return milestones

@keyword("TRIM AND LOWERCASE")
def trim_and_lowercase(string):
    temp = string.strip()
    temp = temp.replace(" ", "")
    temp = temp.lower()
    return temp
@keyword("DELETE MILESTONE BACKEND")
def delete_milestone_backend(milestone_id):
    baseURL = get_base_url()  
    url = f"{baseURL}projects/milestones"    
    milestone_id 
    params = {
        'milestone_id': milestone_id,
    }
    # Build the URL with query parameters
    url_with_params = build_url(url, params)
    requests.delete(url_with_params)

@keyword("GET ALL PROJECT TEMPLATES")
def get_all_project_templates():
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/templates"    
    
    # Build the URL with query parameters
    data = loop.run_until_complete(fetch_data(url,accessToken))
    # logger.warn(data)
    return data

@keyword("GET PROJECT TEMPLATE DETAIL")
def get_project_template_detail(name):
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/templates/detail"    
    params = {
        'project_template_name': name,
    }
    # Build the URL with query parameters
    url_with_params = build_url(url, params)
    data = loop.run_until_complete(fetch_data(url_with_params,accessToken))
    # logger.warn(data)
    if isinstance(data, str):
        data = json.loads(data)
    return data

@keyword("GET ALL TEST CASE TEMPLATES")
def get_all_test_case_templates():
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/test-cases/templates"    
    
    # Build the URL with query parameters
    data = loop.run_until_complete(fetch_data(url,accessToken))
    # logger.warn(data)
    return data    

@keyword("GET TEST CASE TEMPLATE DETAIL")
def get_test_case_template_detail(name):
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/test-cases/templates/detail"    
    params = {
        'test_case_template_name': name,
    }
    # Build the URL with query parameters
    url_with_params = build_url(url, params)
    data = loop.run_until_complete(fetch_data(url_with_params,accessToken))
    # logger.warn(data)
    if isinstance(data, str):
        data = json.loads(data)
    return data

@keyword("GET ALL TEST PLAN TEMPLATES")
def get_all_test_plan_templates():
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/test-plans/templates"    
    
    # Build the URL with query parameters
    data = loop.run_until_complete(fetch_data(url,accessToken))
    # logger.warn(data)
    return data  

@keyword("GET TEST PLAN TEMPLATE DETAIL")
def get_test_plan_template_detail(name):
    loop = asyncio.get_event_loop()
    baseURL = get_base_url()  
    url = f"{baseURL}projects/test-plans/templates/detail"    
    params = {
        'test_plan_template_name': name,
    }
    # Build the URL with query parameters
    url_with_params = build_url(url, params)
    data = loop.run_until_complete(fetch_data(url_with_params,accessToken))
    # logger.warn(data)
    if isinstance(data, str):
        data = json.loads(data)
    return data
