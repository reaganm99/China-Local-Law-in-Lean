import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b5e7776a47e1_41 : Rule := ⟨"b5e7776a47e1_41", .judicial, "构成犯罪的"⟩
theorem rule_b5e7776a47e1_41 (x : Evidence) :
    review check_b5e7776a47e1_41 x = .judicial ↔ supported check_b5e7776a47e1_41 x :=
  supported_iff check_b5e7776a47e1_41 x
example : tests check_b5e7776a47e1_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5e7776a47e1_42 : Rule := ⟨"b5e7776a47e1_42", .criminal, "构成犯罪的"⟩
theorem rule_b5e7776a47e1_42 (x : Evidence) :
    review check_b5e7776a47e1_42 x = .criminal ↔ supported check_b5e7776a47e1_42 x :=
  supported_iff check_b5e7776a47e1_42 x
example : tests check_b5e7776a47e1_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第五十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b5e7776a47e1_51 : Rule := ⟨"b5e7776a47e1_51", .judicial, "构成犯罪的"⟩
theorem rule_b5e7776a47e1_51 (x : Evidence) :
    review check_b5e7776a47e1_51 x = .judicial ↔ supported check_b5e7776a47e1_51 x :=
  supported_iff check_b5e7776a47e1_51 x
example : tests check_b5e7776a47e1_51 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_993d59fb52a0_16 : Rule := ⟨"993d59fb52a0_16", .criminal, "构成犯罪的"⟩
theorem rule_993d59fb52a0_16 (x : Evidence) :
    review check_993d59fb52a0_16 x = .criminal ↔ supported check_993d59fb52a0_16 x :=
  supported_iff check_993d59fb52a0_16 x
example : tests check_993d59fb52a0_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_993d59fb52a0_20 : Rule := ⟨"993d59fb52a0_20", .criminal, "构成犯罪的"⟩
theorem rule_993d59fb52a0_20 (x : Evidence) :
    review check_993d59fb52a0_20 x = .criminal ↔ supported check_993d59fb52a0_20 x :=
  supported_iff check_993d59fb52a0_20 x
example : tests check_993d59fb52a0_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_072129e34398_79 : Rule := ⟨"072129e34398_79", .criminal, "构成犯罪的"⟩
theorem rule_072129e34398_79 (x : Evidence) :
    review check_072129e34398_79 x = .criminal ↔ supported check_072129e34398_79 x :=
  supported_iff check_072129e34398_79 x
example : tests check_072129e34398_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a84fe293e96d_39 : Rule := ⟨"a84fe293e96d_39", .criminal, "构成犯罪的"⟩
theorem rule_a84fe293e96d_39 (x : Evidence) :
    review check_a84fe293e96d_39 x = .criminal ↔ supported check_a84fe293e96d_39 x :=
  supported_iff check_a84fe293e96d_39 x
example : tests check_a84fe293e96d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a84fe293e96d_41 : Rule := ⟨"a84fe293e96d_41", .criminal, "构成犯罪的"⟩
theorem rule_a84fe293e96d_41 (x : Evidence) :
    review check_a84fe293e96d_41 x = .criminal ↔ supported check_a84fe293e96d_41 x :=
  supported_iff check_a84fe293e96d_41 x
example : tests check_a84fe293e96d_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbd3cffa2f55_86 : Rule := ⟨"cbd3cffa2f55_86", .criminal, "构成犯罪的"⟩
theorem rule_cbd3cffa2f55_86 (x : Evidence) :
    review check_cbd3cffa2f55_86 x = .criminal ↔ supported check_cbd3cffa2f55_86 x :=
  supported_iff check_cbd3cffa2f55_86 x
example : tests check_cbd3cffa2f55_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b439d67e303_39 : Rule := ⟨"1b439d67e303_39", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_1b439d67e303_39 (x : Evidence) :
    review check_1b439d67e303_39 x = .criminal ↔ supported check_1b439d67e303_39 x :=
  supported_iff check_1b439d67e303_39 x
example : tests check_1b439d67e303_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_874a5b5acecb_47 : Rule := ⟨"874a5b5acecb_47", .criminal, "构成犯罪的"⟩
theorem rule_874a5b5acecb_47 (x : Evidence) :
    review check_874a5b5acecb_47 x = .criminal ↔ supported check_874a5b5acecb_47 x :=
  supported_iff check_874a5b5acecb_47 x
