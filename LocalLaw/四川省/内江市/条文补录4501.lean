import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十一条（节选）　市、县（市）城市管理行政主管部门会同相关部门编制生活垃圾管理专项规划，确定生活垃圾收集、运输、处理设施布局和规模，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_d0bb90d4f38e_11 : Rule := ⟨"市、县（市）城市管理行政主管部门会同相关部门编制生活垃圾管理专项规划，确定生活垃圾收集、运输、处理设施布局和规模，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_d0bb90d4f38e_11 (e : Evidence) : review check_d0bb90d4f38e_11 e = .met ↔ inOrder check_d0bb90d4f38e_11 e :=
  ordered_iff check_d0bb90d4f38e_11 e
example : tests check_d0bb90d4f38e_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
