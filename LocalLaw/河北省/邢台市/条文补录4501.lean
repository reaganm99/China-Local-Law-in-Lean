import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第六条（节选）　供热行政主管部门应根据国土空间总体规划和城市发展需要，会同自然资源和规划等相关部门编制供热专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_80c65d310abd_6 : Rule := ⟨"供热行政主管部门应根据国土空间总体规划和城市发展需要，会同自然资源和规划等相关部门编制供热专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_80c65d310abd_6 (e : Evidence) : review check_80c65d310abd_6 e = .met ↔ inOrder check_80c65d310abd_6 e :=
  ordered_iff check_80c65d310abd_6 e
example : tests check_80c65d310abd_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
