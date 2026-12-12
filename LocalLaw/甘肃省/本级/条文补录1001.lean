import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e3216d586dd_26 : Rule := ⟨"7e3216d586dd_26", .criminal, "构成犯罪的"⟩
theorem rule_7e3216d586dd_26 (x : Evidence) :
    review check_7e3216d586dd_26 x = .criminal ↔ supported check_7e3216d586dd_26 x :=
  supported_iff check_7e3216d586dd_26 x
example : tests check_7e3216d586dd_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8fc664d59d5_44 : Rule := ⟨"a8fc664d59d5_44", .criminal, "构成犯罪的"⟩
theorem rule_a8fc664d59d5_44 (x : Evidence) :
    review check_a8fc664d59d5_44 x = .criminal ↔ supported check_a8fc664d59d5_44 x :=
  supported_iff check_a8fc664d59d5_44 x
example : tests check_a8fc664d59d5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67c369af68a3_57 : Rule := ⟨"67c369af68a3_57", .criminal, "构成犯罪的"⟩
theorem rule_67c369af68a3_57 (x : Evidence) :
    review check_67c369af68a3_57 x = .criminal ↔ supported check_67c369af68a3_57 x :=
  supported_iff check_67c369af68a3_57 x
example : tests check_67c369af68a3_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_67c369af68a3_58 : Rule := ⟨"67c369af68a3_58", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_67c369af68a3_58 (x : Evidence) :
    review check_67c369af68a3_58 x = .follow ↔ supported check_67c369af68a3_58 x :=
  supported_iff check_67c369af68a3_58 x
example : tests check_67c369af68a3_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a5c6ea98f137_50 : Rule := ⟨"a5c6ea98f137_50", .criminal, "构成犯罪的"⟩
theorem rule_a5c6ea98f137_50 (x : Evidence) :
    review check_a5c6ea98f137_50 x = .criminal ↔ supported check_a5c6ea98f137_50 x :=
  supported_iff check_a5c6ea98f137_50 x
example : tests check_a5c6ea98f137_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_94d3dd12bdde_63 : Rule := ⟨"94d3dd12bdde_63", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_94d3dd12bdde_63 (x : Evidence) :
    review check_94d3dd12bdde_63 x = .follow ↔ supported check_94d3dd12bdde_63 x :=
  supported_iff check_94d3dd12bdde_63 x
example : tests check_94d3dd12bdde_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27fb002d2d23_62 : Rule := ⟨"27fb002d2d23_62", .criminal, "构成犯罪的"⟩
theorem rule_27fb002d2d23_62 (x : Evidence) :
    review check_27fb002d2d23_62 x = .criminal ↔ supported check_27fb002d2d23_62 x :=
  supported_iff check_27fb002d2d23_62 x
example : tests check_27fb002d2d23_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62c94517d1d2_33 : Rule := ⟨"62c94517d1d2_33", .criminal, "构成犯罪的"⟩
theorem rule_62c94517d1d2_33 (x : Evidence) :
    review check_62c94517d1d2_33 x = .criminal ↔ supported check_62c94517d1d2_33 x :=
  supported_iff check_62c94517d1d2_33 x
example : tests check_62c94517d1d2_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23e5babcda3f_26 : Rule := ⟨"23e5babcda3f_26", .criminal, "构成犯罪的"⟩
theorem rule_23e5babcda3f_26 (x : Evidence) :
    review check_23e5babcda3f_26 x = .criminal ↔ supported check_23e5babcda3f_26 x :=
  supported_iff check_23e5babcda3f_26 x
example : tests check_23e5babcda3f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1773282985a8_38 : Rule := ⟨"1773282985a8_38", .criminal, "构成犯罪的"⟩
theorem rule_1773282985a8_38 (x : Evidence) :
    review check_1773282985a8_38 x = .criminal ↔ supported check_1773282985a8_38 x :=
  supported_iff check_1773282985a8_38 x
example : tests check_1773282985a8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1773282985a8_43 : Rule := ⟨"1773282985a8_43", .criminal, "构成犯罪的"⟩
theorem rule_1773282985a8_43 (x : Evidence) :
    review check_1773282985a8_43 x = .criminal ↔ supported check_1773282985a8_43 x :=
  supported_iff check_1773282985a8_43 x
example : tests check_1773282985a8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1773282985a8_44 : Rule := ⟨"1773282985a8_44", .criminal, "构成犯罪的"⟩
theorem rule_1773282985a8_44 (x : Evidence) :
    review check_1773282985a8_44 x = .criminal ↔ supported check_1773282985a8_44 x :=
  supported_iff check_1773282985a8_44 x
example : tests check_1773282985a8_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b04f1925291a_54 : Rule := ⟨"b04f1925291a_54", .criminal, "构成犯罪的"⟩
theorem rule_b04f1925291a_54 (x : Evidence) :
    review check_b04f1925291a_54 x = .criminal ↔ supported check_b04f1925291a_54 x :=
  supported_iff check_b04f1925291a_54 x
example : tests check_b04f1925291a_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3ba323f7c05_28 : Rule := ⟨"e3ba323f7c05_28", .criminal, "构成犯罪的"⟩
theorem rule_e3ba323f7c05_28 (x : Evidence) :
    review check_e3ba323f7c05_28 x = .criminal ↔ supported check_e3ba323f7c05_28 x :=
  supported_iff check_e3ba323f7c05_28 x
example : tests check_e3ba323f7c05_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ceb74e470c72_47 : Rule := ⟨"ceb74e470c72_47", .criminal, "构成犯罪的"⟩
theorem rule_ceb74e470c72_47 (x : Evidence) :
    review check_ceb74e470c72_47 x = .criminal ↔ supported check_ceb74e470c72_47 x :=
  supported_iff check_ceb74e470c72_47 x
