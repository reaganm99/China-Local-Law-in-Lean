import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十五条（节选）　市、县（区）生态环境主管部门负责编制延河流域水污染突发事件应急预案，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_58458c5574c3_25 : Rule := ⟨"市、县（区）生态环境主管部门负责编制延河流域水污染突发事件应急预案，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_58458c5574c3_25 (e : Evidence) : review check_58458c5574c3_25 e = .met ↔ inOrder check_58458c5574c3_25 e :=
  ordered_iff check_58458c5574c3_25 e
example : tests check_58458c5574c3_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
