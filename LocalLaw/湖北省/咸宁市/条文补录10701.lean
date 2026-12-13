import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当遵循产生者付费的原则，按照有关规定建立农村生活垃圾处理收费制度。
主语或事项与履行记录
-/
def check_1e8ce9ade0f5_29 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当遵循产生者付费的原则，按照有关规定建立农村生活垃圾处理收费制度"⟩
theorem rule_1e8ce9ade0f5_29 (e : Evidence) :
    review check_1e8ce9ade0f5_29 e = .supports ↔ e.scope check_1e8ce9ade0f5_29.lead = .yes ∧
      e.subject check_1e8ce9ade0f5_29.lead = .yes ∧ frameMatches check_1e8ce9ade0f5_29 e = .yes ∧ e.excepted = .no ∧
      found check_1e8ce9ade0f5_29 e true = true ∧ found check_1e8ce9ade0f5_29 e false = false :=
  support_iff check_1e8ce9ade0f5_29 e
example : tests check_1e8ce9ade0f5_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十八条（节选）　县（市、区）人民政府、咸宁高新技术产业开发区管理委员会应当按照山体权属或者管理职责确定保护单位，明确山体保护具体责任。
主语或事项与履行记录
-/
def check_a8a6ce332521_18 : Rule :=
  ⟨"县（市、区）人民政府、咸宁高新技术产业开发区管理委员会", .subject, "应当按照山体权属或者管理职责确定保护单位，明确山体保护具体责任"⟩
theorem rule_a8a6ce332521_18 (e : Evidence) :
    review check_a8a6ce332521_18 e = .supports ↔ e.scope check_a8a6ce332521_18.lead = .yes ∧
      e.subject check_a8a6ce332521_18.lead = .yes ∧ frameMatches check_a8a6ce332521_18 e = .yes ∧ e.excepted = .no ∧
      found check_a8a6ce332521_18 e true = true ∧ found check_a8a6ce332521_18 e false = false :=
  support_iff check_a8a6ce332521_18 e
example : tests check_a8a6ce332521_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
