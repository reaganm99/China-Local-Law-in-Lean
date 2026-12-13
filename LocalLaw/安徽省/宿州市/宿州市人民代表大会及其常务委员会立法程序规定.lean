import Std

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
宿州市人民代表大会 · 索引公布日 2017-04-20，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市人民代表大会及其常务委员会立法程序规定»

/- 原文
第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
-/

/- 制定依据。记录两部上位法依据及结合本市实际的制定条件。 -/
def basisIncludesLocalConditionsCheck (legislationLaw organizationLaw localConditions : Bool) : Bool :=
  legislationLaw && organizationLaw && localConditions

theorem basisIncludesLocalConditions (legislationLaw organizationLaw localConditions : Bool) :
    basisIncludesLocalConditionsCheck legislationLaw organizationLaw localConditions = true → localConditions = true := by
  intro h
  simp only [basisIncludesLocalConditionsCheck, Bool.and_eq_true] at h
  exact h.2

example : basisIncludesLocalConditionsCheck true true true = true := by decide

example : basisIncludesLocalConditionsCheck true true false = false := by decide

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会对城乡建设与管理、环境保护、历史文化保护等方面的事项制定、修改、解释和废止法规的活动。
-/

/- 地方立法程序适用范围。以市人大及其常委会的机关身份、列举事项及法规活动类型识别明确列出的适用情形。 -/
def listedLegislativeScope
    (cityCongress standingCommittee urbanEnvironment heritage : Bool)
    (enact amend interpret repeal : Bool) : Bool :=
  (cityCongress || standingCommittee) &&
  (urbanEnvironment || heritage) && (enact || amend || interpret || repeal)

theorem scopeRequiresListedSubject
    (cityCongress standingCommittee urbanEnvironment heritage enact amend interpret repeal : Bool)
    (h : listedLegislativeScope cityCongress standingCommittee urbanEnvironment heritage enact amend interpret repeal = true) :
    (urbanEnvironment || heritage) = true := by
  simp only [listedLegislativeScope, Bool.and_eq_true] at h
  exact h.1.2

example : listedLegislativeScope false true false true false false true false = true := by decide

example : listedLegislativeScope true false false false true false false false = false := by decide

end LocalLaw.«安徽省».«宿州市».«宿州市人民代表大会及其常务委员会立法程序规定»
