import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_234192e19514_47 : Rule := ⟨"234192e19514_47", .criminal, "构成犯罪的"⟩
theorem rule_234192e19514_47 (x : Evidence) :
    review check_234192e19514_47 x = .criminal ↔ supported check_234192e19514_47 x :=
  supported_iff check_234192e19514_47 x
example : tests check_234192e19514_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ff80da77009e_25 : Rule := ⟨"ff80da77009e_25", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ff80da77009e_25 (x : Evidence) :
    review check_ff80da77009e_25 x = .follow ↔ supported check_ff80da77009e_25 x :=
  supported_iff check_ff80da77009e_25 x
example : tests check_ff80da77009e_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e58a39aaac9d_62 : Rule := ⟨"e58a39aaac9d_62", .criminal, "构成犯罪的"⟩
theorem rule_e58a39aaac9d_62 (x : Evidence) :
    review check_e58a39aaac9d_62 x = .criminal ↔ supported check_e58a39aaac9d_62 x :=
  supported_iff check_e58a39aaac9d_62 x
example : tests check_e58a39aaac9d_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2d6534afc19_63 : Rule := ⟨"e2d6534afc19_63", .criminal, "构成犯罪的"⟩
theorem rule_e2d6534afc19_63 (x : Evidence) :
    review check_e2d6534afc19_63 x = .criminal ↔ supported check_e2d6534afc19_63 x :=
  supported_iff check_e2d6534afc19_63 x
example : tests check_e2d6534afc19_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2d6534afc19_65 : Rule := ⟨"e2d6534afc19_65", .criminal, "构成犯罪的"⟩
theorem rule_e2d6534afc19_65 (x : Evidence) :
    review check_e2d6534afc19_65 x = .criminal ↔ supported check_e2d6534afc19_65 x :=
  supported_iff check_e2d6534afc19_65 x
example : tests check_e2d6534afc19_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十六条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定；
法律法规转致
-/
def check_e2d6534afc19_66 : Rule := ⟨"e2d6534afc19_66", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_e2d6534afc19_66 (x : Evidence) :
    review check_e2d6534afc19_66 x = .follow ↔ supported check_e2d6534afc19_66 x :=
  supported_iff check_e2d6534afc19_66 x
example : tests check_e2d6534afc19_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a3a0b2eb69ac_44 : Rule := ⟨"a3a0b2eb69ac_44", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a3a0b2eb69ac_44 (x : Evidence) :
    review check_a3a0b2eb69ac_44 x = .follow ↔ supported check_a3a0b2eb69ac_44 x :=
  supported_iff check_a3a0b2eb69ac_44 x
example : tests check_a3a0b2eb69ac_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3a0b2eb69ac_51 : Rule := ⟨"a3a0b2eb69ac_51", .criminal, "构成犯罪的"⟩
theorem rule_a3a0b2eb69ac_51 (x : Evidence) :
    review check_a3a0b2eb69ac_51 x = .criminal ↔ supported check_a3a0b2eb69ac_51 x :=
  supported_iff check_a3a0b2eb69ac_51 x
example : tests check_a3a0b2eb69ac_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_8f2a63b7cb35_50 : Rule := ⟨"8f2a63b7cb35_50", .criminal, "构成犯罪的"⟩
theorem rule_8f2a63b7cb35_50 (x : Evidence) :
    review check_8f2a63b7cb35_50 x = .criminal ↔ supported check_8f2a63b7cb35_50 x :=
  supported_iff check_8f2a63b7cb35_50 x
example : tests check_8f2a63b7cb35_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定；
法律法规转致
-/
def check_033bdbfc7ceb_36 : Rule := ⟨"033bdbfc7ceb_36", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_033bdbfc7ceb_36 (x : Evidence) :
    review check_033bdbfc7ceb_36 x = .follow ↔ supported check_033bdbfc7ceb_36 x :=
  supported_iff check_033bdbfc7ceb_36 x
example : tests check_033bdbfc7ceb_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cf5176a3d232_46 : Rule := ⟨"cf5176a3d232_46", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cf5176a3d232_46 (x : Evidence) :
    review check_cf5176a3d232_46 x = .follow ↔ supported check_cf5176a3d232_46 x :=
  supported_iff check_cf5176a3d232_46 x
example : tests check_cf5176a3d232_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c8ef561e37f_40 : Rule := ⟨"4c8ef561e37f_40", .criminal, "构成犯罪的"⟩
theorem rule_4c8ef561e37f_40 (x : Evidence) :
    review check_4c8ef561e37f_40 x = .criminal ↔ supported check_4c8ef561e37f_40 x :=
  supported_iff check_4c8ef561e37f_40 x
example : tests check_4c8ef561e37f_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c8ef561e37f_43 : Rule := ⟨"4c8ef561e37f_43", .criminal, "构成犯罪的"⟩
theorem rule_4c8ef561e37f_43 (x : Evidence) :
    review check_4c8ef561e37f_43 x = .criminal ↔ supported check_4c8ef561e37f_43 x :=
  supported_iff check_4c8ef561e37f_43 x
example : tests check_4c8ef561e37f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4c8ef561e37f_44 : Rule := ⟨"4c8ef561e37f_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4c8ef561e37f_44 (x : Evidence) :
    review check_4c8ef561e37f_44 x = .follow ↔ supported check_4c8ef561e37f_44 x :=
  supported_iff check_4c8ef561e37f_44 x
