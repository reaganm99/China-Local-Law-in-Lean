import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66a9e790836c_29 : Rule := ⟨"66a9e790836c_29", .criminal, "构成犯罪的"⟩
theorem rule_66a9e790836c_29 (x : Evidence) :
    review check_66a9e790836c_29 x = .criminal ↔ supported check_66a9e790836c_29 x :=
  supported_iff check_66a9e790836c_29 x
example : tests check_66a9e790836c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8db0bf5a8a17_37 : Rule := ⟨"8db0bf5a8a17_37", .criminal, "构成犯罪的"⟩
theorem rule_8db0bf5a8a17_37 (x : Evidence) :
    review check_8db0bf5a8a17_37 x = .criminal ↔ supported check_8db0bf5a8a17_37 x :=
  supported_iff check_8db0bf5a8a17_37 x
example : tests check_8db0bf5a8a17_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8db0bf5a8a17_39 : Rule := ⟨"8db0bf5a8a17_39", .criminal, "构成犯罪的"⟩
theorem rule_8db0bf5a8a17_39 (x : Evidence) :
    review check_8db0bf5a8a17_39 x = .criminal ↔ supported check_8db0bf5a8a17_39 x :=
  supported_iff check_8db0bf5a8a17_39 x
example : tests check_8db0bf5a8a17_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ba4a75d5e8c_27 : Rule := ⟨"0ba4a75d5e8c_27", .criminal, "构成犯罪的"⟩
theorem rule_0ba4a75d5e8c_27 (x : Evidence) :
    review check_0ba4a75d5e8c_27 x = .criminal ↔ supported check_0ba4a75d5e8c_27 x :=
  supported_iff check_0ba4a75d5e8c_27 x
example : tests check_0ba4a75d5e8c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ba4a75d5e8c_28 : Rule := ⟨"0ba4a75d5e8c_28", .criminal, "构成犯罪的"⟩
theorem rule_0ba4a75d5e8c_28 (x : Evidence) :
    review check_0ba4a75d5e8c_28 x = .criminal ↔ supported check_0ba4a75d5e8c_28 x :=
  supported_iff check_0ba4a75d5e8c_28 x
example : tests check_0ba4a75d5e8c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ba4a75d5e8c_34 : Rule := ⟨"0ba4a75d5e8c_34", .criminal, "构成犯罪的"⟩
theorem rule_0ba4a75d5e8c_34 (x : Evidence) :
    review check_0ba4a75d5e8c_34 x = .criminal ↔ supported check_0ba4a75d5e8c_34 x :=
  supported_iff check_0ba4a75d5e8c_34 x
example : tests check_0ba4a75d5e8c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ba4a75d5e8c_35 : Rule := ⟨"0ba4a75d5e8c_35", .criminal, "构成犯罪的"⟩
theorem rule_0ba4a75d5e8c_35 (x : Evidence) :
    review check_0ba4a75d5e8c_35 x = .criminal ↔ supported check_0ba4a75d5e8c_35 x :=
  supported_iff check_0ba4a75d5e8c_35 x
example : tests check_0ba4a75d5e8c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0158d0e7f7b_47 : Rule := ⟨"e0158d0e7f7b_47", .criminal, "构成犯罪的"⟩
theorem rule_e0158d0e7f7b_47 (x : Evidence) :
    review check_e0158d0e7f7b_47 x = .criminal ↔ supported check_e0158d0e7f7b_47 x :=
  supported_iff check_e0158d0e7f7b_47 x
example : tests check_e0158d0e7f7b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_e0158d0e7f7b_50 : Rule := ⟨"e0158d0e7f7b_50", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_e0158d0e7f7b_50 (x : Evidence) :
    review check_e0158d0e7f7b_50 x = .follow ↔ supported check_e0158d0e7f7b_50 x :=
  supported_iff check_e0158d0e7f7b_50 x
example : tests check_e0158d0e7f7b_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94c6a4fb732b_34 : Rule := ⟨"94c6a4fb732b_34", .criminal, "构成犯罪的"⟩
theorem rule_94c6a4fb732b_34 (x : Evidence) :
    review check_94c6a4fb732b_34 x = .criminal ↔ supported check_94c6a4fb732b_34 x :=
  supported_iff check_94c6a4fb732b_34 x
example : tests check_94c6a4fb732b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59a511bca632_32 : Rule := ⟨"59a511bca632_32", .criminal, "构成犯罪的"⟩
theorem rule_59a511bca632_32 (x : Evidence) :
    review check_59a511bca632_32 x = .criminal ↔ supported check_59a511bca632_32 x :=
  supported_iff check_59a511bca632_32 x
example : tests check_59a511bca632_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f5246af47fb_24 : Rule := ⟨"0f5246af47fb_24", .criminal, "构成犯罪的"⟩
theorem rule_0f5246af47fb_24 (x : Evidence) :
    review check_0f5246af47fb_24 x = .criminal ↔ supported check_0f5246af47fb_24 x :=
  supported_iff check_0f5246af47fb_24 x
example : tests check_0f5246af47fb_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f96a3e24ac96_31 : Rule := ⟨"f96a3e24ac96_31", .criminal, "构成犯罪的"⟩
theorem rule_f96a3e24ac96_31 (x : Evidence) :
    review check_f96a3e24ac96_31 x = .criminal ↔ supported check_f96a3e24ac96_31 x :=
  supported_iff check_f96a3e24ac96_31 x
example : tests check_f96a3e24ac96_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f8c9d6542a0_40 : Rule := ⟨"7f8c9d6542a0_40", .criminal, "构成犯罪的"⟩
theorem rule_7f8c9d6542a0_40 (x : Evidence) :
    review check_7f8c9d6542a0_40 x = .criminal ↔ supported check_7f8c9d6542a0_40 x :=
  supported_iff check_7f8c9d6542a0_40 x
example : tests check_7f8c9d6542a0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f8c9d6542a0_41 : Rule := ⟨"7f8c9d6542a0_41", .criminal, "构成犯罪的"⟩
theorem rule_7f8c9d6542a0_41 (x : Evidence) :
    review check_7f8c9d6542a0_41 x = .criminal ↔ supported check_7f8c9d6542a0_41 x :=
  supported_iff check_7f8c9d6542a0_41 x
example : tests check_7f8c9d6542a0_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cffaca70271_40 : Rule := ⟨"0cffaca70271_40", .criminal, "构成犯罪的"⟩
theorem rule_0cffaca70271_40 (x : Evidence) :
    review check_0cffaca70271_40 x = .criminal ↔ supported check_0cffaca70271_40 x :=
  supported_iff check_0cffaca70271_40 x
