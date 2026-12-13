import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
主语或事项与履行记录
-/
def check_8cc1596624e5_10 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", .subject, "应当由市人民代表大会通过"⟩
theorem rule_8cc1596624e5_10 (e : Evidence) :
    review check_8cc1596624e5_10 e = .supports ↔ e.scope check_8cc1596624e5_10.lead = .yes ∧
      e.subject check_8cc1596624e5_10.lead = .yes ∧ frameMatches check_8cc1596624e5_10 e = .yes ∧ e.excepted = .no ∧
      found check_8cc1596624e5_10 e true = true ∧ found check_8cc1596624e5_10 e false = false :=
  support_iff check_8cc1596624e5_10 e
example : tests check_8cc1596624e5_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十八条（节选）　市、县（市、区）教育体育主管部门以及教育机构，应当将历史文化名城、名镇、名村保护的相关知识纳入中、小学在校学生课外教育内容，促进当地优秀历史文化传承。
主语或事项与履行记录
-/
def check_3fcc33cad437_58 : Rule :=
  ⟨"市、县（市、区）教育体育主管部门以及教育机构，", .subject, "应当将历史文化名城、名镇、名村保护的相关知识纳入中、小学在校学生课外教育内容，促进当地优秀历史文化传承"⟩
theorem rule_3fcc33cad437_58 (e : Evidence) :
    review check_3fcc33cad437_58 e = .supports ↔ e.scope check_3fcc33cad437_58.lead = .yes ∧
      e.subject check_3fcc33cad437_58.lead = .yes ∧ frameMatches check_3fcc33cad437_58 e = .yes ∧ e.excepted = .no ∧
      found check_3fcc33cad437_58 e true = true ∧ found check_3fcc33cad437_58 e false = false :=
  support_iff check_3fcc33cad437_58 e
example : tests check_3fcc33cad437_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
