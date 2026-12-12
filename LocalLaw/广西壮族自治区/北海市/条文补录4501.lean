import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第九条（节选）　市环境保护部门会同涠洲岛保护管理机构组织编制涠洲岛生态环境保护规划，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_f3bf2095b7ad_9 : Rule := ⟨"市环境保护部门会同涠洲岛保护管理机构组织编制涠洲岛生态环境保护规划，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_f3bf2095b7ad_9 (e : Evidence) : review check_f3bf2095b7ad_9 e = .met ↔ inOrder check_f3bf2095b7ad_9 e :=
  ordered_iff check_f3bf2095b7ad_9 e
example : tests check_f3bf2095b7ad_9 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
