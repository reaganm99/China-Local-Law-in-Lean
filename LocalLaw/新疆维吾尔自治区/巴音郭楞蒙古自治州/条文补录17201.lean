import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当依法将文化旅游应急管理纳入政府应急管理体系，制定突发事件应急预案，建立风险预警、应对机制和突发事件应急救援体系。
明确要求的主语或事项与履行记录
-/
def check_8d5572ddccb9_29 : Rule :=
  ⟨"自治州、县（市）人民政府", .subject, "应当依法将文化旅游应急管理纳入政府应急管理体系，制定突发事件应急预案，建立风险预警、应对机制和突发事件应急救援体系"⟩
theorem rule_8d5572ddccb9_29 (e : Evidence) :
    review check_8d5572ddccb9_29 e = .supports ↔ e.scope check_8d5572ddccb9_29.lead = .yes ∧
      e.subject check_8d5572ddccb9_29.lead = .yes ∧ frameMatches check_8d5572ddccb9_29 e = .yes ∧ e.excepted = .no ∧
      found check_8d5572ddccb9_29 e true = true ∧ found check_8d5572ddccb9_29 e false = false :=
  support_iff check_8d5572ddccb9_29 e
example : tests check_8d5572ddccb9_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十七条（节选）　燃气经营者应当制定本单位的燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，每年定期组织演练，提高燃气应急处置能力。
明确要求的主语或事项与履行记录
-/
def check_c0fb7ef6d5ce_37 : Rule :=
  ⟨"燃气经营者", .subject, "应当制定本单位的燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，每年定期组织演练，提高燃气应急处置能力"⟩
theorem rule_c0fb7ef6d5ce_37 (e : Evidence) :
    review check_c0fb7ef6d5ce_37 e = .supports ↔ e.scope check_c0fb7ef6d5ce_37.lead = .yes ∧
      e.subject check_c0fb7ef6d5ce_37.lead = .yes ∧ frameMatches check_c0fb7ef6d5ce_37 e = .yes ∧ e.excepted = .no ∧
      found check_c0fb7ef6d5ce_37 e true = true ∧ found check_c0fb7ef6d5ce_37 e false = false :=
  support_iff check_c0fb7ef6d5ce_37 e
example : tests check_c0fb7ef6d5ce_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
