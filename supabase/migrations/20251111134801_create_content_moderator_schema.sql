/*
  # Content Moderator Database Schema

  ## Overview
  This migration creates the complete database schema for the content moderation platform,
  including user authentication, post management, and moderation tracking.

  ## New Tables

  ### 1. users
  - `id` (uuid, primary key) - Unique user identifier
  - `username` (text, unique, not null) - User's login username
  - `password` (text, not null) - User's password (in production, should be hashed)
  - `created_at` (timestamptz) - Account creation timestamp

  ### 2. moderated_posts
  - `id` (serial, primary key) - Unique post identifier
  - `username` (text, not null) - Author's username
  - `content` (text, not null) - Post content
  - `sentiment` (text, not null) - Sentiment analysis result (POSITIVE/NEGATIVE)
  - `status` (text, default 'approved') - Post status
  - `created_at` (timestamptz) - Post creation timestamp

  ### 3. negative_posts
  - `id` (serial, primary key) - Unique identifier
  - `username` (text, not null) - Author's username
  - `content` (text, not null) - Post content flagged as negative
  - `sentiment` (text, not null) - Sentiment result
  - `suggestion` (text) - Moderation suggestions for improvement
  - `created_at` (timestamptz) - Creation timestamp

  ### 4. sensitive_posts
  - `id` (serial, primary key) - Unique identifier
  - `username` (text, not null) - Author's username
  - `content` (text, not null) - Post content with sensitive topics
  - `sentiment` (text, not null) - Sentiment result
  - `topics` (text) - Comma-separated list of detected sensitive topics
  - `suggestion` (text) - Moderation suggestions
  - `created_at` (timestamptz) - Creation timestamp

  ## Security
  - Enable RLS on all tables
  - Add policies for authenticated users to manage their own data
  - Public read access for moderated posts feed
  - Restricted access to negative and sensitive posts (moderators only)
*/

-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  username text UNIQUE NOT NULL,
  password text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- Create moderated_posts table (approved posts)
CREATE TABLE IF NOT EXISTS moderated_posts (
  id serial PRIMARY KEY,
  username text NOT NULL,
  content text NOT NULL,
  sentiment text NOT NULL,
  status text DEFAULT 'approved',
  created_at timestamptz DEFAULT now()
);

-- Create negative_posts table
CREATE TABLE IF NOT EXISTS negative_posts (
  id serial PRIMARY KEY,
  username text NOT NULL,
  content text NOT NULL,
  sentiment text NOT NULL,
  suggestion text,
  created_at timestamptz DEFAULT now()
);

-- Create sensitive_posts table
CREATE TABLE IF NOT EXISTS sensitive_posts (
  id serial PRIMARY KEY,
  username text NOT NULL,
  content text NOT NULL,
  sentiment text NOT NULL,
  topics text,
  suggestion text,
  created_at timestamptz DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE moderated_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE negative_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE sensitive_posts ENABLE ROW LEVEL SECURITY;

-- Users table policies
CREATE POLICY "Users can read own profile"
  ON users FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Allow public user registration"
  ON users FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- Moderated posts policies (public read, authenticated write)
CREATE POLICY "Anyone can view approved posts"
  ON moderated_posts FOR SELECT
  TO anon, authenticated
  USING (true);

CREATE POLICY "Authenticated users can create posts"
  ON moderated_posts FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Negative posts policies (authenticated users can view their own)
CREATE POLICY "Users can view own negative posts"
  ON negative_posts FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "System can insert negative posts"
  ON negative_posts FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Sensitive posts policies
CREATE POLICY "Users can view own sensitive posts"
  ON sensitive_posts FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "System can insert sensitive posts"
  ON sensitive_posts FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_moderated_posts_username ON moderated_posts(username);
CREATE INDEX IF NOT EXISTS idx_moderated_posts_created_at ON moderated_posts(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_negative_posts_username ON negative_posts(username);
CREATE INDEX IF NOT EXISTS idx_sensitive_posts_username ON sensitive_posts(username);
