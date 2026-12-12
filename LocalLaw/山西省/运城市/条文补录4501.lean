import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第六条（节选）　市人民政府生态环境主管部门根据国家、省下达的重点大气污染物排放总量和大气环境质量控制目标，拟定重点大气污染物总量控制目标和污染物排放浓度控制目标，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_d04c33921bfa_6 : Rule := ⟨"市人民政府生态环境主管部门根据国家、省下达的重点大气污染物排放总量和大气环境质量控制目标，拟定重点大气污染物总量控制目标和污染物排放浓度控制目标，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_d04c33921bfa_6 (e : Evidence) : review check_d04c33921bfa_6 e = .met ↔ inOrder check_d04c33921bfa_6 e :=
  ordered_iff check_d04c33921bfa_6 e
example : tests check_d04c33921bfa_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
