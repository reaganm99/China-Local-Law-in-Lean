import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第九条（节选）　仪陇县人民政府负责组织编制朱德纪念地保护规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_2e0867b974c7_9 : Rule := ⟨"仪陇县人民政府负责组织编制朱德纪念地保护规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_2e0867b974c7_9 (e : Evidence) : review check_2e0867b974c7_9 e = .met ↔ inOrder check_2e0867b974c7_9 e :=
  ordered_iff check_2e0867b974c7_9 e
example : tests check_2e0867b974c7_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
