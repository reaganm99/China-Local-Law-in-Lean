import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三条（节选）　传统村落保护应当坚持规划先行、统筹指导，整体保护、兼顾发展，活态传承、合理利用，政府引导、村民参与的原则，处理好保护与发展的关系，保持传统村落的真实性、完整性、延续性。
主语或事项与履行记录
-/
def check_6bd8705c5241_3 : Rule :=
  ⟨"传统村落保护", .subject, "应当坚持规划先行、统筹指导，整体保护、兼顾发展，活态传承、合理利用，政府引导、村民参与的原则，处理好保护与发展的关系，保持传统村落的真实性、完整性、延续性"⟩
theorem rule_6bd8705c5241_3 (e : Evidence) :
    review check_6bd8705c5241_3 e = .supports ↔ e.scope check_6bd8705c5241_3.lead = .yes ∧
      e.subject check_6bd8705c5241_3.lead = .yes ∧ frameMatches check_6bd8705c5241_3 e = .yes ∧ e.excepted = .no ∧
      found check_6bd8705c5241_3 e true = true ∧ found check_6bd8705c5241_3 e false = false :=
  support_iff check_6bd8705c5241_3 e
example : tests check_6bd8705c5241_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十八条（节选）　古城保护范围内的文物保护单位、历史建筑、传统风貌建筑等，应当区分不同情况，实行分类保护。
主语或事项与履行记录
-/
def check_8710586137b1_18 : Rule :=
  ⟨"古城保护范围内的文物保护单位、历史建筑、传统风貌建筑等，", .subject, "应当区分不同情况，实行分类保护"⟩
theorem rule_8710586137b1_18 (e : Evidence) :
    review check_8710586137b1_18 e = .supports ↔ e.scope check_8710586137b1_18.lead = .yes ∧
      e.subject check_8710586137b1_18.lead = .yes ∧ frameMatches check_8710586137b1_18 e = .yes ∧ e.excepted = .no ∧
      found check_8710586137b1_18 e true = true ∧ found check_8710586137b1_18 e false = false :=
  support_iff check_8710586137b1_18 e
example : tests check_8710586137b1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