example : tests check_ceb74e470c72_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b231509666f4_28 : Rule := ⟨"b231509666f4_28", .criminal, "构成犯罪的"⟩
theorem rule_b231509666f4_28 (x : Evidence) :
    review check_b231509666f4_28 x = .criminal ↔ supported check_b231509666f4_28 x :=
  supported_iff check_b231509666f4_28 x
example : tests check_b231509666f4_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_646e60b1800d_45 : Rule := ⟨"646e60b1800d_45", .criminal, "构成犯罪的"⟩
theorem rule_646e60b1800d_45 (x : Evidence) :
    review check_646e60b1800d_45 x = .criminal ↔ supported check_646e60b1800d_45 x :=
  supported_iff check_646e60b1800d_45 x
example : tests check_646e60b1800d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_096982c4a34c_45 : Rule := ⟨"096982c4a34c_45", .criminal, "构成犯罪的"⟩
theorem rule_096982c4a34c_45 (x : Evidence) :
    review check_096982c4a34c_45 x = .criminal ↔ supported check_096982c4a34c_45 x :=
  supported_iff check_096982c4a34c_45 x
example : tests check_096982c4a34c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0038ef84349d_35 : Rule := ⟨"0038ef84349d_35", .criminal, "构成犯罪的"⟩
theorem rule_0038ef84349d_35 (x : Evidence) :
    review check_0038ef84349d_35 x = .criminal ↔ supported check_0038ef84349d_35 x :=
  supported_iff check_0038ef84349d_35 x
example : tests check_0038ef84349d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0038ef84349d_37 : Rule := ⟨"0038ef84349d_37", .criminal, "构成犯罪的"⟩
theorem rule_0038ef84349d_37 (x : Evidence) :
    review check_0038ef84349d_37 x = .criminal ↔ supported check_0038ef84349d_37 x :=
  supported_iff check_0038ef84349d_37 x
example : tests check_0038ef84349d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0038ef84349d_38 : Rule := ⟨"0038ef84349d_38", .criminal, "构成犯罪的"⟩
theorem rule_0038ef84349d_38 (x : Evidence) :
    review check_0038ef84349d_38 x = .criminal ↔ supported check_0038ef84349d_38 x :=
  supported_iff check_0038ef84349d_38 x
example : tests check_0038ef84349d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32685eeb93e6_50 : Rule := ⟨"32685eeb93e6_50", .criminal, "构成犯罪的"⟩
theorem rule_32685eeb93e6_50 (x : Evidence) :
    review check_32685eeb93e6_50 x = .criminal ↔ supported check_32685eeb93e6_50 x :=
  supported_iff check_32685eeb93e6_50 x
example : tests check_32685eeb93e6_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc23b9ca1c1b_63 : Rule := ⟨"cc23b9ca1c1b_63", .criminal, "构成犯罪的"⟩
theorem rule_cc23b9ca1c1b_63 (x : Evidence) :
    review check_cc23b9ca1c1b_63 x = .criminal ↔ supported check_cc23b9ca1c1b_63 x :=
  supported_iff check_cc23b9ca1c1b_63 x
example : tests check_cc23b9ca1c1b_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34baffc9cf3a_37 : Rule := ⟨"34baffc9cf3a_37", .criminal, "构成犯罪的"⟩
theorem rule_34baffc9cf3a_37 (x : Evidence) :
    review check_34baffc9cf3a_37 x = .criminal ↔ supported check_34baffc9cf3a_37 x :=
  supported_iff check_34baffc9cf3a_37 x
example : tests check_34baffc9cf3a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f553e5b81196_52 : Rule := ⟨"f553e5b81196_52", .criminal, "构成犯罪的"⟩
theorem rule_f553e5b81196_52 (x : Evidence) :
    review check_f553e5b81196_52 x = .criminal ↔ supported check_f553e5b81196_52 x :=
  supported_iff check_f553e5b81196_52 x
example : tests check_f553e5b81196_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81a17cc5c82d_28 : Rule := ⟨"81a17cc5c82d_28", .criminal, "构成犯罪的"⟩
theorem rule_81a17cc5c82d_28 (x : Evidence) :
    review check_81a17cc5c82d_28 x = .criminal ↔ supported check_81a17cc5c82d_28 x :=
  supported_iff check_81a17cc5c82d_28 x
example : tests check_81a17cc5c82d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2af2d57af4c8_34 : Rule := ⟨"2af2d57af4c8_34", .criminal, "构成犯罪的"⟩
theorem rule_2af2d57af4c8_34 (x : Evidence) :
    review check_2af2d57af4c8_34 x = .criminal ↔ supported check_2af2d57af4c8_34 x :=
  supported_iff check_2af2d57af4c8_34 x
example : tests check_2af2d57af4c8_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a8a1fd97796_40 : Rule := ⟨"8a8a1fd97796_40", .criminal, "构成犯罪的"⟩
theorem rule_8a8a1fd97796_40 (x : Evidence) :
    review check_8a8a1fd97796_40 x = .criminal ↔ supported check_8a8a1fd97796_40 x :=
  supported_iff check_8a8a1fd97796_40 x
example : tests check_8a8a1fd97796_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15dd48d27e6a_32 : Rule := ⟨"15dd48d27e6a_32", .criminal, "构成犯罪的"⟩
theorem rule_15dd48d27e6a_32 (x : Evidence) :
    review check_15dd48d27e6a_32 x = .criminal ↔ supported check_15dd48d27e6a_32 x :=
  supported_iff check_15dd48d27e6a_32 x
example : tests check_15dd48d27e6a_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15dd48d27e6a_33 : Rule := ⟨"15dd48d27e6a_33", .criminal, "构成犯罪的"⟩
theorem rule_15dd48d27e6a_33 (x : Evidence) :
    review check_15dd48d27e6a_33 x = .criminal ↔ supported check_15dd48d27e6a_33 x :=
  supported_iff check_15dd48d27e6a_33 x