example : tests check_0cffaca70271_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cffaca70271_44 : Rule := ⟨"0cffaca70271_44", .criminal, "构成犯罪的"⟩
theorem rule_0cffaca70271_44 (x : Evidence) :
    review check_0cffaca70271_44 x = .criminal ↔ supported check_0cffaca70271_44 x :=
  supported_iff check_0cffaca70271_44 x
example : tests check_0cffaca70271_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cffaca70271_45 : Rule := ⟨"0cffaca70271_45", .criminal, "构成犯罪的"⟩
theorem rule_0cffaca70271_45 (x : Evidence) :
    review check_0cffaca70271_45 x = .criminal ↔ supported check_0cffaca70271_45 x :=
  supported_iff check_0cffaca70271_45 x
example : tests check_0cffaca70271_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第七十一条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_dbcf27b4b922_71 : Rule := ⟨"dbcf27b4b922_71", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_dbcf27b4b922_71 (x : Evidence) :
    review check_dbcf27b4b922_71 x = .follow ↔ supported check_dbcf27b4b922_71 x :=
  supported_iff check_dbcf27b4b922_71 x
example : tests check_dbcf27b4b922_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84dfb87b5f1a_46 : Rule := ⟨"84dfb87b5f1a_46", .criminal, "构成犯罪的"⟩
theorem rule_84dfb87b5f1a_46 (x : Evidence) :
    review check_84dfb87b5f1a_46 x = .criminal ↔ supported check_84dfb87b5f1a_46 x :=
  supported_iff check_84dfb87b5f1a_46 x
example : tests check_84dfb87b5f1a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a5747c9611a_49 : Rule := ⟨"7a5747c9611a_49", .criminal, "构成犯罪的"⟩
theorem rule_7a5747c9611a_49 (x : Evidence) :
    review check_7a5747c9611a_49 x = .criminal ↔ supported check_7a5747c9611a_49 x :=
  supported_iff check_7a5747c9611a_49 x
example : tests check_7a5747c9611a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a5747c9611a_51 : Rule := ⟨"7a5747c9611a_51", .criminal, "构成犯罪的"⟩
theorem rule_7a5747c9611a_51 (x : Evidence) :
    review check_7a5747c9611a_51 x = .criminal ↔ supported check_7a5747c9611a_51 x :=
  supported_iff check_7a5747c9611a_51 x
example : tests check_7a5747c9611a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_063ba18f75c9_38 : Rule := ⟨"063ba18f75c9_38", .criminal, "构成犯罪的"⟩
theorem rule_063ba18f75c9_38 (x : Evidence) :
    review check_063ba18f75c9_38 x = .criminal ↔ supported check_063ba18f75c9_38 x :=
  supported_iff check_063ba18f75c9_38 x
example : tests check_063ba18f75c9_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e153af2ce67c_38 : Rule := ⟨"e153af2ce67c_38", .criminal, "构成犯罪的"⟩
theorem rule_e153af2ce67c_38 (x : Evidence) :
    review check_e153af2ce67c_38 x = .criminal ↔ supported check_e153af2ce67c_38 x :=
  supported_iff check_e153af2ce67c_38 x
example : tests check_e153af2ce67c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e153af2ce67c_43 : Rule := ⟨"e153af2ce67c_43", .criminal, "构成犯罪的"⟩
theorem rule_e153af2ce67c_43 (x : Evidence) :
    review check_e153af2ce67c_43 x = .criminal ↔ supported check_e153af2ce67c_43 x :=
  supported_iff check_e153af2ce67c_43 x
example : tests check_e153af2ce67c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f94b97ff836f_26 : Rule := ⟨"f94b97ff836f_26", .criminal, "构成犯罪的"⟩
theorem rule_f94b97ff836f_26 (x : Evidence) :
    review check_f94b97ff836f_26 x = .criminal ↔ supported check_f94b97ff836f_26 x :=
  supported_iff check_f94b97ff836f_26 x
example : tests check_f94b97ff836f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3da02191aee0_40 : Rule := ⟨"3da02191aee0_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3da02191aee0_40 (x : Evidence) :
    review check_3da02191aee0_40 x = .follow ↔ supported check_3da02191aee0_40 x :=
  supported_iff check_3da02191aee0_40 x
example : tests check_3da02191aee0_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3da02191aee0_41 : Rule := ⟨"3da02191aee0_41", .criminal, "构成犯罪的"⟩
theorem rule_3da02191aee0_41 (x : Evidence) :
    review check_3da02191aee0_41 x = .criminal ↔ supported check_3da02191aee0_41 x :=
  supported_iff check_3da02191aee0_41 x
example : tests check_3da02191aee0_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_e2cb45fe740c_51 : Rule := ⟨"e2cb45fe740c_51", .regulations, "违反本条例规定的其他行为，法律、法规有规定的"⟩
theorem rule_e2cb45fe740c_51 (x : Evidence) :
    review check_e2cb45fe740c_51 x = .follow ↔ supported check_e2cb45fe740c_51 x :=
  supported_iff check_e2cb45fe740c_51 x
example : tests check_e2cb45fe740c_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78a7762085a8_39 : Rule := ⟨"78a7762085a8_39", .criminal, "构成犯罪的"⟩
theorem rule_78a7762085a8_39 (x : Evidence) :
    review check_78a7762085a8_39 x = .criminal ↔ supported check_78a7762085a8_39 x :=
  supported_iff check_78a7762085a8_39 x
example : tests check_78a7762085a8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98bcad48424e_28 : Rule := ⟨"98bcad48424e_28", .criminal, "构成犯罪的"⟩
theorem rule_98bcad48424e_28 (x : Evidence) :
    review check_98bcad48424e_28 x = .criminal ↔ supported check_98bcad48424e_28 x :=
  supported_iff check_98bcad48424e_28 x
example : tests check_98bcad48424e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98bcad48424e_32 : Rule := ⟨"98bcad48424e_32", .criminal, "构成犯罪的"⟩
theorem rule_98bcad48424e_32 (x : Evidence) :
    review check_98bcad48424e_32 x = .criminal ↔ supported check_98bcad48424e_32 x :=
  supported_iff check_98bcad48424e_32 x
example : tests check_98bcad48424e_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5daa6db1bd0f_23 : Rule := ⟨"5daa6db1bd0f_23", .criminal, "构成犯罪的"⟩
theorem rule_5daa6db1bd0f_23 (x : Evidence) :
    review check_5daa6db1bd0f_23 x = .criminal ↔ supported check_5daa6db1bd0f_23 x :=
  supported_iff check_5daa6db1bd0f_23 x
example : tests check_5daa6db1bd0f_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_013ccef456ad_41 : Rule := ⟨"013ccef456ad_41", .criminal, "构成犯罪的"⟩
theorem rule_013ccef456ad_41 (x : Evidence) :
    review check_013ccef456ad_41 x = .criminal ↔ supported check_013ccef456ad_41 x :=
  supported_iff check_013ccef456ad_41 x
