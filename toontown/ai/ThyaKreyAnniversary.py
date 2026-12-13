from direct.directnotify import DirectNotifyGlobal
from toontown.toonbase import ToontownGlobals, TTLocalizer
from toontown.ai import HolidayBaseAI

class ThyaKreyAnniversary(HolidayBaseAI.HolidayBaseAI):
    notify = DirectNotifyGlobal.directNotify.newCategory(
        'ThyaKreyAnniversary')

    PostName = 'ThyaKreyAnniversary'
    StartStopMsg = 'ThyaKreyAnniversaryStop'

    def __init__(self, air, holidayId):
        HolidayBaseAI.HolidayBaseAI.__init__(self, air, holidayId)

    def start(self):
        # Let the holiday system know we started
        bboard.post(ThyaKreyAnniversary.PostName, True)

    def stop(self):
        # Let the holiday system know we stopped
        bboard.remove(ThyaKreyAnniversary.PostName)