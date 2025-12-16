class AnalyticsController < ApplicationController
  def index
    # Get all unique scenario names from the RateSnapshot table
    @scenario_names = RateSnapshot.order(:scenario_name).distinct.pluck(:scenario_name)
  end

  def show
    @scenario_name = params[:name]
    
    # 1. Fetch snapshots
    # We limit to last 10-20 to avoid massive tables, or paginate? 
    # Let's verify how many we have. For now, take last 7 distinct days or last 10 snapshots.
    @snapshots = RateSnapshot.where(scenario_name: @scenario_name)
                             .includes(:courier_rates)
                             .order(created_at: :desc)
    
    # 2. Extract unique keys (Courier + Service) across ALL snapshots
    # This ensures even if a courier disappears/appears, it has a row.
    @service_keys = CourierRate.where(rate_snapshot: @snapshots)
                               .distinct
                               .pluck(:courier_name, :service_name)
                               .sort_by { |c, s| [c, s] }

    # 3. Build Matrix
    # Structure: @matrix[[courier, service]][snapshot_id] = { price: 100, diff: :up/down, amount: 5 }
    @matrix = Hash.new { |h, k| h[k] = {} }
    
    # Helper to track previous prices for diff calc (going from oldest to newest)
    # Since @snapshots is DESC, we iterate in reverse for calculation
    
    sorted_snapshots = @snapshots.reverse
    first_snapshot_id = sorted_snapshots.first&.id
    
    # Temp storage for "last known price" per service to calc diffs
    last_prices = {} 
    
    sorted_snapshots.each do |snap|
      snap.courier_rates.each do |rate|
        key = [rate.courier_name, rate.service_name]
        
        price = rate.total_charge
        prev_price = last_prices[key]
        
        diff_data = if prev_price
                      diff = price - prev_price
                      if diff > 0
                        { status: :up, amount: diff }
                      elsif diff < 0
                        { status: :down, amount: diff }
                      else
                        { status: :same, amount: 0 }
                      end
                    elsif snap.id == first_snapshot_id
                      # Base record (start of timeline), no comparison
                      { status: :base, amount: 0 }
                    else
                      # Appeared later in timeline
                      { status: :new, amount: 0 }
                    end
        
        @matrix[key][snap.id] = {
          price: price,
          currency: rate.currency,
          diff: diff_data
        }
        
        last_prices[key] = price
      end
    end
  end
end
