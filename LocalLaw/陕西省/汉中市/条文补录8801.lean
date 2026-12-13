import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十六条（节选）　公共场所的经营者或者管理者应当依法制定并公示文明行为守则、公约，
明示并列义务同案核对
-/
def check_a28afd057b94_26 : Rule :=
  ⟨"公共场所的经营者或者管理者应当", "依法制定", "公示文明行为守则、公约"⟩
theorem rule_a28afd057b94_26 (e : Evidence) :
    review check_a28afd057b94_26 e = .both ↔ e.scope = .yes ∧ e.record check_a28afd057b94_26.first = .yes ∧
    e.record check_a28afd057b94_26.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a28afd057b94_26 e
example : tests check_a28afd057b94_26 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
