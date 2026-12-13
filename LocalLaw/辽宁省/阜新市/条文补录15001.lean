import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第三条（节选）　市、县（含区，下同）人民政府应当加强对文明行为促进工作的组织领导，建立工作协调机制，推动文明行为促进与经济社会协同发展。
主语或事项与履行记录
-/
def check_a14bdb803209_3 : Rule :=
  ⟨"市、县（含区，下同）人民政府", .subject, "应当加强对文明行为促进工作的组织领导，建立工作协调机制，推动文明行为促进与经济社会协同发展"⟩
theorem rule_a14bdb803209_3 (e : Evidence) :
    review check_a14bdb803209_3 e = .supports ↔ e.scope check_a14bdb803209_3.lead = .yes ∧
      e.subject check_a14bdb803209_3.lead = .yes ∧ frameMatches check_a14bdb803209_3 e = .yes ∧ e.excepted = .no ∧
      found check_a14bdb803209_3 e true = true ∧ found check_a14bdb803209_3 e false = false :=
  support_iff check_a14bdb803209_3 e
example : tests check_a14bdb803209_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
