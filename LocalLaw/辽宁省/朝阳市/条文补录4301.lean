import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第九条（节选）　公民应当维护公共场所秩序，遵守下列行为规范：（一）着装得体，举止文明，不高声喧哗，不说粗话脏话；（二）等候服务依次排队，有序礼让;（三）不在道路停车泊位设置地桩、地锁或者其他障碍物，妨碍机动车停放；（四）合理选择场地、设备和时间开展娱乐、健身活动，遵守噪声污染防治有关规定;（五）不侵占、损毁下水井盖、健身器材等公共设施设备；（六）遇突发事件，服从现场指挥，配合应急处置，不盲目聚集、围观；（七）其他维护公共场所秩序的行为规范。
逐项履行核对
-/
def check_7584c1216666_9 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列行为规范：", ["着装得体，举止文明，不高声喧哗，不说粗话脏话", "等候服务依次排队，有序礼让", "不在道路停车泊位设置地桩、地锁或者其他障碍物，妨碍机动车停放", "合理选择场地、设备和时间开展娱乐、健身活动，遵守噪声污染防治有关规定", "不侵占、损毁下水井盖、健身器材等公共设施设备", "遇突发事件，服从现场指挥，配合应急处置，不盲目聚集、围观", "其他维护公共场所秩序的行为规范"]⟩
theorem rule_7584c1216666_9 (e : Evidence) (k : Nat) (s : String) (h : check_7584c1216666_9.items[k]? = some s) :
    (review check_7584c1216666_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7584c1216666_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7584c1216666_9 e k s h, applicable check_7584c1216666_9 e k s h⟩
example : probes check_7584c1216666_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
