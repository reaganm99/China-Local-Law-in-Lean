import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十二条（节选）　在灌区水利工程管理范围和保护范围内修建建筑物及设施的，建设单位的工程建设方案应当征得水利工程管理单位同意，报经有管辖权的水行政主管部门批准后实施。
报批后单项程序核对
-/
def check_846b11b91c01_12 : Rule := ⟨"在灌区水利工程管理范围和保护范围内修建建筑物及设施的，建设单位的工程建设方案应当征得水利工程管理单位同意，", "报经", "有管辖权的水行政主管部门", .approval, .implement, none⟩
theorem rule_846b11b91c01_12 (e : Evidence) : review check_846b11b91c01_12 e = .met ↔ inOrder check_846b11b91c01_12 e :=
  ordered_iff check_846b11b91c01_12 e
example : tests check_846b11b91c01_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
