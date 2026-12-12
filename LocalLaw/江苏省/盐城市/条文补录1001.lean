import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_03b784ddc9c4_39 : Rule := ⟨"03b784ddc9c4_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_03b784ddc9c4_39 (x : Evidence) :
    review check_03b784ddc9c4_39 x = .follow ↔ supported check_03b784ddc9c4_39 x :=
  supported_iff check_03b784ddc9c4_39 x
example : tests check_03b784ddc9c4_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03b784ddc9c4_46 : Rule := ⟨"03b784ddc9c4_46", .criminal, "构成犯罪的"⟩
theorem rule_03b784ddc9c4_46 (x : Evidence) :
    review check_03b784ddc9c4_46 x = .criminal ↔ supported check_03b784ddc9c4_46 x :=
  supported_iff check_03b784ddc9c4_46 x
example : tests check_03b784ddc9c4_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fa7f10b09c5_44 : Rule := ⟨"4fa7f10b09c5_44", .criminal, "构成犯罪的"⟩
theorem rule_4fa7f10b09c5_44 (x : Evidence) :
    review check_4fa7f10b09c5_44 x = .criminal ↔ supported check_4fa7f10b09c5_44 x :=
  supported_iff check_4fa7f10b09c5_44 x
example : tests check_4fa7f10b09c5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2f8fe3a0bd9_75 : Rule := ⟨"b2f8fe3a0bd9_75", .criminal, "构成犯罪的"⟩
theorem rule_b2f8fe3a0bd9_75 (x : Evidence) :
    review check_b2f8fe3a0bd9_75 x = .criminal ↔ supported check_b2f8fe3a0bd9_75 x :=
  supported_iff check_b2f8fe3a0bd9_75 x
example : tests check_b2f8fe3a0bd9_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2944538e56a_29 : Rule := ⟨"d2944538e56a_29", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d2944538e56a_29 (x : Evidence) :
    review check_d2944538e56a_29 x = .follow ↔ supported check_d2944538e56a_29 x :=
  supported_iff check_d2944538e56a_29 x
example : tests check_d2944538e56a_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2944538e56a_32 : Rule := ⟨"d2944538e56a_32", .criminal, "构成犯罪的"⟩
theorem rule_d2944538e56a_32 (x : Evidence) :
    review check_d2944538e56a_32 x = .criminal ↔ supported check_d2944538e56a_32 x :=
  supported_iff check_d2944538e56a_32 x
example : tests check_d2944538e56a_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2944538e56a_33 : Rule := ⟨"d2944538e56a_33", .criminal, "构成犯罪的"⟩
theorem rule_d2944538e56a_33 (x : Evidence) :
    review check_d2944538e56a_33 x = .criminal ↔ supported check_d2944538e56a_33 x :=
  supported_iff check_d2944538e56a_33 x
example : tests check_d2944538e56a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十九条（节选）　对违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fed31ad9f2e7_19 : Rule := ⟨"fed31ad9f2e7_19", .regulations, "对违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fed31ad9f2e7_19 (x : Evidence) :
    review check_fed31ad9f2e7_19 x = .follow ↔ supported check_fed31ad9f2e7_19 x :=
  supported_iff check_fed31ad9f2e7_19 x
example : tests check_fed31ad9f2e7_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28c886dec12c_53 : Rule := ⟨"28c886dec12c_53", .criminal, "构成犯罪的"⟩
theorem rule_28c886dec12c_53 (x : Evidence) :
    review check_28c886dec12c_53 x = .criminal ↔ supported check_28c886dec12c_53 x :=
  supported_iff check_28c886dec12c_53 x
example : tests check_28c886dec12c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28c886dec12c_54 : Rule := ⟨"28c886dec12c_54", .criminal, "构成犯罪的"⟩
theorem rule_28c886dec12c_54 (x : Evidence) :
    review check_28c886dec12c_54 x = .criminal ↔ supported check_28c886dec12c_54 x :=
  supported_iff check_28c886dec12c_54 x
