import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二十二条（节选）　城市市区实施城市水土保持工程建设和矿山水土保持功能恢复治理，应当以植树、种草等生态措施为主，并采取固坡和雨水蓄渗、雨洪利用等工程措施，
明示并列义务同案核对
-/
def check_bb56fd22be1f_22 : Rule :=
  ⟨"城市市区实施城市水土保持工程建设和矿山水土保持功能恢复治理，应当", "以植树、种草等生态措施为主", "采取固坡和雨水蓄渗、雨洪利用等工程措施"⟩
theorem rule_bb56fd22be1f_22 (e : Evidence) :
    review check_bb56fd22be1f_22 e = .both ↔ e.scope = .yes ∧ e.record check_bb56fd22be1f_22.first = .yes ∧
    e.record check_bb56fd22be1f_22.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_bb56fd22be1f_22 e
example : tests check_bb56fd22be1f_22 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
