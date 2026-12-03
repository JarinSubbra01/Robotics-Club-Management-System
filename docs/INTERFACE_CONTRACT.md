# INTERFACE CONTRACT

## Status

Proposed for Phase 02.
No Flask routes are implemented in Phase 01.

## Signup

HTML file: signup.html
Flask route: /signup
Python function: signup()
Methods: GET, POST

Form input names:

- full_name
- student_id
- department
- phone
- email
- username
- password

New user role: member

Success destination: /login

Error variable: error

## Login

HTML file: login.html
Flask route: /login
Python function: login()
Methods: GET, POST

Form input names:

- username
- password

## Homepage

Flask route: /
Python function: home()
Method: GET

Member template: member_dashboard.html
Admin template: admin_dashboard.html

## Logout

Flask route: /logout
Python function: logout()
Method: POST

Success destination: /login

## Session Variables

- user_id
- username
- role

## Important Rules

HTML form action must match Flask route.

HTML input name must match request.form key.

Python variable names must match Jinja variables.

Stored procedure parameters must match Python values.

Admin permissions must be checked by the backend.

Do not change agreed names without updating
both frontend and backend code.

Update this file whenever an interface changes.