example : tests check_013ccef456ad_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_013ccef456ad_44 : Rule := ⟨"013ccef456ad_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_013ccef456ad_44 (x : Evidence) :
    review check_013ccef456ad_44 x = .follow ↔ supported check_013ccef456ad_44 x :=
  supported_iff check_013ccef456ad_44 x
example : tests check_013ccef456ad_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60583ffdd8c4_39 : Rule := ⟨"60583ffdd8c4_39", .criminal, "构成犯罪的"⟩
theorem rule_60583ffdd8c4_39 (x : Evidence) :
    review check_60583ffdd8c4_39 x = .criminal ↔ supported check_60583ffdd8c4_39 x :=
  supported_iff check_60583ffdd8c4_39 x
example : tests check_60583ffdd8c4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60583ffdd8c4_41 : Rule := ⟨"60583ffdd8c4_41", .criminal, "构成犯罪的"⟩
theorem rule_60583ffdd8c4_41 (x : Evidence) :
    review check_60583ffdd8c4_41 x = .criminal ↔ supported check_60583ffdd8c4_41 x :=
  supported_iff check_60583ffdd8c4_41 x
example : tests check_60583ffdd8c4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec6f9c60497f_33 : Rule := ⟨"ec6f9c60497f_33", .criminal, "构成犯罪的"⟩
theorem rule_ec6f9c60497f_33 (x : Evidence) :
    review check_ec6f9c60497f_33 x = .criminal ↔ supported check_ec6f9c60497f_33 x :=
  supported_iff check_ec6f9c60497f_33 x
example : tests check_ec6f9c60497f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec6f9c60497f_34 : Rule := ⟨"ec6f9c60497f_34", .criminal, "构成犯罪的"⟩
theorem rule_ec6f9c60497f_34 (x : Evidence) :
    review check_ec6f9c60497f_34 x = .criminal ↔ supported check_ec6f9c60497f_34 x :=
  supported_iff check_ec6f9c60497f_34 x
example : tests check_ec6f9c60497f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d44156e580f_26 : Rule := ⟨"7d44156e580f_26", .criminal, "构成犯罪的"⟩
theorem rule_7d44156e580f_26 (x : Evidence) :
    review check_7d44156e580f_26 x = .criminal ↔ supported check_7d44156e580f_26 x :=
  supported_iff check_7d44156e580f_26 x
example : tests check_7d44156e580f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2599469c35d0_44 : Rule := ⟨"2599469c35d0_44", .criminal, "构成犯罪的"⟩
theorem rule_2599469c35d0_44 (x : Evidence) :
    review check_2599469c35d0_44 x = .criminal ↔ supported check_2599469c35d0_44 x :=
  supported_iff check_2599469c35d0_44 x
example : tests check_2599469c35d0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2599469c35d0_45 : Rule := ⟨"2599469c35d0_45", .criminal, "构成犯罪的"⟩
theorem rule_2599469c35d0_45 (x : Evidence) :
    review check_2599469c35d0_45 x = .criminal ↔ supported check_2599469c35d0_45 x :=
  supported_iff check_2599469c35d0_45 x
example : tests check_2599469c35d0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_289c28b8adbc_62 : Rule := ⟨"289c28b8adbc_62", .criminal, "构成犯罪的"⟩
theorem rule_289c28b8adbc_62 (x : Evidence) :
    review check_289c28b8adbc_62 x = .criminal ↔ supported check_289c28b8adbc_62 x :=
  supported_iff check_289c28b8adbc_62 x
example : tests check_289c28b8adbc_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_289c28b8adbc_63 : Rule := ⟨"289c28b8adbc_63", .criminal, "构成犯罪的"⟩
theorem rule_289c28b8adbc_63 (x : Evidence) :
    review check_289c28b8adbc_63 x = .criminal ↔ supported check_289c28b8adbc_63 x :=
  supported_iff check_289c28b8adbc_63 x
example : tests check_289c28b8adbc_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_3721f41a2614_31 : Rule := ⟨"3721f41a2614_31", .criminal, "构成犯罪的"⟩
theorem rule_3721f41a2614_31 (x : Evidence) :
    review check_3721f41a2614_31 x = .criminal ↔ supported check_3721f41a2614_31 x :=
  supported_iff check_3721f41a2614_31 x
example : tests check_3721f41a2614_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb51bd8a8dac_52 : Rule := ⟨"eb51bd8a8dac_52", .criminal, "构成犯罪的"⟩
theorem rule_eb51bd8a8dac_52 (x : Evidence) :
    review check_eb51bd8a8dac_52 x = .criminal ↔ supported check_eb51bd8a8dac_52 x :=
  supported_iff check_eb51bd8a8dac_52 x
example : tests check_eb51bd8a8dac_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb51bd8a8dac_53 : Rule := ⟨"eb51bd8a8dac_53", .criminal, "构成犯罪的"⟩
theorem rule_eb51bd8a8dac_53 (x : Evidence) :
    review check_eb51bd8a8dac_53 x = .criminal ↔ supported check_eb51bd8a8dac_53 x :=
  supported_iff check_eb51bd8a8dac_53 x
example : tests check_eb51bd8a8dac_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb51bd8a8dac_54 : Rule := ⟨"eb51bd8a8dac_54", .criminal, "构成犯罪的"⟩
theorem rule_eb51bd8a8dac_54 (x : Evidence) :
    review check_eb51bd8a8dac_54 x = .criminal ↔ supported check_eb51bd8a8dac_54 x :=
  supported_iff check_eb51bd8a8dac_54 x
example : tests check_eb51bd8a8dac_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de6d0d43c97f_43 : Rule := ⟨"de6d0d43c97f_43", .criminal, "构成犯罪的"⟩
theorem rule_de6d0d43c97f_43 (x : Evidence) :
    review check_de6d0d43c97f_43 x = .criminal ↔ supported check_de6d0d43c97f_43 x :=
  supported_iff check_de6d0d43c97f_43 x
example : tests check_de6d0d43c97f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_169c35ea7c19_45 : Rule := ⟨"169c35ea7c19_45", .criminal, "构成犯罪的"⟩
theorem rule_169c35ea7c19_45 (x : Evidence) :
    review check_169c35ea7c19_45 x = .criminal ↔ supported check_169c35ea7c19_45 x :=
  supported_iff check_169c35ea7c19_45 x
example : tests check_169c35ea7c19_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_169c35ea7c19_48 : Rule := ⟨"169c35ea7c19_48", .criminal, "构成犯罪的"⟩
theorem rule_169c35ea7c19_48 (x : Evidence) :
    review check_169c35ea7c19_48 x = .criminal ↔ supported check_169c35ea7c19_48 x :=
  supported_iff check_169c35ea7c19_48 x
