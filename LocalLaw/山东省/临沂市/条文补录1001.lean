import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83876447cc30_44 : Rule := ⟨"83876447cc30_44", .criminal, "构成犯罪的"⟩
theorem rule_83876447cc30_44 (x : Evidence) :
    review check_83876447cc30_44 x = .criminal ↔ supported check_83876447cc30_44 x :=
  supported_iff check_83876447cc30_44 x
example : tests check_83876447cc30_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40881c0ebe39_44 : Rule := ⟨"40881c0ebe39_44", .criminal, "构成犯罪的"⟩
theorem rule_40881c0ebe39_44 (x : Evidence) :
    review check_40881c0ebe39_44 x = .criminal ↔ supported check_40881c0ebe39_44 x :=
  supported_iff check_40881c0ebe39_44 x
example : tests check_40881c0ebe39_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40881c0ebe39_45 : Rule := ⟨"40881c0ebe39_45", .criminal, "构成犯罪的"⟩
theorem rule_40881c0ebe39_45 (x : Evidence) :
    review check_40881c0ebe39_45 x = .criminal ↔ supported check_40881c0ebe39_45 x :=
  supported_iff check_40881c0ebe39_45 x
example : tests check_40881c0ebe39_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2182ab675fe_56 : Rule := ⟨"a2182ab675fe_56", .criminal, "构成犯罪的"⟩
theorem rule_a2182ab675fe_56 (x : Evidence) :
    review check_a2182ab675fe_56 x = .criminal ↔ supported check_a2182ab675fe_56 x :=
  supported_iff check_a2182ab675fe_56 x
example : tests check_a2182ab675fe_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2182ab675fe_58 : Rule := ⟨"a2182ab675fe_58", .criminal, "构成犯罪的"⟩
theorem rule_a2182ab675fe_58 (x : Evidence) :
    review check_a2182ab675fe_58 x = .criminal ↔ supported check_a2182ab675fe_58 x :=
  supported_iff check_a2182ab675fe_58 x
example : tests check_a2182ab675fe_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfa819ccc36d_71 : Rule := ⟨"dfa819ccc36d_71", .criminal, "构成犯罪的"⟩
theorem rule_dfa819ccc36d_71 (x : Evidence) :
    review check_dfa819ccc36d_71 x = .criminal ↔ supported check_dfa819ccc36d_71 x :=
  supported_iff check_dfa819ccc36d_71 x
example : tests check_dfa819ccc36d_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d85671a16a8c_59 : Rule := ⟨"d85671a16a8c_59", .criminal, "构成犯罪的"⟩
theorem rule_d85671a16a8c_59 (x : Evidence) :
    review check_d85671a16a8c_59 x = .criminal ↔ supported check_d85671a16a8c_59 x :=
  supported_iff check_d85671a16a8c_59 x
example : tests check_d85671a16a8c_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0321c164980a_51 : Rule := ⟨"0321c164980a_51", .criminal, "构成犯罪的"⟩
theorem rule_0321c164980a_51 (x : Evidence) :
    review check_0321c164980a_51 x = .criminal ↔ supported check_0321c164980a_51 x :=
  supported_iff check_0321c164980a_51 x
example : tests check_0321c164980a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9af02c37e22_42 : Rule := ⟨"e9af02c37e22_42", .criminal, "构成犯罪的"⟩
theorem rule_e9af02c37e22_42 (x : Evidence) :
    review check_e9af02c37e22_42 x = .criminal ↔ supported check_e9af02c37e22_42 x :=
  supported_iff check_e9af02c37e22_42 x
example : tests check_e9af02c37e22_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73eaa93fea6d_49 : Rule := ⟨"73eaa93fea6d_49", .criminal, "构成犯罪的"⟩
theorem rule_73eaa93fea6d_49 (x : Evidence) :
    review check_73eaa93fea6d_49 x = .criminal ↔ supported check_73eaa93fea6d_49 x :=
  supported_iff check_73eaa93fea6d_49 x
