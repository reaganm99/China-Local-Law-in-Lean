import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十四条（节选）　在漓江风景名胜区水域驾乘排筏游览不得有下列情形：（一）驾驶员和乘客未规范穿戴救生衣；（二）两张以上排筏捆绑游览；（三）在封航期游览；（四）强行追越、横越在航的船舶、排筏；（五）饮酒后驾驶；（六）其他影响游览安全的情形。
逐项禁令核对
-/
def check_fdd725fcc9f1_24 : Rule := ⟨.prohibition, "在漓江风景名胜区水域驾乘排筏游览不得有下列情形：", ["驾驶员和乘客未规范穿戴救生衣", "两张以上排筏捆绑游览", "在封航期游览", "强行追越、横越在航的船舶、排筏", "饮酒后驾驶", "其他影响游览安全的情形"]⟩
theorem rule_fdd725fcc9f1_24 (e : Evidence) (k : Nat) (s : String) (h : check_fdd725fcc9f1_24.items[k]? = some s) :
    (review check_fdd725fcc9f1_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fdd725fcc9f1_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_fdd725fcc9f1_24 e k s h, applicable check_fdd725fcc9f1_24 e k s h⟩
example : probes check_fdd725fcc9f1_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
