class ScanSipSubscribers < DeviceTasker::Task
  description "Считывает SIP-абонентов с линий TAU-72.IP"

  # ЗАМЕНИТЕ на реальную команду и формат вывода вашей прошивки
  COMMAND = "show subscribers".freeze
  ROW = /^\s*(\d{1,2})\s+(\+?\d{5,15})(?:\s+(\S+))?/

  timeout 120
  fail_on(/ERROR|Invalid|not found/i)

  def call
    output = step("read subscribers") { execute(COMMAND) }
    subscribers = output.scan(ROW).map { |line, number, state| { line:, number:, state: } }
    fail!(:empty_result, "Абоненты в ответе не найдены") if subscribers.empty?

    { subscribers: }
  end
end