example : tests check_169c35ea7c19_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_224995b3831f_22 : Rule := ⟨"224995b3831f_22", .criminal, "构成犯罪的"⟩
theorem rule_224995b3831f_22 (x : Evidence) :
    review check_224995b3831f_22 x = .criminal ↔ supported check_224995b3831f_22 x :=
  supported_iff check_224995b3831f_22 x
example : tests check_224995b3831f_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0d599cdc0152_37 : Rule := ⟨"0d599cdc0152_37", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0d599cdc0152_37 (x : Evidence) :
    review check_0d599cdc0152_37 x = .follow ↔ supported check_0d599cdc0152_37 x :=
  supported_iff check_0d599cdc0152_37 x
example : tests check_0d599cdc0152_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d599cdc0152_39 : Rule := ⟨"0d599cdc0152_39", .criminal, "构成犯罪的"⟩
theorem rule_0d599cdc0152_39 (x : Evidence) :
    review check_0d599cdc0152_39 x = .criminal ↔ supported check_0d599cdc0152_39 x :=
  supported_iff check_0d599cdc0152_39 x
example : tests check_0d599cdc0152_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7728ff36266a_28 : Rule := ⟨"7728ff36266a_28", .criminal, "构成犯罪的"⟩
theorem rule_7728ff36266a_28 (x : Evidence) :
    review check_7728ff36266a_28 x = .criminal ↔ supported check_7728ff36266a_28 x :=
  supported_iff check_7728ff36266a_28 x
example : tests check_7728ff36266a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_7728ff36266a_29 : Rule := ⟨"7728ff36266a_29", .regulations, "违反本条例规定的其他行为，法律、法规有规定的"⟩
theorem rule_7728ff36266a_29 (x : Evidence) :
    review check_7728ff36266a_29 x = .follow ↔ supported check_7728ff36266a_29 x :=
  supported_iff check_7728ff36266a_29 x
example : tests check_7728ff36266a_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e78d0a27883_48 : Rule := ⟨"1e78d0a27883_48", .criminal, "构成犯罪的"⟩
theorem rule_1e78d0a27883_48 (x : Evidence) :
    review check_1e78d0a27883_48 x = .criminal ↔ supported check_1e78d0a27883_48 x :=
  supported_iff check_1e78d0a27883_48 x
example : tests check_1e78d0a27883_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5fb545428a6_23 : Rule := ⟨"d5fb545428a6_23", .criminal, "构成犯罪的"⟩
theorem rule_d5fb545428a6_23 (x : Evidence) :
    review check_d5fb545428a6_23 x = .criminal ↔ supported check_d5fb545428a6_23 x :=
  supported_iff check_d5fb545428a6_23 x
example : tests check_d5fb545428a6_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a1f5f75a109_28 : Rule := ⟨"2a1f5f75a109_28", .criminal, "构成犯罪的"⟩
theorem rule_2a1f5f75a109_28 (x : Evidence) :
    review check_2a1f5f75a109_28 x = .criminal ↔ supported check_2a1f5f75a109_28 x :=
  supported_iff check_2a1f5f75a109_28 x
example : tests check_2a1f5f75a109_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d16edf810fe1_32 : Rule := ⟨"d16edf810fe1_32", .criminal, "构成犯罪的"⟩
theorem rule_d16edf810fe1_32 (x : Evidence) :
    review check_d16edf810fe1_32 x = .criminal ↔ supported check_d16edf810fe1_32 x :=
  supported_iff check_d16edf810fe1_32 x
example : tests check_d16edf810fe1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_05f6355fd45e_41 : Rule := ⟨"05f6355fd45e_41", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_05f6355fd45e_41 (x : Evidence) :
    review check_05f6355fd45e_41 x = .follow ↔ supported check_05f6355fd45e_41 x :=
  supported_iff check_05f6355fd45e_41 x
example : tests check_05f6355fd45e_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_05f6355fd45e_66 : Rule := ⟨"05f6355fd45e_66", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_05f6355fd45e_66 (x : Evidence) :
    review check_05f6355fd45e_66 x = .follow ↔ supported check_05f6355fd45e_66 x :=
  supported_iff check_05f6355fd45e_66 x
example : tests check_05f6355fd45e_66 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_ab2f3d2a2ddd_59 : Rule := ⟨"ab2f3d2a2ddd_59", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_ab2f3d2a2ddd_59 (x : Evidence) :
    review check_ab2f3d2a2ddd_59 x = .follow ↔ supported check_ab2f3d2a2ddd_59 x :=
  supported_iff check_ab2f3d2a2ddd_59 x
example : tests check_ab2f3d2a2ddd_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d100e2576239_27 : Rule := ⟨"d100e2576239_27", .criminal, "构成犯罪的"⟩
theorem rule_d100e2576239_27 (x : Evidence) :
    review check_d100e2576239_27 x = .criminal ↔ supported check_d100e2576239_27 x :=
  supported_iff check_d100e2576239_27 x
example : tests check_d100e2576239_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edc736bcaab6_24 : Rule := ⟨"edc736bcaab6_24", .criminal, "构成犯罪的"⟩
theorem rule_edc736bcaab6_24 (x : Evidence) :
    review check_edc736bcaab6_24 x = .criminal ↔ supported check_edc736bcaab6_24 x :=
  supported_iff check_edc736bcaab6_24 x
example : tests check_edc736bcaab6_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e38c14fe24de_23 : Rule := ⟨"e38c14fe24de_23", .criminal, "构成犯罪的"⟩
theorem rule_e38c14fe24de_23 (x : Evidence) :
    review check_e38c14fe24de_23 x = .criminal ↔ supported check_e38c14fe24de_23 x :=
  supported_iff check_e38c14fe24de_23 x
example : tests check_e38c14fe24de_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_bba0e05a6b9b_42 : Rule := ⟨"bba0e05a6b9b_42", .criminal, "构成犯罪的"⟩
theorem rule_bba0e05a6b9b_42 (x : Evidence) :
    review check_bba0e05a6b9b_42 x = .criminal ↔ supported check_bba0e05a6b9b_42 x :=
  supported_iff check_bba0e05a6b9b_42 x
example : tests check_bba0e05a6b9b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b2ce50a859b_39 : Rule := ⟨"0b2ce50a859b_39", .criminal, "构成犯罪的"⟩
theorem rule_0b2ce50a859b_39 (x : Evidence) :
    review check_0b2ce50a859b_39 x = .criminal ↔ supported check_0b2ce50a859b_39 x :=
  supported_iff check_0b2ce50a859b_39 x
