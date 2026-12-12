import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第七条（节选）　镇规划区内的绿化规划由镇人民政府组织编制，报县（区）人民政府批准后，向社会公布实施。
报批后两项程序核对
-/
def check_1f22c159645e_7 : Rule := ⟨"镇规划区内的绿化规划由镇人民政府组织编制，", "报", "县（区）人民政府", .approval, .publicNotice, some .implement⟩
theorem rule_1f22c159645e_7 (e : Evidence) : review check_1f22c159645e_7 e = .met ↔ inOrder check_1f22c159645e_7 e :=
  ordered_iff check_1f22c159645e_7 e
example : tests check_1f22c159645e_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
