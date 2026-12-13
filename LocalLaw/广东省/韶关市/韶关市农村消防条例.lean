import Std

/- 《韶关市农村消防条例》
韶关市人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市农村消防条例»

/- 原文
第二条　本条例适用于本市行政区域内的农村消防设施建设、消防组织、灭火救援和监督管理等工作。
本条例所称农村消防是指城镇开发边界以外农村居民居住、文化娱乐、生产经营等场所的消防。
-/

/- 适用地域。本市行政区域内且位于城镇开发边界外的农村场所才通过地域筛选。 -/
def ruralFireTerritory (inCity beyondUrbanBoundary : Bool) : Bool := inCity && beyondUrbanBoundary

theorem ruralFireTerritory_rule (inCity beyondUrbanBoundary : Bool) (h : ruralFireTerritory inCity beyondUrbanBoundary = true) :
    inCity = true := by
  simp [ruralFireTerritory, Bool.and_eq_true] at h
  exact h.1

example : ruralFireTerritory true true = true := by decide
example : ruralFireTerritory false true = false := by decide

/- 原文
第九条　任何单位和个人都有保护农村消防设施、报告火警、制止和举报危害消防安全行为、配合火灾事故调查的义务。
任何单位和成年人都有参加有组织的农村灭火工作的义务。
-/

/- 事故调查与举报义务。选择保护设施、报告火警、举报危害行为和配合调查作为履行检查项目。 -/
def incidentReportingDuties (protectFacilities reportAlarm reportMisconduct cooperateInvestigation : Bool) : Bool := protectFacilities && reportAlarm && reportMisconduct && cooperateInvestigation

theorem incidentReportingDuties_rule (protectFacilities reportAlarm reportMisconduct cooperateInvestigation : Bool) (h : incidentReportingDuties protectFacilities reportAlarm reportMisconduct cooperateInvestigation = true) :
    protectFacilities = true := by
  simp [incidentReportingDuties, Bool.and_eq_true] at h
  exact h.1.1.1

example : incidentReportingDuties true true true true = true := by decide
example : incidentReportingDuties false true true true = false := by decide

/- 原文
第十八条　民宿、农家乐经营者应当按照消防管理规范为经营场所配备消防设备设施，并履行下列义务：
（一）确定消防安全管理人；
（二）建立消防安全管理制度；
（三）制定消防应急预案，并定期开展演练；
（四）开展日常消防安全检查。
-/

/- 民宿和农家乐的内部管理。以确定管理人和建立管理制度核查内部管理义务。 -/
def lodgingManagementDuties (managerAssigned systemEstablished : Bool) : Bool := managerAssigned && systemEstablished

theorem lodgingManagementDuties_rule (managerAssigned systemEstablished : Bool) (h : lodgingManagementDuties managerAssigned systemEstablished = true) :
    managerAssigned = true := by
  simp [lodgingManagementDuties, Bool.and_eq_true] at h
  exact h.1

example : lodgingManagementDuties true true = true := by decide
example : lodgingManagementDuties false true = false := by decide

/- 原文
第十九条　在农村从事燃油、造纸、木材加工、家具生产、服装加工、废品收购、仓储等生产经营者应当为经营场所配备消防设备设施，并履行下列义务：
（一）确定消防安全管理人；
（二）制定并落实消防安全操作规程；
（三）建立消防安全管理制度；
（四）制定消防应急预案，并定期开展演练；
（五）开展日常消防安全检查。
-/

/- 列举农村生产经营者的内部管理。以确定管理人和建立管理制度核查内部管理义务。 -/
def ruralBusinessManagementDuties (managerAssigned systemEstablished : Bool) : Bool := managerAssigned && systemEstablished

theorem ruralBusinessManagementDuties_rule (managerAssigned systemEstablished : Bool) (h : ruralBusinessManagementDuties managerAssigned systemEstablished = true) :
    managerAssigned = true := by
  simp [ruralBusinessManagementDuties, Bool.and_eq_true] at h
  exact h.1

example : ruralBusinessManagementDuties true true = true := by decide
example : ruralBusinessManagementDuties true false = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市农村消防条例»
