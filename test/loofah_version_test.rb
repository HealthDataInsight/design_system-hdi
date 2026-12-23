# frozen_string_literal: true

require 'test_helper'
require 'loofah'

# Guards against the bundle drifting back to a loofah release with known URI-sanitising bugs.
class LoofahVersionTest < Minitest::Test
  def test_loofah_gem_includes_upstream_fixes
    assert_operator Gem::Version.new(Loofah::VERSION), :>=, Gem::Version.new('2.25.3')
  end
end
