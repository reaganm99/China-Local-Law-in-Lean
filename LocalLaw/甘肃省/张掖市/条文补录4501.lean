import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十三条（节选）　市、县（区）人民政府水行政主管部门应当会同本级有关部门，依据本省地下水超采综合治理方案，编制本行政区域地下水超采综合治理方案，报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_1df3539796b1_23 : Rule := ⟨"市、县（区）人民政府水行政主管部门应当会同本级有关部门，依据本省地下水超采综合治理方案，编制本行政区域地下水超采综合治理方案，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_1df3539796b1_23 (e : Evidence) : review check_1df3539796b1_23 e = .met ↔ inOrder check_1df3539796b1_23 e :=
  ordered_iff check_1df3539796b1_23 e
example : tests check_1df3539796b1_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
