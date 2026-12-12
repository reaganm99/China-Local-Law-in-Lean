import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十八条（节选）　保护规划应当包括下列内容:（一）保护原则、保护内容和保护范围;（二）保护措施、开发强度和建设控制要求;（三）传统格局和历史风貌保护要求;（四）核心保护范围和建设控制地带;（五）保护规划分期实施方案。
逐项履行核对
-/
def check_05671ee0ffd9_28 : Rule := ⟨.duty, "保护规划应当包括下列内容:", ["保护原则、保护内容和保护范围", "保护措施、开发强度和建设控制要求", "传统格局和历史风貌保护要求", "核心保护范围和建设控制地带", "保护规划分期实施方案"]⟩
theorem rule_05671ee0ffd9_28 (e : Evidence) (k : Nat) (s : String) (h : check_05671ee0ffd9_28.items[k]? = some s) :
    (review check_05671ee0ffd9_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_05671ee0ffd9_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_05671ee0ffd9_28 e k s h, applicable check_05671ee0ffd9_28 e k s h⟩
example : probes check_05671ee0ffd9_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
