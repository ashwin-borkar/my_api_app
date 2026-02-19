class SkuStateJob < ApplicationJob
  queue_as :default

  def perform(order_id)
    order = Order.find(order_id)

    week = order.placed_at.strftime("%Y-W%U")

    order.line_items.where(original: true).each do |item|

      sku_state = SkuState.find_or_initialize_by(
        sku: item.sku,
        week: week
      )

      sku_state.total_quantity ||= 0
      sku_state.total_quantity += item.quantity
      sku_state.save!
    end
  end
end