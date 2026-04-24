class ReportGenerationService
  def initialize(params)
    @branch = params[:branch]
    @report_type = params[:report_type]
    @start_date = params[:start_date]
    @end_date = params[:end_date]
  end

  def call
    transactions = Transaction
      .by_branch(@branch)
      .by_report_type(@report_type)
      .within_dates(@start_date, @end_date)

    return failure("No transactions found for selected filters") if transactions.empty?

    total_amount = transactions.sum(:amount)

    file_path = CsvExportService.new(
      transactions: transactions,
      total_amount: total_amount
    ).call

    success(file_path)
  end

  private

  def success(file_path)
    {
      success: true,
      message: "Report generated successfully",
      file_path: file_path
    }
  end

  def failure(message)
    {
      success: false,
      message: message,
      file_path: nil
    }
  end
end