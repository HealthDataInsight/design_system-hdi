# frozen_string_literal: true

require 'test_helper'

# Guards against the bundle drifting back to an sqlite3 release with known bugs.
class Sqlite3VersionTest < Minitest::Test
  def test_sqlite3_gem_includes_upstream_fixes
    assert_operator Gem::Version.new(SQLite3::VERSION), :>=, Gem::Version.new('2.10.2')
  end
end
