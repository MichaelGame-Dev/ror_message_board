# README
This app is a simple Ruby on Rails message app.
Very limited styling.

This is taking a typical message board format but adding in some trickier parts for the models. User model is built with Rails 8's built in auth. 

The user model has many posts and comments
Posts have many comments
Both posts and comments have a polymorphic connection to Posts and comments. The user giving a rating must be unique. So it can either be +1, nothing, or -1.
The sum of likes on a user's posts and comments are calced.

Users can edit their own posts, comments and profile.

Built unsing Rails 8.02
