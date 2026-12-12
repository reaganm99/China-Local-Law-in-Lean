import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第五条（节选）　主要街道和重点地区的范围，由市人民政府城市管理主管部门会同各区人民政府划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_7972b8d2b3c5_5 : Rule := ⟨"主要街道和重点地区的范围，由市人民政府城市管理主管部门会同各区人民政府划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_7972b8d2b3c5_5 (e : Evidence) : review check_7972b8d2b3c5_5 e = .met ↔ inOrder check_7972b8d2b3c5_5 e :=
  ordered_iff check_7972b8d2b3c5_5 e
example : tests check_7972b8d2b3c5_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
