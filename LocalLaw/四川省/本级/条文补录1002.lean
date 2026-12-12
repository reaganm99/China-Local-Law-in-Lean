import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1e26ca2df728_46 : Rule := ⟨"1e26ca2df728_46", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1e26ca2df728_46 (x : Evidence) :
    review check_1e26ca2df728_46 x = .follow ↔ supported check_1e26ca2df728_46 x :=
  supported_iff check_1e26ca2df728_46 x
example : tests check_1e26ca2df728_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4ba3cd5029e6_60 : Rule := ⟨"4ba3cd5029e6_60", .judicial, "构成犯罪的"⟩
theorem rule_4ba3cd5029e6_60 (x : Evidence) :
    review check_4ba3cd5029e6_60 x = .judicial ↔ supported check_4ba3cd5029e6_60 x :=
  supported_iff check_4ba3cd5029e6_60 x
example : tests check_4ba3cd5029e6_60 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4ba3cd5029e6_71 : Rule := ⟨"4ba3cd5029e6_71", .judicial, "构成犯罪的"⟩
theorem rule_4ba3cd5029e6_71 (x : Evidence) :
    review check_4ba3cd5029e6_71 x = .judicial ↔ supported check_4ba3cd5029e6_71 x :=
  supported_iff check_4ba3cd5029e6_71 x
example : tests check_4ba3cd5029e6_71 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f0d06874fe7c_68 : Rule := ⟨"f0d06874fe7c_68", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f0d06874fe7c_68 (x : Evidence) :
    review check_f0d06874fe7c_68 x = .follow ↔ supported check_f0d06874fe7c_68 x :=
  supported_iff check_f0d06874fe7c_68 x
example : tests check_f0d06874fe7c_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_728a3ac85c09_22 : Rule := ⟨"728a3ac85c09_22", .criminal, "构成犯罪的"⟩
theorem rule_728a3ac85c09_22 (x : Evidence) :
    review check_728a3ac85c09_22 x = .criminal ↔ supported check_728a3ac85c09_22 x :=
  supported_iff check_728a3ac85c09_22 x
example : tests check_728a3ac85c09_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_728a3ac85c09_23 : Rule := ⟨"728a3ac85c09_23", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_728a3ac85c09_23 (x : Evidence) :
    review check_728a3ac85c09_23 x = .follow ↔ supported check_728a3ac85c09_23 x :=
  supported_iff check_728a3ac85c09_23 x
example : tests check_728a3ac85c09_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5d6f5f885ee_25 : Rule := ⟨"c5d6f5f885ee_25", .criminal, "构成犯罪的"⟩
theorem rule_c5d6f5f885ee_25 (x : Evidence) :
    review check_c5d6f5f885ee_25 x = .criminal ↔ supported check_c5d6f5f885ee_25 x :=
  supported_iff check_c5d6f5f885ee_25 x
example : tests check_c5d6f5f885ee_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5d6f5f885ee_26 : Rule := ⟨"c5d6f5f885ee_26", .criminal, "构成犯罪的"⟩
theorem rule_c5d6f5f885ee_26 (x : Evidence) :
    review check_c5d6f5f885ee_26 x = .criminal ↔ supported check_c5d6f5f885ee_26 x :=
  supported_iff check_c5d6f5f885ee_26 x
example : tests check_c5d6f5f885ee_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23adc7135764_42 : Rule := ⟨"23adc7135764_42", .criminal, "构成犯罪的"⟩
theorem rule_23adc7135764_42 (x : Evidence) :
    review check_23adc7135764_42 x = .criminal ↔ supported check_23adc7135764_42 x :=
  supported_iff check_23adc7135764_42 x
example : tests check_23adc7135764_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_885e8e373a45_44 : Rule := ⟨"885e8e373a45_44", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_885e8e373a45_44 (x : Evidence) :
    review check_885e8e373a45_44 x = .follow ↔ supported check_885e8e373a45_44 x :=
  supported_iff check_885e8e373a45_44 x
example : tests check_885e8e373a45_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_faf0861f09f6_26 : Rule := ⟨"faf0861f09f6_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_faf0861f09f6_26 (x : Evidence) :
    review check_faf0861f09f6_26 x = .follow ↔ supported check_faf0861f09f6_26 x :=
  supported_iff check_faf0861f09f6_26 x
