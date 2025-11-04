
import win32com.client as win32

def send_chg_update(change_id, description, new_date, reason):
    outlook = win32.Dispatch('outlook.application')
    mail = outlook.CreateItem(0)

    mail.To = "team@company.com"
    mail.Subject = f"CHG Update: {change_id} Deferred"
    mail.Body = f"""
    Hi Team,

    FYI > After review, we’ve decided to defer {change_id} to {new_date} 
    to avoid disruption to ongoing work.

    Change Description: {description}
    Reason: {reason}

    Regards,
    Robert Miller
    """
    mail.Send()
    print(f"✅ Sent CHG deferral update for {change_id}")
