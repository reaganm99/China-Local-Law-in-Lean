import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十五条（节选）　市和练江流域内的区生态环境主管部门根据国家和省下达的重点水污染物排放总量控制指标，制定练江流域重点水污染物排放总量控制和削减计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_1a86ba00de2b_15 : Rule := ⟨"市和练江流域内的区生态环境主管部门根据国家和省下达的重点水污染物排放总量控制指标，制定练江流域重点水污染物排放总量控制和削减计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_1a86ba00de2b_15 (e : Evidence) : review check_1a86ba00de2b_15 e = .met ↔ inOrder check_1a86ba00de2b_15 e :=
  ordered_iff check_1a86ba00de2b_15 e
example : tests check_1a86ba00de2b_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
