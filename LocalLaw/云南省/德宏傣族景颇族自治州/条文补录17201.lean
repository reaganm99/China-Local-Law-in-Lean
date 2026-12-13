import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十七条（节选）　保护区内的农业生产，应当使用有机肥、生物农药、高效低毒低残留农药和可降解、无污染农用薄膜，推广生态环保、清洁安全农业生产技术，持续改善农业环境。
明确要求的主语或事项与履行记录
-/
def check_75ff19f9805e_17 : Rule :=
  ⟨"保护区内的农业生产，", .subject, "应当使用有机肥、生物农药、高效低毒低残留农药和可降解、无污染农用薄膜，推广生态环保、清洁安全农业生产技术，持续改善农业环境"⟩
theorem rule_75ff19f9805e_17 (e : Evidence) :
    review check_75ff19f9805e_17 e = .supports ↔ e.scope check_75ff19f9805e_17.lead = .yes ∧
      e.subject check_75ff19f9805e_17.lead = .yes ∧ frameMatches check_75ff19f9805e_17 e = .yes ∧ e.excepted = .no ∧
      found check_75ff19f9805e_17 e true = true ∧ found check_75ff19f9805e_17 e false = false :=
  support_iff check_75ff19f9805e_17 e
example : tests check_75ff19f9805e_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
