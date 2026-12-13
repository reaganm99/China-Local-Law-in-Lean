import Std

/- 《韶关市建筑垃圾管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2021-03-23，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市建筑垃圾管理条例»

/- 原文
第六条　市人民政府可以依照省人民政府的决定，在执行综合执法的领域，将本条例规定的有县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇、民族乡人民政府和街道办事处行使。
-/

/- 建筑垃圾综合行政执法权限。核查省政府决定、综合行政执法领域及承接机关资格。 -/
def delegationConditions (provincialDecision integratedEnforcement qualifiedRecipient : Bool) : Bool := provincialDecision && integratedEnforcement && qualifiedRecipient

theorem delegationConditions_rule (provincialDecision integratedEnforcement qualifiedRecipient : Bool) (h : delegationConditions provincialDecision integratedEnforcement qualifiedRecipient = true) :
    provincialDecision = true := by
  simp [delegationConditions, Bool.and_eq_true] at h
  exact h.1.1

example : delegationConditions true true true = true := by decide
example : delegationConditions false true true = false := by decide

/- 原文
第十四条　因抢险、救灾等特殊情况需要紧急施工排放建筑垃圾的，组织施工的单位在险情、灾情消除后及时清运建筑垃圾，并在险情、灾情消除后二十四小时内将建筑垃圾处理情况以书面或者电子数据报告县（市、区）环境卫生行政主管部门。
-/

/- 紧急施工排放建筑垃圾的报告。以险情、灾情消除为起点，24小时内以书面或电子数据向县级环境卫生行政主管部门报告处理情况。 -/
def emergencyWasteReport (elapsedMinutes : Nat) (written electronic countySanitationAgency : Bool) : Bool :=
  decide (elapsedMinutes ≤ 1440) && (written || electronic) && countySanitationAgency

theorem emergency_report_within_day (elapsedMinutes : Nat) (written electronic countySanitationAgency : Bool)
    (h : emergencyWasteReport elapsedMinutes written electronic countySanitationAgency = true) :
    elapsedMinutes ≤ 1440 := by
  simp [emergencyWasteReport, Bool.and_eq_true] at h
  exact h.1.1

example : emergencyWasteReport 1440 false true true = true := by decide
example : emergencyWasteReport 1441 true false true = false := by decide

/- 原文
第十七条　建筑垃圾运输车辆在运输过程中应当遵守下列规定：
配备卫星定位装置，保持在线，按照规定的时间、线路运输；
（二）保持车身清洁，车辆标识、号牌清晰，车轮不得带泥行驶；
（三）全程密闭运输，不得沿途泄漏、遗撒；
（四）法律法规规定的其他义务。
-/

/- 运输车辆清洁和线路义务。核查规定时间和线路、车辆清洁、标识号牌清晰以及车轮不带泥。 -/
def wasteTransportChecks (scheduledRoute cleanBody clearIdentifiers cleanWheels : Bool) : Bool := scheduledRoute && cleanBody && clearIdentifiers && cleanWheels

theorem wasteTransportChecks_rule (scheduledRoute cleanBody clearIdentifiers cleanWheels : Bool) (h : wasteTransportChecks scheduledRoute cleanBody clearIdentifiers cleanWheels = true) :
    scheduledRoute = true := by
  simp [wasteTransportChecks, Bool.and_eq_true] at h
  exact h.1.1.1

example : wasteTransportChecks true true true true = true := by decide
example : wasteTransportChecks true true true false = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市建筑垃圾管理条例»
