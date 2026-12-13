import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第六条（节选）　县级以上人民政府防震减灾工作主管部门或者机构会同有关部门编制本行政区域的防震减灾规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_b1002372d816_6 : Rule := ⟨"县级以上人民政府防震减灾工作主管部门或者机构会同有关部门编制本行政区域的防震减灾规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_b1002372d816_6 (e : Evidence) : review check_b1002372d816_6 e = .met ↔ inOrder check_b1002372d816_6 e :=
  ordered_iff check_b1002372d816_6 e
example : tests check_b1002372d816_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
