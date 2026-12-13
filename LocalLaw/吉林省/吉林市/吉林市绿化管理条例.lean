import Std

/- 《吉林市绿化管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市绿化管理条例»

/- 原文
第十八条　凡从外地引进的绿化种子、苗木和花草，必须依法经过有关主管部门检验和检疫，达到规定质量和检疫标准，方可使用。
-/

/- 外地引进绿化材料。外地引进绿化种子、苗木和花草的使用须经过主管部门依法检验、检疫并达两项规定标准 -/
def outsideGreeneryUseCondition (lawfullyInspected lawfullyQuarantined
    meetsQualityStandard meetsQuarantineStandard : Bool) : Bool :=
  lawfullyInspected && lawfullyQuarantined && meetsQualityStandard && meetsQuarantineStandard

theorem outsideMaterialsRequireQuarantineStandard (inspected quarantined quality : Bool) :
    outsideGreeneryUseCondition inspected quarantined quality false = false := by
  simp [outsideGreeneryUseCondition]

example : outsideGreeneryUseCondition true true true true = true := by decide
example : outsideGreeneryUseCondition true true false true = false := by decide

/- 原文
第二十四条　绿化的林木、林地和绿地所有者或经营管理单位，应加强对林木、林地和绿地的保护管理工作，按国家规定标准，配备专职或兼职管护人员，实行常年管护，并建立健全管护制度，完善各项预防措施，防止损坏以及火灾、病虫鼠害的发生。
-/

/- 绿化管护职责。所有者或经营管理单位须按国家标准配备专职或兼职人员，并落实常年管护、管护制度及预防措施 -/
def greeneryCareDutiesMet (fullTimeStaff partTimeStaff nationalStaffingStandard
    yearRoundCare careSystem preventiveMeasures : Bool) : Bool :=
  (fullTimeStaff || partTimeStaff) && nationalStaffingStandard && yearRoundCare &&
    careSystem && preventiveMeasures

theorem seasonalCareFailsYearRoundDuty (fullTime partTime standards system prevention : Bool) :
    greeneryCareDutiesMet fullTime partTime standards false system prevention = false := by
  simp [greeneryCareDutiesMet]

example : greeneryCareDutiesMet false true true true true true = true := by decide
example : greeneryCareDutiesMet true false true true true false = false := by decide

/- 原文
第三十条　城市绿化主管部门应加强对城市规划区内树木的管理，对有下列情况之一的树木，应及时组织砍伐、更新：
（一）树木发生严重病虫害已无法挽救或自然枯死的；
（二）树木严重枯朽或倾斜，妨碍交通或危及人身、建筑物以及其它设施安全的；
（三）树龄、树容已达到更新期的；
（四）因其它原因确需砍伐的。
-/

/- 城市规划区内树木处置。城市绿化主管部门对规划区内符合四类情形之一的树木应及时组织砍伐、更新 -/
def timelyTreeReplacementRequired (withinUrbanPlan irrecoverablePests naturallyDead
    severelyDecayed leaning obstructsTraffic endangersSafety renewalDue otherNecessaryFelling :
    Bool) : Bool :=
  withinUrbanPlan && (irrecoverablePests || naturallyDead ||
    ((severelyDecayed || leaning) && (obstructsTraffic || endangersSafety)) ||
    renewalDue || otherNecessaryFelling)

theorem independentNecessaryFellingGround (pests dead decay lean traffic safety due : Bool) :
    timelyTreeReplacementRequired true pests dead decay lean traffic safety due true = true := by
  simp [timelyTreeReplacementRequired]

example : timelyTreeReplacementRequired true false false false true false true false false =
    true := by decide
example : timelyTreeReplacementRequired false true false false false false false false true =
    false := by decide

/- 原文
第三十六条　本条例自公告之日起施行。
-/

/- 施行日。条文以公告日为施行起点。以归档版本所列2025年4月15日和前一日核验，不推定历史首发日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def appliesFromAnnouncementManagement (announcementDay day : Nat) : Bool :=
  decide (announcementDay ≤ day)

theorem announcementBoundaryManagement (previousDay : Nat) :
    appliesFromAnnouncementManagement (previousDay + 1) (previousDay + 1) = true ∧
    appliesFromAnnouncementManagement (previousDay + 1) previousDay = false := by
  simp [appliesFromAnnouncementManagement, Nat.not_succ_le_self]

example : appliesFromAnnouncementManagement 20250415 20250415 = true := by decide
example : appliesFromAnnouncementManagement 20250415 20250414 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市绿化管理条例»