example : tests check_15dd48d27e6a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_861fa29a8974_39 : Rule := ⟨"861fa29a8974_39", .criminal, "构成犯罪的"⟩
theorem rule_861fa29a8974_39 (x : Evidence) :
    review check_861fa29a8974_39 x = .criminal ↔ supported check_861fa29a8974_39 x :=
  supported_iff check_861fa29a8974_39 x
example : tests check_861fa29a8974_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_861fa29a8974_41 : Rule := ⟨"861fa29a8974_41", .criminal, "构成犯罪的"⟩
theorem rule_861fa29a8974_41 (x : Evidence) :
    review check_861fa29a8974_41 x = .criminal ↔ supported check_861fa29a8974_41 x :=
  supported_iff check_861fa29a8974_41 x
example : tests check_861fa29a8974_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6576b4bf35c6_32 : Rule := ⟨"6576b4bf35c6_32", .criminal, "构成犯罪的"⟩
theorem rule_6576b4bf35c6_32 (x : Evidence) :
    review check_6576b4bf35c6_32 x = .criminal ↔ supported check_6576b4bf35c6_32 x :=
  supported_iff check_6576b4bf35c6_32 x
example : tests check_6576b4bf35c6_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_997b5354c23e_2 : Rule := ⟨"997b5354c23e_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_997b5354c23e_2 (x : Evidence) :
    review check_997b5354c23e_2 x = .follow ↔ supported check_997b5354c23e_2 x :=
  supported_iff check_997b5354c23e_2 x
example : tests check_997b5354c23e_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997b5354c23e_12 : Rule := ⟨"997b5354c23e_12", .criminal, "构成犯罪的"⟩
theorem rule_997b5354c23e_12 (x : Evidence) :
    review check_997b5354c23e_12 x = .criminal ↔ supported check_997b5354c23e_12 x :=
  supported_iff check_997b5354c23e_12 x
example : tests check_997b5354c23e_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997b5354c23e_25 : Rule := ⟨"997b5354c23e_25", .criminal, "构成犯罪的"⟩
theorem rule_997b5354c23e_25 (x : Evidence) :
    review check_997b5354c23e_25 x = .criminal ↔ supported check_997b5354c23e_25 x :=
  supported_iff check_997b5354c23e_25 x
example : tests check_997b5354c23e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997b5354c23e_26 : Rule := ⟨"997b5354c23e_26", .criminal, "构成犯罪的"⟩
theorem rule_997b5354c23e_26 (x : Evidence) :
    review check_997b5354c23e_26 x = .criminal ↔ supported check_997b5354c23e_26 x :=
  supported_iff check_997b5354c23e_26 x
example : tests check_997b5354c23e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf53ef22d39b_22 : Rule := ⟨"cf53ef22d39b_22", .criminal, "构成犯罪的"⟩
theorem rule_cf53ef22d39b_22 (x : Evidence) :
    review check_cf53ef22d39b_22 x = .criminal ↔ supported check_cf53ef22d39b_22 x :=
  supported_iff check_cf53ef22d39b_22 x
example : tests check_cf53ef22d39b_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd49e22160c2_32 : Rule := ⟨"bd49e22160c2_32", .criminal, "构成犯罪的"⟩
theorem rule_bd49e22160c2_32 (x : Evidence) :
    review check_bd49e22160c2_32 x = .criminal ↔ supported check_bd49e22160c2_32 x :=
  supported_iff check_bd49e22160c2_32 x
example : tests check_bd49e22160c2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17d1838a5481_39 : Rule := ⟨"17d1838a5481_39", .criminal, "构成犯罪的"⟩
theorem rule_17d1838a5481_39 (x : Evidence) :
    review check_17d1838a5481_39 x = .criminal ↔ supported check_17d1838a5481_39 x :=
  supported_iff check_17d1838a5481_39 x
example : tests check_17d1838a5481_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c9bd9d35166_70 : Rule := ⟨"2c9bd9d35166_70", .criminal, "构成犯罪的"⟩
theorem rule_2c9bd9d35166_70 (x : Evidence) :
    review check_2c9bd9d35166_70 x = .criminal ↔ supported check_2c9bd9d35166_70 x :=
  supported_iff check_2c9bd9d35166_70 x
example : tests check_2c9bd9d35166_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bc68c1b298e_77 : Rule := ⟨"4bc68c1b298e_77", .criminal, "构成犯罪的"⟩
theorem rule_4bc68c1b298e_77 (x : Evidence) :
    review check_4bc68c1b298e_77 x = .criminal ↔ supported check_4bc68c1b298e_77 x :=
  supported_iff check_4bc68c1b298e_77 x
example : tests check_4bc68c1b298e_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bc68c1b298e_78 : Rule := ⟨"4bc68c1b298e_78", .criminal, "构成犯罪的"⟩
theorem rule_4bc68c1b298e_78 (x : Evidence) :
    review check_4bc68c1b298e_78 x = .criminal ↔ supported check_4bc68c1b298e_78 x :=
  supported_iff check_4bc68c1b298e_78 x
example : tests check_4bc68c1b298e_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第九十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bc68c1b298e_92 : Rule := ⟨"4bc68c1b298e_92", .criminal, "构成犯罪的"⟩
theorem rule_4bc68c1b298e_92 (x : Evidence) :
    review check_4bc68c1b298e_92 x = .criminal ↔ supported check_4bc68c1b298e_92 x :=
  supported_iff check_4bc68c1b298e_92 x
example : tests check_4bc68c1b298e_92 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6347e270ec6_41 : Rule := ⟨"a6347e270ec6_41", .criminal, "构成犯罪的"⟩
theorem rule_a6347e270ec6_41 (x : Evidence) :
    review check_a6347e270ec6_41 x = .criminal ↔ supported check_a6347e270ec6_41 x :=
  supported_iff check_a6347e270ec6_41 x
