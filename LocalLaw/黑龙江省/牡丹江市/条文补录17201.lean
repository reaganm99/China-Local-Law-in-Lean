import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十四条（节选）　综合利用废弃食用菌培养物，应当遵守生态环境法律、法规，符合国家有关规定要求。
明确要求的主语或事项与履行记录
-/
def check_afcd06292221_14 : Rule :=
  ⟨"综合利用废弃食用菌培养物，", .subject, "应当遵守生态环境法律、法规，符合国家有关规定要求"⟩
theorem rule_afcd06292221_14 (e : Evidence) :
    review check_afcd06292221_14 e = .supports ↔ e.scope check_afcd06292221_14.lead = .yes ∧
      e.subject check_afcd06292221_14.lead = .yes ∧ frameMatches check_afcd06292221_14 e = .yes ∧ e.excepted = .no ∧
      found check_afcd06292221_14 e true = true ∧ found check_afcd06292221_14 e false = false :=
  support_iff check_afcd06292221_14 e
example : tests check_afcd06292221_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十九条（节选）　本年度产生的废弃食用菌菌包，应当在下一年度生产周期开始前完成回收利用或者无害化处置。
明确要求的主语或事项与履行记录
-/
def check_afcd06292221_19 : Rule :=
  ⟨"本年度产生的废弃食用菌菌包，", .subject, "应当在下一年度生产周期开始前完成回收利用或者无害化处置"⟩
theorem rule_afcd06292221_19 (e : Evidence) :
    review check_afcd06292221_19 e = .supports ↔ e.scope check_afcd06292221_19.lead = .yes ∧
      e.subject check_afcd06292221_19.lead = .yes ∧ frameMatches check_afcd06292221_19 e = .yes ∧ e.excepted = .no ∧
      found check_afcd06292221_19 e true = true ∧ found check_afcd06292221_19 e false = false :=
  support_iff check_afcd06292221_19 e
example : tests check_afcd06292221_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
