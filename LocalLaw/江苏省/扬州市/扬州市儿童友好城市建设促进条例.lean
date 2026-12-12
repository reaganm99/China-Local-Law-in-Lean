import Std

/- 《扬州市儿童友好城市建设促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2025-01-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市儿童友好城市建设促进条例»

/- 原文
第三条　儿童友好城市建设应当坚持儿童优先、普惠共享、开放包容的理念，坚持政府主导、属地管理、部门协同、多元参与的工作原则。
-/

/- 儿童友好城市建设的工作原则。形式化政府主导、属地管理、部门协同和多元参与四项工作原则 -/
def workingPrinciples (governmentLed territorialManagement departmentalCoordination broadParticipation : Bool) : Prop :=
  governmentLed = true ∧ territorialManagement = true ∧
    departmentalCoordination = true ∧ broadParticipation = true

theorem requiredCoordinationAndParticipation
    (governmentLed territorialManagement departmentalCoordination broadParticipation : Bool)
    (h : workingPrinciples governmentLed territorialManagement departmentalCoordination broadParticipation) :
    departmentalCoordination = true ∧ broadParticipation = true :=
  h.2.2

example : workingPrinciples true true true true := by
  unfold workingPrinciples
  decide

example : ¬ workingPrinciples true true true false := by
  unfold workingPrinciples
  decide

/- 原文
第四条　处理涉及儿童的事项，应当坚持最有利于儿童的原则，并且符合下列要求：
（一）给予儿童特殊、优先保护；
（二）尊重儿童人格尊严；
（三）保护儿童隐私权和个人信息；
（四）适应儿童身心健康发展的规律和特点；
（五）听取儿童的意见；
（六）保护与教育相结合。
-/

/- 处理涉及儿童的事项。落实最有利于儿童原则，同时满足条文列出的六项要求 -/
def childMatterRequirements (bestInterests priorityProtection dignity privacy development hearing educationAndProtection : Bool) : Prop :=
  bestInterests = true ∧ priorityProtection = true ∧ dignity = true ∧
    privacy = true ∧ development = true ∧ hearing = true ∧ educationAndProtection = true

theorem privacyDoesNotReplaceHearing
    (bestInterests priorityProtection dignity privacy development educationAndProtection : Bool) :
    ¬ childMatterRequirements bestInterests priorityProtection dignity privacy development false educationAndProtection := by
  intro h
  cases h.2.2.2.2.2.1

example : childMatterRequirements true true true true true true true := by
  unfold childMatterRequirements
  decide

example : ¬ childMatterRequirements true true true true true false true := by
  unfold childMatterRequirements
  decide

end LocalLaw.«江苏省».«扬州市».«扬州市儿童友好城市建设促进条例»
