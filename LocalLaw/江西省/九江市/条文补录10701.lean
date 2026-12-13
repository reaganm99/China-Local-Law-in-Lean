import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第二十四条（节选）　自行管理物业的账目情况应当每半年公布一次，接受业主监督。
主语或事项与履行记录
-/
def check_5bcb7bb5ae93_24 : Rule :=
  ⟨"自行管理物业的账目情况", .subject, "应当每半年公布一次，接受业主监督"⟩
theorem rule_5bcb7bb5ae93_24 (e : Evidence) :
    review check_5bcb7bb5ae93_24 e = .supports ↔ e.scope check_5bcb7bb5ae93_24.lead = .yes ∧
      e.subject check_5bcb7bb5ae93_24.lead = .yes ∧ frameMatches check_5bcb7bb5ae93_24 e = .yes ∧ e.excepted = .no ∧
      found check_5bcb7bb5ae93_24 e true = true ∧ found check_5bcb7bb5ae93_24 e false = false :=
  support_iff check_5bcb7bb5ae93_24 e
example : tests check_5bcb7bb5ae93_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经两次市人民代表大会常务委员会会议审议后再交付表决。
主语或事项与履行记录
-/
def check_ea03e2b1a720_30 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，一般", .subject, "应当经两次市人民代表大会常务委员会会议审议后再交付表决"⟩
theorem rule_ea03e2b1a720_30 (e : Evidence) :
    review check_ea03e2b1a720_30 e = .supports ↔ e.scope check_ea03e2b1a720_30.lead = .yes ∧
      e.subject check_ea03e2b1a720_30.lead = .yes ∧ frameMatches check_ea03e2b1a720_30 e = .yes ∧ e.excepted = .no ∧
      found check_ea03e2b1a720_30 e true = true ∧ found check_ea03e2b1a720_30 e false = false :=
  support_iff check_ea03e2b1a720_30 e
example : tests check_ea03e2b1a720_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
