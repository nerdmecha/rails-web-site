class HomeController < ApplicationController
    def index
    end

    def hello
        @message = "이런 짓은 모 야메룽다!"
    end

    def calculator
    end

    def result
        @plusResult = params[:num1].to_i + params[:num2].to_i
    end
end