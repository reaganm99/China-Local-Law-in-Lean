import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十九条（节选）　设置户外广告设施、牌匾、标识的，应当与周围环境相协调，并做到安全牢固，
明示并列义务同案核对
-/
def check_19bd959a2791_29 : Rule :=
  ⟨"设置户外广告设施、牌匾、标识的，应当", "与周围环境相协调", "做到安全牢固"⟩
theorem rule_19bd959a2791_29 (e : Evidence) :
    review check_19bd959a2791_29 e = .both ↔ e.scope = .yes ∧ e.record check_19bd959a2791_29.first = .yes ∧
    e.record check_19bd959a2791_29.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_19bd959a2791_29 e
example : tests check_19bd959a2791_29 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