example : tests check_a6347e270ec6_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b31370d62281_47 : Rule := ⟨"b31370d62281_47", .criminal, "构成犯罪的"⟩
theorem rule_b31370d62281_47 (x : Evidence) :
    review check_b31370d62281_47 x = .criminal ↔ supported check_b31370d62281_47 x :=
  supported_iff check_b31370d62281_47 x
example : tests check_b31370d62281_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78619d819541_42 : Rule := ⟨"78619d819541_42", .criminal, "构成犯罪的"⟩
theorem rule_78619d819541_42 (x : Evidence) :
    review check_78619d819541_42 x = .criminal ↔ supported check_78619d819541_42 x :=
  supported_iff check_78619d819541_42 x
example : tests check_78619d819541_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3ffcf0a7a46a_21 : Rule := ⟨"3ffcf0a7a46a_21", .judicial, "构成犯罪的"⟩
theorem rule_3ffcf0a7a46a_21 (x : Evidence) :
    review check_3ffcf0a7a46a_21 x = .judicial ↔ supported check_3ffcf0a7a46a_21 x :=
  supported_iff check_3ffcf0a7a46a_21 x
example : tests check_3ffcf0a7a46a_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27584b7c4922_34 : Rule := ⟨"27584b7c4922_34", .criminal, "构成犯罪的"⟩
theorem rule_27584b7c4922_34 (x : Evidence) :
    review check_27584b7c4922_34 x = .criminal ↔ supported check_27584b7c4922_34 x :=
  supported_iff check_27584b7c4922_34 x
example : tests check_27584b7c4922_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27584b7c4922_35 : Rule := ⟨"27584b7c4922_35", .criminal, "构成犯罪的"⟩
theorem rule_27584b7c4922_35 (x : Evidence) :
    review check_27584b7c4922_35 x = .criminal ↔ supported check_27584b7c4922_35 x :=
  supported_iff check_27584b7c4922_35 x
example : tests check_27584b7c4922_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_390c586843c6_25 : Rule := ⟨"390c586843c6_25", .criminal, "构成犯罪的"⟩
theorem rule_390c586843c6_25 (x : Evidence) :
    review check_390c586843c6_25 x = .criminal ↔ supported check_390c586843c6_25 x :=
  supported_iff check_390c586843c6_25 x
example : tests check_390c586843c6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第三十三条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_33c0bf768101_33 : Rule := ⟨"33c0bf768101_33", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_33c0bf768101_33 (x : Evidence) :
    review check_33c0bf768101_33 x = .follow ↔ supported check_33c0bf768101_33 x :=
  supported_iff check_33c0bf768101_33 x
example : tests check_33c0bf768101_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_921601252106_25 : Rule := ⟨"921601252106_25", .criminal, "构成犯罪的"⟩
theorem rule_921601252106_25 (x : Evidence) :
    review check_921601252106_25 x = .criminal ↔ supported check_921601252106_25 x :=
  supported_iff check_921601252106_25 x
example : tests check_921601252106_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_921601252106_29 : Rule := ⟨"921601252106_29", .criminal, "构成犯罪的"⟩
theorem rule_921601252106_29 (x : Evidence) :
    review check_921601252106_29 x = .criminal ↔ supported check_921601252106_29 x :=
  supported_iff check_921601252106_29 x
example : tests check_921601252106_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2d1f22e0c42_36 : Rule := ⟨"f2d1f22e0c42_36", .criminal, "构成犯罪的"⟩
theorem rule_f2d1f22e0c42_36 (x : Evidence) :
    review check_f2d1f22e0c42_36 x = .criminal ↔ supported check_f2d1f22e0c42_36 x :=
  supported_iff check_f2d1f22e0c42_36 x
example : tests check_f2d1f22e0c42_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca489e241d4b_20 : Rule := ⟨"ca489e241d4b_20", .criminal, "构成犯罪的"⟩
theorem rule_ca489e241d4b_20 (x : Evidence) :
    review check_ca489e241d4b_20 x = .criminal ↔ supported check_ca489e241d4b_20 x :=
  supported_iff check_ca489e241d4b_20 x
example : tests check_ca489e241d4b_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca489e241d4b_21 : Rule := ⟨"ca489e241d4b_21", .criminal, "构成犯罪的"⟩
theorem rule_ca489e241d4b_21 (x : Evidence) :
    review check_ca489e241d4b_21 x = .criminal ↔ supported check_ca489e241d4b_21 x :=
  supported_iff check_ca489e241d4b_21 x
example : tests check_ca489e241d4b_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29f5b95a65f5_44 : Rule := ⟨"29f5b95a65f5_44", .criminal, "构成犯罪的"⟩
theorem rule_29f5b95a65f5_44 (x : Evidence) :
    review check_29f5b95a65f5_44 x = .criminal ↔ supported check_29f5b95a65f5_44 x :=
  supported_iff check_29f5b95a65f5_44 x
example : tests check_29f5b95a65f5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87475d177329_37 : Rule := ⟨"87475d177329_37", .criminal, "构成犯罪的"⟩
theorem rule_87475d177329_37 (x : Evidence) :
    review check_87475d177329_37 x = .criminal ↔ supported check_87475d177329_37 x :=
  supported_iff check_87475d177329_37 x
example : tests check_87475d177329_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40eb5e28222a_49 : Rule := ⟨"40eb5e28222a_49", .criminal, "构成犯罪的"⟩
theorem rule_40eb5e28222a_49 (x : Evidence) :
    review check_40eb5e28222a_49 x = .criminal ↔ supported check_40eb5e28222a_49 x :=
  supported_iff check_40eb5e28222a_49 x
example : tests check_40eb5e28222a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2086a87a87f_33 : Rule := ⟨"e2086a87a87f_33", .criminal, "构成犯罪的"⟩
theorem rule_e2086a87a87f_33 (x : Evidence) :
    review check_e2086a87a87f_33 x = .criminal ↔ supported check_e2086a87a87f_33 x :=
  supported_iff check_e2086a87a87f_33 x