example : tests check_28c886dec12c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7cea6337b33b_31 : Rule := ⟨"7cea6337b33b_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7cea6337b33b_31 (x : Evidence) :
    review check_7cea6337b33b_31 x = .follow ↔ supported check_7cea6337b33b_31 x :=
  supported_iff check_7cea6337b33b_31 x
example : tests check_7cea6337b33b_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cea6337b33b_41 : Rule := ⟨"7cea6337b33b_41", .criminal, "构成犯罪的"⟩
theorem rule_7cea6337b33b_41 (x : Evidence) :
    review check_7cea6337b33b_41 x = .criminal ↔ supported check_7cea6337b33b_41 x :=
  supported_iff check_7cea6337b33b_41 x
example : tests check_7cea6337b33b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3f62efd9da1e_40 : Rule := ⟨"3f62efd9da1e_40", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3f62efd9da1e_40 (x : Evidence) :
    review check_3f62efd9da1e_40 x = .follow ↔ supported check_3f62efd9da1e_40 x :=
  supported_iff check_3f62efd9da1e_40 x
example : tests check_3f62efd9da1e_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f62efd9da1e_42 : Rule := ⟨"3f62efd9da1e_42", .criminal, "构成犯罪的"⟩
theorem rule_3f62efd9da1e_42 (x : Evidence) :
    review check_3f62efd9da1e_42 x = .criminal ↔ supported check_3f62efd9da1e_42 x :=
  supported_iff check_3f62efd9da1e_42 x
example : tests check_3f62efd9da1e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_823df23ae0bf_52 : Rule := ⟨"823df23ae0bf_52", .criminal, "构成犯罪的"⟩
theorem rule_823df23ae0bf_52 (x : Evidence) :
    review check_823df23ae0bf_52 x = .criminal ↔ supported check_823df23ae0bf_52 x :=
  supported_iff check_823df23ae0bf_52 x
example : tests check_823df23ae0bf_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2b8fd40a3316_54 : Rule := ⟨"2b8fd40a3316_54", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2b8fd40a3316_54 (x : Evidence) :
    review check_2b8fd40a3316_54 x = .follow ↔ supported check_2b8fd40a3316_54 x :=
  supported_iff check_2b8fd40a3316_54 x
example : tests check_2b8fd40a3316_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b8fd40a3316_56 : Rule := ⟨"2b8fd40a3316_56", .criminal, "构成犯罪的"⟩
theorem rule_2b8fd40a3316_56 (x : Evidence) :
    review check_2b8fd40a3316_56 x = .criminal ↔ supported check_2b8fd40a3316_56 x :=
  supported_iff check_2b8fd40a3316_56 x
example : tests check_2b8fd40a3316_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_95551916b0be_42 : Rule := ⟨"95551916b0be_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_95551916b0be_42 (x : Evidence) :
    review check_95551916b0be_42 x = .follow ↔ supported check_95551916b0be_42 x :=
  supported_iff check_95551916b0be_42 x
example : tests check_95551916b0be_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95551916b0be_46 : Rule := ⟨"95551916b0be_46", .criminal, "构成犯罪的"⟩
theorem rule_95551916b0be_46 (x : Evidence) :
    review check_95551916b0be_46 x = .criminal ↔ supported check_95551916b0be_46 x :=
  supported_iff check_95551916b0be_46 x
example : tests check_95551916b0be_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3e36e1a80fc_44 : Rule := ⟨"d3e36e1a80fc_44", .criminal, "构成犯罪的"⟩
theorem rule_d3e36e1a80fc_44 (x : Evidence) :
    review check_d3e36e1a80fc_44 x = .criminal ↔ supported check_d3e36e1a80fc_44 x :=
  supported_iff check_d3e36e1a80fc_44 x
