import { LightningElement, wire } from 'lwc';
import getGitHubUserData from '@salesforce/apex/GitHubController.getGitHubUserData';
import getGitHubRepositories from '@salesforce/apex/GitHubController.getGitHubRepositories';

export default class GithubDashboard extends LightningElement {
    userData;
    userError;

    repositories;
    reposError;

    @wire(getGitHubUserData)
    wiredGitHubData({ data, error }) {
        if (data) {
            this.userData = data;
            this.userError = undefined;
        } else if (error) {
            this.userError = error.body ? error.body.message : error.message;
            this.userData = undefined;
        }
    }

    @wire(getGitHubRepositories)
    wiredGitHubRepos({ data, error }) {
        if (data) {
            this.repositories = data;
            this.reposError = undefined;
        } else if (error) {
            this.reposError = error.body ? error.body.message : error.message;
            this.repositories = undefined;
        }
    }

    get hasData() {
        return this.userData || this.repositories;
    }

    get error() {
        return this.userError || this.reposError;
    }
}
