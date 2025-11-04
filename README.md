
# Platform Automation Toolkit

This repository contains automation scripts and templates designed by Robert Miller for platform reliability, monitoring, and reporting tasks across hybrid infrastructure with GCP integration.

## Structure
```
platform-automation-toolkit/
├── scripts/                # PowerShell and Python automation scripts
├── cloud/terraform/        # GCP Terraform templates
├── cloud/functions/        # Cloud Function (Python) handlers
├── docs/                   # Documentation and roadmap
└── reports/output/         # Generated reports and data exports
```

## Requirements
- Python 3.12+
- GCP SDK installed and configured (`gcloud init`)
- Required Python packages (install via `pip install -r requirements.txt`)

## Quick Start
1. Clone the repository  
   ```bash
   git clone https://github.com/YOUR_USERNAME/platform-automation-toolkit.git
   cd platform-automation-toolkit
   ```

2. Set up environment variables for credentials and mail server.
3. Run scripts from the `/scripts` folder as scheduled tasks or manual jobs.
