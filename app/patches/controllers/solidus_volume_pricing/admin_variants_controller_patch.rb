module SolidusVolumePricing
  module AdminVariantsControllerPatch
    private

    def permitted_resource_params
      super.merge(params.require(:variant).permit(
        :volume_price_model_ids,
        {
          volume_price_model_ids: [],
          volume_prices_attributes: [
            :id,
            :name,
            :discount_type,
            :range,
            :amount,
            :position,
            :role_id,
            :_destroy
          ]
        }
      ))
    end

    ::Spree::Admin::VariantsController.prepend self
  end
end
