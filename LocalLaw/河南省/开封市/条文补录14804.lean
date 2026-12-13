import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十二条（节选）　文物保护单位的保护范围，应当根据文物保护单位的类别、规模、内容以及周围环境的历史和现实情况合理划定，并在文物保护单位本体之外保持一定的安全距离，确保文物保护单位的真实性和完整性。
主语或事项与履行记录
-/
def check_fa2ed1f8c149_12 : Rule :=
  ⟨"文物保护单位的保护范围，", .subject, "应当根据文物保护单位的类别、规模、内容以及周围环境的历史和现实情况合理划定，并在文物保护单位本体之外保持一定的安全距离，确保文物保护单位的真实性和完整性"⟩
theorem rule_fa2ed1f8c149_12 (e : Evidence) :
    review check_fa2ed1f8c149_12 e = .supports ↔ e.scope check_fa2ed1f8c149_12.lead = .yes ∧
      e.subject check_fa2ed1f8c149_12.lead = .yes ∧ frameMatches check_fa2ed1f8c149_12 e = .yes ∧ e.excepted = .no ∧
      found check_fa2ed1f8c149_12 e true = true ∧ found check_fa2ed1f8c149_12 e false = false :=
  support_iff check_fa2ed1f8c149_12 e
example : tests check_fa2ed1f8c149_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