example : tests check_874a5b5acecb_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第七十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9227b2ae6c0c_73 : Rule := ⟨"9227b2ae6c0c_73", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_9227b2ae6c0c_73 (x : Evidence) :
    review check_9227b2ae6c0c_73 x = .criminal ↔ supported check_9227b2ae6c0c_73 x :=
  supported_iff check_9227b2ae6c0c_73 x
example : tests check_9227b2ae6c0c_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_995bdd4c388d_22 : Rule := ⟨"995bdd4c388d_22", .criminal, "构成犯罪的"⟩
theorem rule_995bdd4c388d_22 (x : Evidence) :
    review check_995bdd4c388d_22 x = .criminal ↔ supported check_995bdd4c388d_22 x :=
  supported_iff check_995bdd4c388d_22 x
example : tests check_995bdd4c388d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_995bdd4c388d_23 : Rule := ⟨"995bdd4c388d_23", .criminal, "构成犯罪的"⟩
theorem rule_995bdd4c388d_23 (x : Evidence) :
    review check_995bdd4c388d_23 x = .criminal ↔ supported check_995bdd4c388d_23 x :=
  supported_iff check_995bdd4c388d_23 x
example : tests check_995bdd4c388d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_278e2a2c3dd0_54 : Rule := ⟨"278e2a2c3dd0_54", .criminal, "构成犯罪的"⟩
theorem rule_278e2a2c3dd0_54 (x : Evidence) :
    review check_278e2a2c3dd0_54 x = .criminal ↔ supported check_278e2a2c3dd0_54 x :=
  supported_iff check_278e2a2c3dd0_54 x
example : tests check_278e2a2c3dd0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_278e2a2c3dd0_57 : Rule := ⟨"278e2a2c3dd0_57", .criminal, "构成犯罪的"⟩
theorem rule_278e2a2c3dd0_57 (x : Evidence) :
    review check_278e2a2c3dd0_57 x = .criminal ↔ supported check_278e2a2c3dd0_57 x :=
  supported_iff check_278e2a2c3dd0_57 x
example : tests check_278e2a2c3dd0_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_278e2a2c3dd0_58 : Rule := ⟨"278e2a2c3dd0_58", .criminal, "构成犯罪的"⟩
theorem rule_278e2a2c3dd0_58 (x : Evidence) :
    review check_278e2a2c3dd0_58 x = .criminal ↔ supported check_278e2a2c3dd0_58 x :=
  supported_iff check_278e2a2c3dd0_58 x
example : tests check_278e2a2c3dd0_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_278e2a2c3dd0_59 : Rule := ⟨"278e2a2c3dd0_59", .criminal, "构成犯罪的"⟩
theorem rule_278e2a2c3dd0_59 (x : Evidence) :
    review check_278e2a2c3dd0_59 x = .criminal ↔ supported check_278e2a2c3dd0_59 x :=
  supported_iff check_278e2a2c3dd0_59 x
example : tests check_278e2a2c3dd0_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_353a25516855_67 : Rule := ⟨"353a25516855_67", .criminal, "构成犯罪的"⟩
theorem rule_353a25516855_67 (x : Evidence) :
    review check_353a25516855_67 x = .criminal ↔ supported check_353a25516855_67 x :=
  supported_iff check_353a25516855_67 x
example : tests check_353a25516855_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9b7f9daf9b9_30 : Rule := ⟨"a9b7f9daf9b9_30", .criminal, "构成犯罪的"⟩
theorem rule_a9b7f9daf9b9_30 (x : Evidence) :
    review check_a9b7f9daf9b9_30 x = .criminal ↔ supported check_a9b7f9daf9b9_30 x :=
  supported_iff check_a9b7f9daf9b9_30 x
example : tests check_a9b7f9daf9b9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2575c7f92102_29 : Rule := ⟨"2575c7f92102_29", .criminal, "构成犯罪的"⟩
theorem rule_2575c7f92102_29 (x : Evidence) :
    review check_2575c7f92102_29 x = .criminal ↔ supported check_2575c7f92102_29 x :=
  supported_iff check_2575c7f92102_29 x
example : tests check_2575c7f92102_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2575c7f92102_30 : Rule := ⟨"2575c7f92102_30", .criminal, "构成犯罪的"⟩
theorem rule_2575c7f92102_30 (x : Evidence) :
    review check_2575c7f92102_30 x = .criminal ↔ supported check_2575c7f92102_30 x :=
  supported_iff check_2575c7f92102_30 x
