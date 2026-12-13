import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第六条（节选）　公共就业服务机构应当免费为劳动者提供就业政策和法规的咨询、职业指导、职业介绍等服务，并应当免费为就业困难人员实施就业援助，
重复规范词并列义务核对
-/
def check_6b6e6808be09_6 : Rule :=
  ⟨"公共就业服务机构应当", "免费为劳动者提供就业政策和法规的咨询、职业指导、职业介绍等服务", "免费为就业困难人员实施就业援助"⟩
theorem rule_6b6e6808be09_6 (e : Evidence) :
    review check_6b6e6808be09_6 e = .both ↔ e.scope = .yes ∧ e.record check_6b6e6808be09_6.first = .yes ∧
    e.record check_6b6e6808be09_6.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_6b6e6808be09_6 e
example : tests check_6b6e6808be09_6 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
