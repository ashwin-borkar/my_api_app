class Api::OrdersController < ApplicationController

  def create
    order = Order.find_by(external_id: params[:external_id])

    if order.present?
      if order.placed_at < 15.minutes.ago
        render json: { error: "Order locked" }, status: 422
        return
      else
        order.line_items.update_all(original: false)
      end
    else
      order = Order.new
    end

    order.assign_attributes(order_params)
    order.save!

    params[:line_items].each do |item|

      order.line_items.create!(
        sku: item[:sku],
        qunty: item[:qunty],
        original: true
      )
    end

    # background job
    binding.pry
    SkuStateJob.perform_later(order.id)

    render json: { message: "Order saved successfully" }
  end

  private

  def order_params
    params.permit(:external_id, :placed_at, :located_at)
  end

end