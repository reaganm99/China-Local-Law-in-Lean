import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十六条（节选）　举办大型群众性活动，应当依法获得批准，并与城市公园和广场主管部门签订协议，
明示并列义务同案核对
-/
def check_04dc8b47d38f_16 : Rule :=
  ⟨"举办大型群众性活动，应当", "依法获得批准", "与城市公园和广场主管部门签订协议"⟩
theorem rule_04dc8b47d38f_16 (e : Evidence) :
    review check_04dc8b47d38f_16 e = .both ↔ e.scope = .yes ∧ e.record check_04dc8b47d38f_16.first = .yes ∧
    e.record check_04dc8b47d38f_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_04dc8b47d38f_16 e
example : tests check_04dc8b47d38f_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