example : tests check_73eaa93fea6d_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e079a8d6a6a_27 : Rule := ⟨"8e079a8d6a6a_27", .criminal, "构成犯罪的"⟩
theorem rule_8e079a8d6a6a_27 (x : Evidence) :
    review check_8e079a8d6a6a_27 x = .criminal ↔ supported check_8e079a8d6a6a_27 x :=
  supported_iff check_8e079a8d6a6a_27 x
example : tests check_8e079a8d6a6a_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6699d9b01e21_17 : Rule := ⟨"6699d9b01e21_17", .criminal, "构成犯罪的"⟩
theorem rule_6699d9b01e21_17 (x : Evidence) :
    review check_6699d9b01e21_17 x = .criminal ↔ supported check_6699d9b01e21_17 x :=
  supported_iff check_6699d9b01e21_17 x
example : tests check_6699d9b01e21_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6699d9b01e21_19 : Rule := ⟨"6699d9b01e21_19", .criminal, "构成犯罪的"⟩
theorem rule_6699d9b01e21_19 (x : Evidence) :
    review check_6699d9b01e21_19 x = .criminal ↔ supported check_6699d9b01e21_19 x :=
  supported_iff check_6699d9b01e21_19 x
example : tests check_6699d9b01e21_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_690be2bd64f6_44 : Rule := ⟨"690be2bd64f6_44", .criminal, "构成犯罪的"⟩
theorem rule_690be2bd64f6_44 (x : Evidence) :
    review check_690be2bd64f6_44 x = .criminal ↔ supported check_690be2bd64f6_44 x :=
  supported_iff check_690be2bd64f6_44 x
example : tests check_690be2bd64f6_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac1a5c626e46_40 : Rule := ⟨"ac1a5c626e46_40", .criminal, "构成犯罪的"⟩
theorem rule_ac1a5c626e46_40 (x : Evidence) :
    review check_ac1a5c626e46_40 x = .criminal ↔ supported check_ac1a5c626e46_40 x :=
  supported_iff check_ac1a5c626e46_40 x
example : tests check_ac1a5c626e46_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a47a0798b4f2_41 : Rule := ⟨"a47a0798b4f2_41", .criminal, "构成犯罪的"⟩
theorem rule_a47a0798b4f2_41 (x : Evidence) :
    review check_a47a0798b4f2_41 x = .criminal ↔ supported check_a47a0798b4f2_41 x :=
  supported_iff check_a47a0798b4f2_41 x
example : tests check_a47a0798b4f2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f262eb76525_54 : Rule := ⟨"8f262eb76525_54", .criminal, "构成犯罪的"⟩
theorem rule_8f262eb76525_54 (x : Evidence) :
    review check_8f262eb76525_54 x = .criminal ↔ supported check_8f262eb76525_54 x :=
  supported_iff check_8f262eb76525_54 x
example : tests check_8f262eb76525_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f262eb76525_55 : Rule := ⟨"8f262eb76525_55", .criminal, "构成犯罪的"⟩
theorem rule_8f262eb76525_55 (x : Evidence) :
    review check_8f262eb76525_55 x = .criminal ↔ supported check_8f262eb76525_55 x :=
  supported_iff check_8f262eb76525_55 x
example : tests check_8f262eb76525_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43f16a4da418_62 : Rule := ⟨"43f16a4da418_62", .criminal, "构成犯罪的"⟩
theorem rule_43f16a4da418_62 (x : Evidence) :
    review check_43f16a4da418_62 x = .criminal ↔ supported check_43f16a4da418_62 x :=
  supported_iff check_43f16a4da418_62 x
example : tests check_43f16a4da418_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_211ac0401dbe_42 : Rule := ⟨"211ac0401dbe_42", .criminal, "构成犯罪的"⟩
theorem rule_211ac0401dbe_42 (x : Evidence) :
    review check_211ac0401dbe_42 x = .criminal ↔ supported check_211ac0401dbe_42 x :=
  supported_iff check_211ac0401dbe_42 x
example : tests check_211ac0401dbe_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24b216551924_33 : Rule := ⟨"24b216551924_33", .criminal, "构成犯罪的"⟩
theorem rule_24b216551924_33 (x : Evidence) :
    review check_24b216551924_33 x = .criminal ↔ supported check_24b216551924_33 x :=
  supported_iff check_24b216551924_33 x
example : tests check_24b216551924_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
