import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十九条（节选）　自治州、县（市）人民政府及其工作部门应当健全公共安全源头预防、隐患排查、监测预警、应急处置责任制度，落实公共安全主体责任，制定应急处突预案并定期组织演练，依法预防和处置各类公共安全突发事件，维护本行政区域公共安全。
明确要求的主语或事项与履行记录
-/
def check_f6c8d4063a37_19 : Rule :=
  ⟨"自治州、县（市）人民政府及其工作部门", .subject, "应当健全公共安全源头预防、隐患排查、监测预警、应急处置责任制度，落实公共安全主体责任，制定应急处突预案并定期组织演练，依法预防和处置各类公共安全突发事件，维护本行政区域公共安全"⟩
theorem rule_f6c8d4063a37_19 (e : Evidence) :
    review check_f6c8d4063a37_19 e = .supports ↔ e.scope check_f6c8d4063a37_19.lead = .yes ∧
      e.subject check_f6c8d4063a37_19.lead = .yes ∧ frameMatches check_f6c8d4063a37_19 e = .yes ∧ e.excepted = .no ∧
      found check_f6c8d4063a37_19 e true = true ∧ found check_f6c8d4063a37_19 e false = false :=
  support_iff check_f6c8d4063a37_19 e
example : tests check_f6c8d4063a37_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十八条（节选）　自治州、县（市）人民政府及其工作部门应当建立健全社会风险源头预防、排查预警、分析研判、防控协同、应急处置工作机制，明确属地责任、部门责任、源头责任，落实社会风险防控措施，及时研判、预警、处置各类风险隐患，实现精准、高效防范社会风险。
明确要求的主语或事项与履行记录
-/
def check_f6c8d4063a37_28 : Rule :=
  ⟨"自治州、县（市）人民政府及其工作部门", .subject, "应当建立健全社会风险源头预防、排查预警、分析研判、防控协同、应急处置工作机制，明确属地责任、部门责任、源头责任，落实社会风险防控措施，及时研判、预警、处置各类风险隐患，实现精准、高效防范社会风险"⟩
theorem rule_f6c8d4063a37_28 (e : Evidence) :
    review check_f6c8d4063a37_28 e = .supports ↔ e.scope check_f6c8d4063a37_28.lead = .yes ∧
      e.subject check_f6c8d4063a37_28.lead = .yes ∧ frameMatches check_f6c8d4063a37_28 e = .yes ∧ e.excepted = .no ∧
      found check_f6c8d4063a37_28 e true = true ∧ found check_f6c8d4063a37_28 e false = false :=
  support_iff check_f6c8d4063a37_28 e
example : tests check_f6c8d4063a37_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
