import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十四条（节选）　同违法犯罪行为作斗争致残尚有工作能力的待业人员，有关部门应当优先妥善安置其就业，
履行方式限定核对
-/
def check_87004d71769d_34 : Rule :=
  ⟨"同违法犯罪行为作斗争致残尚有工作能力的待业人员，有关部门应当", "妥善安置其就业", .priority, none⟩
theorem rule_87004d71769d_34 (e : Evidence) :
    review check_87004d71769d_34 e = .met ↔ fulfilled check_87004d71769d_34 e :=
  met_iff check_87004d71769d_34 e
example : tests check_87004d71769d_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
