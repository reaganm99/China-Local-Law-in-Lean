import Std

/- 《运城市伍姓湖保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
-/

namespace LocalLaw.«山西省».«运城市».«运城市伍姓湖保护条例»

/- 原文
第八条　任何单位和个人都有依法保护伍姓湖的义务，有权劝阻、制止和举报破坏伍姓湖的行为。
市、永济市人民政府以及有关部门应当建立举报制度，公布举报电话，及时受理举报，依法调查处理，反馈结果，并为举报人保密。
-/

/- 举报制度的机关义务。机关须建立举报制度、公布电话、及时受理、依法调查处理、反馈结果并为举报人保密。 -/
structure ComplaintDuties where
  systemEstablished : Bool
  phonePublished : Bool
  promptlyAccepted : Bool
  lawfullyInvestigatedAndHandled : Bool
  resultCommunicated : Bool
  identityProtected : Bool

def complaintDutiesFulfilled (d : ComplaintDuties) : Bool :=
  d.systemEstablished && d.phonePublished && d.promptlyAccepted &&
    d.lawfullyInvestigatedAndHandled && d.resultCommunicated && d.identityProtected

theorem confidentialityStillRequired (reporterProtected : Bool) :
    complaintDutiesFulfilled ⟨true, true, true, true, true, reporterProtected⟩ = reporterProtected := rfl

example : complaintDutiesFulfilled ⟨true, true, true, true, true, true⟩ = true := by decide
example : complaintDutiesFulfilled ⟨true, true, true, true, true, false⟩ = false := by decide
example : complaintDutiesFulfilled ⟨true, false, true, true, true, true⟩ = false := by decide

/- 原文
第二十八条　伍姓湖保护范围内禁止猎捕野生鸟类以及其他野生动物；禁止采集珍稀、濒危野生植物。
-/

/- 保护范围内的野生植物采集。伍姓湖保护范围内禁止采集珍稀、濒危野生植物。 -/
def plantCollectionProhibited (inProtectedArea collectsWildPlant rare endangered : Bool) : Bool :=
  inProtectedArea && collectsWildPlant && (rare || endangered)

theorem rareOrEndangeredSuffices (rare endangered : Bool) :
    plantCollectionProhibited true true rare endangered = true ↔
      rare = true ∨ endangered = true := by
  simp [plantCollectionProhibited]

example : plantCollectionProhibited true true false true = true := by decide
example : plantCollectionProhibited true true false false = false := by decide
example : plantCollectionProhibited false true true true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市伍姓湖保护条例»
