import Std

/- 《韶关市野外用火管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2018-10-16，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市野外用火管理条例»

/- 原文
第四条　野外用火管理工作实行各级人民政府行政首长负责制。各级人民政府主要负责人是野外用火管理工作第一责任人，承担主要领导责任；分管负责人是主要责任人，承担直接领导责任。
各级人民政府应当建立健全森林防火责任追究制度，依法签订森林防火责任书，并将野外用火管理工作纳入目标管理考核范围。
县级以上人民政府应当建立跨区域、跨部门的森林防火联防机制，确定联防区域，制定联防制度和措施，实行信息共享，加强监督检查，共同做好森林防火工作，并将野外用火管理工作经费纳入财政预算。
-/

/- 各级政府共通的责任管理义务。建立健全防火责任追究制度、依法签订防火责任书，并将野外用火管理纳入考核。 -/
def art4Complies (accountabilitySystem signedResponsibilityDocuments includedInAssessment : Bool) : Bool :=
  accountabilitySystem && signedResponsibilityDocuments && includedInAssessment

theorem fireAccountabilityRequiresSystem (accountabilitySystem signedResponsibilityDocuments includedInAssessment : Bool)
    (h : art4Complies accountabilitySystem signedResponsibilityDocuments includedInAssessment = true) : accountabilitySystem = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art4Complies true true true = true := by decide
example : art4Complies false true true = false := by decide

/- 原文
第六条　乡镇人民政府、街道办事处应当加强野外用火的日常监督管理，按照森林防火责任规定，做好森林防火工作，指导、支持和帮助村民委员会、居民委员会开展群众性的消防工作。
村民委员会、居民委员会应当依法确定消防安全管理人，组织制定防火安全公约，进行防火安全检查。
-/

/- 村民委员会、居民委员会的防火管理。依法确定管理人员，组织制定防火安全公约并进行防火安全检查。 -/
def art6Complies (appointedManager organizedSafetyConvention conductedSafetyInspections : Bool) : Bool :=
  appointedManager && organizedSafetyConvention && conductedSafetyInspections

theorem committeeFireSafetyRequiresManager (appointedManager organizedSafetyConvention conductedSafetyInspections : Bool)
    (h : art6Complies appointedManager organizedSafetyConvention conductedSafetyInspections = true) : appointedManager = true := by
  simp only [art6Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art6Complies true true true = true := by decide
example : art6Complies false true true = false := by decide

/- 原文
第七条　森林、林木、林地的经营单位和个人，以及森林防火区内的工矿企业等相关单位，应当根据实际情况配备护林人员,负责其经营范围内的森林防火工作，承担森林防火责任。
-/

/- 经营者及森林防火区内相关单位。森林、林木、林地经营者以及森林防火区内相关单位应按实际配备护林人员，并负责其经营范围内的森林防火。 -/
def art7Complies
    (forestOperator relatedUnitInZone adequateStaff carriesResponsibility : Bool) : Bool :=
  !(forestOperator || relatedUnitInZone) || (adequateStaff && carriesResponsibility)

theorem forestOperatorsRequireStaffing (relatedUnitInZone carriesResponsibility : Bool) :
    art7Complies true relatedUnitInZone false carriesResponsibility = false := by
  cases relatedUnitInZone <;> cases carriesResponsibility <;> decide

example : art7Complies false true true true = true := by decide
example : art7Complies false true true false = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市野外用火管理条例»
