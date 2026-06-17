CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(120) NOT NULL,
    email NVARCHAR(160) NOT NULL UNIQUE,
    hashed_password NVARCHAR(255) NOT NULL,
    is_active BIT DEFAULT 1,
    role NVARCHAR(60) DEFAULT 'requester',
    created_at DATETIME2 DEFAULT SYSUTCDATETIME()
);

CREATE TABLE queues (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(120) NOT NULL UNIQUE,
    description NVARCHAR(MAX) NULL,
    is_active BIT DEFAULT 1
);

CREATE TABLE user_requests (
    id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX) NULL,
    status NVARCHAR(40) DEFAULT 'open',
    priority NVARCHAR(40) DEFAULT 'normal',
    requester_id INT NOT NULL,
    assignee_id INT NULL,
    queue_id INT NOT NULL,
    created_at DATETIME2 DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2 DEFAULT SYSUTCDATETIME(),
    CONSTRAINT fk_user_requests_requester FOREIGN KEY (requester_id) REFERENCES users (id),
    CONSTRAINT fk_user_requests_assignee FOREIGN KEY (assignee_id) REFERENCES users (id),
    CONSTRAINT fk_user_requests_queue FOREIGN KEY (queue_id) REFERENCES queues (id)
);

CREATE TABLE request_updates (
    id INT IDENTITY(1,1) PRIMARY KEY,
    request_id INT NOT NULL,
    author_id INT NOT NULL,
    message NVARCHAR(MAX) NOT NULL,
    created_at DATETIME2 DEFAULT SYSUTCDATETIME(),
    CONSTRAINT fk_request_updates_request FOREIGN KEY (request_id) REFERENCES user_requests (id),
    CONSTRAINT fk_request_updates_author FOREIGN KEY (author_id) REFERENCES users (id)
);
