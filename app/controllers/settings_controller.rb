class SettingsController < ApplicationController
  def index
    @addresses = Address.all
    @tokens = ApiToken.all
    @scenarios = Scenario.all
    @new_address = Address.new
    @new_token = ApiToken.new
    @new_scenario = Scenario.new
  end

  def create_address
    @address = Address.new(address_params)
    if @address.save
      redirect_to settings_path, notice: "Address created successfully."
    else
      redirect_to settings_path, alert: "Error creating address: #{@address.errors.full_messages.join(', ')}"
    end
  end

  def destroy_address
    Address.find(params[:id]).destroy
    redirect_to settings_path, notice: "Address deleted."
  end

  def create_token
    @token = ApiToken.new(token_params)
    if @token.save
      redirect_to settings_path, notice: "Token created successfully."
    else
      redirect_to settings_path, alert: "Error creating token."
    end
  end

  def destroy_token
    ApiToken.find(params[:id]).destroy
    redirect_to settings_path, notice: "Token deleted."
  end

  def create_scenario
    @scenario = Scenario.new(scenario_params)
    if @scenario.save
      redirect_to settings_path, notice: "Scenario created successfully."
    else
      redirect_to settings_path, alert: "Error creating scenario."
    end
  end

  def destroy_scenario
    Scenario.find(params[:id]).destroy
    redirect_to settings_path, notice: "Scenario deleted."
  end

  private

  def address_params
    params.require(:address).permit(:nickname, :line_1, :state, :city, :postal_code, :country_alpha2, :company_name, :contact_name, :contact_phone, :email)
  end

  def token_params
    params.require(:api_token).permit(:name, :token)
  end

  def scenario_params
    params.require(:scenario).permit(:name, :origin_address_id, :destination_address_id)
  end
end
