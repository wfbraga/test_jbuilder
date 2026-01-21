class ClientsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found_response
  def index
    @clients = Client.all
  end
  def show
    @client = Client.find(params[:id])
  end
  def create
    @client = Client.new(client_params)
    if @client.save
      render "show", status: :created
    else
      render json: @client.errors, status: :unprocessable_entity
    end
  end

  def update
    @client = Client.find(params[:id])
    if @client.update(client_params)
      render "show", status: :ok
    else
      render json: @client.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @client = Client.find(params[:id])
    @client.destroy
    head :no_content
  end

  private
  def client_params
    params.required(:client).permit(:id, :name, :cdp, :phone)
  end

  def render_not_found_response
    render json: { error: "Client not found" }, status: :not_found
  end
end
