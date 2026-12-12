import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第七条（节选）　城市主要道路和重点区域的范围由县级人民政府划定，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_46c3ea00d35f_7 : Rule := ⟨"城市主要道路和重点区域的范围由县级人民政府划定，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_46c3ea00d35f_7 (e : Evidence) : review check_46c3ea00d35f_7 e = .met ↔ inOrder check_46c3ea00d35f_7 e :=
  ordered_iff check_46c3ea00d35f_7 e
example : tests check_46c3ea00d35f_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
