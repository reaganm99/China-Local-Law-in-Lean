import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第六十二条（节选）　市城乡规划主管部门依据国家关于城乡规划、城市建设等标准、规范，结合本市实际，编制本市城乡规划技术规定,报请市人民政府批准后发布。
报批后单项程序核对
-/
def check_bfe44ea86808_62 : Rule := ⟨"市城乡规划主管部门依据国家关于城乡规划、城市建设等标准、规范，结合本市实际，编制本市城乡规划技术规定,", "报请", "市人民政府", .approval, .release, none⟩
theorem rule_bfe44ea86808_62 (e : Evidence) : review check_bfe44ea86808_62 e = .met ↔ inOrder check_bfe44ea86808_62 e :=
  ordered_iff check_bfe44ea86808_62 e
example : tests check_bfe44ea86808_62 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
