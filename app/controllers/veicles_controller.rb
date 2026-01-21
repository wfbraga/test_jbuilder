class VeiclesController < ApplicationController
  before_action :set_veicle, only: %i[ show update destroy ]

  # GET /veicles
  def index
    @veicles = Veicle.all

    render json: @veicles
  end

  # GET /veicles/1
  def show
    render json: @veicle
  end

  # POST /veicles
  def create
    @veicle = Veicle.new(veicle_params)

    if @veicle.save
      render json: @veicle, status: :created, location: @veicle
    else
      render json: @veicle.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /veicles/1
  def update
    if @veicle.update(veicle_params)
      render json: @veicle
    else
      render json: @veicle.errors, status: :unprocessable_content
    end
  end

  # DELETE /veicles/1
  def destroy
    @veicle.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_veicle
      @veicle = Veicle.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def veicle_params
      params.expect(veicle: [ :name, :type, :color, :plate, :year ])
    end
end
