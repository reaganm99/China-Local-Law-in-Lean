import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第三十四条（节选）　从事出租汽车经营的驾驶员不得有下列拒载行为：（一）空车待租状态下，乘客告知目的地后，拒绝载客的；（二）空车待租状态下，在乘客集散点或者路边停靠时，拒绝载客的；（三）暂停营运状态下，主动问询乘客去向后，拒绝载客的；（四）在经营区域内以自定营运目的地等方式挑选乘客的；（五）接受预约后未履行约定提供服务的。
逐项禁令核对
-/
def check_b15b544c0e05_34 : Rule := ⟨.prohibition, "从事出租汽车经营的驾驶员不得有下列拒载行为：", ["空车待租状态下，乘客告知目的地后，拒绝载客的", "空车待租状态下，在乘客集散点或者路边停靠时，拒绝载客的", "暂停营运状态下，主动问询乘客去向后，拒绝载客的", "在经营区域内以自定营运目的地等方式挑选乘客的", "接受预约后未履行约定提供服务的"]⟩
theorem rule_b15b544c0e05_34 (e : Evidence) (k : Nat) (s : String) (h : check_b15b544c0e05_34.items[k]? = some s) :
    (review check_b15b544c0e05_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b15b544c0e05_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b15b544c0e05_34 e k s h, applicable check_b15b544c0e05_34 e k s h⟩
example : probes check_b15b544c0e05_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
