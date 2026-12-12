import Std

/- 《天津市平安建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-05-22
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
-/

namespace LocalLaw.«天津市».«天津市平安建设条例»

/- 原文
第二十条　鼓励公民积极参与平安建设，对平安建设工作提出意见和建议。
各级人民政府、有关部门应当拓宽公民参与平安建设工作的渠道，搭建多种形式的参与平台，健全服务诉求处理机制，对于公民反映的诉求和意见建议，应当及时受理并反馈。
-/

/- 第二款公民诉求和意见建议的办理。对公民反映的诉求或意见建议，相关政府或部门应当及时受理并反馈 -/
inductive CitizenSubmission where
  | request | suggestion | other
  deriving DecidableEq

def article20HandlingCompliant (fromCitizen : Bool) (submission : CitizenSubmission)
    (timelyAcceptance timelyFeedback : Bool) : Prop :=
  (fromCitizen = true ∧ (submission = .request ∨ submission = .suggestion)) →
    timelyAcceptance = true ∧ timelyFeedback = true

theorem citizenSuggestionRequiresFeedbackInAdditionToAcceptance :
    ¬ article20HandlingCompliant true .suggestion true false := by
  intro handling
  have feedback := (handling ⟨rfl, Or.inr rfl⟩).2
  cases feedback

example : article20HandlingCompliant true .request true true := by
  unfold article20HandlingCompliant
  decide

example : ¬ article20HandlingCompliant true .request false true := by
  unfold article20HandlingCompliant
  decide

example : article20HandlingCompliant false .request false false := by
  unfold article20HandlingCompliant
  decide

end LocalLaw.«天津市».«天津市平安建设条例»
