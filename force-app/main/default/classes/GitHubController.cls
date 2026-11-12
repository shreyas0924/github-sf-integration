public with sharing class GitHubController {

    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getGitHubUserData() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:GitHub_Named_Credential/user');
        req.setMethod('GET');
        req.setHeader('Accept', 'application/vnd.github+json');
        req.setHeader('X-GitHub-Api-Version', '2022-11-28');

        Http http = new Http();
        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            return (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        } else {
            throw new AuraHandledException('Failed to fetch GitHub data. Status: ' + res.getStatus() + ' Code: ' + res.getStatusCode());
        }
    }
}