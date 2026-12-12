import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第八条（节选）　主要街路和重点地区的范围由市城市市容行政主管部门会同各区人民政府划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_6e7b49deac7d_8 : Rule := ⟨"主要街路和重点地区的范围由市城市市容行政主管部门会同各区人民政府划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_6e7b49deac7d_8 (e : Evidence) : review check_6e7b49deac7d_8 e = .met ↔ inOrder check_6e7b49deac7d_8 e :=
  ordered_iff check_6e7b49deac7d_8 e
example : tests check_6e7b49deac7d_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