example : tests check_4c8ef561e37f_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0512061ac914_52 : Rule := ⟨"0512061ac914_52", .regulations, "对违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_0512061ac914_52 (x : Evidence) :
    review check_0512061ac914_52 x = .follow ↔ supported check_0512061ac914_52 x :=
  supported_iff check_0512061ac914_52 x
example : tests check_0512061ac914_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a78c034ec17_40 : Rule := ⟨"6a78c034ec17_40", .criminal, "构成犯罪的"⟩
theorem rule_6a78c034ec17_40 (x : Evidence) :
    review check_6a78c034ec17_40 x = .criminal ↔ supported check_6a78c034ec17_40 x :=
  supported_iff check_6a78c034ec17_40 x
example : tests check_6a78c034ec17_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6a78c034ec17_41 : Rule := ⟨"6a78c034ec17_41", .regulations, "对违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_6a78c034ec17_41 (x : Evidence) :
    review check_6a78c034ec17_41 x = .follow ↔ supported check_6a78c034ec17_41 x :=
  supported_iff check_6a78c034ec17_41 x
example : tests check_6a78c034ec17_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b96a6069c042_47 : Rule := ⟨"b96a6069c042_47", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b96a6069c042_47 (x : Evidence) :
    review check_b96a6069c042_47 x = .follow ↔ supported check_b96a6069c042_47 x :=
  supported_iff check_b96a6069c042_47 x
example : tests check_b96a6069c042_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_dbd6dfd775c8_38 : Rule := ⟨"dbd6dfd775c8_38", .regulations, "违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_dbd6dfd775c8_38 (x : Evidence) :
    review check_dbd6dfd775c8_38 x = .follow ↔ supported check_dbd6dfd775c8_38 x :=
  supported_iff check_dbd6dfd775c8_38 x
example : tests check_dbd6dfd775c8_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第二十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1085ac98ba93_21 : Rule := ⟨"1085ac98ba93_21", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1085ac98ba93_21 (x : Evidence) :
    review check_1085ac98ba93_21 x = .follow ↔ supported check_1085ac98ba93_21 x :=
  supported_iff check_1085ac98ba93_21 x
example : tests check_1085ac98ba93_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1085ac98ba93_24 : Rule := ⟨"1085ac98ba93_24", .criminal, "构成犯罪的"⟩
theorem rule_1085ac98ba93_24 (x : Evidence) :
    review check_1085ac98ba93_24 x = .criminal ↔ supported check_1085ac98ba93_24 x :=
  supported_iff check_1085ac98ba93_24 x
example : tests check_1085ac98ba93_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7479e7864e22_43 : Rule := ⟨"7479e7864e22_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7479e7864e22_43 (x : Evidence) :
    review check_7479e7864e22_43 x = .follow ↔ supported check_7479e7864e22_43 x :=
  supported_iff check_7479e7864e22_43 x
example : tests check_7479e7864e22_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7479e7864e22_46 : Rule := ⟨"7479e7864e22_46", .criminal, "构成犯罪的"⟩
theorem rule_7479e7864e22_46 (x : Evidence) :
    review check_7479e7864e22_46 x = .criminal ↔ supported check_7479e7864e22_46 x :=
  supported_iff check_7479e7864e22_46 x
example : tests check_7479e7864e22_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de53272b50a8_47 : Rule := ⟨"de53272b50a8_47", .criminal, "构成犯罪的"⟩
theorem rule_de53272b50a8_47 (x : Evidence) :
    review check_de53272b50a8_47 x = .criminal ↔ supported check_de53272b50a8_47 x :=
  supported_iff check_de53272b50a8_47 x
example : tests check_de53272b50a8_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_de53272b50a8_48 : Rule := ⟨"de53272b50a8_48", .regulations, "对违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_de53272b50a8_48 (x : Evidence) :
    review check_de53272b50a8_48 x = .follow ↔ supported check_de53272b50a8_48 x :=
  supported_iff check_de53272b50a8_48 x
example : tests check_de53272b50a8_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_71acaa7a4db3_23 : Rule := ⟨"71acaa7a4db3_23", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_71acaa7a4db3_23 (x : Evidence) :
    review check_71acaa7a4db3_23 x = .follow ↔ supported check_71acaa7a4db3_23 x :=
  supported_iff check_71acaa7a4db3_23 x
example : tests check_71acaa7a4db3_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cf29c02bb1a5_42 : Rule := ⟨"cf29c02bb1a5_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cf29c02bb1a5_42 (x : Evidence) :
    review check_cf29c02bb1a5_42 x = .follow ↔ supported check_cf29c02bb1a5_42 x :=
  supported_iff check_cf29c02bb1a5_42 x
example : tests check_cf29c02bb1a5_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d20a6d265fb1_40 : Rule := ⟨"d20a6d265fb1_40", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d20a6d265fb1_40 (x : Evidence) :
    review check_d20a6d265fb1_40 x = .follow ↔ supported check_d20a6d265fb1_40 x :=
  supported_iff check_d20a6d265fb1_40 x
example : tests check_d20a6d265fb1_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d20a6d265fb1_45 : Rule := ⟨"d20a6d265fb1_45", .criminal, "构成犯罪的"⟩
theorem rule_d20a6d265fb1_45 (x : Evidence) :
    review check_d20a6d265fb1_45 x = .criminal ↔ supported check_d20a6d265fb1_45 x :=
  supported_iff check_d20a6d265fb1_45 x
example : tests check_d20a6d265fb1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
