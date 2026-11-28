require File.dirname(__FILE__) + '/lib/redmine_recurring_tasks'

register_after_redmine_initialize_proc =
  if Redmine::VERSION::MAJOR >= 5
    Rails.application.config.public_method(:after_initialize)
  else
    reloader = defined?(ActiveSupport::Reloader) ? ActiveSupport::Reloader : ActionDispatch::Reloader
    reloader.public_method(:to_prepare)
  end

register_after_redmine_initialize_proc.call do
  paths = '/lib/redmine_recurring_tasks/{patches/*_patch,hooks/*_hook}.rb'
  Dir.glob(File.dirname(__FILE__) + paths).each do |file|
    require_dependency file
  end

  if defined?(Rails::Server) && !@rt_scheduler_started
    @rt_scheduler_started = true
    Thread.new do
      loop do
        begin
          settings = Setting.plugin_redmine_recurring_tasks || {}
          interval = [settings['auto_run_interval'].to_i, 1].max
          sleep(interval * 60)
          next unless settings['auto_run_enabled'].to_s == '1'

          ActiveRecord::Base.connection_pool.with_connection do
            RecurringTask.find_each do |task|
              task.execute if task.respond_to?(:need_to_execute?) ? task.need_to_execute? : false
            end
          end
        rescue StandardError => e
          Rails.logger.error("[redmine_recurring_tasks] Auto-scheduler error: #{e.message}") if defined?(Rails.logger)
          sleep(60)
        end
      end
    end
  end
end

Rails.application.config.eager_load_paths += Dir.glob("#{Rails.application.config.root}/plugins/redmine_recurring_tasks/{lib,app/models,app/controllers,app/workers}")

Redmine::Plugin.register :redmine_recurring_tasks do
  name 'Redmine Recurring Tasks'
  author 'Arean Narrayan'
  description 'Enterprise recurring task scheduler for Redmine'
  version '1.0.0'
  url 'https://github.com/Arean82/redmine_recurring_tasks'
  author_url 'https://github.com/Arean82'

  requires_redmine version_or_higher: '6.0.7'

  settings(
    default: {
      'associations' => RedmineRecurringTasks.issue_associations,
      'use_anonymous_user' => 1,
      'auto_run_enabled' => '1',
      'auto_run_interval' => '60'
    },
    partial: 'settings/redmine_recurring_tasks'
  )

  project_module :redmine_recurring_tasks do
    permission :view_schedule,   recurring_tasks: :show, read: true
    permission :manage_schedule, recurring_tasks: [:new, :edit, :destroy, :update], require: :loggedin
  end
end
