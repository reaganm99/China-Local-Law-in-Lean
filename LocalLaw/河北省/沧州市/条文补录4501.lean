import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第十八条（节选）　实行政府定价的，由发展和改革部门根据区域位置、停车资源供求状况、经营成本和社会承受能力等因素制定分区域、分车型、分时段的差别化停放服务收费标准，报经同级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_86ce3c6480e9_18 : Rule := ⟨"实行政府定价的，由发展和改革部门根据区域位置、停车资源供求状况、经营成本和社会承受能力等因素制定分区域、分车型、分时段的差别化停放服务收费标准，", "报经", "同级人民政府", .approval, .publish, some .implement⟩
theorem rule_86ce3c6480e9_18 (e : Evidence) : review check_86ce3c6480e9_18 e = .met ↔ inOrder check_86ce3c6480e9_18 e :=
  ordered_iff check_86ce3c6480e9_18 e
example : tests check_86ce3c6480e9_18 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
