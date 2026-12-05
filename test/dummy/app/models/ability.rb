# The host app's CanCanCan Ability: the Thecore ATOMs extend it in their after_initialize hooks.
class Ability
  include CanCan::Ability

  def initialize(user)
  end
end