example : tests check_faf0861f09f6_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_faf0861f09f6_33 : Rule := ⟨"faf0861f09f6_33", .criminal, "构成犯罪的"⟩
theorem rule_faf0861f09f6_33 (x : Evidence) :
    review check_faf0861f09f6_33 x = .criminal ↔ supported check_faf0861f09f6_33 x :=
  supported_iff check_faf0861f09f6_33 x
example : tests check_faf0861f09f6_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ce5c5d4d2554_63 : Rule := ⟨"ce5c5d4d2554_63", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ce5c5d4d2554_63 (x : Evidence) :
    review check_ce5c5d4d2554_63 x = .follow ↔ supported check_ce5c5d4d2554_63 x :=
  supported_iff check_ce5c5d4d2554_63 x
example : tests check_ce5c5d4d2554_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce5c5d4d2554_64 : Rule := ⟨"ce5c5d4d2554_64", .criminal, "构成犯罪的"⟩
theorem rule_ce5c5d4d2554_64 (x : Evidence) :
    review check_ce5c5d4d2554_64 x = .criminal ↔ supported check_ce5c5d4d2554_64 x :=
  supported_iff check_ce5c5d4d2554_64 x
example : tests check_ce5c5d4d2554_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e0aa98900ac_61 : Rule := ⟨"8e0aa98900ac_61", .criminal, "构成犯罪的"⟩
theorem rule_8e0aa98900ac_61 (x : Evidence) :
    review check_8e0aa98900ac_61 x = .criminal ↔ supported check_8e0aa98900ac_61 x :=
  supported_iff check_8e0aa98900ac_61 x
example : tests check_8e0aa98900ac_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第九十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c3961b007c34_98 : Rule := ⟨"c3961b007c34_98", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c3961b007c34_98 (x : Evidence) :
    review check_c3961b007c34_98 x = .follow ↔ supported check_c3961b007c34_98 x :=
  supported_iff check_c3961b007c34_98 x
example : tests check_c3961b007c34_98 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e344322d1fe5_78 : Rule := ⟨"e344322d1fe5_78", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e344322d1fe5_78 (x : Evidence) :
    review check_e344322d1fe5_78 x = .follow ↔ supported check_e344322d1fe5_78 x :=
  supported_iff check_e344322d1fe5_78 x
example : tests check_e344322d1fe5_78 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第九十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e344322d1fe5_91 : Rule := ⟨"e344322d1fe5_91", .criminal, "构成犯罪的"⟩
theorem rule_e344322d1fe5_91 (x : Evidence) :
    review check_e344322d1fe5_91 x = .criminal ↔ supported check_e344322d1fe5_91 x :=
  supported_iff check_e344322d1fe5_91 x
example : tests check_e344322d1fe5_91 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2bb447e90871_33 : Rule := ⟨"2bb447e90871_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2bb447e90871_33 (x : Evidence) :
    review check_2bb447e90871_33 x = .follow ↔ supported check_2bb447e90871_33 x :=
  supported_iff check_2bb447e90871_33 x
example : tests check_2bb447e90871_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2bb447e90871_35 : Rule := ⟨"2bb447e90871_35", .criminal, "构成犯罪的"⟩
theorem rule_2bb447e90871_35 (x : Evidence) :
    review check_2bb447e90871_35 x = .criminal ↔ supported check_2bb447e90871_35 x :=
  supported_iff check_2bb447e90871_35 x
example : tests check_2bb447e90871_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_138321ee86d2_32 : Rule := ⟨"138321ee86d2_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_138321ee86d2_32 (x : Evidence) :
    review check_138321ee86d2_32 x = .follow ↔ supported check_138321ee86d2_32 x :=
  supported_iff check_138321ee86d2_32 x
example : tests check_138321ee86d2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a83c535926b_41 : Rule := ⟨"6a83c535926b_41", .criminal, "构成犯罪的"⟩
theorem rule_6a83c535926b_41 (x : Evidence) :
    review check_6a83c535926b_41 x = .criminal ↔ supported check_6a83c535926b_41 x :=
  supported_iff check_6a83c535926b_41 x