example : tests check_0b2ce50a859b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68a1d5296313_27 : Rule := ⟨"68a1d5296313_27", .criminal, "构成犯罪的"⟩
theorem rule_68a1d5296313_27 (x : Evidence) :
    review check_68a1d5296313_27 x = .criminal ↔ supported check_68a1d5296313_27 x :=
  supported_iff check_68a1d5296313_27 x
example : tests check_68a1d5296313_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9db4b5cfef9b_19 : Rule := ⟨"9db4b5cfef9b_19", .criminal, "构成犯罪的"⟩
theorem rule_9db4b5cfef9b_19 (x : Evidence) :
    review check_9db4b5cfef9b_19 x = .criminal ↔ supported check_9db4b5cfef9b_19 x :=
  supported_iff check_9db4b5cfef9b_19 x
example : tests check_9db4b5cfef9b_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29ddc9b31494_44 : Rule := ⟨"29ddc9b31494_44", .criminal, "构成犯罪的"⟩
theorem rule_29ddc9b31494_44 (x : Evidence) :
    review check_29ddc9b31494_44 x = .criminal ↔ supported check_29ddc9b31494_44 x :=
  supported_iff check_29ddc9b31494_44 x
example : tests check_29ddc9b31494_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8a63c1ff232_50 : Rule := ⟨"f8a63c1ff232_50", .criminal, "构成犯罪的"⟩
theorem rule_f8a63c1ff232_50 (x : Evidence) :
    review check_f8a63c1ff232_50 x = .criminal ↔ supported check_f8a63c1ff232_50 x :=
  supported_iff check_f8a63c1ff232_50 x
example : tests check_f8a63c1ff232_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_97b28c9ae061_57 : Rule := ⟨"97b28c9ae061_57", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_97b28c9ae061_57 (x : Evidence) :
    review check_97b28c9ae061_57 x = .follow ↔ supported check_97b28c9ae061_57 x :=
  supported_iff check_97b28c9ae061_57 x
example : tests check_97b28c9ae061_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2f23ad7f1a9c_55 : Rule := ⟨"2f23ad7f1a9c_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2f23ad7f1a9c_55 (x : Evidence) :
    review check_2f23ad7f1a9c_55 x = .follow ↔ supported check_2f23ad7f1a9c_55 x :=
  supported_iff check_2f23ad7f1a9c_55 x
example : tests check_2f23ad7f1a9c_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4e4c62831a2_42 : Rule := ⟨"e4e4c62831a2_42", .criminal, "构成犯罪的"⟩
theorem rule_e4e4c62831a2_42 (x : Evidence) :
    review check_e4e4c62831a2_42 x = .criminal ↔ supported check_e4e4c62831a2_42 x :=
  supported_iff check_e4e4c62831a2_42 x
example : tests check_e4e4c62831a2_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_e4e4c62831a2_44 : Rule := ⟨"e4e4c62831a2_44", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_e4e4c62831a2_44 (x : Evidence) :
    review check_e4e4c62831a2_44 x = .follow ↔ supported check_e4e4c62831a2_44 x :=
  supported_iff check_e4e4c62831a2_44 x
example : tests check_e4e4c62831a2_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18edefbcb7cf_27 : Rule := ⟨"18edefbcb7cf_27", .criminal, "构成犯罪的"⟩
theorem rule_18edefbcb7cf_27 (x : Evidence) :
    review check_18edefbcb7cf_27 x = .criminal ↔ supported check_18edefbcb7cf_27 x :=
  supported_iff check_18edefbcb7cf_27 x
example : tests check_18edefbcb7cf_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18edefbcb7cf_28 : Rule := ⟨"18edefbcb7cf_28", .criminal, "构成犯罪的"⟩
theorem rule_18edefbcb7cf_28 (x : Evidence) :
    review check_18edefbcb7cf_28 x = .criminal ↔ supported check_18edefbcb7cf_28 x :=
  supported_iff check_18edefbcb7cf_28 x
example : tests check_18edefbcb7cf_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_793b1d32662b_21 : Rule := ⟨"793b1d32662b_21", .criminal, "构成犯罪的"⟩
theorem rule_793b1d32662b_21 (x : Evidence) :
    review check_793b1d32662b_21 x = .criminal ↔ supported check_793b1d32662b_21 x :=
  supported_iff check_793b1d32662b_21 x
example : tests check_793b1d32662b_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_793b1d32662b_23 : Rule := ⟨"793b1d32662b_23", .criminal, "构成犯罪的"⟩
theorem rule_793b1d32662b_23 (x : Evidence) :
    review check_793b1d32662b_23 x = .criminal ↔ supported check_793b1d32662b_23 x :=
  supported_iff check_793b1d32662b_23 x
example : tests check_793b1d32662b_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十五条（节选）　违反本办法规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_8db231baf677_45 : Rule := ⟨"8db231baf677_45", .regulations, "违反本办法规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_8db231baf677_45 (x : Evidence) :
    review check_8db231baf677_45 x = .follow ↔ supported check_8db231baf677_45 x :=
  supported_iff check_8db231baf677_45 x
example : tests check_8db231baf677_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_422f3b11db0d_38 : Rule := ⟨"422f3b11db0d_38", .criminal, "构成犯罪的"⟩
theorem rule_422f3b11db0d_38 (x : Evidence) :
    review check_422f3b11db0d_38 x = .criminal ↔ supported check_422f3b11db0d_38 x :=
  supported_iff check_422f3b11db0d_38 x
example : tests check_422f3b11db0d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de55a09ceed6_25 : Rule := ⟨"de55a09ceed6_25", .criminal, "构成犯罪的"⟩
theorem rule_de55a09ceed6_25 (x : Evidence) :
    review check_de55a09ceed6_25 x = .criminal ↔ supported check_de55a09ceed6_25 x :=
  supported_iff check_de55a09ceed6_25 x
example : tests check_de55a09ceed6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56303d26da9f_49 : Rule := ⟨"56303d26da9f_49", .criminal, "构成犯罪的"⟩
theorem rule_56303d26da9f_49 (x : Evidence) :
    review check_56303d26da9f_49 x = .criminal ↔ supported check_56303d26da9f_49 x :=
  supported_iff check_56303d26da9f_49 x
example : tests check_56303d26da9f_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6470282491c_46 : Rule := ⟨"f6470282491c_46", .criminal, "构成犯罪的"⟩
theorem rule_f6470282491c_46 (x : Evidence) :
    review check_f6470282491c_46 x = .criminal ↔ supported check_f6470282491c_46 x :=
  supported_iff check_f6470282491c_46 x
example : tests check_f6470282491c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ce113956418_30 : Rule := ⟨"0ce113956418_30", .criminal, "构成犯罪的"⟩
theorem rule_0ce113956418_30 (x : Evidence) :
    review check_0ce113956418_30 x = .criminal ↔ supported check_0ce113956418_30 x :=
  supported_iff check_0ce113956418_30 x
