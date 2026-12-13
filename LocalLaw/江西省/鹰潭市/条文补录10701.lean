import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十三条（节选）　市、区（市）人民政府对经认定的国家级、省级创新服务平台和创新载体，以及在数字经济发展中作出突出贡献的企业，应当给予政策扶持。
主语或事项与履行记录
-/
def check_bc6261e59dc5_43 : Rule :=
  ⟨"市、区（市）人民政府对经认定的国家级、省级创新服务平台和创新载体，以及在数字经济发展中作出突出贡献的企业，", .subject, "应当给予政策扶持"⟩
theorem rule_bc6261e59dc5_43 (e : Evidence) :
    review check_bc6261e59dc5_43 e = .supports ↔ e.scope check_bc6261e59dc5_43.lead = .yes ∧
      e.subject check_bc6261e59dc5_43.lead = .yes ∧ frameMatches check_bc6261e59dc5_43 e = .yes ∧ e.excepted = .no ∧
      found check_bc6261e59dc5_43 e true = true ∧ found check_bc6261e59dc5_43 e false = false :=
  support_iff check_bc6261e59dc5_43 e
example : tests check_bc6261e59dc5_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
