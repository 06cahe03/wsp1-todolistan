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
        redirect("/todos")
    end

    get "/todos/:id/edit" do |id|
        @todo = db.execute("SELECT * FROM todos WHERE id = ?", id).first
        ap @todo
        erb(:'todos/edit')
    end

    post "/todos/:id/update" do |id|
        redirect("/todos")
    end

    post "/todos/:id/delete" do |id|
        redirect("/todos")
    end

    get "/todos/:id" do |id|
        @todo = db.execute("SELECT * FROM todos WHERE id = ?", id).first
        ap @todo
        erb(:'todos/show')
    end

end
