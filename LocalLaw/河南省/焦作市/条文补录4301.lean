import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十四条（节选）　太极拳保护单位享有下列权利：（一）对太极拳进行资源调查和研究；（二）组织开展太极拳培训交流、展示展演等活动；（三）推荐太极拳代表性传承人；（四）按照规定使用太极拳保护和发展专项经费；（五）依法向其他单位或者个人提供太极拳有关产品和服务；（六）其他与太极拳保护和发展相关的权利。
逐项权利核对
-/
def check_39c6edf11b33_14 : Rule := ⟨.right, "太极拳保护单位享有下列权利：", ["对太极拳进行资源调查和研究", "组织开展太极拳培训交流、展示展演等活动", "推荐太极拳代表性传承人", "按照规定使用太极拳保护和发展专项经费", "依法向其他单位或者个人提供太极拳有关产品和服务", "其他与太极拳保护和发展相关的权利"]⟩
theorem rule_39c6edf11b33_14 (e : Evidence) (k : Nat) (s : String) (h : check_39c6edf11b33_14.items[k]? = some s) :
    (review check_39c6edf11b33_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_39c6edf11b33_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_39c6edf11b33_14 e k s h, applicable check_39c6edf11b33_14 e k s h⟩
example : probes check_39c6edf11b33_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十七条（节选）　太极拳代表性传承人享有下列权利：（一）开展太极拳的传授、展示、研究等活动；（二）培养太极拳传承人；（三）按照规定享受代表性传承人补助费；（四）提出太极拳保护和发展工作的意见、建议；（五）其他与太极拳保护和发展相关的权利。
逐项权利核对
-/
def check_39c6edf11b33_17 : Rule := ⟨.right, "太极拳代表性传承人享有下列权利：", ["开展太极拳的传授、展示、研究等活动", "培养太极拳传承人", "按照规定享受代表性传承人补助费", "提出太极拳保护和发展工作的意见、建议", "其他与太极拳保护和发展相关的权利"]⟩
theorem rule_39c6edf11b33_17 (e : Evidence) (k : Nat) (s : String) (h : check_39c6edf11b33_17.items[k]? = some s) :
    (review check_39c6edf11b33_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_39c6edf11b33_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_39c6edf11b33_17 e k s h, applicable check_39c6edf11b33_17 e k s h⟩
example : probes check_39c6edf11b33_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
