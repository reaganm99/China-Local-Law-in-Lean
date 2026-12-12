import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第八条（节选）　市、县（市、区）人民政府水行政主管部门应当根据上一级节约用水规划、本行政区域经济社会发展要求、水资源状况和水资源综合规划，会同相关部门组织编制节约用水规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_7661bf7ace8c_8 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门应当根据上一级节约用水规划、本行政区域经济社会发展要求、水资源状况和水资源综合规划，会同相关部门组织编制节约用水规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_7661bf7ace8c_8 (e : Evidence) : review check_7661bf7ace8c_8 e = .met ↔ inOrder check_7661bf7ace8c_8 e :=
  ordered_iff check_7661bf7ace8c_8 e
example : tests check_7661bf7ace8c_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
