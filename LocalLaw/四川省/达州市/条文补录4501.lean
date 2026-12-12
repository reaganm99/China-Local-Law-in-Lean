import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二十四条（节选）　实行政府定价、政府指导价的，由发展改革部门会同有关部门制定停车收费标准，报同级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_845971afebf1_24 : Rule := ⟨"实行政府定价、政府指导价的，由发展改革部门会同有关部门制定停车收费标准，", "报", "同级人民政府", .approval, .publish, some .implement⟩
theorem rule_845971afebf1_24 (e : Evidence) : review check_845971afebf1_24 e = .met ↔ inOrder check_845971afebf1_24 e :=
  ordered_iff check_845971afebf1_24 e
example : tests check_845971afebf1_24 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
