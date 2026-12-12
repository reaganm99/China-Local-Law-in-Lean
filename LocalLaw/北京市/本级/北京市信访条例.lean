import Std

/-
《北京市信访条例》 · 2006年9月15日修订，2007年1月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
-/

namespace LocalLaw.«北京市».«信访»

/- 原文
第二十五条
信访人采用走访形式提出信访请求的，应当在公布的接待时间到依法有权处理的本级或者上级机关设立或者指定的信访接待场所提出。

多人采用走访形式提出共同信访请求的，应当推举代表，代表人数不得超过五人。代表应当如实向其他信访人转达处理或者答复意见。
-/

-- 限于多人共同走访时的代表推举及意见转达。
@[reducible]
def jointVisitRepresentation (representatives : Nat) (faithfulRelay : Bool) : Prop :=
  0 < representatives ∧ representatives ≤ 5 ∧ faithfulRelay = true

theorem jointVisitRequiresRepresentatives {representatives : Nat} {faithfulRelay : Bool}
    (h : jointVisitRepresentation representatives faithfulRelay) :
    representatives ∈ [1, 2, 3, 4, 5] := by
  obtain ⟨positive, bounded, _⟩ := h
  simp
  omega

example : jointVisitRepresentation 5 true := by decide
example : ¬ jointVisitRepresentation 6 true := by decide
example : ¬ jointVisitRepresentation 0 true := by decide
example : ¬ jointVisitRepresentation 5 false := by decide

end LocalLaw.«北京市».«信访»
