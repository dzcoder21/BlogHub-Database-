// BlogHub Database Assignment - MongoDB
// Run in mongosh. Database: bloghub_db

use("bloghub_db");

// Optional reset: uncomment only if you want to remove existing collections.
// db.users.drop();
// db.posts.drop();
// db.comments.drop();

// Create collections
db.createCollection("users");
db.createCollection("posts");
db.createCollection("comments");

// Insert sample users
db.users.insertMany([
  {
    _id: 1,
    name: "Aarav Sharma",
    email: "aarav@example.com",
    passwordHash: "replace_with_secure_hash_1",
    createdAt: new Date()
  },
  {
    _id: 2,
    name: "Priya Singh",
    email: "priya@example.com",
    passwordHash: "replace_with_secure_hash_2",
    createdAt: new Date()
  },
  {
    _id: 3,
    name: "Rohan Verma",
    email: "rohan@example.com",
    passwordHash: "replace_with_secure_hash_3",
    createdAt: new Date()
  }
]);

// Insert sample posts (userId references users._id)
db.posts.insertMany([
  {
    _id: 101,
    userId: 1,
    title: "Getting Started with React",
    content: "React is a JavaScript library for building user interfaces.",
    createdAt: new Date()
  },
  {
    _id: 102,
    userId: 1,
    title: "Understanding REST APIs",
    content: "REST APIs allow applications to communicate over HTTP.",
    createdAt: new Date()
  },
  {
    _id: 103,
    userId: 2,
    title: "SQL vs MongoDB",
    content: "SQL databases use relational tables; MongoDB uses documents.",
    createdAt: new Date()
  }
]);

// Insert sample comments (postId and userId are references)
db.comments.insertMany([
  { _id: 201, postId: 101, userId: 2, commentText: "Great introduction to React!", createdAt: new Date() },
  { _id: 202, postId: 101, userId: 3, commentText: "This helped me understand components.", createdAt: new Date() },
  { _id: 203, postId: 102, userId: 2, commentText: "Can you share more API examples?", createdAt: new Date() }
]);

// READ: all users
db.users.find();

// READ: one post by ID
db.posts.findOne({ _id: 101 });

// READ: all posts by a specific user
db.posts.find({ userId: 1 });

// READ: comments for a post
db.comments.find({ postId: 101 });

// CREATE: add a user
db.users.insertOne({
  _id: 4,
  name: "Neha Gupta",
  email: "neha@example.com",
  passwordHash: "replace_with_secure_hash_4",
  createdAt: new Date()
});

// CREATE: add a post
db.posts.insertOne({
  _id: 104,
  userId: 1,
  title: "CSS Grid Basics",
  content: "CSS Grid helps build two-dimensional layouts.",
  createdAt: new Date()
});

// CREATE: add a comment
db.comments.insertOne({
  _id: 204,
  postId: 101,
  userId: 2,
  commentText: "Looking forward to the next article.",
  createdAt: new Date()
});

// UPDATE: update a post
db.posts.updateOne(
  { _id: 101 },
  { $set: { title: "React Fundamentals" } }
);

// UPDATE: update a comment
db.comments.updateOne(
  { _id: 201 },
  { $set: { commentText: "Excellent introduction to React!" } }
);

// DELETE: delete a comment
db.comments.deleteOne({ _id: 203 });

// DELETE: delete a post and its comments manually.
// MongoDB references do not automatically cascade deletes.
// const postIdToDelete = 103;
// db.comments.deleteMany({ postId: postIdToDelete });
// db.posts.deleteOne({ _id: postIdToDelete });

// Aggregation: posts with author details
db.posts.aggregate([
  {
    $lookup: {
      from: "users",
      localField: "userId",
      foreignField: "_id",
      as: "author"
    }
  },
  { $unwind: "$author" },
  {
    $project: {
      title: 1,
      content: 1,
      authorName: "$author.name",
      createdAt: 1
    }
  }
]);

// Aggregation: comments with commenter details
db.comments.aggregate([
  {
    $lookup: {
      from: "users",
      localField: "userId",
      foreignField: "_id",
      as: "commenter"
    }
  },
  { $unwind: "$commenter" },
  {
    $project: {
      postId: 1,
      commentText: 1,
      commenterName: "$commenter.name"
    }
  }
]);