example : tests check_0ce113956418_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69744c08ff10_40 : Rule := ⟨"69744c08ff10_40", .criminal, "构成犯罪的"⟩
theorem rule_69744c08ff10_40 (x : Evidence) :
    review check_69744c08ff10_40 x = .criminal ↔ supported check_69744c08ff10_40 x :=
  supported_iff check_69744c08ff10_40 x
example : tests check_69744c08ff10_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d0a85bb772f3_40 : Rule := ⟨"d0a85bb772f3_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d0a85bb772f3_40 (x : Evidence) :
    review check_d0a85bb772f3_40 x = .follow ↔ supported check_d0a85bb772f3_40 x :=
  supported_iff check_d0a85bb772f3_40 x
example : tests check_d0a85bb772f3_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8eb53944d164_23 : Rule := ⟨"8eb53944d164_23", .criminal, "构成犯罪的"⟩
theorem rule_8eb53944d164_23 (x : Evidence) :
    review check_8eb53944d164_23 x = .criminal ↔ supported check_8eb53944d164_23 x :=
  supported_iff check_8eb53944d164_23 x
example : tests check_8eb53944d164_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_729dd2e81900_32 : Rule := ⟨"729dd2e81900_32", .criminal, "构成犯罪的"⟩
theorem rule_729dd2e81900_32 (x : Evidence) :
    review check_729dd2e81900_32 x = .criminal ↔ supported check_729dd2e81900_32 x :=
  supported_iff check_729dd2e81900_32 x
example : tests check_729dd2e81900_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5ef6de54a6c4_2 : Rule := ⟨"5ef6de54a6c4_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_5ef6de54a6c4_2 (x : Evidence) :
    review check_5ef6de54a6c4_2 x = .follow ↔ supported check_5ef6de54a6c4_2 x :=
  supported_iff check_5ef6de54a6c4_2 x
example : tests check_5ef6de54a6c4_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ef6de54a6c4_42 : Rule := ⟨"5ef6de54a6c4_42", .criminal, "构成犯罪的"⟩
theorem rule_5ef6de54a6c4_42 (x : Evidence) :
    review check_5ef6de54a6c4_42 x = .criminal ↔ supported check_5ef6de54a6c4_42 x :=
  supported_iff check_5ef6de54a6c4_42 x
example : tests check_5ef6de54a6c4_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15849bb47fa9_42 : Rule := ⟨"15849bb47fa9_42", .criminal, "构成犯罪的"⟩
theorem rule_15849bb47fa9_42 (x : Evidence) :
    review check_15849bb47fa9_42 x = .criminal ↔ supported check_15849bb47fa9_42 x :=
  supported_iff check_15849bb47fa9_42 x
example : tests check_15849bb47fa9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15849bb47fa9_44 : Rule := ⟨"15849bb47fa9_44", .criminal, "构成犯罪的"⟩
theorem rule_15849bb47fa9_44 (x : Evidence) :
    review check_15849bb47fa9_44 x = .criminal ↔ supported check_15849bb47fa9_44 x :=
  supported_iff check_15849bb47fa9_44 x
example : tests check_15849bb47fa9_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f45621a6835_55 : Rule := ⟨"6f45621a6835_55", .criminal, "构成犯罪的"⟩
theorem rule_6f45621a6835_55 (x : Evidence) :
    review check_6f45621a6835_55 x = .criminal ↔ supported check_6f45621a6835_55 x :=
  supported_iff check_6f45621a6835_55 x
example : tests check_6f45621a6835_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_573adf6dec53_23 : Rule := ⟨"573adf6dec53_23", .criminal, "构成犯罪的"⟩
theorem rule_573adf6dec53_23 (x : Evidence) :
    review check_573adf6dec53_23 x = .criminal ↔ supported check_573adf6dec53_23 x :=
  supported_iff check_573adf6dec53_23 x
example : tests check_573adf6dec53_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b13c7f8c6f2_42 : Rule := ⟨"4b13c7f8c6f2_42", .criminal, "构成犯罪的"⟩
theorem rule_4b13c7f8c6f2_42 (x : Evidence) :
    review check_4b13c7f8c6f2_42 x = .criminal ↔ supported check_4b13c7f8c6f2_42 x :=
  supported_iff check_4b13c7f8c6f2_42 x
example : tests check_4b13c7f8c6f2_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b13c7f8c6f2_44 : Rule := ⟨"4b13c7f8c6f2_44", .criminal, "构成犯罪的"⟩
theorem rule_4b13c7f8c6f2_44 (x : Evidence) :
    review check_4b13c7f8c6f2_44 x = .criminal ↔ supported check_4b13c7f8c6f2_44 x :=
  supported_iff check_4b13c7f8c6f2_44 x
example : tests check_4b13c7f8c6f2_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1822cd00a144_28 : Rule := ⟨"1822cd00a144_28", .criminal, "构成犯罪的"⟩
theorem rule_1822cd00a144_28 (x : Evidence) :
    review check_1822cd00a144_28 x = .criminal ↔ supported check_1822cd00a144_28 x :=
  supported_iff check_1822cd00a144_28 x
example : tests check_1822cd00a144_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cf538d97d2c_43 : Rule := ⟨"4cf538d97d2c_43", .criminal, "构成犯罪的"⟩
theorem rule_4cf538d97d2c_43 (x : Evidence) :
    review check_4cf538d97d2c_43 x = .criminal ↔ supported check_4cf538d97d2c_43 x :=
  supported_iff check_4cf538d97d2c_43 x
example : tests check_4cf538d97d2c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_df51939f6279_37 : Rule := ⟨"df51939f6279_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_df51939f6279_37 (x : Evidence) :
    review check_df51939f6279_37 x = .follow ↔ supported check_df51939f6279_37 x :=
  supported_iff check_df51939f6279_37 x
example : tests check_df51939f6279_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_825220ef7a38_2 : Rule := ⟨"825220ef7a38_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_825220ef7a38_2 (x : Evidence) :
    review check_825220ef7a38_2 x = .follow ↔ supported check_825220ef7a38_2 x :=
  supported_iff check_825220ef7a38_2 x
example : tests check_825220ef7a38_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_825220ef7a38_70 : Rule := ⟨"825220ef7a38_70", .criminal, "构成犯罪的"⟩
theorem rule_825220ef7a38_70 (x : Evidence) :
    review check_825220ef7a38_70 x = .criminal ↔ supported check_825220ef7a38_70 x :=
  supported_iff check_825220ef7a38_70 x
example : tests check_825220ef7a38_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_825220ef7a38_71 : Rule := ⟨"825220ef7a38_71", .criminal, "构成犯罪的"⟩
theorem rule_825220ef7a38_71 (x : Evidence) :
    review check_825220ef7a38_71 x = .criminal ↔ supported check_825220ef7a38_71 x :=
  supported_iff check_825220ef7a38_71 x
