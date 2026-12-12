import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十七条（节选）　执法检查时，发现被检查机关有违法行为的，应当及时指出，
履行时间限定核对
-/
def check_d204bd00ac2f_37 : Rule :=
  ⟨"执法检查时，发现被检查机关有违法行为的，应当", "指出", .timely, none⟩
theorem rule_d204bd00ac2f_37 (e : Evidence) :
    review check_d204bd00ac2f_37 e = .met ↔ fulfilled check_d204bd00ac2f_37 e :=
  met_iff check_d204bd00ac2f_37 e
example : tests check_d204bd00ac2f_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十六条（节选）　市人民代表大会法制委员会认为有同本条例第四十二条规定的不适当的情形之一的，应当及时向主任会议提出报告。
履行时间限定核对
-/
def check_d204bd00ac2f_46 : Rule :=
  ⟨"市人民代表大会法制委员会认为有同本条例第四十二条规定的不适当的情形之一的，应当", "向主任会议提出报告", .timely, none⟩
theorem rule_d204bd00ac2f_46 (e : Evidence) :
    review check_d204bd00ac2f_46 e = .met ↔ fulfilled check_d204bd00ac2f_46 e :=
  met_iff check_d204bd00ac2f_46 e
example : tests check_d204bd00ac2f_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十六条（节选）　直接从事制水的工作人员，应当定期体检，
履行时间限定核对
-/
def check_5134dad0058b_16 : Rule :=
  ⟨"直接从事制水的工作人员，应当", "体检", .periodic, none⟩
theorem rule_5134dad0058b_16 (e : Evidence) :
    review check_5134dad0058b_16 e = .met ↔ fulfilled check_5134dad0058b_16 e :=
  met_iff check_5134dad0058b_16 e
example : tests check_5134dad0058b_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
