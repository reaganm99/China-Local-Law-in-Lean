import Std

/- 《孝感市海绵城市建设管理条例》
孝感市人民代表大会常务委员会 · 索引公布日 2023-10-16，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市海绵城市建设管理条例»

/- 原文
第二十一条　海绵城市设施运行维护责任人应当履行下列维护管理责任：
（一）建立海绵城市设施维护管理制度和操作规程；
（二）明确运行维护人员，对海绵城市设施定期巡查，及时养护和维修；
（三）建立海绵城市设施运行维护台账，及时将相关信息接入海绵城市管理信息系统。
-/

/- 设施运行维护责任。责任人建立制度和操作规程，明确人员并巡查、养护和维修，建立台账并及时接入信息系统。 -/
def maintenanceDutiesMet
    (managementRules operatingProcedures assignedStaff regularInspections
      timelyCare timelyRepairs maintenanceLog timelySystemEntry : Bool) : Bool :=
  managementRules && operatingProcedures && assignedStaff && regularInspections &&
    timelyCare && timelyRepairs && maintenanceLog && timelySystemEntry

theorem lateSystemEntryFailsMaintenance
    (rules procedures staff inspections care repairs log : Bool) :
    maintenanceDutiesMet rules procedures staff inspections care repairs log false = false := by
  simp [maintenanceDutiesMet]

example : maintenanceDutiesMet true true true true true true true true = true := by decide
example : maintenanceDutiesMet true true false true true true true true = false := by decide

/- 原文
第二十九条　建设项目的建设、设计、施工、监理和施工图审查等单位违反本条例规定的行为，按照有关规定记入本市建筑市场信用监管系统。
-/

/- 建筑市场信用监管系统记入条件。建设、设计、施工、监理、施工图审查等建设项目单位的条例违规行为，按照有关规定记入本市建筑市场信用监管系统。 -/
def creditRecordingRequired
    (projectEntity ordinanceViolation relevantRecordingRulesMet : Bool) : Bool :=
  projectEntity && ordinanceViolation && relevantRecordingRulesMet

theorem noViolationPreventsCreditRecording (entity rulesMet : Bool) :
    creditRecordingRequired entity false rulesMet = false := by
  simp [creditRecordingRequired]

example : creditRecordingRequired true true true = true := by decide
example : creditRecordingRequired true true false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市海绵城市建设管理条例»