example : tests check_6a83c535926b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a83c535926b_42 : Rule := ⟨"6a83c535926b_42", .criminal, "构成犯罪的"⟩
theorem rule_6a83c535926b_42 (x : Evidence) :
    review check_6a83c535926b_42 x = .criminal ↔ supported check_6a83c535926b_42 x :=
  supported_iff check_6a83c535926b_42 x
example : tests check_6a83c535926b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3d0f2a230e2c_48 : Rule := ⟨"3d0f2a230e2c_48", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_3d0f2a230e2c_48 (x : Evidence) :
    review check_3d0f2a230e2c_48 x = .follow ↔ supported check_3d0f2a230e2c_48 x :=
  supported_iff check_3d0f2a230e2c_48 x
example : tests check_3d0f2a230e2c_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_435a94e3f23a_57 : Rule := ⟨"435a94e3f23a_57", .criminal, "构成犯罪的"⟩
theorem rule_435a94e3f23a_57 (x : Evidence) :
    review check_435a94e3f23a_57 x = .criminal ↔ supported check_435a94e3f23a_57 x :=
  supported_iff check_435a94e3f23a_57 x
example : tests check_435a94e3f23a_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2d32049fc0_22 : Rule := ⟨"8b2d32049fc0_22", .criminal, "构成犯罪的"⟩
theorem rule_8b2d32049fc0_22 (x : Evidence) :
    review check_8b2d32049fc0_22 x = .criminal ↔ supported check_8b2d32049fc0_22 x :=
  supported_iff check_8b2d32049fc0_22 x
example : tests check_8b2d32049fc0_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_8b2d32049fc0_23 : Rule := ⟨"8b2d32049fc0_23", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_8b2d32049fc0_23 (x : Evidence) :
    review check_8b2d32049fc0_23 x = .follow ↔ supported check_8b2d32049fc0_23 x :=
  supported_iff check_8b2d32049fc0_23 x
example : tests check_8b2d32049fc0_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cce8bf4aba01_64 : Rule := ⟨"cce8bf4aba01_64", .criminal, "构成犯罪的"⟩
theorem rule_cce8bf4aba01_64 (x : Evidence) :
    review check_cce8bf4aba01_64 x = .criminal ↔ supported check_cce8bf4aba01_64 x :=
  supported_iff check_cce8bf4aba01_64 x
example : tests check_cce8bf4aba01_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7458e3c7f8a3_50 : Rule := ⟨"7458e3c7f8a3_50", .criminal, "构成犯罪的"⟩
theorem rule_7458e3c7f8a3_50 (x : Evidence) :
    review check_7458e3c7f8a3_50 x = .criminal ↔ supported check_7458e3c7f8a3_50 x :=
  supported_iff check_7458e3c7f8a3_50 x
example : tests check_7458e3c7f8a3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25cf2ed37aa3_38 : Rule := ⟨"25cf2ed37aa3_38", .criminal, "构成犯罪的"⟩
theorem rule_25cf2ed37aa3_38 (x : Evidence) :
    review check_25cf2ed37aa3_38 x = .criminal ↔ supported check_25cf2ed37aa3_38 x :=
  supported_iff check_25cf2ed37aa3_38 x
example : tests check_25cf2ed37aa3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25cf2ed37aa3_39 : Rule := ⟨"25cf2ed37aa3_39", .criminal, "构成犯罪的"⟩
theorem rule_25cf2ed37aa3_39 (x : Evidence) :
    review check_25cf2ed37aa3_39 x = .criminal ↔ supported check_25cf2ed37aa3_39 x :=
  supported_iff check_25cf2ed37aa3_39 x
example : tests check_25cf2ed37aa3_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_04f118b6afa8_30 : Rule := ⟨"04f118b6afa8_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_04f118b6afa8_30 (x : Evidence) :
    review check_04f118b6afa8_30 x = .follow ↔ supported check_04f118b6afa8_30 x :=
  supported_iff check_04f118b6afa8_30 x
