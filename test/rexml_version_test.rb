# frozen_string_literal: true

require 'test_helper'
require 'rexml/rexml'

# Guards against the bundle drifting back to a rexml release with known parser bugs.
class RexmlVersionTest < Minitest::Test
  def test_rexml_gem_includes_upstream_fixes
    assert_operator Gem::Version.new(REXML::VERSION), :>=, Gem::Version.new('3.4.2')
  end
end
