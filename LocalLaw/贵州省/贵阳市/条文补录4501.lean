import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十一条（节选）　住房城乡建设主管部门应当对既有民用建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等进行统计调查分析，会同有关部门提出本行政区域内的既有民用建筑节能改造计划，明确节能改造的目标、范围和要求，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_83ead596ad44_31 : Rule := ⟨"住房城乡建设主管部门应当对既有民用建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等进行统计调查分析，会同有关部门提出本行政区域内的既有民用建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_83ead596ad44_31 (e : Evidence) : review check_83ead596ad44_31 e = .met ↔ inOrder check_83ead596ad44_31 e :=
  ordered_iff check_83ead596ad44_31 e
example : tests check_83ead596ad44_31 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