example : tests check_e2086a87a87f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92de523f6f46_25 : Rule := ⟨"92de523f6f46_25", .criminal, "构成犯罪的"⟩
theorem rule_92de523f6f46_25 (x : Evidence) :
    review check_92de523f6f46_25 x = .criminal ↔ supported check_92de523f6f46_25 x :=
  supported_iff check_92de523f6f46_25 x
example : tests check_92de523f6f46_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92de523f6f46_26 : Rule := ⟨"92de523f6f46_26", .criminal, "构成犯罪的"⟩
theorem rule_92de523f6f46_26 (x : Evidence) :
    review check_92de523f6f46_26 x = .criminal ↔ supported check_92de523f6f46_26 x :=
  supported_iff check_92de523f6f46_26 x
example : tests check_92de523f6f46_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2f21c192f35_35 : Rule := ⟨"a2f21c192f35_35", .criminal, "构成犯罪的"⟩
theorem rule_a2f21c192f35_35 (x : Evidence) :
    review check_a2f21c192f35_35 x = .criminal ↔ supported check_a2f21c192f35_35 x :=
  supported_iff check_a2f21c192f35_35 x
example : tests check_a2f21c192f35_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9888a05829f_29 : Rule := ⟨"f9888a05829f_29", .criminal, "构成犯罪的"⟩
theorem rule_f9888a05829f_29 (x : Evidence) :
    review check_f9888a05829f_29 x = .criminal ↔ supported check_f9888a05829f_29 x :=
  supported_iff check_f9888a05829f_29 x
example : tests check_f9888a05829f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a43c0af6082_58 : Rule := ⟨"4a43c0af6082_58", .criminal, "构成犯罪的"⟩
theorem rule_4a43c0af6082_58 (x : Evidence) :
    review check_4a43c0af6082_58 x = .criminal ↔ supported check_4a43c0af6082_58 x :=
  supported_iff check_4a43c0af6082_58 x
example : tests check_4a43c0af6082_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee87960ac23f_21 : Rule := ⟨"ee87960ac23f_21", .criminal, "构成犯罪的"⟩
theorem rule_ee87960ac23f_21 (x : Evidence) :
    review check_ee87960ac23f_21 x = .criminal ↔ supported check_ee87960ac23f_21 x :=
  supported_iff check_ee87960ac23f_21 x
example : tests check_ee87960ac23f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbe0c75b8c95_36 : Rule := ⟨"bbe0c75b8c95_36", .criminal, "构成犯罪的"⟩
theorem rule_bbe0c75b8c95_36 (x : Evidence) :
    review check_bbe0c75b8c95_36 x = .criminal ↔ supported check_bbe0c75b8c95_36 x :=
  supported_iff check_bbe0c75b8c95_36 x
example : tests check_bbe0c75b8c95_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbe0c75b8c95_38 : Rule := ⟨"bbe0c75b8c95_38", .criminal, "构成犯罪的"⟩
theorem rule_bbe0c75b8c95_38 (x : Evidence) :
    review check_bbe0c75b8c95_38 x = .criminal ↔ supported check_bbe0c75b8c95_38 x :=
  supported_iff check_bbe0c75b8c95_38 x
example : tests check_bbe0c75b8c95_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_178da1c14f8d_59 : Rule := ⟨"178da1c14f8d_59", .criminal, "构成犯罪的"⟩
theorem rule_178da1c14f8d_59 (x : Evidence) :
    review check_178da1c14f8d_59 x = .criminal ↔ supported check_178da1c14f8d_59 x :=
  supported_iff check_178da1c14f8d_59 x
example : tests check_178da1c14f8d_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7cee6142817_36 : Rule := ⟨"a7cee6142817_36", .criminal, "构成犯罪的"⟩
theorem rule_a7cee6142817_36 (x : Evidence) :
    review check_a7cee6142817_36 x = .criminal ↔ supported check_a7cee6142817_36 x :=
  supported_iff check_a7cee6142817_36 x
example : tests check_a7cee6142817_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00a1e21648f1_69 : Rule := ⟨"00a1e21648f1_69", .criminal, "构成犯罪的"⟩
theorem rule_00a1e21648f1_69 (x : Evidence) :
    review check_00a1e21648f1_69 x = .criminal ↔ supported check_00a1e21648f1_69 x :=
  supported_iff check_00a1e21648f1_69 x
example : tests check_00a1e21648f1_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72699bfb0296_35 : Rule := ⟨"72699bfb0296_35", .criminal, "构成犯罪的"⟩
theorem rule_72699bfb0296_35 (x : Evidence) :
    review check_72699bfb0296_35 x = .criminal ↔ supported check_72699bfb0296_35 x :=
  supported_iff check_72699bfb0296_35 x
example : tests check_72699bfb0296_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bcf33b333e4e_21 : Rule := ⟨"bcf33b333e4e_21", .criminal, "构成犯罪的"⟩
theorem rule_bcf33b333e4e_21 (x : Evidence) :
    review check_bcf33b333e4e_21 x = .criminal ↔ supported check_bcf33b333e4e_21 x :=
  supported_iff check_bcf33b333e4e_21 x
example : tests check_bcf33b333e4e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3cc62ac21d0_43 : Rule := ⟨"b3cc62ac21d0_43", .criminal, "构成犯罪的"⟩
theorem rule_b3cc62ac21d0_43 (x : Evidence) :
    review check_b3cc62ac21d0_43 x = .criminal ↔ supported check_b3cc62ac21d0_43 x :=
  supported_iff check_b3cc62ac21d0_43 x
example : tests check_b3cc62ac21d0_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9605f80d088_45 : Rule := ⟨"f9605f80d088_45", .criminal, "构成犯罪的"⟩
theorem rule_f9605f80d088_45 (x : Evidence) :
    review check_f9605f80d088_45 x = .criminal ↔ supported check_f9605f80d088_45 x :=
  supported_iff check_f9605f80d088_45 x
