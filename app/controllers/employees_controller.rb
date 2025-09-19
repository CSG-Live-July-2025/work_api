class EmployeesController < ApplicationController
  def index
    employees = Employee.all

    render json: employees
  end

  def create
    employee = Employee.new(
      first_name: params[:first_name],
      last_name: params[:last_name],
      email: params[:email],
      phone: params[:phone],
      job_title: params[:job_title]
    )

    if employee.save
      render json: employee
    else
      render json: employee.errors, status: :unprocessable_entity
    end
  end
end
