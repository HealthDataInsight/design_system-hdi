# frozen_string_literal: true

require 'test_helper'
require 'yaml'

# CI must run third-party code only from immutable references.
class WorkflowPinningTest < Minitest::Test
  WORKFLOWS = Dir[File.expand_path('../.github/workflows/*.{yml,yaml}', __dir__)]

  def steps
    WORKFLOWS.flat_map do |path|
      YAML.safe_load_file(path).fetch('jobs').values.flat_map { |job| job.fetch('steps', []) }
    end
  end

  def test_workflows_exist
    refute_empty WORKFLOWS
  end

  def test_actions_are_pinned_to_commit_shas
    steps.filter_map { |step| step['uses'] }.each do |uses|
      assert_match(/@[0-9a-f]{40}\z/, uses, "#{uses} must be pinned to a full commit SHA")
    end
  end

  def test_npx_packages_are_pinned_to_exact_versions
    steps.filter_map { |step| step['run'] }.join("\n").scan(/npx\s+(?:--?\S+\s+)*(\S+)/).flatten.each do |pkg|
      assert_match(/\A(@[^\/]+\/)?[^@]+@\d+\.\d+\.\d+\z/, pkg, "npx #{pkg} must pin an exact version")
    end
  end
end