example : tests check_04f118b6afa8_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1228c84fcc44_51 : Rule := ⟨"1228c84fcc44_51", .criminal, "构成犯罪的"⟩
theorem rule_1228c84fcc44_51 (x : Evidence) :
    review check_1228c84fcc44_51 x = .criminal ↔ supported check_1228c84fcc44_51 x :=
  supported_iff check_1228c84fcc44_51 x
example : tests check_1228c84fcc44_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0896c3aaf8a9_50 : Rule := ⟨"0896c3aaf8a9_50", .criminal, "构成犯罪的"⟩
theorem rule_0896c3aaf8a9_50 (x : Evidence) :
    review check_0896c3aaf8a9_50 x = .criminal ↔ supported check_0896c3aaf8a9_50 x :=
  supported_iff check_0896c3aaf8a9_50 x
example : tests check_0896c3aaf8a9_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0896c3aaf8a9_53 : Rule := ⟨"0896c3aaf8a9_53", .criminal, "构成犯罪的"⟩
theorem rule_0896c3aaf8a9_53 (x : Evidence) :
    review check_0896c3aaf8a9_53 x = .criminal ↔ supported check_0896c3aaf8a9_53 x :=
  supported_iff check_0896c3aaf8a9_53 x
example : tests check_0896c3aaf8a9_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_931a7814ace7_43 : Rule := ⟨"931a7814ace7_43", .criminal, "构成犯罪的"⟩
theorem rule_931a7814ace7_43 (x : Evidence) :
    review check_931a7814ace7_43 x = .criminal ↔ supported check_931a7814ace7_43 x :=
  supported_iff check_931a7814ace7_43 x
example : tests check_931a7814ace7_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a406e4094cf_62 : Rule := ⟨"8a406e4094cf_62", .criminal, "构成犯罪的"⟩
theorem rule_8a406e4094cf_62 (x : Evidence) :
    review check_8a406e4094cf_62 x = .criminal ↔ supported check_8a406e4094cf_62 x :=
  supported_iff check_8a406e4094cf_62 x
example : tests check_8a406e4094cf_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e9444439b58a_44 : Rule := ⟨"e9444439b58a_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e9444439b58a_44 (x : Evidence) :
    review check_e9444439b58a_44 x = .follow ↔ supported check_e9444439b58a_44 x :=
  supported_iff check_e9444439b58a_44 x
example : tests check_e9444439b58a_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_3198c03cb11b_71 : Rule := ⟨"3198c03cb11b_71", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_3198c03cb11b_71 (x : Evidence) :
    review check_3198c03cb11b_71 x = .follow ↔ supported check_3198c03cb11b_71 x :=
  supported_iff check_3198c03cb11b_71 x
example : tests check_3198c03cb11b_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3198c03cb11b_72 : Rule := ⟨"3198c03cb11b_72", .criminal, "构成犯罪的"⟩
theorem rule_3198c03cb11b_72 (x : Evidence) :
    review check_3198c03cb11b_72 x = .criminal ↔ supported check_3198c03cb11b_72 x :=
  supported_iff check_3198c03cb11b_72 x
example : tests check_3198c03cb11b_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3198c03cb11b_73 : Rule := ⟨"3198c03cb11b_73", .criminal, "构成犯罪的"⟩
theorem rule_3198c03cb11b_73 (x : Evidence) :
    review check_3198c03cb11b_73 x = .criminal ↔ supported check_3198c03cb11b_73 x :=
  supported_iff check_3198c03cb11b_73 x
example : tests check_3198c03cb11b_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b90efb018fd0_31 : Rule := ⟨"b90efb018fd0_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b90efb018fd0_31 (x : Evidence) :
    review check_b90efb018fd0_31 x = .follow ↔ supported check_b90efb018fd0_31 x :=
  supported_iff check_b90efb018fd0_31 x
example : tests check_b90efb018fd0_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十六条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b90efb018fd0_36 : Rule := ⟨"b90efb018fd0_36", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_b90efb018fd0_36 (x : Evidence) :
    review check_b90efb018fd0_36 x = .judicial ↔ supported check_b90efb018fd0_36 x :=
  supported_iff check_b90efb018fd0_36 x
