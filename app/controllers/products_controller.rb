class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show edit update destroy ]

  # GET /products or /products.json
  def index
    # current_page = (params[:page] || 1).to_i
    # @products = Product.desc_order.page(current_page)
    @products = Product.all
    @products_grouped = Product.order(:status).group_by(&:status)
    @layout = params[:layout]
    @data = Product.group(:status).count

    respond_to do |format|
      format.html
      format.xlsx do
        render xlsx: "index", filename: "products.xlsx"
      end
    end
  end

  # GET /products/1 or /products/1.json
  def show
  end

  # GET /products/new
  def new
    @product = Product.new
  end

  # GET /products/1/edit
  def edit
  end

  # POST /products or /products.json
  def create
    @product = Product.new(product_params)

    respond_to do |format|
      if @product.save
        format.html { redirect_to @product, notice: "Produto criado exitosamente" }
        format.json { render :show, status: :created, location: @product }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @product.errors, status: :unprocessable_entity }
      end
    end
  end

# PATCH/PUT /products/1 or /products/1.json

# Rails.logger.info "PARAMS PRODUCT: #{params[:product].inspect}"
# Rails.logger.info "PRODUCT PARAMS: #{product_params.inspect}"
# Rails.logger.info "STATUS ANTES: #{@product.status.inspect}"

# result = @product.update(product_params)

# Rails.logger.info "UPDATE RESULT: #{result.inspect}"
# Rails.logger.info "ERRORES: #{@product.errors.full_messages.inspect}"
# Rails.logger.info "STATUS DESPUES: #{@product.reload.status.inspect}"
# Rails.logger.info "CAMBIOS PREVIOS: #{@product.previous_changes.inspect}"

def update
  respond_to do |format|
    if @product.update(product_params)
      format.html do
        if params[:from] == "index"
          redirect_to products_path, notice: "Product was successfully updated.", status: :see_other
        else
          redirect_to @product, notice: "Product was successfully updated.", status: :see_other
        end
      end
      format.json { render :show, status: :ok, location: @product }
    else
      format.html { render :edit, status: :unprocessable_entity }
      format.json { render json: @product.errors, status: :unprocessable_entity }
    end
  end
end
  # DELETE /products/1 or /products/1.json
  def destroy
    @product.destroy!

    respond_to do |format|
      format.html { redirect_to products_path, notice: "Product was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = Product.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def product_params
      params.require(:product).permit(:name, :body, :status)
    end
end
