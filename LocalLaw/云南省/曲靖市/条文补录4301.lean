import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三条（节选）　多元化解纠纷工作应当遵循下列原则:（一）遵守法律法规、国家政策，尊重公序良俗；（二）尊重当事人依法选择纠纷化解途径的意愿；（三）和解、调解优先；（四）公平、公正、高效、便民；（五）预防与化解相结合。
逐项履行核对
-/
def check_4a84919ae7a7_3 : Rule := ⟨.duty, "多元化解纠纷工作应当遵循下列原则:", ["遵守法律法规、国家政策，尊重公序良俗", "尊重当事人依法选择纠纷化解途径的意愿", "和解、调解优先", "公平、公正、高效、便民", "预防与化解相结合"]⟩
theorem rule_4a84919ae7a7_3 (e : Evidence) (k : Nat) (s : String) (h : check_4a84919ae7a7_3.items[k]? = some s) :
    (review check_4a84919ae7a7_3 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a84919ae7a7_3 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4a84919ae7a7_3 e k s h, applicable check_4a84919ae7a7_3 e k s h⟩
example : probes check_4a84919ae7a7_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
