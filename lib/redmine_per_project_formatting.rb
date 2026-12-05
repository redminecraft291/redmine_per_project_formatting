
module RedminePerProjectFormatting
  def self.apply_patch
    # Loading the listener class registers its view hook (lib/ is autoloaded on Redmine 5+)
    ProjectListener
    ::ApplicationController.prepend ApplicationControllerPatch
    ::Project.send :include, ProjectPatch
    ::Setting.singleton_class.prepend SettingPatch
    if defined?(RedmineCkeditor)
      ::MailHandler.prepend MailHandlerPatch
    end
  end
end
