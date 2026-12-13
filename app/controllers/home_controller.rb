class HomeController < ApplicationController
    def index
    end

    def hello
        @posts = Post.all
        @message = "이런 짓은 모 야메룽다!"
    end

    def calculator
    end

    def result
        @plusResult = params[:num1].to_i + params[:num2].to_i
    end

    def write
    end

    def create
        post = Post.new
        post.title = params[:title]
        post.content = params[:content]
        post.save

        redirect_to "/hello"
    end

    def modify

    end
end