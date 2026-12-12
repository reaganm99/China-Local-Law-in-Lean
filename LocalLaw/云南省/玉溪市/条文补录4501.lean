import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十三条（节选）　县（市、区）人民政府住房城乡建设主管部门应当根据城市更新专项规划，结合本辖区实际和项目入库情况，编制城市更新年度计划，确定城市更新项目、更新内容、更新范围、投资规模、资金筹措、时间安排等，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_bf961083adc0_13 : Rule := ⟨"县（市、区）人民政府住房城乡建设主管部门应当根据城市更新专项规划，结合本辖区实际和项目入库情况，编制城市更新年度计划，确定城市更新项目、更新内容、更新范围、投资规模、资金筹措、时间安排等，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_bf961083adc0_13 (e : Evidence) : review check_bf961083adc0_13 e = .met ↔ inOrder check_bf961083adc0_13 e :=
  ordered_iff check_bf961083adc0_13 e
example : tests check_bf961083adc0_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
