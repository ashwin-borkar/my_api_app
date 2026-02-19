class Api::SkuStateController < ApplicationController
  def show
    sku = params[:sku]

    data = SkuState.where(sku: sku).map do |s|
      {
        week: s.week,
        total_quantity: s.total_quantity
      }
    end
    render json: {
      sku: sku,
      summary: data
    }
  end
end