example : tests check_825220ef7a38_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d5c6e2b6953_27 : Rule := ⟨"8d5c6e2b6953_27", .criminal, "构成犯罪的"⟩
theorem rule_8d5c6e2b6953_27 (x : Evidence) :
    review check_8d5c6e2b6953_27 x = .criminal ↔ supported check_8d5c6e2b6953_27 x :=
  supported_iff check_8d5c6e2b6953_27 x
example : tests check_8d5c6e2b6953_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b4b74dd4243_51 : Rule := ⟨"2b4b74dd4243_51", .criminal, "构成犯罪的"⟩
theorem rule_2b4b74dd4243_51 (x : Evidence) :
    review check_2b4b74dd4243_51 x = .criminal ↔ supported check_2b4b74dd4243_51 x :=
  supported_iff check_2b4b74dd4243_51 x
example : tests check_2b4b74dd4243_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b4b74dd4243_59 : Rule := ⟨"2b4b74dd4243_59", .criminal, "构成犯罪的"⟩
theorem rule_2b4b74dd4243_59 (x : Evidence) :
    review check_2b4b74dd4243_59 x = .criminal ↔ supported check_2b4b74dd4243_59 x :=
  supported_iff check_2b4b74dd4243_59 x
example : tests check_2b4b74dd4243_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b4b74dd4243_60 : Rule := ⟨"2b4b74dd4243_60", .criminal, "构成犯罪的"⟩
theorem rule_2b4b74dd4243_60 (x : Evidence) :
    review check_2b4b74dd4243_60 x = .criminal ↔ supported check_2b4b74dd4243_60 x :=
  supported_iff check_2b4b74dd4243_60 x
example : tests check_2b4b74dd4243_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7de1530649c5_44 : Rule := ⟨"7de1530649c5_44", .criminal, "构成犯罪的"⟩
theorem rule_7de1530649c5_44 (x : Evidence) :
    review check_7de1530649c5_44 x = .criminal ↔ supported check_7de1530649c5_44 x :=
  supported_iff check_7de1530649c5_44 x
example : tests check_7de1530649c5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aeea00442006_36 : Rule := ⟨"aeea00442006_36", .criminal, "构成犯罪的"⟩
theorem rule_aeea00442006_36 (x : Evidence) :
    review check_aeea00442006_36 x = .criminal ↔ supported check_aeea00442006_36 x :=
  supported_iff check_aeea00442006_36 x
example : tests check_aeea00442006_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_ca9129c41251_2 : Rule := ⟨"ca9129c41251_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_ca9129c41251_2 (x : Evidence) :
    review check_ca9129c41251_2 x = .follow ↔ supported check_ca9129c41251_2 x :=
  supported_iff check_ca9129c41251_2 x
example : tests check_ca9129c41251_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca9129c41251_71 : Rule := ⟨"ca9129c41251_71", .criminal, "构成犯罪的"⟩
theorem rule_ca9129c41251_71 (x : Evidence) :
    review check_ca9129c41251_71 x = .criminal ↔ supported check_ca9129c41251_71 x :=
  supported_iff check_ca9129c41251_71 x
example : tests check_ca9129c41251_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca9129c41251_72 : Rule := ⟨"ca9129c41251_72", .criminal, "构成犯罪的"⟩
theorem rule_ca9129c41251_72 (x : Evidence) :
    review check_ca9129c41251_72 x = .criminal ↔ supported check_ca9129c41251_72 x :=
  supported_iff check_ca9129c41251_72 x
example : tests check_ca9129c41251_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ca9129c41251_73 : Rule := ⟨"ca9129c41251_73", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ca9129c41251_73 (x : Evidence) :
    review check_ca9129c41251_73 x = .follow ↔ supported check_ca9129c41251_73 x :=
  supported_iff check_ca9129c41251_73 x
example : tests check_ca9129c41251_73 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd7f344690f6_23 : Rule := ⟨"bd7f344690f6_23", .criminal, "构成犯罪的"⟩
theorem rule_bd7f344690f6_23 (x : Evidence) :
    review check_bd7f344690f6_23 x = .criminal ↔ supported check_bd7f344690f6_23 x :=
  supported_iff check_bd7f344690f6_23 x
example : tests check_bd7f344690f6_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bd7f344690f6_24 : Rule := ⟨"bd7f344690f6_24", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bd7f344690f6_24 (x : Evidence) :
    review check_bd7f344690f6_24 x = .follow ↔ supported check_bd7f344690f6_24 x :=
  supported_iff check_bd7f344690f6_24 x
example : tests check_bd7f344690f6_24 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e3bf129cc3b_44 : Rule := ⟨"9e3bf129cc3b_44", .criminal, "构成犯罪的"⟩
theorem rule_9e3bf129cc3b_44 (x : Evidence) :
    review check_9e3bf129cc3b_44 x = .criminal ↔ supported check_9e3bf129cc3b_44 x :=
  supported_iff check_9e3bf129cc3b_44 x
example : tests check_9e3bf129cc3b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_3987c82b6028_2 : Rule := ⟨"3987c82b6028_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_3987c82b6028_2 (x : Evidence) :
    review check_3987c82b6028_2 x = .follow ↔ supported check_3987c82b6028_2 x :=
  supported_iff check_3987c82b6028_2 x
example : tests check_3987c82b6028_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3987c82b6028_70 : Rule := ⟨"3987c82b6028_70", .criminal, "构成犯罪的"⟩
theorem rule_3987c82b6028_70 (x : Evidence) :
    review check_3987c82b6028_70 x = .criminal ↔ supported check_3987c82b6028_70 x :=
  supported_iff check_3987c82b6028_70 x
example : tests check_3987c82b6028_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3987c82b6028_71 : Rule := ⟨"3987c82b6028_71", .criminal, "构成犯罪的"⟩
theorem rule_3987c82b6028_71 (x : Evidence) :
    review check_3987c82b6028_71 x = .criminal ↔ supported check_3987c82b6028_71 x :=
  supported_iff check_3987c82b6028_71 x
example : tests check_3987c82b6028_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3987c82b6028_72 : Rule := ⟨"3987c82b6028_72", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3987c82b6028_72 (x : Evidence) :
    review check_3987c82b6028_72 x = .follow ↔ supported check_3987c82b6028_72 x :=
  supported_iff check_3987c82b6028_72 x
example : tests check_3987c82b6028_72 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b940776861cd_33 : Rule := ⟨"b940776861cd_33", .criminal, "构成犯罪的"⟩
theorem rule_b940776861cd_33 (x : Evidence) :
    review check_b940776861cd_33 x = .criminal ↔ supported check_b940776861cd_33 x :=
  supported_iff check_b940776861cd_33 x
