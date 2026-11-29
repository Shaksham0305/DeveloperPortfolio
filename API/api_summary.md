# API Interaction Summary

## What is a REST API?

A REST API allows different applications to communicate
over the internet using HTTP requests. It enables clients
to retrieve, create, update and delete data from a server.
The data is commonly exchanged in JSON format.

## HTTP Status Codes

| Status Code | Meaning |
|-------------|---------|
| 200 OK | The request was successful. |
| 404 Not Found | The requested resource could not be found. |

## APIs Used

- GitHub API: Retrieves public GitHub profile information.
- JSONPlaceholder API: Provides sample posts for testing.

## jq Filter

The following filter was used to extract GitHub profile data:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Filter | Description |
|--------|-------------|
| .name | Extracts the profile name. |
| .public_repos | Extracts the public repository count. |
| .followers | Extracts the follower count. |
| .created_at | Extracts the account creation date. |

The curly braces create a new JSON object containing
only the required fields.

## Conclusion

This task demonstrates how to fetch API responses using
curl, store JSON data in files and extract useful
information using jq.
