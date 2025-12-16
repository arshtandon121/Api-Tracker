class RatesController < ApplicationController
  def index
    @snapshots = RateSnapshot.order(created_at: :desc).limit(50)
  end

  def new

    @default_token = "" # Token initially empty
    @addresses = Address.all
    @tokens = ApiToken.all
    @scenarios = Scenario.all
    
    # Default values for the form fields based on user request
    @defaults = {
      incoterms: "DDU",
      insurance: false,
      show_logo: false,
      shipping_rules: true,
      unit_weight: "kg",
      unit_dim: "cm",
      box_l: 5,
      box_w: 5,
      box_h: 5,
      box_weight: 10,
      item_desc: "wood bird",
      item_cat: "wood",
      item_qty: 1,
      item_price: 200,
      item_weight: 10,
      item_hs: "4401",
      residential: true
    }
  end

  def create
    token = params[:token]
    
    # Resolve Scenario Name
    if params[:scenario_id].present?
      scenario = Scenario.find_by(id: params[:scenario_id])
      scenario_name = scenario&.name
    else
      scenario_name = params[:scenario_name] # Fallback if we keep the text field or for legacy
    end

    if token.blank?
      flash.now[:alert] = "API Token is required."
      render_new_with_errors
      return
    end

    if scenario_name.blank?
      flash.now[:alert] = "Please select a Scenario."
      render_new_with_errors
      return
    end

    # Construct Payload
    begin
      origin = Address.find(params[:origin_address_id])
      destination = Address.find(params[:destination_address_id])
      
      payload = {
        origin_address: clean_address(origin),
        destination_address: clean_address(destination),
        incoterms: params[:incoterms],
        insurance: { is_insured: params[:insurance] == "1" },
        courier_settings: {
          show_courier_logo_url: params[:show_logo] == "1",
          apply_shipping_rules: params[:shipping_rules] == "1"
        },
        shipping_settings: {
          units: {
            weight: params[:unit_weight],
            dimensions: params[:unit_dim]
          }
        },
        parcels: [
          {
            box: {
              length: params[:box_l].to_f,
              width: params[:box_w].to_f,
              height: params[:box_h].to_f
            },
            items: [
              {
                description: params[:item_desc],
                category: params[:item_cat],
                quantity: params[:item_qty].to_i,
                actual_weight: params[:item_weight].to_f,
                declared_currency: "USD",
                declared_customs_value: params[:item_price].to_f,
                hs_code: params[:item_hs],
                contains_battery_pi966: false,
                contains_battery_pi967: false,
                contains_liquids: false,
                origin_country_alpha2: "AD"
              }
            ],
            total_actual_weight: params[:box_weight].to_f
          }
        ],
        set_as_residential: params[:residential] == "1",
        return: false
      }

      service = EasyshipService.new(token)
      result = service.get_rates(payload.to_json)

      if result.is_a?(Hash) && result["error"]
        flash.now[:alert] = result["error"]
        render_new_with_errors
        return
      end

      if result["rates"].blank?
        flash.now[:alert] = "No rates found or invalid response structure."
        render_new_with_errors
        return
      end

      ActiveRecord::Base.transaction do
        @snapshot = RateSnapshot.create!(scenario_name: scenario_name)
        
        result["rates"].each do |rate_data|
          courier_service = rate_data["courier_service"] || {}
          @snapshot.courier_rates.create!(
            courier_name: courier_service["name"] || "Unknown",
            service_name: rate_data["full_description"] || rate_data["description"] || "Unknown",
            total_charge: rate_data["total_charge"],
            currency: rate_data["currency"],
            min_delivery_time: rate_data["min_delivery_time"],
            max_delivery_time: rate_data["max_delivery_time"]
          )
        end
      end

      redirect_to rate_path(@snapshot)

    rescue ActiveRecord::RecordNotFound
      flash.now[:alert] = "Internal Error: Address not found."
      render_new_with_errors
    rescue => e
      flash.now[:alert] = "Error: #{e.message}"
      render_new_with_errors
    end
  end

  def show
    @snapshot = RateSnapshot.find(params[:id])
    # Find previous snapshot based on scenario name
    @previous_snapshot = RateSnapshot.where(scenario_name: @snapshot.scenario_name)
                                     .where("created_at < ?", @snapshot.created_at.beginning_of_day)
                                     .order(created_at: :desc)
                                     .first
    
    @rates = @snapshot.courier_rates.order(:total_charge)
    @cheapest_rate = @rates.first
    
    if @previous_snapshot
      @previous_rates_map = @previous_snapshot.courier_rates.index_by { |r| [r.courier_name, r.service_name] }
    end
  end

  private

  def render_new_with_errors
    @default_token = params[:token]
    @addresses = Address.all
    @tokens = ApiToken.all
    @scenarios = Scenario.all
    @defaults = {
      incoterms: params[:incoterms],
      insurance: params[:insurance] == "1",
    }
    render :new, status: :unprocessable_entity
  end

  def clean_address(addr)
    {
      line_1: addr.line_1,
      line_2: addr.line_2,
      state: addr.state,
      city: addr.city,
      postal_code: addr.postal_code,
      country_alpha2: addr.country_alpha2,
      company_name: addr.company_name,
      contact_name: addr.contact_name,
      contact_phone: addr.contact_phone,
      email: addr.email
    }.compact
  end
end
