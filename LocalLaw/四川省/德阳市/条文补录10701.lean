import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在审议表决两个月前将法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。
主语或事项与履行记录
-/
def check_bf0f55f0c6b3_62 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改和废止地方性法规，", .subject, "应当在审议表决两个月前将法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见"⟩
theorem rule_bf0f55f0c6b3_62 (e : Evidence) :
    review check_bf0f55f0c6b3_62 e = .supports ↔ e.scope check_bf0f55f0c6b3_62.lead = .yes ∧
      e.subject check_bf0f55f0c6b3_62.lead = .yes ∧ frameMatches check_bf0f55f0c6b3_62 e = .yes ∧ e.excepted = .no ∧
      found check_bf0f55f0c6b3_62 e true = true ∧ found check_bf0f55f0c6b3_62 e false = false :=
  support_iff check_bf0f55f0c6b3_62 e
example : tests check_bf0f55f0c6b3_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三条（节选）　本市应当以碳达峰、碳中和为目标，建立政府监管、企业尽责、公众参与、社会监督、区域协同的大气污染防治机制。
主语或事项与履行记录
-/
def check_2f28138581ab_3 : Rule :=
  ⟨"本市", .subject, "应当以碳达峰、碳中和为目标，建立政府监管、企业尽责、公众参与、社会监督、区域协同的大气污染防治机制"⟩
theorem rule_2f28138581ab_3 (e : Evidence) :
    review check_2f28138581ab_3 e = .supports ↔ e.scope check_2f28138581ab_3.lead = .yes ∧
      e.subject check_2f28138581ab_3.lead = .yes ∧ frameMatches check_2f28138581ab_3 e = .yes ∧ e.excepted = .no ∧
      found check_2f28138581ab_3 e true = true ∧ found check_2f28138581ab_3 e false = false :=
  support_iff check_2f28138581ab_3 e
example : tests check_2f28138581ab_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
