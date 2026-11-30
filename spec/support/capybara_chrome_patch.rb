# frozen_string_literal: true

require 'capybara/selenium/driver'
require 'capybara/selenium/driver_specializations/chrome_driver'

# Chrome 158以降でCapybaraのセッションリセット時に '*' が弾かれる問題の一時対応
# Capybara側で正式対応されたら削除する
module CapybaraChromeResetPatch
  def reset!
    current_origin = evaluate_script('window.location.origin')
    if current_origin.is_a?(String) && current_origin.start_with?('http')
      execute_cdp('Storage.clearDataForOrigin', origin: current_origin, storageTypes: 'all')
    end
    visit('about:blank')
  rescue StandardError
    visit('about:blank')
  end
end

Capybara::Selenium::Driver.prepend(
  Module.new do
    def initialize(...)
      super
      singleton_class.prepend(CapybaraChromeResetPatch)
    end
  end
)
