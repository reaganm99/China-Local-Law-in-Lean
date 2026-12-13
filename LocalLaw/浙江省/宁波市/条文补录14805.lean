import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第七条（节选）　举办台湾同胞投资企业，应当符合国家的产业政策，遵循负面清单管理制度，有利于国民经济的发展。
主语或事项与履行记录
-/
def check_3009c9eba3c9_7 : Rule :=
  ⟨"举办台湾同胞投资企业，", .subject, "应当符合国家的产业政策，遵循负面清单管理制度，有利于国民经济的发展"⟩
theorem rule_3009c9eba3c9_7 (e : Evidence) :
    review check_3009c9eba3c9_7 e = .supports ↔ e.scope check_3009c9eba3c9_7.lead = .yes ∧
      e.subject check_3009c9eba3c9_7.lead = .yes ∧ frameMatches check_3009c9eba3c9_7 e = .yes ∧ e.excepted = .no ∧
      found check_3009c9eba3c9_7 e true = true ∧ found check_3009c9eba3c9_7 e false = false :=
  support_iff check_3009c9eba3c9_7 e
example : tests check_3009c9eba3c9_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
