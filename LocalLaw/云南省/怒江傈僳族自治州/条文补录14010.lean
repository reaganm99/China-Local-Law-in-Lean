import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十一条（节选）　新建、改建、扩建公共厕所，应当符合国家环境卫生设施设置标准，设置明显、规范、统一的标识，专人负责保洁。
主语或事项与履行记录
-/
def check_6b0da92686d8_11 : Rule :=
  ⟨"新建、改建、扩建公共厕所，", .subject, "应当符合国家环境卫生设施设置标准，设置明显、规范、统一的标识，专人负责保洁"⟩
theorem rule_6b0da92686d8_11 (e : Evidence) :
    review check_6b0da92686d8_11 e = .supports ↔ e.scope check_6b0da92686d8_11.lead = .yes ∧
      e.subject check_6b0da92686d8_11.lead = .yes ∧ frameMatches check_6b0da92686d8_11 e = .yes ∧ e.excepted = .no ∧
      found check_6b0da92686d8_11 e true = true ∧ found check_6b0da92686d8_11 e false = false :=
  support_iff check_6b0da92686d8_11 e
example : tests check_6b0da92686d8_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四条（节选）　保护非物质文化遗产，应当坚持以人民为中心，以社会主义核心价值观为引领，坚持政府主导、社会参与，多元投入、充分保护，合理利用、传承发展，增强传承实践能力，推动创造性转化、创新性发展。
主语或事项与履行记录
-/
def check_008e04bcb31b_4 : Rule :=
  ⟨"保护非物质文化遗产，", .subject, "应当坚持以人民为中心，以社会主义核心价值观为引领，坚持政府主导、社会参与，多元投入、充分保护，合理利用、传承发展，增强传承实践能力，推动创造性转化、创新性发展"⟩
theorem rule_008e04bcb31b_4 (e : Evidence) :
    review check_008e04bcb31b_4 e = .supports ↔ e.scope check_008e04bcb31b_4.lead = .yes ∧
      e.subject check_008e04bcb31b_4.lead = .yes ∧ frameMatches check_008e04bcb31b_4 e = .yes ∧ e.excepted = .no ∧
      found check_008e04bcb31b_4 e true = true ∧ found check_008e04bcb31b_4 e false = false :=
  support_iff check_008e04bcb31b_4 e
example : tests check_008e04bcb31b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
