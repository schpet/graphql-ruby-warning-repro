require "rails_helper"

RSpec.describe GraphqlRubyWarningReproSchema do
  it "triggers deprecation warning when querying hidden field" do
    query = <<~GRAPHQL
      query {
        internalAdminUsers
      }
    GRAPHQL

    result = graphql_execute(query, current_user: nil, allow_errors: true)

    expect(result["errors"]).to be_present
  end
end
