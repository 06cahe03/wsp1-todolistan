require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
        return @db if @db

        @db = SQLite3::Database.new(DB_PATH)
        @db.results_as_hash = true

        return @db
    end

    get "/" do
        redirect("/todos")
    end

    get "/todos" do
        @todos = db.execute("SELECT * FROM todos");
        ap @todos
        erb(:'todos/index')
    end

    get "/todos/new" do
        erb(:'todos/new')
    end

    post "/todos" do
        if params["completed"] == "on"
            params["completed"] = 1
        else
            params["completed"] = 0
        end
        db.execute("INSERT INTO todos (name, description, completed) VALUES (:name, :description, :completed)", params)
        redirect("/todos")
    end

    get "/todos/:id/edit" do |id|
        @todo = db.execute("SELECT * FROM todos WHERE id = ?", id).first
        ap @todo
        erb(:'todos/edit')
    end

    post "/todos/:id/update" do |id|
        if params["completed"] == "on"
            params["completed"] = 1
        else
            params["completed"] = 0
        end
        db.execute("UPDATE todos SET name = :name, description = :description, completed = :completed WHERE id = :id", params)
        redirect("/todos")
    end

    post "/todos/:id/delete" do |id|
        db.execute("DELETE FROM todos WHERE id = ?", id)
        redirect("/todos")
    end

    get "/todos/:id" do |id|
        @todo = db.execute("SELECT * FROM todos WHERE id = ?", id).first
        ap @todo
        erb(:'todos/show')
    end

end