example : tests check_b90efb018fd0_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ffaa3a4b6ce0_40 : Rule := ⟨"ffaa3a4b6ce0_40", .criminal, "构成犯罪的"⟩
theorem rule_ffaa3a4b6ce0_40 (x : Evidence) :
    review check_ffaa3a4b6ce0_40 x = .criminal ↔ supported check_ffaa3a4b6ce0_40 x :=
  supported_iff check_ffaa3a4b6ce0_40 x
example : tests check_ffaa3a4b6ce0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十七条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cb93e0d50bb_37 : Rule := ⟨"1cb93e0d50bb_37", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_1cb93e0d50bb_37 (x : Evidence) :
    review check_1cb93e0d50bb_37 x = .criminal ↔ supported check_1cb93e0d50bb_37 x :=
  supported_iff check_1cb93e0d50bb_37 x
example : tests check_1cb93e0d50bb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fe52c96f18d_28 : Rule := ⟨"5fe52c96f18d_28", .criminal, "构成犯罪的"⟩
theorem rule_5fe52c96f18d_28 (x : Evidence) :
    review check_5fe52c96f18d_28 x = .criminal ↔ supported check_5fe52c96f18d_28 x :=
  supported_iff check_5fe52c96f18d_28 x
example : tests check_5fe52c96f18d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1efee7485f97_33 : Rule := ⟨"1efee7485f97_33", .criminal, "构成犯罪的"⟩
theorem rule_1efee7485f97_33 (x : Evidence) :
    review check_1efee7485f97_33 x = .criminal ↔ supported check_1efee7485f97_33 x :=
  supported_iff check_1efee7485f97_33 x
example : tests check_1efee7485f97_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a693e8884dc3_48 : Rule := ⟨"a693e8884dc3_48", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a693e8884dc3_48 (x : Evidence) :
    review check_a693e8884dc3_48 x = .follow ↔ supported check_a693e8884dc3_48 x :=
  supported_iff check_a693e8884dc3_48 x
example : tests check_a693e8884dc3_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a693e8884dc3_55 : Rule := ⟨"a693e8884dc3_55", .criminal, "构成犯罪的"⟩
theorem rule_a693e8884dc3_55 (x : Evidence) :
    review check_a693e8884dc3_55 x = .criminal ↔ supported check_a693e8884dc3_55 x :=
  supported_iff check_a693e8884dc3_55 x
example : tests check_a693e8884dc3_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_128215ca4c03_49 : Rule := ⟨"128215ca4c03_49", .criminal, "构成犯罪的"⟩
theorem rule_128215ca4c03_49 (x : Evidence) :
    review check_128215ca4c03_49 x = .criminal ↔ supported check_128215ca4c03_49 x :=
  supported_iff check_128215ca4c03_49 x
example : tests check_128215ca4c03_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十六条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_c970b2b2d406_36 : Rule := ⟨"c970b2b2d406_36", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_c970b2b2d406_36 (x : Evidence) :
    review check_c970b2b2d406_36 x = .follow ↔ supported check_c970b2b2d406_36 x :=
  supported_iff check_c970b2b2d406_36 x
example : tests check_c970b2b2d406_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8672e15a2269_21 : Rule := ⟨"8672e15a2269_21", .criminal, "构成犯罪的"⟩
theorem rule_8672e15a2269_21 (x : Evidence) :
    review check_8672e15a2269_21 x = .criminal ↔ supported check_8672e15a2269_21 x :=
  supported_iff check_8672e15a2269_21 x
example : tests check_8672e15a2269_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_48c372b2187b_47 : Rule := ⟨"48c372b2187b_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_48c372b2187b_47 (x : Evidence) :
    review check_48c372b2187b_47 x = .follow ↔ supported check_48c372b2187b_47 x :=
  supported_iff check_48c372b2187b_47 x
example : tests check_48c372b2187b_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c372b2187b_53 : Rule := ⟨"48c372b2187b_53", .criminal, "构成犯罪的"⟩
theorem rule_48c372b2187b_53 (x : Evidence) :
    review check_48c372b2187b_53 x = .criminal ↔ supported check_48c372b2187b_53 x :=
  supported_iff check_48c372b2187b_53 x
