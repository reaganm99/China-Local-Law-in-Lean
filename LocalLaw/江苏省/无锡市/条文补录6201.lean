import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十四条（节选）　调查、处理完毕后，应当立即放行，
履行时间限定核对
-/
def check_583625fa1c80_44 : Rule :=
  ⟨"调查、处理完毕后，应当", "放行", .immediate, none⟩
theorem rule_583625fa1c80_44 (e : Evidence) :
    review check_583625fa1c80_44 e = .met ↔ fulfilled check_583625fa1c80_44 e :=
  met_iff check_583625fa1c80_44 e
example : tests check_583625fa1c80_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十一条（节选）　市、县级市、区人民政府对符合经济适用住房或者廉租住房、公共租赁住房保障条件的见义勇为人员家庭，应当优先配售、配租，
履行方式限定核对
-/
def check_58f8394d5e5b_41 : Rule :=
  ⟨"市、县级市、区人民政府对符合经济适用住房或者廉租住房、公共租赁住房保障条件的见义勇为人员家庭，应当", "配售、配租", .priority, none⟩
theorem rule_58f8394d5e5b_41 (e : Evidence) :
    review check_58f8394d5e5b_41 e = .met ↔ fulfilled check_58f8394d5e5b_41 e :=
  met_iff check_58f8394d5e5b_41 e
example : tests check_58f8394d5e5b_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十条（节选）　劳动保障行政部门应当优先聘请工会劳动法律监督员担任劳动监察协理员，
履行方式限定核对
-/
def check_1537a836cdbf_10 : Rule :=
  ⟨"劳动保障行政部门应当", "聘请工会劳动法律监督员担任劳动监察协理员", .priority, none⟩
theorem rule_1537a836cdbf_10 (e : Evidence) :
    review check_1537a836cdbf_10 e = .met ↔ fulfilled check_1537a836cdbf_10 e :=
  met_iff check_1537a836cdbf_10 e
example : tests check_1537a836cdbf_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十四条（节选）　接受电话举报，应当如实记录。
履行方式限定核对
-/
def check_814abf84965b_14 : Rule :=
  ⟨"接受电话举报，应当", "记录", .truthful, none⟩
theorem rule_814abf84965b_14 (e : Evidence) :
    review check_814abf84965b_14 e = .met ↔ fulfilled check_814abf84965b_14 e :=
  met_iff check_814abf84965b_14 e
example : tests check_814abf84965b_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
