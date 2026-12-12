import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十三条（节选）　设立农贸市场，应当符合下列条件：（一）有符合农贸市场专项规划和建设标准的场所、设施;（二）有相应的管理机构和专职管理人员;（三）法律、法规规定的其他条件。
逐项履行核对
-/
def check_70c63090629f_13 : Rule := ⟨.duty, "设立农贸市场，应当符合下列条件：", ["有符合农贸市场专项规划和建设标准的场所、设施", "有相应的管理机构和专职管理人员", "法律、法规规定的其他条件"]⟩
theorem rule_70c63090629f_13 (e : Evidence) (k : Nat) (s : String) (h : check_70c63090629f_13.items[k]? = some s) :
    (review check_70c63090629f_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_70c63090629f_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_70c63090629f_13 e k s h, applicable check_70c63090629f_13 e k s h⟩
example : probes check_70c63090629f_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