example : tests check_48c372b2187b_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c372b2187b_54 : Rule := ⟨"48c372b2187b_54", .criminal, "构成犯罪的"⟩
theorem rule_48c372b2187b_54 (x : Evidence) :
    review check_48c372b2187b_54 x = .criminal ↔ supported check_48c372b2187b_54 x :=
  supported_iff check_48c372b2187b_54 x
example : tests check_48c372b2187b_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0ee331bcb530_35 : Rule := ⟨"0ee331bcb530_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0ee331bcb530_35 (x : Evidence) :
    review check_0ee331bcb530_35 x = .follow ↔ supported check_0ee331bcb530_35 x :=
  supported_iff check_0ee331bcb530_35 x
example : tests check_0ee331bcb530_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56826fc4c561_16 : Rule := ⟨"56826fc4c561_16", .criminal, "构成犯罪的"⟩
theorem rule_56826fc4c561_16 (x : Evidence) :
    review check_56826fc4c561_16 x = .criminal ↔ supported check_56826fc4c561_16 x :=
  supported_iff check_56826fc4c561_16 x
example : tests check_56826fc4c561_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_9285a0a8458d_9 : Rule := ⟨"9285a0a8458d_9", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_9285a0a8458d_9 (x : Evidence) :
    review check_9285a0a8458d_9 x = .follow ↔ supported check_9285a0a8458d_9 x :=
  supported_iff check_9285a0a8458d_9 x
example : tests check_9285a0a8458d_9 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d224da2c6165_65 : Rule := ⟨"d224da2c6165_65", .criminal, "构成犯罪的"⟩
theorem rule_d224da2c6165_65 (x : Evidence) :
    review check_d224da2c6165_65 x = .criminal ↔ supported check_d224da2c6165_65 x :=
  supported_iff check_d224da2c6165_65 x
example : tests check_d224da2c6165_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第九十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d040942681ff_96 : Rule := ⟨"d040942681ff_96", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d040942681ff_96 (x : Evidence) :
    review check_d040942681ff_96 x = .follow ↔ supported check_d040942681ff_96 x :=
  supported_iff check_d040942681ff_96 x
example : tests check_d040942681ff_96 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第一百零八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d040942681ff_108 : Rule := ⟨"d040942681ff_108", .criminal, "构成犯罪的"⟩
theorem rule_d040942681ff_108 (x : Evidence) :
    review check_d040942681ff_108 x = .criminal ↔ supported check_d040942681ff_108 x :=
  supported_iff check_d040942681ff_108 x
example : tests check_d040942681ff_108 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_fb28649ae4bb_36 : Rule := ⟨"fb28649ae4bb_36", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_fb28649ae4bb_36 (x : Evidence) :
    review check_fb28649ae4bb_36 x = .follow ↔ supported check_fb28649ae4bb_36 x :=
  supported_iff check_fb28649ae4bb_36 x
example : tests check_fb28649ae4bb_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb28649ae4bb_37 : Rule := ⟨"fb28649ae4bb_37", .criminal, "构成犯罪的"⟩
theorem rule_fb28649ae4bb_37 (x : Evidence) :
    review check_fb28649ae4bb_37 x = .criminal ↔ supported check_fb28649ae4bb_37 x :=
  supported_iff check_fb28649ae4bb_37 x
example : tests check_fb28649ae4bb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第五十一条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_e5669cdbddaf_51 : Rule := ⟨"e5669cdbddaf_51", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_e5669cdbddaf_51 (x : Evidence) :
    review check_e5669cdbddaf_51 x = .follow ↔ supported check_e5669cdbddaf_51 x :=
  supported_iff check_e5669cdbddaf_51 x
example : tests check_e5669cdbddaf_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5669cdbddaf_60 : Rule := ⟨"e5669cdbddaf_60", .criminal, "构成犯罪的"⟩
theorem rule_e5669cdbddaf_60 (x : Evidence) :
    review check_e5669cdbddaf_60 x = .criminal ↔ supported check_e5669cdbddaf_60 x :=
  supported_iff check_e5669cdbddaf_60 x
example : tests check_e5669cdbddaf_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
