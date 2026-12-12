import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第八条（节选）　实行政府指导价的停车设施收费标准由价格主管部门制定政府指导价标准报本级人民政府批准后执行；
报批后单项程序核对
-/
def check_64764830dd78_8 : Rule := ⟨"实行政府指导价的停车设施收费标准由价格主管部门制定政府指导价标准", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_64764830dd78_8 (e : Evidence) : review check_64764830dd78_8 e = .met ↔ inOrder check_64764830dd78_8 e :=
  ordered_iff check_64764830dd78_8 e
example : tests check_64764830dd78_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