example : tests check_f9605f80d088_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42a50e4b00ba_47 : Rule := ⟨"42a50e4b00ba_47", .criminal, "构成犯罪的"⟩
theorem rule_42a50e4b00ba_47 (x : Evidence) :
    review check_42a50e4b00ba_47 x = .criminal ↔ supported check_42a50e4b00ba_47 x :=
  supported_iff check_42a50e4b00ba_47 x
example : tests check_42a50e4b00ba_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b51748c5ba90_41 : Rule := ⟨"b51748c5ba90_41", .criminal, "构成犯罪的"⟩
theorem rule_b51748c5ba90_41 (x : Evidence) :
    review check_b51748c5ba90_41 x = .criminal ↔ supported check_b51748c5ba90_41 x :=
  supported_iff check_b51748c5ba90_41 x
example : tests check_b51748c5ba90_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b51748c5ba90_42 : Rule := ⟨"b51748c5ba90_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b51748c5ba90_42 (x : Evidence) :
    review check_b51748c5ba90_42 x = .follow ↔ supported check_b51748c5ba90_42 x :=
  supported_iff check_b51748c5ba90_42 x
example : tests check_b51748c5ba90_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3309b8c371f_22 : Rule := ⟨"a3309b8c371f_22", .criminal, "构成犯罪的"⟩
theorem rule_a3309b8c371f_22 (x : Evidence) :
    review check_a3309b8c371f_22 x = .criminal ↔ supported check_a3309b8c371f_22 x :=
  supported_iff check_a3309b8c371f_22 x
example : tests check_a3309b8c371f_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf5fd5d5fa35_41 : Rule := ⟨"bf5fd5d5fa35_41", .criminal, "构成犯罪的"⟩
theorem rule_bf5fd5d5fa35_41 (x : Evidence) :
    review check_bf5fd5d5fa35_41 x = .criminal ↔ supported check_bf5fd5d5fa35_41 x :=
  supported_iff check_bf5fd5d5fa35_41 x
example : tests check_bf5fd5d5fa35_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_644bd831af48_36 : Rule := ⟨"644bd831af48_36", .criminal, "构成犯罪的"⟩
theorem rule_644bd831af48_36 (x : Evidence) :
    review check_644bd831af48_36 x = .criminal ↔ supported check_644bd831af48_36 x :=
  supported_iff check_644bd831af48_36 x
example : tests check_644bd831af48_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2029201b2bb_41 : Rule := ⟨"e2029201b2bb_41", .criminal, "构成犯罪的"⟩
theorem rule_e2029201b2bb_41 (x : Evidence) :
    review check_e2029201b2bb_41 x = .criminal ↔ supported check_e2029201b2bb_41 x :=
  supported_iff check_e2029201b2bb_41 x
example : tests check_e2029201b2bb_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7426b1d4b6c0_41 : Rule := ⟨"7426b1d4b6c0_41", .criminal, "构成犯罪的"⟩
theorem rule_7426b1d4b6c0_41 (x : Evidence) :
    review check_7426b1d4b6c0_41 x = .criminal ↔ supported check_7426b1d4b6c0_41 x :=
  supported_iff check_7426b1d4b6c0_41 x
example : tests check_7426b1d4b6c0_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1aced5cf45ae_25 : Rule := ⟨"1aced5cf45ae_25", .criminal, "构成犯罪的"⟩
theorem rule_1aced5cf45ae_25 (x : Evidence) :
    review check_1aced5cf45ae_25 x = .criminal ↔ supported check_1aced5cf45ae_25 x :=
  supported_iff check_1aced5cf45ae_25 x
example : tests check_1aced5cf45ae_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feaacc421ac2_18 : Rule := ⟨"feaacc421ac2_18", .criminal, "构成犯罪的"⟩
theorem rule_feaacc421ac2_18 (x : Evidence) :
    review check_feaacc421ac2_18 x = .criminal ↔ supported check_feaacc421ac2_18 x :=
  supported_iff check_feaacc421ac2_18 x
example : tests check_feaacc421ac2_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0dd52356138_14 : Rule := ⟨"a0dd52356138_14", .criminal, "构成犯罪的"⟩
theorem rule_a0dd52356138_14 (x : Evidence) :
    review check_a0dd52356138_14 x = .criminal ↔ supported check_a0dd52356138_14 x :=
  supported_iff check_a0dd52356138_14 x
example : tests check_a0dd52356138_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35cd305b4b5f_57 : Rule := ⟨"35cd305b4b5f_57", .criminal, "构成犯罪的"⟩
theorem rule_35cd305b4b5f_57 (x : Evidence) :
    review check_35cd305b4b5f_57 x = .criminal ↔ supported check_35cd305b4b5f_57 x :=
  supported_iff check_35cd305b4b5f_57 x
example : tests check_35cd305b4b5f_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8507c6f5107d_14 : Rule := ⟨"8507c6f5107d_14", .criminal, "构成犯罪的"⟩
theorem rule_8507c6f5107d_14 (x : Evidence) :
    review check_8507c6f5107d_14 x = .criminal ↔ supported check_8507c6f5107d_14 x :=
  supported_iff check_8507c6f5107d_14 x
example : tests check_8507c6f5107d_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_793aa82f8cb6_42 : Rule := ⟨"793aa82f8cb6_42", .criminal, "构成犯罪的"⟩
theorem rule_793aa82f8cb6_42 (x : Evidence) :
    review check_793aa82f8cb6_42 x = .criminal ↔ supported check_793aa82f8cb6_42 x :=
  supported_iff check_793aa82f8cb6_42 x
example : tests check_793aa82f8cb6_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85c5596222b0_43 : Rule := ⟨"85c5596222b0_43", .criminal, "构成犯罪的"⟩
theorem rule_85c5596222b0_43 (x : Evidence) :
    review check_85c5596222b0_43 x = .criminal ↔ supported check_85c5596222b0_43 x :=
  supported_iff check_85c5596222b0_43 x
