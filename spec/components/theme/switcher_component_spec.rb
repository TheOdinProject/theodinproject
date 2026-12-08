require 'rails_helper'

RSpec.describe Theme::SwitcherComponent, type: :component do
  context 'when dark mode is enabled' do
    it 'renders the light mode button' do
      component = described_class.new(current_theme: Users::Theme.for('dark'))

      render_inline(component)

      expect(page).to have_link('Light mode', href: '/themes?theme=light')
    end
  end

  context 'when dark mode is not enabled' do
    it 'renders the dark mode button' do
      component = described_class.new(current_theme: Users::Theme.for('light'))

      render_inline(component)

      expect(page).to have_link('Dark mode', href: '/themes?theme=dark')
    end
  end
end
