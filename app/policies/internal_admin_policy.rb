# this determines access to the 'internal_admin' part of the site
class InternalAdminPolicy
  attr_reader :user

  def initialize(_record, user:)
    @user = user
  end

  def apply(rule)
    public_send(rule)
  end

  def view?
    user&.respond_to?(:admin?) && user.admin?
  end
end