example : tests check_85c5596222b0_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b94c47f8c63_37 : Rule := ⟨"2b94c47f8c63_37", .criminal, "构成犯罪的"⟩
theorem rule_2b94c47f8c63_37 (x : Evidence) :
    review check_2b94c47f8c63_37 x = .criminal ↔ supported check_2b94c47f8c63_37 x :=
  supported_iff check_2b94c47f8c63_37 x
example : tests check_2b94c47f8c63_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24a561237054_49 : Rule := ⟨"24a561237054_49", .criminal, "构成犯罪的"⟩
theorem rule_24a561237054_49 (x : Evidence) :
    review check_24a561237054_49 x = .criminal ↔ supported check_24a561237054_49 x :=
  supported_iff check_24a561237054_49 x
example : tests check_24a561237054_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_564b468649c5_51 : Rule := ⟨"564b468649c5_51", .criminal, "构成犯罪的"⟩
theorem rule_564b468649c5_51 (x : Evidence) :
    review check_564b468649c5_51 x = .criminal ↔ supported check_564b468649c5_51 x :=
  supported_iff check_564b468649c5_51 x
example : tests check_564b468649c5_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae6cbba6408a_36 : Rule := ⟨"ae6cbba6408a_36", .criminal, "构成犯罪的"⟩
theorem rule_ae6cbba6408a_36 (x : Evidence) :
    review check_ae6cbba6408a_36 x = .criminal ↔ supported check_ae6cbba6408a_36 x :=
  supported_iff check_ae6cbba6408a_36 x
example : tests check_ae6cbba6408a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8569de9331d4_64 : Rule := ⟨"8569de9331d4_64", .criminal, "构成犯罪的"⟩
theorem rule_8569de9331d4_64 (x : Evidence) :
    review check_8569de9331d4_64 x = .criminal ↔ supported check_8569de9331d4_64 x :=
  supported_iff check_8569de9331d4_64 x
example : tests check_8569de9331d4_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8569de9331d4_66 : Rule := ⟨"8569de9331d4_66", .criminal, "构成犯罪的"⟩
theorem rule_8569de9331d4_66 (x : Evidence) :
    review check_8569de9331d4_66 x = .criminal ↔ supported check_8569de9331d4_66 x :=
  supported_iff check_8569de9331d4_66 x
example : tests check_8569de9331d4_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第七十二条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_341d47226214_72 : Rule := ⟨"341d47226214_72", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_341d47226214_72 (x : Evidence) :
    review check_341d47226214_72 x = .criminal ↔ supported check_341d47226214_72 x :=
  supported_iff check_341d47226214_72 x
example : tests check_341d47226214_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1856cfe5cbc9_51 : Rule := ⟨"1856cfe5cbc9_51", .criminal, "构成犯罪的"⟩
theorem rule_1856cfe5cbc9_51 (x : Evidence) :
    review check_1856cfe5cbc9_51 x = .criminal ↔ supported check_1856cfe5cbc9_51 x :=
  supported_iff check_1856cfe5cbc9_51 x
example : tests check_1856cfe5cbc9_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2745e50a0608_34 : Rule := ⟨"2745e50a0608_34", .criminal, "构成犯罪的"⟩
theorem rule_2745e50a0608_34 (x : Evidence) :
    review check_2745e50a0608_34 x = .criminal ↔ supported check_2745e50a0608_34 x :=
  supported_iff check_2745e50a0608_34 x
example : tests check_2745e50a0608_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2745e50a0608_35 : Rule := ⟨"2745e50a0608_35", .criminal, "构成犯罪的"⟩
theorem rule_2745e50a0608_35 (x : Evidence) :
    review check_2745e50a0608_35 x = .criminal ↔ supported check_2745e50a0608_35 x :=
  supported_iff check_2745e50a0608_35 x
example : tests check_2745e50a0608_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2745e50a0608_36 : Rule := ⟨"2745e50a0608_36", .criminal, "构成犯罪的"⟩
theorem rule_2745e50a0608_36 (x : Evidence) :
    review check_2745e50a0608_36 x = .criminal ↔ supported check_2745e50a0608_36 x :=
  supported_iff check_2745e50a0608_36 x
example : tests check_2745e50a0608_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2745e50a0608_37 : Rule := ⟨"2745e50a0608_37", .criminal, "构成犯罪的"⟩
theorem rule_2745e50a0608_37 (x : Evidence) :
    review check_2745e50a0608_37 x = .criminal ↔ supported check_2745e50a0608_37 x :=
  supported_iff check_2745e50a0608_37 x
example : tests check_2745e50a0608_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2dfcc3c08bb_62 : Rule := ⟨"f2dfcc3c08bb_62", .criminal, "构成犯罪的"⟩
theorem rule_f2dfcc3c08bb_62 (x : Evidence) :
    review check_f2dfcc3c08bb_62 x = .criminal ↔ supported check_f2dfcc3c08bb_62 x :=
  supported_iff check_f2dfcc3c08bb_62 x
example : tests check_f2dfcc3c08bb_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_746700117999_40 : Rule := ⟨"746700117999_40", .criminal, "构成犯罪的"⟩
theorem rule_746700117999_40 (x : Evidence) :
    review check_746700117999_40 x = .criminal ↔ supported check_746700117999_40 x :=
  supported_iff check_746700117999_40 x
example : tests check_746700117999_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_746700117999_41 : Rule := ⟨"746700117999_41", .criminal, "构成犯罪的"⟩
theorem rule_746700117999_41 (x : Evidence) :
    review check_746700117999_41 x = .criminal ↔ supported check_746700117999_41 x :=
  supported_iff check_746700117999_41 x
example : tests check_746700117999_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_2072d20e77dd_45 : Rule := ⟨"2072d20e77dd_45", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_2072d20e77dd_45 (x : Evidence) :
    review check_2072d20e77dd_45 x = .follow ↔ supported check_2072d20e77dd_45 x :=
  supported_iff check_2072d20e77dd_45 x
