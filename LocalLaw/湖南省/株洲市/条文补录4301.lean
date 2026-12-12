import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第八条（节选）　市、县（市、区）人民政府应当会同萍乡市同级人民政府推动萍水河—渌水水运高质量发展，做好下列工作：（一）开展航道项目研究论证，推进纳入国家水运发展规划；（二）推动航道项目实施；（三）改善通航条件；（四）保护航道安全。
逐项履行核对
-/
def check_2f6d0f1aee5e_8 : Rule := ⟨.duty, "市、县（市、区）人民政府应当会同萍乡市同级人民政府推动萍水河—渌水水运高质量发展，做好下列工作：", ["开展航道项目研究论证，推进纳入国家水运发展规划", "推动航道项目实施", "改善通航条件", "保护航道安全"]⟩
theorem rule_2f6d0f1aee5e_8 (e : Evidence) (k : Nat) (s : String) (h : check_2f6d0f1aee5e_8.items[k]? = some s) :
    (review check_2f6d0f1aee5e_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2f6d0f1aee5e_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2f6d0f1aee5e_8 e k s h, applicable check_2f6d0f1aee5e_8 e k s h⟩
example : probes check_2f6d0f1aee5e_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
