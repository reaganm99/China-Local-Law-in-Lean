import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第九条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
主语或事项与履行记录
-/
def check_0d01e7fd8e81_9 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", .subject, "应当由市人民代表大会通过"⟩
theorem rule_0d01e7fd8e81_9 (e : Evidence) :
    review check_0d01e7fd8e81_9 e = .supports ↔ e.scope check_0d01e7fd8e81_9.lead = .yes ∧
      e.subject check_0d01e7fd8e81_9.lead = .yes ∧ frameMatches check_0d01e7fd8e81_9 e = .yes ∧ e.excepted = .no ∧
      found check_0d01e7fd8e81_9 e true = true ∧ found check_0d01e7fd8e81_9 e false = false :=
  support_iff check_0d01e7fd8e81_9 e
example : tests check_0d01e7fd8e81_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
