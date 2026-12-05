# API Integration Report

## 1. Introduction

An API (Application Programming Interface) allows two software applications to communicate and exchange data.

This project demonstrates REST API integration using GitHub REST API and JSONPlaceholder.

## 2. APIs Used

### GitHub REST API

- URL: https://api.github.com/users/Nupur-Shree
- Purpose: Retrieves GitHub profile information.
- Method: GET
- Response: JSON

### JSONPlaceholder API

- URL: https://jsonplaceholder.typicode.com/posts
- Purpose: Retrieves sample post data.
- Method: GET
- Response: JSON
- Records retrieved: 100

## 3. HTTP Status Codes

| Status Code | Meaning |
|-------------|---------|
| 200 | Request successful |
| 404 | Resource not found |
| 500 | Internal server error |

Both API requests returned HTTP 200.

## 4. Tools and Commands

### curl

Used to send HTTP requests and download API responses.

Example:

    curl -L https://api.github.com/users/Nupur-Shree

### jq

Used to extract and filter information from JSON.

Example:

    jq '{name, login, public_repos}' github_profile.json

To count posts:

    jq 'length' sample_posts.json

### Python

The api_fetch.py script uses Python's built-in urllib.request library to:

- Send GET requests.
- Receive API responses.
- Parse JSON data.
- Save responses into local files.
- Handle HTTP and connection errors.

## 5. Project Files

| File | Description |
|------|-------------|
| api_fetch.py | Python API fetching script |
| github_profile.json | GitHub profile response |
| sample_posts.json | JSONPlaceholder posts |
| api_summary.md | API documentation |

## 6. Testing Results

| Test | Result |
|------|--------|
| GitHub API request | Successful |
| JSONPlaceholder request | Successful |
| GitHub JSON saved | Successful |
| Posts JSON saved | Successful |
| Total posts retrieved | 100 |
| Python script execution | Successful |

## 7. Conclusion

This project provided practical experience with REST APIs, HTTP GET requests, JSON data, curl, jq, and Python.

It demonstrated how external API data can be retrieved, processed, and stored for use in software applications.
