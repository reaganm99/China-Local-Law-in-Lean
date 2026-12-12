import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十条（节选）　市、县级人民政府体育行政部门应当会同自然资源和规划等有关部门，按照国家和省有关规定，根据经济社会发展水平、人口结构、环境条件以及全民健身事业发展需要，组织编制公共体育设施布局规划，制定全民健身设施专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_1191758c33a3_20 : Rule := ⟨"市、县级人民政府体育行政部门应当会同自然资源和规划等有关部门，按照国家和省有关规定，根据经济社会发展水平、人口结构、环境条件以及全民健身事业发展需要，组织编制公共体育设施布局规划，制定全民健身设施专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_1191758c33a3_20 (e : Evidence) : review check_1191758c33a3_20 e = .met ↔ inOrder check_1191758c33a3_20 e :=
  ordered_iff check_1191758c33a3_20 e
example : tests check_1191758c33a3_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
