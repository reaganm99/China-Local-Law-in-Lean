import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十五条（节选）　承办单位对代表建议、批评和意见应当及时研究，
履行时间限定核对
-/
def check_b3036c6a0651_15 : Rule :=
  ⟨"承办单位对代表建议、批评和意见应当", "研究", .timely, none⟩
theorem rule_b3036c6a0651_15 (e : Evidence) :
    review check_b3036c6a0651_15 e = .met ↔ fulfilled check_b3036c6a0651_15 e :=
  met_iff check_b3036c6a0651_15 e
example : tests check_b3036c6a0651_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第四十一条（节选）　内部审计人员因履行职责受到打击、报复、陷害的，单位或者有权机关应当及时采取保护措施，
履行时间限定核对
-/
def check_2db6416b9e89_41 : Rule :=
  ⟨"内部审计人员因履行职责受到打击、报复、陷害的，单位或者有权机关应当", "采取保护措施", .timely, none⟩
theorem rule_2db6416b9e89_41 (e : Evidence) :
    review check_2db6416b9e89_41 e = .met ↔ fulfilled check_2db6416b9e89_41 e :=
  met_iff check_2db6416b9e89_41 e
example : tests check_2db6416b9e89_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十一条（节选）　归侨，华侨、归侨的配偶、子女、孙子女、外孙子女、兄弟姐妹及其子女，申请自费出国留学，符合国家有关规定的，有关部门应当优先审批。
履行方式限定核对
-/
def check_51376753f2ce_21 : Rule :=
  ⟨"归侨，华侨、归侨的配偶、子女、孙子女、外孙子女、兄弟姐妹及其子女，申请自费出国留学，符合国家有关规定的，有关部门应当", "审批", .priority, none⟩
theorem rule_51376753f2ce_21 (e : Evidence) :
    review check_51376753f2ce_21 e = .met ↔ fulfilled check_51376753f2ce_21 e :=
  met_iff check_51376753f2ce_21 e
example : tests check_51376753f2ce_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十二条（节选）　投票结束后，所有投票箱应当立即加封，
履行时间限定核对
-/
def check_a588f2b4c5d3_32 : Rule :=
  ⟨"投票结束后，所有投票箱应当", "加封", .immediate, none⟩
theorem rule_a588f2b4c5d3_32 (e : Evidence) :
    review check_a588f2b4c5d3_32 e = .met ↔ fulfilled check_a588f2b4c5d3_32 e :=
  met_iff check_a588f2b4c5d3_32 e
example : tests check_a588f2b4c5d3_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十六条（节选）　对依法设置、使用的无线电台（站）产生有害干扰的，应当立即停止使用，
履行时间限定核对
-/
def check_f4f7a9a06d81_26 : Rule :=
  ⟨"对依法设置、使用的无线电台（站）产生有害干扰的，应当", "停止使用", .immediate, none⟩
theorem rule_f4f7a9a06d81_26 (e : Evidence) :
    review check_f4f7a9a06d81_26 e = .met ↔ fulfilled check_f4f7a9a06d81_26 e :=
  met_iff check_f4f7a9a06d81_26 e
example : tests check_f4f7a9a06d81_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十八条（节选）　投票结束后，所有投票箱应当立即加封，
履行时间限定核对
-/
def check_1fce0984abe0_28 : Rule :=
  ⟨"投票结束后，所有投票箱应当", "加封", .immediate, none⟩
theorem rule_1fce0984abe0_28 (e : Evidence) :
    review check_1fce0984abe0_28 e = .met ↔ fulfilled check_1fce0984abe0_28 e :=
  met_iff check_1fce0984abe0_28 e
example : tests check_1fce0984abe0_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十条（节选）　对行政复议机关作出的行政复议决定，应当及时、全面履行。
履行双限定核对
-/
def check_5c25e84629db_40 : Rule :=
  ⟨"对行政复议机关作出的行政复议决定，应当", "履行", .timely, (some .full)⟩
theorem rule_5c25e84629db_40 (e : Evidence) :
    review check_5c25e84629db_40 e = .met ↔ fulfilled check_5c25e84629db_40 e :=
  met_iff check_5c25e84629db_40 e
example : tests check_5c25e84629db_40 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
