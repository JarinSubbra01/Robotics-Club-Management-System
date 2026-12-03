# PROJECT STATE

## Project
Robotics Club Management System

## Current Phase
01 - Database Creation

## Phase Status
Awaiting manual verification

## Database Name
RoboticsClubDB

## Database Tables
- Users
- Components
- BorrowRequests
- BorrowItems
- LoginHistory

## Database Reference
database/DATABASE.sql

## Phase Scripts
database/Phase_01.sql
database/Phase_01_Test.sql

## Relationships

Users.id -> BorrowRequests.user_id
Users.id -> LoginHistory.user_id

Users.id -> BorrowRequests.reviewed_by
Users.id -> BorrowRequests.issued_by
Users.id -> BorrowRequests.returned_by

BorrowRequests.id -> BorrowItems.request_id
Components.id -> BorrowItems.component_id

## User Roles
- member
- admin

## Membership ID
Generate from Users.id.
Example: RC-0001

## Request Statuses
- Pending
- Approved
- Borrowed
- Rejected
- Return Requested
- Returned
- Cancelled

## Inventory Rules

Pending requests do not change stock.

Approved requests reserve available stock.

Borrowing duration starts at physical handover.

Admin confirms physical return.

Only usable returned stock becomes available again.

Overdue is calculated from due_date.

## Initial Design Decisions

One borrowing duration per request.

Initial approval and return operate on the full request.

Student and contact fields are optional in the database.

All database timestamps use SQL Server local time.

Component image paths are stored in the database.

## Stored Procedures
None created yet.

## Python Functions
None created yet.

## HTML Files
None created yet.

## Coding Preferences

- Simple beginner-friendly code.
- Full code for every changed file.
- Comments above important operations.
- Use CREATE PROCEDURE for new procedures.
- Use ALTER for existing procedures when needed.
- Avoid GO.
- Avoid SET NOCOUNT ON unless necessary.
- Keep IDENTITY(1,1).
- Avoid unnecessary try-except.
- Use minimum necessary if-else.
- Bootstrap 5.3.3.
- Mention Bootstrap version in HTML comments.
- No custom CSS.
- JavaScript only when necessary.

## Next Phase
02 - Signup, Login, Logout and User Roles