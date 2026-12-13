import Std

/- 《信阳市停车场建设管理条例》
信阳市人民代表大会常务委员会 · 索引公布日 2022-03-22，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市停车场建设管理条例»

/- 原文
第二十一条　停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的，城市管理部门应当会同公安机关交通管理部门在听取小区业主委员会、居民委员会或者物业管理委员会意见的基础上，提出合理的道路临时停车方案，设置时段性道路免费停车泊位。
道路停车方案应当包括允许免费停车时段、允许停放的机动车范围、违反停车规则处理等内容。
-/

/- 第二十一条第一款规定的时段性道路免费停车泊位。住宅小区停车泊位与需求矛盾突出且周边道路具备时段性停车条件时，应履行会同、听取意见、提出方案和设置泊位的程序。 -/
def timedFreeParkingProcedureRequired (shortageAcute : Bool) (roadSuitableForTimedParking : Bool) : Bool :=
  shortageAcute && roadSuitableForTimedParking

theorem timedFreeParkingNeedsSuitableRoad (shortageAcute : Bool) (roadSuitableForTimedParking : Bool)
    (h : roadSuitableForTimedParking = false) : timedFreeParkingProcedureRequired shortageAcute roadSuitableForTimedParking = false := by
  simp [timedFreeParkingProcedureRequired, h]

example : timedFreeParkingProcedureRequired true true = true := by decide
example : timedFreeParkingProcedureRequired true false = false := by decide

/- 原文
第三十三条　机动车停放者使用道路停车泊位时应当遵守下列规定:
（一）在允许停放的时间和范围停放车辆;
（二）按照标示方向在标线内停放车辆，不得压线、跨线或者逆向停放车辆;
（三）因交通管制、突发事件处置、应急抢险等情形，需要车辆立即驶离的，应当按照要求驶离;
（四）法律、法规规定的其他情形。
-/

/- 第三十三条第一、二项的停放要求。道路泊位上的车辆须在允许时间和范围内，按标示方向停在标线内。 -/
def roadParkingPositionComplies (allowedTime : Bool) (allowedArea : Bool) (markedDirection : Bool) (withinLines : Bool) : Bool :=
  allowedTime && allowedArea && markedDirection && withinLines

theorem roadParkingNeedsMarkedDirection (allowedTime : Bool) (allowedArea : Bool) (markedDirection : Bool) (withinLines : Bool)
    (h : markedDirection = false) : roadParkingPositionComplies allowedTime allowedArea markedDirection withinLines = false := by
  simp [roadParkingPositionComplies, h]

example : roadParkingPositionComplies true true true true = true := by decide
example : roadParkingPositionComplies true true false true = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市停车场建设管理条例»
