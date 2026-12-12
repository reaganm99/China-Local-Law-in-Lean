import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第十条（节选）　未列为文物保护单位的古城墙，其保护范围和建设控制地带，由市文化（文物）主管部门会同市城乡规划主管部门和姑苏区人民政府在本条例实施之日起一年内合理划定，并报市政府批准后向社会公布。
报批后单项程序核对
-/
def check_1c723a84d3c9_10 : Rule := ⟨"未列为文物保护单位的古城墙，其保护范围和建设控制地带，由市文化（文物）主管部门会同市城乡规划主管部门和姑苏区人民政府在本条例实施之日起一年内合理划定，并", "报", "市政府", .approval, .publicNotice, none⟩
theorem rule_1c723a84d3c9_10 (e : Evidence) : review check_1c723a84d3c9_10 e = .met ↔ inOrder check_1c723a84d3c9_10 e :=
  ordered_iff check_1c723a84d3c9_10 e
example : tests check_1c723a84d3c9_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
