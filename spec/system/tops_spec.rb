# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Tops', type: :system do
  describe 'トップページの表示' do
    it 'ホーム画面が正しく表示されること' do
      visit root_path

      expect(page).to have_selector('h1', text: '一日中、極上の余暇を。')
      expect(page).to have_current_path root_path, ignore_query: true
    end
  end
end
