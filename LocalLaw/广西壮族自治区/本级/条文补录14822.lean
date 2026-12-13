import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十五条（节选）　应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
明示并列义务同案核对
-/
def check_d618a471594d_15 : Rule :=
  ⟨"应当", "有适当数量的妇女代表", "逐步提高妇女代表的比例"⟩
theorem rule_d618a471594d_15 (e : Evidence) :
    review check_d618a471594d_15 e = .both ↔ e.scope = .yes ∧ e.record check_d618a471594d_15.first = .yes ∧
    e.record check_d618a471594d_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d618a471594d_15 e
example : tests check_d618a471594d_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
