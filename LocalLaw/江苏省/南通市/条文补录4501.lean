import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第九条（节选）　县管水利工程和镇管水利工程的管理范围由县（市、区）水行政主管部门依照有关法律、法规的规定拟订，报县（市、区）人民政府批准后公布。
报批后单项程序核对
-/
def check_39f3af7ad3ce_9 : Rule := ⟨"县管水利工程和镇管水利工程的管理范围由县（市、区）水行政主管部门依照有关法律、法规的规定拟订，", "报", "县（市、区）人民政府", .approval, .publish, none⟩
theorem rule_39f3af7ad3ce_9 (e : Evidence) : review check_39f3af7ad3ce_9 e = .met ↔ inOrder check_39f3af7ad3ce_9 e :=
  ordered_iff check_39f3af7ad3ce_9 e
example : tests check_39f3af7ad3ce_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
