import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十五条（节选）　市、县（市、区）住房和城乡建设主管部门编制城市更新年度计划，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_4464008d9449_15 : Rule := ⟨"市、县（市、区）住房和城乡建设主管部门编制城市更新年度计划，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_4464008d9449_15 (e : Evidence) : review check_4464008d9449_15 e = .met ↔ inOrder check_4464008d9449_15 e :=
  ordered_iff check_4464008d9449_15 e
example : tests check_4464008d9449_15 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
