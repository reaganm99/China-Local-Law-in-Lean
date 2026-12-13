import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第七条（节选）　制定法规应当从实际出发，适应本市经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任。
主语或事项与履行记录
-/
def check_4bf95396d49a_7 : Rule :=
  ⟨"制定法规", .subject, "应当从实际出发，适应本市经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任"⟩
theorem rule_4bf95396d49a_7 (e : Evidence) :
    review check_4bf95396d49a_7 e = .supports ↔ e.scope check_4bf95396d49a_7.lead = .yes ∧
      e.subject check_4bf95396d49a_7.lead = .yes ∧ frameMatches check_4bf95396d49a_7 e = .yes ∧ e.excepted = .no ∧
      found check_4bf95396d49a_7 e true = true ∧ found check_4bf95396d49a_7 e false = false :=
  support_iff check_4bf95396d49a_7 e
example : tests check_4bf95396d49a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
