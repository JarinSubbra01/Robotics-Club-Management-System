-- =============================================
-- ROBOTICS CLUB MANAGEMENT SYSTEM
-- PHASE 01: DATABASE CREATION
-- =============================================


-- Create a new database
CREATE DATABASE RoboticsClubDB;


-- Select the database
USE RoboticsClubDB;


-- =============================================
-- TABLE 1: USERS
-- Stores member and administrator information
-- =============================================

CREATE TABLE Users (

    -- Automatically generated user ID
    id INT PRIMARY KEY IDENTITY(1,1),

    -- Full name of the user
    full_name NVARCHAR(100) NOT NULL,

    -- Student information
    student_id VARCHAR(50),
    department NVARCHAR(100),

    -- Contact information
    phone VARCHAR(20),
    email VARCHAR(100),

    -- Login information
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,

    -- Every new account is a member by default
    role VARCHAR(10) NOT NULL DEFAULT 'member',

    -- 1 means active, 0 means inactive
    is_active BIT NOT NULL DEFAULT 1,

    -- Automatically save registration date
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    -- Only member and admin roles are allowed
    CHECK (role IN ('member', 'admin'))
);


-- =============================================
-- TABLE 2: COMPONENTS
-- Stores robotics component inventory
-- =============================================

CREATE TABLE Components (

    -- Automatically generated component ID
    id INT PRIMARY KEY IDENTITY(1,1),

    -- Component name
    name NVARCHAR(100) NOT NULL,

    -- Component category
    category NVARCHAR(50) NOT NULL,

    -- Additional component information
    description NVARCHAR(500),

    -- Total usable component quantity
    total_quantity INT NOT NULL DEFAULT 0,

    -- Currently available quantity
    available_quantity INT NOT NULL DEFAULT 0,

    -- Location of component image
    image_path VARCHAR(255),

    -- 1 means active, 0 means inactive
    is_active BIT NOT NULL DEFAULT 1,

    -- Quantity cannot be negative
    CHECK (total_quantity >= 0),

    CHECK (available_quantity >= 0),

    -- Available quantity cannot exceed total quantity
    CHECK (available_quantity <= total_quantity)
);


-- =============================================
-- TABLE 3: BORROW REQUESTS
-- Stores the main borrowing request
-- =============================================

CREATE TABLE BorrowRequests (

    -- Automatically generated request ID
    id INT PRIMARY KEY IDENTITY(1,1),

    -- ID of the member who submits the request
    user_id INT NOT NULL,

    -- Requested borrowing duration in days
    duration_days INT NOT NULL,

    -- Reason for borrowing
    purpose NVARCHAR(500) NOT NULL,

    -- New requests are pending by default
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',

    -- Date and time of request submission
    request_date DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    -- Actual component handover date
    borrow_date DATETIME2,

    -- Expected return deadline
    due_date DATETIME2,

    -- Actual confirmed return date
    return_date DATETIME2,

    -- Time when the member requests a return
    return_requested_at DATETIME2,

    -- Admin who approves or rejects the request
    reviewed_by INT,

    -- Time of approval or rejection
    reviewed_at DATETIME2,

    -- Admin who hands over the components
    issued_by INT,

    -- Admin who confirms physical return
    returned_by INT,

    -- Optional comments from administrator
    admin_note NVARCHAR(500),

    -- Connect request to a registered user
    FOREIGN KEY (user_id) REFERENCES Users(id),

    -- Connect admin actions to registered users
    FOREIGN KEY (reviewed_by) REFERENCES Users(id),
    FOREIGN KEY (issued_by) REFERENCES Users(id),
    FOREIGN KEY (returned_by) REFERENCES Users(id),

    -- Duration must be greater than zero
    CHECK (duration_days > 0),

    -- Only these request statuses are allowed
    CHECK (status IN (
        'Pending',
        'Approved',
        'Borrowed',
        'Rejected',
        'Return Requested',
        'Returned',
        'Cancelled'
    ))
);


-- =============================================
-- TABLE 4: BORROW ITEMS
-- Stores multiple components in one request
-- =============================================

CREATE TABLE BorrowItems (

    -- Automatically generated item ID
    id INT PRIMARY KEY IDENTITY(1,1),

    -- ID of the borrowing request
    request_id INT NOT NULL,

    -- ID of the selected component
    component_id INT NOT NULL,

    -- Number of components requested
    quantity INT NOT NULL,

    -- Connect item to a borrowing request
    FOREIGN KEY (request_id)
        REFERENCES BorrowRequests(id),

    -- Connect item to the component inventory
    FOREIGN KEY (component_id)
        REFERENCES Components(id),

    -- Quantity must be greater than zero
    CHECK (quantity > 0),

    -- Same component cannot appear twice
    -- inside the same borrowing request
    UNIQUE (request_id, component_id)
);


-- =============================================
-- TABLE 5: LOGIN HISTORY
-- Stores successful login records
-- =============================================

CREATE TABLE LoginHistory (

    -- Automatically generated login record ID
    id INT PRIMARY KEY IDENTITY(1,1),

    -- ID of the user who logged in
    user_id INT NOT NULL,

    -- Automatically save login date and time
    login_time DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    -- Connect login history to the user
    FOREIGN KEY (user_id) REFERENCES Users(id)
);


-- =============================================
-- DISPLAY ALL TABLE DATA
-- =============================================

SELECT * FROM Users;

SELECT * FROM Components;

SELECT * FROM BorrowRequests;

SELECT * FROM BorrowItems;

SELECT * FROM LoginHistory;