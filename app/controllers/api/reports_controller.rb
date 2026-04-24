
require 'csv'

class Api::ReportsController < ApplicationController
  def generate
    csv_data = CSV.generate(headers: true) do |csv|
      csv << ["Branch", "Account", "Amount", "Transaction Date", "Report Type"]

      Transaction.all.each do |transaction|
        csv << [
          transaction.branch,
          transaction.account,
          transaction.amount,
          transaction.transaction_date,
          transaction.report_type
        ]
      end
    end

    send_data csv_data,
              filename: "report.csv",
              type: "text/csv"
  end
end