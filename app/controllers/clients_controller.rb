class ClientsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found_response
  before_action :set_client, only: %i[ show update destroy ]

  def index
    clients = Client.all
    render json: clients, status: :ok
  end

  def show
    render json: @client, status: :ok
  end

  def create
    client = Client.new(client_params)
    if client.save
      render json: client, status: :created
    else
      render json: client.errors, status: :unprocessable_entity
    end
  end

  def update
    if @client.update(client_params)
      render json: @client, status: :ok
    else
      render json: @client.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @client.destroy
    head :no_content
  end

  private

  def set_client
    @client = Client.find(params[:id])
  end

  def client_params
    params.require(:client).permit(:name, :cdp, :phone)
  end

  def render_not_found_response
    render json: { error: "Client not found" }, status: :not_found
  end
end
