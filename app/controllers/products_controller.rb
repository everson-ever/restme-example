class ProductsController < ApplicationController
  include Restme::Restme

  skip_before_action :verify_authenticity_token
  before_action :initialize_restme

  def index
    render json: pagination_response, status: restme_scope_status
  end

  def show
    render json: model_scope_object, status: restme_scope_status
  end

  def create
    render json: creatable_record, status: restme_create_status
  end

  def update
    render json: updateable_record, status: restme_update_status
  end
end
