import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十六条（节选）　经批准砍伐树木的应当交纳树木砍伐补偿费，并按伐一补三的比例，
明示并列义务同案核对
-/
def check_f6ee7d367eff_16 : Rule :=
  ⟨"经批准砍伐树木的应当", "交纳树木砍伐补偿费", "按伐一补三的比例"⟩
theorem rule_f6ee7d367eff_16 (e : Evidence) :
    review check_f6ee7d367eff_16 e = .both ↔ e.scope = .yes ∧ e.record check_f6ee7d367eff_16.first = .yes ∧
    e.record check_f6ee7d367eff_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f6ee7d367eff_16 e
example : tests check_f6ee7d367eff_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
