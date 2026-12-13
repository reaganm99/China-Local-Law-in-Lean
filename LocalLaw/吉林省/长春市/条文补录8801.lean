import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十三条（节选）　城镇水土保持，应当以植树、种草等生态措施为主，并采取固坡和雨水蓄渗、雨洪利用等工程措施，
明示并列义务同案核对
-/
def check_1bdda1a1df97_23 : Rule :=
  ⟨"城镇水土保持，应当", "以植树、种草等生态措施为主", "采取固坡和雨水蓄渗、雨洪利用等工程措施"⟩
theorem rule_1bdda1a1df97_23 (e : Evidence) :
    review check_1bdda1a1df97_23 e = .both ↔ e.scope = .yes ∧ e.record check_1bdda1a1df97_23.first = .yes ∧
    e.record check_1bdda1a1df97_23.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_1bdda1a1df97_23 e
example : tests check_1bdda1a1df97_23 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
