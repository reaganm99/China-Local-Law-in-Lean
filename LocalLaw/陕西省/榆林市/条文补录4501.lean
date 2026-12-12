import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十一条（节选）　市、县（市、区）水行政主管部门应当会同同级有关部门，根据上一级人民政府节约用水规划以及本行政区域经济社会发展需要和水资源综合规划，编制区域、行业节约用水规划和年度节约用水计划，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_749cf656eb43_11 : Rule := ⟨"市、县（市、区）水行政主管部门应当会同同级有关部门，根据上一级人民政府节约用水规划以及本行政区域经济社会发展需要和水资源综合规划，编制区域、行业节约用水规划和年度节约用水计划，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_749cf656eb43_11 (e : Evidence) : review check_749cf656eb43_11 e = .met ↔ inOrder check_749cf656eb43_11 e :=
  ordered_iff check_749cf656eb43_11 e
example : tests check_749cf656eb43_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
