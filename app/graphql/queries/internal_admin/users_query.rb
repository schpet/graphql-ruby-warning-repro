module Queries
  class InternalAdmin::UsersQuery < Resolvers::BaseResolver
    type [String], null: false

    def resolve
      ["user1", "user2"]
    end
  end
end
