class FitnessLogsController < ApplicationController
  def index
    @fitness_logs = current_user.fitness_logs.order(performed_at: :desc)
  end

  def show
  end

  def new
    @fitness_log = current_user.fitness_logs.new
  end

  def create
    @fitness_log = current_user.fitness_logs.new(fitness_log_params)
    if @fitness_log.save
      redirect_to fitness_logs_path, notice: "Activity logged"
    else
      render :new
    end
  end

  private

  def fitness_log_params
    params.require(:fitness_log).permit(:activity_type, :duration_minutes, :met_value, :calories_burned, :performed_at)
  end
end
