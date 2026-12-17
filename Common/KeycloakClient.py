import requests
import time

class KeycloakClient:
    def __init__(self, keycloak_ip=None, keycloak_realm=None, client_id=None, client_secret=None):
        self.keycloak_ip = keycloak_ip
        self.keycloak_realm = keycloak_realm
        self.client_id = client_id
        self.client_secret = client_secret
        self.token_expiry = 0
        self.access_token = None
        self.refresh_token = None

    def configure(self, keycloak_ip, keycloak_realm, client_id, client_secret):
        """Set Keycloak configuration parameters after library import in Robot Framework."""
        self.keycloak_ip = keycloak_ip
        self.keycloak_realm = keycloak_realm
        self.client_id = client_id
        self.client_secret = client_secret

    def get_jwt_token(self):
        """Get new JWT access token."""
        url_get_token = f"{self.keycloak_ip}/realms/{self.keycloak_realm}/protocol/openid-connect/token"
        body = {
            "client_id": self.client_id,
            "client_secret": self.client_secret,
            "grant_type": "client_credentials"
        }
        response = requests.post(url_get_token, data=body, verify=False)
        if response.status_code == 200:
            token_data = response.json()
            self.access_token = token_data["access_token"]
            self.refresh_token = token_data.get("refresh_token", None)
            self.token_expiry = time.time() + token_data.get("expires_in", 60)
            return self.access_token
        else:
            print("Failed to get token:", response.text)
            return None

    def refresh_access_token(self):
        """Refresh JWT token if expired."""
        if not self.refresh_token:
            return self.get_jwt_token()

        url_refresh_token = f"{self.keycloak_ip}/realms/{self.keycloak_realm}/protocol/openid-connect/token"
        body = {
            "client_id": self.client_id,
            "client_secret": self.client_secret,
            "grant_type": "refresh_token",
            "refresh_token": self.refresh_token
        }
        response = requests.post(url_refresh_token, data=body, verify=False)
        if response.status_code == 200:
            token_data = response.json()
            self.access_token = token_data["access_token"]
            self.refresh_token = token_data.get("refresh_token", None)
            self.token_expiry = time.time() + token_data.get("expires_in", 60)
            return self.access_token
        else:
            print("Failed to refresh token:", response.text)
            return None
