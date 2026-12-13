import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十三条（节选）　下一年度立法计划草案编制工作应当于每年的第三季度开始，并于年底前完成。
明示并列义务同案核对
-/
def check_a4c7a87c16d3_13 : Rule :=
  ⟨"下一年度立法计划草案编制工作应当", "于每年的第三季度开始", "于年底前完成"⟩
theorem rule_a4c7a87c16d3_13 (e : Evidence) :
    review check_a4c7a87c16d3_13 e = .both ↔ e.scope = .yes ∧ e.record check_a4c7a87c16d3_13.first = .yes ∧
    e.record check_a4c7a87c16d3_13.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a4c7a87c16d3_13 e
example : tests check_a4c7a87c16d3_13 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
