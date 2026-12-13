import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十九条（节选）　对重要的不同意见，应当在审议结果报告中予以说明。
主语或事项与履行记录
-/
def check_de809fdb6188_19 : Rule :=
  ⟨"对重要的不同意见，", .subject, "应当在审议结果报告中予以说明"⟩
theorem rule_de809fdb6188_19 (e : Evidence) :
    review check_de809fdb6188_19 e = .supports ↔ e.scope check_de809fdb6188_19.lead = .yes ∧
      e.subject check_de809fdb6188_19.lead = .yes ∧ frameMatches check_de809fdb6188_19 e = .yes ∧ e.excepted = .no ∧
      found check_de809fdb6188_19 e true = true ∧ found check_de809fdb6188_19 e false = false :=
  support_iff check_de809fdb6188_19 e
example : tests check_de809fdb6188_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
