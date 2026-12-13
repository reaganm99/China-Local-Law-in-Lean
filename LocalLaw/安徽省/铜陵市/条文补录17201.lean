import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十条（节选）　通过路口应当按照交通信号灯指示通行，不闯红灯、乱穿马路、翻越隔离设施；
明确要求的主语或事项与履行记录
-/
def check_96e99a09e514_10 : Rule :=
  ⟨"通过路口", .subject, "应当按照交通信号灯指示通行，不闯红灯、乱穿马路、翻越隔离设施"⟩
theorem rule_96e99a09e514_10 (e : Evidence) :
    review check_96e99a09e514_10 e = .supports ↔ e.scope check_96e99a09e514_10.lead = .yes ∧
      e.subject check_96e99a09e514_10.lead = .yes ∧ frameMatches check_96e99a09e514_10 e = .yes ∧ e.excepted = .no ∧
      found check_96e99a09e514_10 e true = true ∧ found check_96e99a09e514_10 e false = false :=
  support_iff check_96e99a09e514_10 e
example : tests check_96e99a09e514_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
