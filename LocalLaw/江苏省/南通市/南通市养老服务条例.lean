import Std

/- 《南通市养老服务条例》
南通市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
-/

namespace LocalLaw.«江苏省».«南通市».«南通市养老服务条例»

/- 原文
第十七条　本市实行统一的老年人能力综合评估制度，评估结果在全市范围内互联互通、互认互享，作为老年人享受福利待遇、接受基本养老服务的重要依据。
老年人能力综合评估可以委托专业评估组织实施，民政部门应当依法加强对专业评估组织的监督管理。
-/

/- 首款评估结果互认范围。本市统一评估结果在本市范围内互认 -/
def recognizesAssessment (unifiedAssessment receivingInCity : Bool) : Bool :=
  unifiedAssessment && receivingInCity

theorem recognition_requires_local_scope (unifiedAssessment : Bool) :
    recognizesAssessment unifiedAssessment false = false := by
  cases unifiedAssessment <;> decide

example : recognizesAssessment true true = true := by decide
example : recognizesAssessment false true = false := by decide

/- 原文
第二十三条　本市发展社区嵌入式养老服务，在社区内嵌入不同规模和功能的养老服务和设施，为老年人提供便利可及的养老服务。
镇人民政府、街道办事处应当至少建设一家社区服务综合体，整合日间照料、短期托养、老年助餐、医养康养结合、养老顾问、行业指导、技能培训、紧急呼叫救援、康复辅具租赁等养老服务资源，提供综合性养老服务支持。
-/

/- 第二款综合体数量要求。镇政府、街道办事处均至少建设一家社区服务综合体 -/
def meetsComplexMinimum (townGovernment subdistrictOffice : Bool)
    (complexCount : Nat) : Bool :=
  (townGovernment || subdistrictOffice) && decide (1 ≤ complexCount)

theorem one_or_more_meets_minimum (townGovernment subdistrictOffice : Bool)
    (extra : Nat) (responsible : (townGovernment || subdistrictOffice) = true) :
    meetsComplexMinimum townGovernment subdistrictOffice (extra + 1) = true := by
  simp [meetsComplexMinimum, responsible]

example : meetsComplexMinimum false true 1 = true := by decide
example : meetsComplexMinimum true false 0 = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市养老服务条例»


/- 《南通市养老服务条例》
南通市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
-/

namespace LocalLaw.«江苏省».«南通市».«南通市养老服务条例».Extra15

/- 原文
第十五条　本市为老年人提供老有所养、老有所依所必需，并与经济社会发展水平相适应的基础性、普惠性、兜底性基本养老服务。
-/

/- 基本养老服务。本市向老年人提供养老所必需且与经济社会发展水平相适应的基础性、普惠性、兜底性服务。 -/
def basicEldercareProvision (forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet : Bool) : Bool :=
  forOlderPeople && meetsEssentialCareAndSupportNeeds && fitsSocioeconomicDevelopment && foundational && broadlyAccessible && safetyNet

theorem basicEldercareProvisionIff (forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet : Bool) :
    basicEldercareProvision forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet = true ↔ forOlderPeople = true ∧ meetsEssentialCareAndSupportNeeds = true ∧ fitsSocioeconomicDevelopment = true ∧ foundational = true ∧ broadlyAccessible = true ∧ safetyNet = true := by
  simp [basicEldercareProvision, Bool.and_eq_true, and_assoc]

example : basicEldercareProvision true true true true true true = true := by decide
example : basicEldercareProvision false true true true true true = false := by decide
example : basicEldercareProvision true false true true true true = false := by decide
example : basicEldercareProvision true true false true true true = false := by decide
example : basicEldercareProvision true true true false true true = false := by decide
example : basicEldercareProvision true true true true false true = false := by decide
example : basicEldercareProvision true true true true true false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市养老服务条例».Extra15
