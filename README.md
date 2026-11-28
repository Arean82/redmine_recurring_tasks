# Redmine Recurring Tasks

[![Version](https://img.shields.io/badge/version-1.0.0-green.svg)](https://github.com/Arean82/redmine_recurring_tasks)
[![Redmine](https://img.shields.io/badge/redmine-6.0.7%2B%20%7C%207.x-blue?logo=redmine&logoColor=%23B32024&labelColor=f0f0f0)](https://www.redmine.org)
[![Ruby](https://img.shields.io/badge/ruby-3.3%2B-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org)
[![License: GPL v2](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](LICENSE)

*Developed and maintained by **Arean Narrayan** (<arean@synorastudio.in>)*

---

## Overview

**Redmine Recurring Tasks (`v1.0.0`)** is an enterprise-ready recurring issue scheduler for **Redmine 6.0.7+ & 7.x**. Define schedules on any template issue to automatically generate recurring tasks on daily, weekly, monthly, or custom intervals—preserving associations, custom fields, watchers, and checklists.

---

## Key Features

- **Flexible Recurrence Schedules:** Daily, weekly, monthly, and custom interval scheduling from any Redmine issue.
- **Association Preservation:** Automatically copies configurable issue associations (attachments, relations, watchers, checklists, custom fields) to each generated task.
- **Anonymous / System Execution:** Option to execute scheduled task generation as Anonymous or the schedule creator.
- **Rake & Cron Ready:** Cleanly integrates with standard system `cron` or Sidekiq/ActiveJob workers.

---

## Installation

1. Clone `redmine_recurring_tasks` into `/path/to/redmine/plugins/redmine_recurring_tasks`:
   ```bash
   cd /path/to/redmine/plugins
   git clone https://github.com/Arean82/redmine_recurring_tasks.git
   ```
2. Run plugin migrations:
   ```bash
   cd /path/to/redmine
   bundle exec rake redmine:plugins:migrate RAILS_ENV=production
   ```
3. Restart Redmine:
   ```bash
   sudo systemctl restart redmine
   ```
4. Schedule the recurring task runner via `cron` (e.g., daily or hourly):
   ```bash
   bundle exec rake redmine:recurring_tasks:run RAILS_ENV=production
   ```

---

## Configuration

Configure global options under **Administration → Plugins → Redmine Recurring Tasks → Configure**:

| Setting | Description |
| :--- | :--- |
| **Associations** | Select which issue associations are copied to newly generated recurring tasks. |
| **Use Anonymous User** | Execute recurring task creation using the Anonymous user account when enabled. |

---

## Author & Maintainer

- **Arean Narrayan** — [arean@synorastudio.in](mailto:arean@synorastudio.in)  
  GitHub: [@Arean82](https://github.com/Arean82/redmine_recurring_tasks)

---

## License

Distributed under the **GNU General Public License v2.0 (GPL-2.0)**. See [LICENSE](LICENSE) for full details.
