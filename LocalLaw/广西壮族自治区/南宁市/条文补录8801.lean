import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十五条（节选）　民族地区的职业教育应当以高中阶段为重点，并积极发展多种形式的初中阶段的职业教育，
明示并列义务同案核对
-/
def check_e5cc2164df2d_15 : Rule :=
  ⟨"民族地区的职业教育应当", "以高中阶段为重点", "积极发展多种形式的初中阶段的职业教育"⟩
theorem rule_e5cc2164df2d_15 (e : Evidence) :
    review check_e5cc2164df2d_15 e = .both ↔ e.scope = .yes ∧ e.record check_e5cc2164df2d_15.first = .yes ∧
    e.record check_e5cc2164df2d_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e5cc2164df2d_15 e
example : tests check_e5cc2164df2d_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
