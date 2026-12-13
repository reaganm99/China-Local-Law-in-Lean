import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十一条（节选）　机动车驾驶人及乘车人下车时，应当观察车辆侧方和后方通行状况，避免妨碍他人通行；
明确要求的办理场合与履行记录
-/
def check_13543cb89a2a_11 : Rule :=
  ⟨"机动车驾驶人及乘车人下车时，", .event, "应当观察车辆侧方和后方通行状况，避免妨碍他人通行"⟩
theorem rule_13543cb89a2a_11 (e : Evidence) :
    review check_13543cb89a2a_11 e = .supports ↔ e.scope check_13543cb89a2a_11.lead = .yes ∧
      e.subject check_13543cb89a2a_11.lead = .yes ∧ frameMatches check_13543cb89a2a_11 e = .yes ∧ e.excepted = .no ∧
      found check_13543cb89a2a_11 e true = true ∧ found check_13543cb89a2a_11 e false = false :=
  support_iff check_13543cb89a2a_11 e
example : tests check_13543cb89a2a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