example : tests check_b940776861cd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14a00067ac08_13 : Rule := ⟨"14a00067ac08_13", .criminal, "构成犯罪的"⟩
theorem rule_14a00067ac08_13 (x : Evidence) :
    review check_14a00067ac08_13 x = .criminal ↔ supported check_14a00067ac08_13 x :=
  supported_iff check_14a00067ac08_13 x
example : tests check_14a00067ac08_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14a00067ac08_16 : Rule := ⟨"14a00067ac08_16", .criminal, "构成犯罪的"⟩
theorem rule_14a00067ac08_16 (x : Evidence) :
    review check_14a00067ac08_16 x = .criminal ↔ supported check_14a00067ac08_16 x :=
  supported_iff check_14a00067ac08_16 x
example : tests check_14a00067ac08_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14a00067ac08_17 : Rule := ⟨"14a00067ac08_17", .criminal, "构成犯罪的"⟩
theorem rule_14a00067ac08_17 (x : Evidence) :
    review check_14a00067ac08_17 x = .criminal ↔ supported check_14a00067ac08_17 x :=
  supported_iff check_14a00067ac08_17 x
example : tests check_14a00067ac08_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14a00067ac08_18 : Rule := ⟨"14a00067ac08_18", .criminal, "构成犯罪的"⟩
theorem rule_14a00067ac08_18 (x : Evidence) :
    review check_14a00067ac08_18 x = .criminal ↔ supported check_14a00067ac08_18 x :=
  supported_iff check_14a00067ac08_18 x
example : tests check_14a00067ac08_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_771023c484ae_56 : Rule := ⟨"771023c484ae_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_771023c484ae_56 (x : Evidence) :
    review check_771023c484ae_56 x = .follow ↔ supported check_771023c484ae_56 x :=
  supported_iff check_771023c484ae_56 x
example : tests check_771023c484ae_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_771023c484ae_57 : Rule := ⟨"771023c484ae_57", .criminal, "构成犯罪的"⟩
theorem rule_771023c484ae_57 (x : Evidence) :
    review check_771023c484ae_57 x = .criminal ↔ supported check_771023c484ae_57 x :=
  supported_iff check_771023c484ae_57 x
example : tests check_771023c484ae_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92400f06f3dc_35 : Rule := ⟨"92400f06f3dc_35", .criminal, "构成犯罪的"⟩
theorem rule_92400f06f3dc_35 (x : Evidence) :
    review check_92400f06f3dc_35 x = .criminal ↔ supported check_92400f06f3dc_35 x :=
  supported_iff check_92400f06f3dc_35 x
example : tests check_92400f06f3dc_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_329dec0875f5_46 : Rule := ⟨"329dec0875f5_46", .criminal, "构成犯罪的"⟩
theorem rule_329dec0875f5_46 (x : Evidence) :
    review check_329dec0875f5_46 x = .criminal ↔ supported check_329dec0875f5_46 x :=
  supported_iff check_329dec0875f5_46 x
example : tests check_329dec0875f5_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4491ad461c80_34 : Rule := ⟨"4491ad461c80_34", .criminal, "构成犯罪的"⟩
theorem rule_4491ad461c80_34 (x : Evidence) :
    review check_4491ad461c80_34 x = .criminal ↔ supported check_4491ad461c80_34 x :=
  supported_iff check_4491ad461c80_34 x
example : tests check_4491ad461c80_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4491ad461c80_35 : Rule := ⟨"4491ad461c80_35", .criminal, "构成犯罪的"⟩
theorem rule_4491ad461c80_35 (x : Evidence) :
    review check_4491ad461c80_35 x = .criminal ↔ supported check_4491ad461c80_35 x :=
  supported_iff check_4491ad461c80_35 x
example : tests check_4491ad461c80_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edad8907ec2f_34 : Rule := ⟨"edad8907ec2f_34", .criminal, "构成犯罪的"⟩
theorem rule_edad8907ec2f_34 (x : Evidence) :
    review check_edad8907ec2f_34 x = .criminal ↔ supported check_edad8907ec2f_34 x :=
  supported_iff check_edad8907ec2f_34 x
example : tests check_edad8907ec2f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3235798723b2_38 : Rule := ⟨"3235798723b2_38", .criminal, "构成犯罪的"⟩
theorem rule_3235798723b2_38 (x : Evidence) :
    review check_3235798723b2_38 x = .criminal ↔ supported check_3235798723b2_38 x :=
  supported_iff check_3235798723b2_38 x
example : tests check_3235798723b2_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3235798723b2_39 : Rule := ⟨"3235798723b2_39", .criminal, "构成犯罪的"⟩
theorem rule_3235798723b2_39 (x : Evidence) :
    review check_3235798723b2_39 x = .criminal ↔ supported check_3235798723b2_39 x :=
  supported_iff check_3235798723b2_39 x
example : tests check_3235798723b2_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2591f34581ed_45 : Rule := ⟨"2591f34581ed_45", .criminal, "构成犯罪的"⟩
theorem rule_2591f34581ed_45 (x : Evidence) :
    review check_2591f34581ed_45 x = .criminal ↔ supported check_2591f34581ed_45 x :=
  supported_iff check_2591f34581ed_45 x
example : tests check_2591f34581ed_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2591f34581ed_46 : Rule := ⟨"2591f34581ed_46", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2591f34581ed_46 (x : Evidence) :
    review check_2591f34581ed_46 x = .follow ↔ supported check_2591f34581ed_46 x :=
  supported_iff check_2591f34581ed_46 x
example : tests check_2591f34581ed_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbc689f75d0d_52 : Rule := ⟨"bbc689f75d0d_52", .criminal, "构成犯罪的"⟩
theorem rule_bbc689f75d0d_52 (x : Evidence) :
    review check_bbc689f75d0d_52 x = .criminal ↔ supported check_bbc689f75d0d_52 x :=
  supported_iff check_bbc689f75d0d_52 x
example : tests check_bbc689f75d0d_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b95c1a0a03f_33 : Rule := ⟨"9b95c1a0a03f_33", .criminal, "构成犯罪的"⟩
theorem rule_9b95c1a0a03f_33 (x : Evidence) :
    review check_9b95c1a0a03f_33 x = .criminal ↔ supported check_9b95c1a0a03f_33 x :=
  supported_iff check_9b95c1a0a03f_33 x
example : tests check_9b95c1a0a03f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_88ed7bdd31cf_33 : Rule := ⟨"88ed7bdd31cf_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_88ed7bdd31cf_33 (x : Evidence) :
    review check_88ed7bdd31cf_33 x = .follow ↔ supported check_88ed7bdd31cf_33 x :=
  supported_iff check_88ed7bdd31cf_33 x
example : tests check_88ed7bdd31cf_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
