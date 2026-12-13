import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第二十九条（节选）　召开业主（代表）大会、业主委员会会议，业主委员会应当事先将会议时间、地点、议题和议程书面通知所在地住房和城乡建设主管部门、居（村）民委员会，并邀请住房和城乡建设主管部门、居（村）民委员会派代表参加，
明示并列义务同案核对
-/
def check_59faf37ad97a_29 : Rule :=
  ⟨"召开业主（代表）大会、业主委员会会议，业主委员会应当", "事先将会议时间、地点、议题和议程书面通知所在地住房和城乡建设主管部门、居（村）民委员会", "邀请住房和城乡建设主管部门、居（村）民委员会派代表参加"⟩
theorem rule_59faf37ad97a_29 (e : Evidence) :
    review check_59faf37ad97a_29 e = .both ↔ e.scope = .yes ∧ e.record check_59faf37ad97a_29.first = .yes ∧
    e.record check_59faf37ad97a_29.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_59faf37ad97a_29 e
example : tests check_59faf37ad97a_29 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
