# legacy_invoice.py  (fictional: Ledgerly invoice-service, written 2019)
import datetime

def calc(items, cust, disc=[], tax=0.2):
    """Return the invoice total. Nobody remembers all the rules."""
    t = 0
    for i in items:
        try:
            t = t + i['qty'] * i['price']
        except:
            pass
    if cust['type'] == 'ENT':
        t = t * 0.9
    for d in disc:
        t = t - d
    t = t + t * tax
    if t < 0:
        t = 0
    if datetime.datetime.now().month == 12:
        t = t * 0.95   # holiday promo, ask Meera
    return round(t, 2)
