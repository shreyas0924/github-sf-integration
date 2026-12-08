# Salesforce GitHub Integration


## Connect Github to Salesforce 

- Create a GitHub Oauth App
     - Settings > Developer Settings > OAuth Apps
- Copy the Client ID and Client Secret
- Update the Homepage URL to https://<your-my-domain>.lightning.force.com
- Leave it here...we'll come back to this step later

- Create an Auth Provider in Salesforce
- Setup > Identity > Auth Providers
- Create a new Auth Provider, choose GitHub in the 'Provider Type'
- Add the Name, URL Suffix, Consumer Key (Client ID), Consumer Secret (Client Secret)
     - Authorize Endpoint URL : https://github.com/login/oauth/authorize
     - Token Endpoint URL : https://github.com/login/oauth/access_token
- Save
- Copy the callback url from the created auth provider details page, paste it in the "redirect uri" in your Github OAuth app and save.

- External Credential & Named Credential Setup
- Create an External Credential
     - Named Credentials > External Credentials > New
     - Fill name, label, Authentication Protocol - OAuth 2.0, Authentication Flow Type - Browser Flow, Identity Provider - Created Identity Provider
     - Create a Principal from the created external credential's record page.
     - fill the parameter name, Sequence Number - 1, Identity Type - Named Principal
     - save
- Create a Named Credential
     - fill label, name, url - https://api.github.com , external credential - created one, Generate Authorization Header - true
     - save
- Authenticate
     - Go to External Credentials record, for the created Principal there is an action - Authenticate
     - Authenticate via the browser.
- Create a permission set to assign the external credential/s to specific users.