example : tests check_2575c7f92102_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e319d6a5d829_45 : Rule := ⟨"e319d6a5d829_45", .criminal, "构成犯罪的"⟩
theorem rule_e319d6a5d829_45 (x : Evidence) :
    review check_e319d6a5d829_45 x = .criminal ↔ supported check_e319d6a5d829_45 x :=
  supported_iff check_e319d6a5d829_45 x
example : tests check_e319d6a5d829_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e319d6a5d829_48 : Rule := ⟨"e319d6a5d829_48", .criminal, "构成犯罪的"⟩
theorem rule_e319d6a5d829_48 (x : Evidence) :
    review check_e319d6a5d829_48 x = .criminal ↔ supported check_e319d6a5d829_48 x :=
  supported_iff check_e319d6a5d829_48 x
example : tests check_e319d6a5d829_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9542cafb405c_73 : Rule := ⟨"9542cafb405c_73", .criminal, "构成犯罪的"⟩
theorem rule_9542cafb405c_73 (x : Evidence) :
    review check_9542cafb405c_73 x = .criminal ↔ supported check_9542cafb405c_73 x :=
  supported_iff check_9542cafb405c_73 x
example : tests check_9542cafb405c_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58bf283e4050_66 : Rule := ⟨"58bf283e4050_66", .criminal, "构成犯罪的"⟩
theorem rule_58bf283e4050_66 (x : Evidence) :
    review check_58bf283e4050_66 x = .criminal ↔ supported check_58bf283e4050_66 x :=
  supported_iff check_58bf283e4050_66 x
example : tests check_58bf283e4050_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第六十五条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_ef59704e481b_65 : Rule := ⟨"ef59704e481b_65", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_ef59704e481b_65 (x : Evidence) :
    review check_ef59704e481b_65 x = .follow ↔ supported check_ef59704e481b_65 x :=
  supported_iff check_ef59704e481b_65 x
example : tests check_ef59704e481b_65 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_959df57371de_33 : Rule := ⟨"959df57371de_33", .criminal, "构成犯罪的"⟩
theorem rule_959df57371de_33 (x : Evidence) :
    review check_959df57371de_33 x = .criminal ↔ supported check_959df57371de_33 x :=
  supported_iff check_959df57371de_33 x
example : tests check_959df57371de_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_959df57371de_34 : Rule := ⟨"959df57371de_34", .criminal, "构成犯罪的"⟩
theorem rule_959df57371de_34 (x : Evidence) :
    review check_959df57371de_34 x = .criminal ↔ supported check_959df57371de_34 x :=
  supported_iff check_959df57371de_34 x
example : tests check_959df57371de_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7de628630cf4_50 : Rule := ⟨"7de628630cf4_50", .criminal, "构成犯罪的"⟩
theorem rule_7de628630cf4_50 (x : Evidence) :
    review check_7de628630cf4_50 x = .criminal ↔ supported check_7de628630cf4_50 x :=
  supported_iff check_7de628630cf4_50 x
example : tests check_7de628630cf4_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第五十一条（节选）　违反本条例的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_7de628630cf4_51 : Rule := ⟨"7de628630cf4_51", .regulations, "违反本条例的其他行为，法律、法规已有规定的"⟩
theorem rule_7de628630cf4_51 (x : Evidence) :
    review check_7de628630cf4_51 x = .follow ↔ supported check_7de628630cf4_51 x :=
  supported_iff check_7de628630cf4_51 x
example : tests check_7de628630cf4_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47ccbc2a936c_22 : Rule := ⟨"47ccbc2a936c_22", .criminal, "构成犯罪的"⟩
theorem rule_47ccbc2a936c_22 (x : Evidence) :
    review check_47ccbc2a936c_22 x = .criminal ↔ supported check_47ccbc2a936c_22 x :=
  supported_iff check_47ccbc2a936c_22 x
example : tests check_47ccbc2a936c_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c61d0d66c1f_41 : Rule := ⟨"0c61d0d66c1f_41", .criminal, "构成犯罪的"⟩
theorem rule_0c61d0d66c1f_41 (x : Evidence) :
    review check_0c61d0d66c1f_41 x = .criminal ↔ supported check_0c61d0d66c1f_41 x :=
  supported_iff check_0c61d0d66c1f_41 x
example : tests check_0c61d0d66c1f_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98953e5f8e97_53 : Rule := ⟨"98953e5f8e97_53", .criminal, "构成犯罪的"⟩
theorem rule_98953e5f8e97_53 (x : Evidence) :
    review check_98953e5f8e97_53 x = .criminal ↔ supported check_98953e5f8e97_53 x :=
  supported_iff check_98953e5f8e97_53 x
example : tests check_98953e5f8e97_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
