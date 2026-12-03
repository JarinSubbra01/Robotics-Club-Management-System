# Frontend Development Plan

## Project
Robotics Club Inventory and Borrowing Management System

## Developer
Developer 2 - Frontend

## Technology
- HTML
- Bootstrap 5.3.3
- JavaScript only when necessary
- No custom CSS

## Coding Rules
- Use simple HTML.
- Add comments above important elements.
- Mention Bootstrap version above its CDN link.
- Match form actions with Flask routes.
- Match input names with Python request.form keys.
- Do not rename agreed variables independently.

## Public Pages
- login.html
- signup.html

## Member Pages
- member_dashboard.html
- cart.html
- my_borrowings.html
- profile.html

## Admin Pages
- admin_dashboard.html
- add_component.html
- edit_component.html
- manage_components.html
- manage_members.html
- borrow_requests.html
- manage_returns.html
- borrowing_history.html

## Signup Fields
- full_name
- student_id
- department
- phone
- email
- username
- password

## Login Fields
- username
- password

## Component Information
- name
- category
- description
- total_quantity
- available_quantity
- image_path

## Borrow Request Information
- Selected components
- Quantity of each component
- duration_days
- purpose

## Design
- Responsive Bootstrap layout
- Component cards with pictures
- Simple navigation bar
- Blue primary buttons
- Green success buttons
- Red warning or delete buttons
- Separate member and admin dashboards

## Current Phase
Phase 01 - Planning

## Next Phase
Phase 02 - Signup, Login and Logout