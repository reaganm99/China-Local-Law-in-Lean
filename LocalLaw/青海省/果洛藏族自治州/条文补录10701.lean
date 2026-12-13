import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五十七条（节选）　自治条例、单行条例、地方性法规的标题应当准确概括法规的内容。
主语或事项与履行记录
-/
def check_07667c5b673a_57 : Rule :=
  ⟨"自治条例、单行条例、地方性法规的标题", .subject, "应当准确概括法规的内容"⟩
theorem rule_07667c5b673a_57 (e : Evidence) :
    review check_07667c5b673a_57 e = .supports ↔ e.scope check_07667c5b673a_57.lead = .yes ∧
      e.subject check_07667c5b673a_57.lead = .yes ∧ frameMatches check_07667c5b673a_57 e = .yes ∧ e.excepted = .no ∧
      found check_07667c5b673a_57 e true = true ∧ found check_07667c5b673a_57 e false = false :=
  support_iff check_07667c5b673a_57 e
example : tests check_07667c5b673a_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
