class OshisController < ApplicationController
  before_action :set_oshi, only: %i[ show edit update destroy ]

  # GET /oshis or /oshis.json
  def index
  if params[:query].present?
    @oshis = Oshi.joins(:group).where(
      "oshis.name LIKE :q OR groups.name LIKE :q",
      q: "%#{params[:query]}%"
    )
    @search_mode = true
  else
    @oshis = Oshi.all
    @search_mode = false
  end
end


  # GET /oshis/1 or /oshis/1.json
  def show
   @oshi = Oshi.find(params[:id])
  end

  def new
  @oshi = Oshi.new
  @groups = Group.all
  end
  # GET /oshis/1/edit
  def edit
     @oshi = Oshi.find(params[:id])
     @groups = Group.all
  end

  # POST /oshis or /oshis.json
  def create
　　　　 @oshi = current_user.oshis.build(oshi_params)
        @groups = Group.all

    respond_to do |format|
      if @oshi.save
        format.html { redirect_to @oshi, notice: "Oshi was successfully created." }
        format.json { render :show, status: :created, location: @oshi }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @oshi.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /oshis/1 or /oshis/1.json
  def update
    @oshi = Oshi.find(params[:id])
    @groups = Group.all
 
    respond_to do |format|
      if @oshi.update(oshi_params)
        format.html { redirect_to @oshi, notice: "Oshi was successfully updated." }
        format.json { render :show, status: :ok, location: @oshi }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @oshi.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /oshis/1 or /oshis/1.json
  def destroy
    @oshi.destroy!

    respond_to do |format|
      format.html { redirect_to oshis_path, status: :see_other, notice: "Oshi was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_oshi
      @oshi = Oshi.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def oshi_params
       params.require(:oshi).permit(:group_id, :name, :description)
    end
end
