import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十八条（节选）　各级人民政府在财政预算内应当保障用于农业技术推广的资金，并应当使该资金逐年增长。
重复规范词并列义务核对
-/
def check_961dcc051eac_18 : Rule :=
  ⟨"各级人民政府在财政预算内应当", "保障用于农业技术推广的资金", "使该资金逐年增长"⟩
theorem rule_961dcc051eac_18 (e : Evidence) :
    review check_961dcc051eac_18 e = .both ↔ e.scope = .yes ∧ e.record check_961dcc051eac_18.first = .yes ∧
    e.record check_961dcc051eac_18.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_961dcc051eac_18 e
example : tests check_961dcc051eac_18 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
