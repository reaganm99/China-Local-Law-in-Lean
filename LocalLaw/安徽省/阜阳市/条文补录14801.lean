import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十一条（节选）　场所内的住宿部分应当设置在靠近门窗、便于逃生的位置，并与生产、储存、经营部分之间设置符合标准的防火分隔，
明示并列义务同案核对
-/
def check_d5d737dec897_11 : Rule :=
  ⟨"场所内的住宿部分应当", "设置在靠近门窗、便于逃生的位置", "与生产、储存、经营部分之间设置符合标准的防火分隔"⟩
theorem rule_d5d737dec897_11 (e : Evidence) :
    review check_d5d737dec897_11 e = .both ↔ e.scope = .yes ∧ e.record check_d5d737dec897_11.first = .yes ∧
    e.record check_d5d737dec897_11.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d5d737dec897_11 e
example : tests check_d5d737dec897_11 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
