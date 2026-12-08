public with sharing class GitHubController {

    @AuraEnabled(cacheable=true)
    public static GitHubUserDTO getGitHubUserData() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:GitHub_Named_Credential/user');
        req.setMethod('GET');
        req.setHeader('Accept', 'application/vnd.github+json');
        req.setHeader('X-GitHub-Api-Version', '2022-11-28');

        Http http = new Http();
        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            return (GitHubUserDTO) JSON.deserialize(res.getBody(), GitHubUserDTO.class);
        } else {
            throw new AuraHandledException('Failed to fetch GitHub data. Status: ' + res.getStatus() + ' Code: ' + res.getStatusCode());
        }
    }
}