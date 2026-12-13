import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十四条（节选）　本条例第十六条、第十七条、第十八条所涉及的事项和其他重要事项，应当及时向职工公开。
履行时间限定核对
-/
def check_a57eea822575_34 : Rule :=
  ⟨"本条例第十六条、第十七条、第十八条所涉及的事项和其他重要事项，应当", "向职工公开", .timely, none⟩
theorem rule_a57eea822575_34 (e : Evidence) :
    review check_a57eea822575_34 e = .met ↔ fulfilled check_a57eea822575_34 e :=
  met_iff check_a57eea822575_34 e
example : tests check_a57eea822575_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
