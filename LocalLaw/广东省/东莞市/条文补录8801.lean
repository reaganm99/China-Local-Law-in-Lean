import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六条（节选）　制定地方性法规应当丰富立法形式，并根据内容选择适当的立法体例，
明示并列义务同案核对
-/
def check_77da23ff9927_6 : Rule :=
  ⟨"制定地方性法规应当", "丰富立法形式", "根据内容选择适当的立法体例"⟩
theorem rule_77da23ff9927_6 (e : Evidence) :
    review check_77da23ff9927_6 e = .both ↔ e.scope = .yes ∧ e.record check_77da23ff9927_6.first = .yes ∧
    e.record check_77da23ff9927_6.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_77da23ff9927_6 e
example : tests check_77da23ff9927_6 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
