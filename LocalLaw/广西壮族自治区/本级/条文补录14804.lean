import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十七条（节选）　在地下水严重超采或者地下水开采易引起地面沉降等地质灾害的地区，由所在地县级以上人民政府组织水行政主管部门、自然资源主管部门，划定地下水禁止开采或者限制开采区，报自治区人民政府批准后实施。
报批后单项程序核对
-/
def check_1082d7ebd9a5_17 : Rule := ⟨"在地下水严重超采或者地下水开采易引起地面沉降等地质灾害的地区，由所在地县级以上人民政府组织水行政主管部门、自然资源主管部门，划定地下水禁止开采或者限制开采区，", "报", "自治区人民政府", .approval, .implement, none⟩
theorem rule_1082d7ebd9a5_17 (e : Evidence) : review check_1082d7ebd9a5_17 e = .met ↔ inOrder check_1082d7ebd9a5_17 e :=
  ordered_iff check_1082d7ebd9a5_17 e
example : tests check_1082d7ebd9a5_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