example : tests check_2072d20e77dd_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f384622ee36_52 : Rule := ⟨"7f384622ee36_52", .criminal, "构成犯罪的"⟩
theorem rule_7f384622ee36_52 (x : Evidence) :
    review check_7f384622ee36_52 x = .criminal ↔ supported check_7f384622ee36_52 x :=
  supported_iff check_7f384622ee36_52 x
example : tests check_7f384622ee36_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_19d7ba6ff740_33 : Rule := ⟨"19d7ba6ff740_33", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_19d7ba6ff740_33 (x : Evidence) :
    review check_19d7ba6ff740_33 x = .follow ↔ supported check_19d7ba6ff740_33 x :=
  supported_iff check_19d7ba6ff740_33 x
example : tests check_19d7ba6ff740_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a8723e49c97_50 : Rule := ⟨"6a8723e49c97_50", .criminal, "构成犯罪的"⟩
theorem rule_6a8723e49c97_50 (x : Evidence) :
    review check_6a8723e49c97_50 x = .criminal ↔ supported check_6a8723e49c97_50 x :=
  supported_iff check_6a8723e49c97_50 x
example : tests check_6a8723e49c97_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6a8723e49c97_51 : Rule := ⟨"6a8723e49c97_51", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_6a8723e49c97_51 (x : Evidence) :
    review check_6a8723e49c97_51 x = .follow ↔ supported check_6a8723e49c97_51 x :=
  supported_iff check_6a8723e49c97_51 x
example : tests check_6a8723e49c97_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b8b8f54d7cc_40 : Rule := ⟨"5b8b8f54d7cc_40", .criminal, "构成犯罪的"⟩
theorem rule_5b8b8f54d7cc_40 (x : Evidence) :
    review check_5b8b8f54d7cc_40 x = .criminal ↔ supported check_5b8b8f54d7cc_40 x :=
  supported_iff check_5b8b8f54d7cc_40 x
example : tests check_5b8b8f54d7cc_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93924bd2c634_18 : Rule := ⟨"93924bd2c634_18", .criminal, "构成犯罪的"⟩
theorem rule_93924bd2c634_18 (x : Evidence) :
    review check_93924bd2c634_18 x = .criminal ↔ supported check_93924bd2c634_18 x :=
  supported_iff check_93924bd2c634_18 x
example : tests check_93924bd2c634_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ee18854a5aa_23 : Rule := ⟨"1ee18854a5aa_23", .criminal, "构成犯罪的"⟩
theorem rule_1ee18854a5aa_23 (x : Evidence) :
    review check_1ee18854a5aa_23 x = .criminal ↔ supported check_1ee18854a5aa_23 x :=
  supported_iff check_1ee18854a5aa_23 x
example : tests check_1ee18854a5aa_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bdce6e75612_61 : Rule := ⟨"8bdce6e75612_61", .criminal, "构成犯罪的"⟩
theorem rule_8bdce6e75612_61 (x : Evidence) :
    review check_8bdce6e75612_61 x = .criminal ↔ supported check_8bdce6e75612_61 x :=
  supported_iff check_8bdce6e75612_61 x
example : tests check_8bdce6e75612_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3652e865cf0c_28 : Rule := ⟨"3652e865cf0c_28", .criminal, "构成犯罪的"⟩
theorem rule_3652e865cf0c_28 (x : Evidence) :
    review check_3652e865cf0c_28 x = .criminal ↔ supported check_3652e865cf0c_28 x :=
  supported_iff check_3652e865cf0c_28 x
example : tests check_3652e865cf0c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3652e865cf0c_33 : Rule := ⟨"3652e865cf0c_33", .criminal, "构成犯罪的"⟩
theorem rule_3652e865cf0c_33 (x : Evidence) :
    review check_3652e865cf0c_33 x = .criminal ↔ supported check_3652e865cf0c_33 x :=
  supported_iff check_3652e865cf0c_33 x
example : tests check_3652e865cf0c_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_3652e865cf0c_34 : Rule := ⟨"3652e865cf0c_34", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_3652e865cf0c_34 (x : Evidence) :
    review check_3652e865cf0c_34 x = .follow ↔ supported check_3652e865cf0c_34 x :=
  supported_iff check_3652e865cf0c_34 x
example : tests check_3652e865cf0c_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41afca0ff24d_25 : Rule := ⟨"41afca0ff24d_25", .criminal, "构成犯罪的"⟩
theorem rule_41afca0ff24d_25 (x : Evidence) :
    review check_41afca0ff24d_25 x = .criminal ↔ supported check_41afca0ff24d_25 x :=
  supported_iff check_41afca0ff24d_25 x
example : tests check_41afca0ff24d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49d6357abb60_40 : Rule := ⟨"49d6357abb60_40", .criminal, "构成犯罪的"⟩
theorem rule_49d6357abb60_40 (x : Evidence) :
    review check_49d6357abb60_40 x = .criminal ↔ supported check_49d6357abb60_40 x :=
  supported_iff check_49d6357abb60_40 x
example : tests check_49d6357abb60_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d24f97614274_32 : Rule := ⟨"d24f97614274_32", .criminal, "构成犯罪的"⟩
theorem rule_d24f97614274_32 (x : Evidence) :
    review check_d24f97614274_32 x = .criminal ↔ supported check_d24f97614274_32 x :=
  supported_iff check_d24f97614274_32 x
example : tests check_d24f97614274_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e1f4e18ed9e_30 : Rule := ⟨"1e1f4e18ed9e_30", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_1e1f4e18ed9e_30 (x : Evidence) :
    review check_1e1f4e18ed9e_30 x = .criminal ↔ supported check_1e1f4e18ed9e_30 x :=
  supported_iff check_1e1f4e18ed9e_30 x
example : tests check_1e1f4e18ed9e_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
