import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第五条（节选）　市、县（区）人民政府住房和城乡建设部门应当会同有关部门，依据国民经济和社会发展规划、土地利用总体规划、国土空间规划、能源规划以及上一级燃气发展规划，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_a9765f70e928_5 : Rule := ⟨"市、县（区）人民政府住房和城乡建设部门应当会同有关部门，依据国民经济和社会发展规划、土地利用总体规划、国土空间规划、能源规划以及上一级燃气发展规划，组织编制本行政区域的燃气发展规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_a9765f70e928_5 (e : Evidence) : review check_a9765f70e928_5 e = .met ↔ inOrder check_a9765f70e928_5 e :=
  ordered_iff check_a9765f70e928_5 e
example : tests check_a9765f70e928_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
