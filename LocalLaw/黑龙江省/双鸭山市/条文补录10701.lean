import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十九条（节选）　批评、劝阻时应当用语文明、举止规范。
办理场合与履行记录
-/
def check_bfd708fa97c9_29 : Rule :=
  ⟨"批评、劝阻时", .event, "应当用语文明、举止规范"⟩
theorem rule_bfd708fa97c9_29 (e : Evidence) :
    review check_bfd708fa97c9_29 e = .supports ↔ e.scope check_bfd708fa97c9_29.lead = .yes ∧
      e.subject check_bfd708fa97c9_29.lead = .yes ∧ frameMatches check_bfd708fa97c9_29 e = .yes ∧ e.excepted = .no ∧
      found check_bfd708fa97c9_29 e true = true ∧ found check_bfd708fa97c9_29 e false = false :=
  support_iff check_bfd708fa97c9_29 e
example : tests check_bfd708fa97c9_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
