CREATE TABLE "User" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phone VARCHAR(15),
    login VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE "Channel" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id UUID REFERENCES "User"(id) ON DELETE SET NULL,
    is_private BOOLEAN,
    password VARCHAR(255),
    age_restricted BOOLEAN,
    created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE "Group" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255),
    owner_id UUID REFERENCES "User"(id) ON DELETE SET NULL,
    parent_id UUID REFERENCES "Group"(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE "GroupUser" (
    group_id UUID REFERENCES "Group"(id) ON DELETE CASCADE,
    user_id UUID REFERENCES "User"(id) ON DELETE CASCADE,
    PRIMARY KEY (group_id, user_id)
);

CREATE TABLE "Choice" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    creator_id UUID REFERENCES "User"(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    image TEXT,
    is_personal BOOLEAN,
    status VARCHAR(50),
    deadline TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE "ChoiceOption" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    choice_id UUID NOT NULL REFERENCES "Choice"(id) ON DELETE CASCADE,
    text VARCHAR(255) NOT NULL,
    position INTEGER NOT NULL
);

CREATE TABLE "Vote" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    choice_id UUID NOT NULL REFERENCES "Choice"(id) ON DELETE CASCADE,
    option_id UUID NOT NULL REFERENCES "ChoiceOption"(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
    voted_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE "ExpertApplication" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
    motivation TEXT,
    status VARCHAR(50) NOT NULL,
    submitted_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE "ExpertProfile" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
    is_incognito BOOLEAN,
    price INTEGER,
    rating REAL
);

CREATE TABLE "Stack" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    creator_id UUID NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
    is_quiz BOOLEAN,
    published BOOLEAN,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE "StackItem" (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    stack_id UUID NOT NULL REFERENCES "Stack"(id) ON DELETE CASCADE,
    choice_id UUID NOT NULL REFERENCES "Choice"(id) ON DELETE CASCADE,
    position INTEGER NOT NULL
);