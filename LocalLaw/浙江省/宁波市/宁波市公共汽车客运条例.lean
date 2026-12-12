import Std

/- 《宁波市公共汽车客运条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-12-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市公共汽车客运条例»

/- 原文
第二十条　线路计划调整的，公共汽车客运管理机构可以要求经营者实施运营调整，经营者应当执行。
道路、地下管线等城市基础设施施工及其他道路状况影响运营的，公共汽车客运管理机构根据公安、建设等部门提出的意见，可以要求经营者实施运营调整，经营者应当执行。
经营者根据本条规定实施运营调整的，应当于实施之日的三日前在线路各站点公开告示。
-/

/- 公共汽车运营调整的站点告示期限。因本条规定实施运营调整时，告示须覆盖线路各站点并至少提前三日。 -/
def routeAdjustmentNoticeComplies
    (adjustsUnderArticle allStops : Bool) (daysBefore : Nat) : Bool :=
  !adjustsUnderArticle || (allStops && decide (3 ≤ daysBefore))

theorem routeAdjustmentNoticeDeadline (daysBefore : Nat) :
    routeAdjustmentNoticeComplies true true daysBefore = true ↔ 3 ≤ daysBefore := by
  simp [routeAdjustmentNoticeComplies]

example : routeAdjustmentNoticeComplies true true 3 = true := by decide
example : routeAdjustmentNoticeComplies true true 2 = false := by decide
example : routeAdjustmentNoticeComplies true false 5 = false := by decide

/- 原文
第二十四条　采用装有空调设施的车辆运营的，车厢内温度高于二十八摄氏度或者低于十摄氏度时，经营者应当开启车辆空调设施。
除前款规定应当开启车辆空调设施的情形外，经营者应当开启车辆通风换气设施。
-/

/- 公交车辆空调及通风开启条件。使用有空调的车辆，车厢温度高于二十八摄氏度或者低于十摄氏度时须开空调，其余情形须开通风换气设施。以十分之一摄氏度为整数单位。 -/
def airConditioningRequired (equipped : Bool) (tenthsCelsius : Int) : Bool :=
  equipped && decide (280 < tenthsCelsius ∨ tenthsCelsius < 100)

def ventilationRequired (equipped : Bool) (tenthsCelsius : Int) : Bool :=
  !airConditioningRequired equipped tenthsCelsius

theorem ventilationAtTemperaturesWithinBounds (tenthsCelsius : Int)
    (lower : 100 ≤ tenthsCelsius) (upper : tenthsCelsius ≤ 280) :
    ventilationRequired true tenthsCelsius = true := by
  simp [ventilationRequired, airConditioningRequired, lower, upper]

example : ventilationRequired true 280 = true := by decide
example : ventilationRequired true 281 = false := by decide
example : airConditioningRequired true 99 = true := by decide
example : airConditioningRequired false 99 = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市公共汽车客运条例»
