import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十四条（节选）　城市公园实行名录管理，城市公园名录由县（区）人民政府城市公园行政主管部门根据相关规范和标准拟定，报本级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_216f9cbd1eb5_14 : Rule := ⟨"城市公园实行名录管理，城市公园名录由县（区）人民政府城市公园行政主管部门根据相关规范和标准拟定，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_216f9cbd1eb5_14 (e : Evidence) : review check_216f9cbd1eb5_14 e = .met ↔ inOrder check_216f9cbd1eb5_14 e :=
  ordered_iff check_216f9cbd1eb5_14 e
example : tests check_216f9cbd1eb5_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
