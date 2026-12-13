import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十二条（节选）　向常务委员会提出地方性法规案，一般应当在常务委员会会议举行的三十日前提出。
主语或事项与履行记录
-/
def check_6d9f1df4566d_32 : Rule :=
  ⟨"向常务委员会提出地方性法规案，一般", .subject, "应当在常务委员会会议举行的三十日前提出"⟩
theorem rule_6d9f1df4566d_32 (e : Evidence) :
    review check_6d9f1df4566d_32 e = .supports ↔ e.scope check_6d9f1df4566d_32.lead = .yes ∧
      e.subject check_6d9f1df4566d_32.lead = .yes ∧ frameMatches check_6d9f1df4566d_32 e = .yes ∧ e.excepted = .no ∧
      found check_6d9f1df4566d_32 e true = true ∧ found check_6d9f1df4566d_32 e false = false :=
  support_iff check_6d9f1df4566d_32 e
example : tests check_6d9f1df4566d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
