import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十一条（节选）　需要临时开挖或者截断学校外部通行道路的，建设单位应当于开工十日前书面告知学校，并采取相应的安全通行措施，
明示并列义务同案核对
-/
def check_1854fdbb75aa_21 : Rule :=
  ⟨"需要临时开挖或者截断学校外部通行道路的，建设单位应当", "于开工十日前书面告知学校", "采取相应的安全通行措施"⟩
theorem rule_1854fdbb75aa_21 (e : Evidence) :
    review check_1854fdbb75aa_21 e = .both ↔ e.scope = .yes ∧ e.record check_1854fdbb75aa_21.first = .yes ∧
    e.record check_1854fdbb75aa_21.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_1854fdbb75aa_21 e
example : tests check_1854fdbb75aa_21 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