example : tests check_d3e36e1a80fc_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f185a5f37f86_55 : Rule := ⟨"f185a5f37f86_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f185a5f37f86_55 (x : Evidence) :
    review check_f185a5f37f86_55 x = .follow ↔ supported check_f185a5f37f86_55 x :=
  supported_iff check_f185a5f37f86_55 x
example : tests check_f185a5f37f86_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f185a5f37f86_56 : Rule := ⟨"f185a5f37f86_56", .criminal, "构成犯罪的"⟩
theorem rule_f185a5f37f86_56 (x : Evidence) :
    review check_f185a5f37f86_56 x = .criminal ↔ supported check_f185a5f37f86_56 x :=
  supported_iff check_f185a5f37f86_56 x
example : tests check_f185a5f37f86_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f185a5f37f86_62 : Rule := ⟨"f185a5f37f86_62", .criminal, "构成犯罪的"⟩
theorem rule_f185a5f37f86_62 (x : Evidence) :
    review check_f185a5f37f86_62 x = .criminal ↔ supported check_f185a5f37f86_62 x :=
  supported_iff check_f185a5f37f86_62 x
example : tests check_f185a5f37f86_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_47ce0af61449_49 : Rule := ⟨"47ce0af61449_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_47ce0af61449_49 (x : Evidence) :
    review check_47ce0af61449_49 x = .follow ↔ supported check_47ce0af61449_49 x :=
  supported_iff check_47ce0af61449_49 x
example : tests check_47ce0af61449_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47ce0af61449_54 : Rule := ⟨"47ce0af61449_54", .criminal, "构成犯罪的"⟩
theorem rule_47ce0af61449_54 (x : Evidence) :
    review check_47ce0af61449_54 x = .criminal ↔ supported check_47ce0af61449_54 x :=
  supported_iff check_47ce0af61449_54 x
example : tests check_47ce0af61449_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47ce0af61449_60 : Rule := ⟨"47ce0af61449_60", .criminal, "构成犯罪的"⟩
theorem rule_47ce0af61449_60 (x : Evidence) :
    review check_47ce0af61449_60 x = .criminal ↔ supported check_47ce0af61449_60 x :=
  supported_iff check_47ce0af61449_60 x
example : tests check_47ce0af61449_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7429da386683_31 : Rule := ⟨"7429da386683_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7429da386683_31 (x : Evidence) :
    review check_7429da386683_31 x = .follow ↔ supported check_7429da386683_31 x :=
  supported_iff check_7429da386683_31 x
example : tests check_7429da386683_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7429da386683_37 : Rule := ⟨"7429da386683_37", .criminal, "构成犯罪的"⟩
theorem rule_7429da386683_37 (x : Evidence) :
    review check_7429da386683_37 x = .criminal ↔ supported check_7429da386683_37 x :=
  supported_iff check_7429da386683_37 x
example : tests check_7429da386683_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5af94f86c7f5_40 : Rule := ⟨"5af94f86c7f5_40", .criminal, "构成犯罪的"⟩
theorem rule_5af94f86c7f5_40 (x : Evidence) :
    review check_5af94f86c7f5_40 x = .criminal ↔ supported check_5af94f86c7f5_40 x :=
  supported_iff check_5af94f86c7f5_40 x
example : tests check_5af94f86c7f5_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10e8fa9cbdc0_52 : Rule := ⟨"10e8fa9cbdc0_52", .criminal, "构成犯罪的"⟩
theorem rule_10e8fa9cbdc0_52 (x : Evidence) :
    review check_10e8fa9cbdc0_52 x = .criminal ↔ supported check_10e8fa9cbdc0_52 x :=
  supported_iff check_10e8fa9cbdc0_52 x
example : tests check_10e8fa9cbdc0_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_621d53efe274_41 : Rule := ⟨"621d53efe274_41", .criminal, "构成犯罪的"⟩
theorem rule_621d53efe274_41 (x : Evidence) :
    review check_621d53efe274_41 x = .criminal ↔ supported check_621d53efe274_41 x :=
  supported_iff check_621d53efe274_41 x
example : tests check_621d53efe274_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
