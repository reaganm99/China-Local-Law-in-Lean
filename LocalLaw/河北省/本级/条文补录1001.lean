import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_110a8015eabd_33 : Rule := ⟨"110a8015eabd_33", .criminal, "构成犯罪的"⟩
theorem rule_110a8015eabd_33 (x : Evidence) :
    review check_110a8015eabd_33 x = .criminal ↔ supported check_110a8015eabd_33 x :=
  supported_iff check_110a8015eabd_33 x
example : tests check_110a8015eabd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第九十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d090338a9f8_94 : Rule := ⟨"8d090338a9f8_94", .criminal, "构成犯罪的"⟩
theorem rule_8d090338a9f8_94 (x : Evidence) :
    review check_8d090338a9f8_94 x = .criminal ↔ supported check_8d090338a9f8_94 x :=
  supported_iff check_8d090338a9f8_94 x
example : tests check_8d090338a9f8_94 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b6cd4d00a7e_38 : Rule := ⟨"7b6cd4d00a7e_38", .criminal, "构成犯罪的"⟩
theorem rule_7b6cd4d00a7e_38 (x : Evidence) :
    review check_7b6cd4d00a7e_38 x = .criminal ↔ supported check_7b6cd4d00a7e_38 x :=
  supported_iff check_7b6cd4d00a7e_38 x
example : tests check_7b6cd4d00a7e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第六十一条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_5e84e09d7002_61 : Rule := ⟨"5e84e09d7002_61", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_5e84e09d7002_61 (x : Evidence) :
    review check_5e84e09d7002_61 x = .follow ↔ supported check_5e84e09d7002_61 x :=
  supported_iff check_5e84e09d7002_61 x
example : tests check_5e84e09d7002_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f9c5f9df0f8_26 : Rule := ⟨"0f9c5f9df0f8_26", .criminal, "构成犯罪的"⟩
theorem rule_0f9c5f9df0f8_26 (x : Evidence) :
    review check_0f9c5f9df0f8_26 x = .criminal ↔ supported check_0f9c5f9df0f8_26 x :=
  supported_iff check_0f9c5f9df0f8_26 x
example : tests check_0f9c5f9df0f8_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9f8ee866f8_5 : Rule := ⟨"8d9f8ee866f8_5", .criminal, "构成犯罪的"⟩
theorem rule_8d9f8ee866f8_5 (x : Evidence) :
    review check_8d9f8ee866f8_5 x = .criminal ↔ supported check_8d9f8ee866f8_5 x :=
  supported_iff check_8d9f8ee866f8_5 x
example : tests check_8d9f8ee866f8_5 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十七条（节选）　对违反本规定的其他行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_af2fb4a244c4_17 : Rule := ⟨"af2fb4a244c4_17", .administrative, "对违反本规定的其他行为，法律、行政法规已有处罚规定的"⟩
theorem rule_af2fb4a244c4_17 (x : Evidence) :
    review check_af2fb4a244c4_17 x = .follow ↔ supported check_af2fb4a244c4_17 x :=
  supported_iff check_af2fb4a244c4_17 x
example : tests check_af2fb4a244c4_17 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b160e79133_35 : Rule := ⟨"18b160e79133_35", .criminal, "构成犯罪的"⟩
theorem rule_18b160e79133_35 (x : Evidence) :
    review check_18b160e79133_35 x = .criminal ↔ supported check_18b160e79133_35 x :=
  supported_iff check_18b160e79133_35 x
example : tests check_18b160e79133_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第三十六条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_18b160e79133_36 : Rule := ⟨"18b160e79133_36", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_18b160e79133_36 (x : Evidence) :
    review check_18b160e79133_36 x = .follow ↔ supported check_18b160e79133_36 x :=
  supported_iff check_18b160e79133_36 x
example : tests check_18b160e79133_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c978e7381f0_26 : Rule := ⟨"5c978e7381f0_26", .criminal, "构成犯罪的"⟩
theorem rule_5c978e7381f0_26 (x : Evidence) :
    review check_5c978e7381f0_26 x = .criminal ↔ supported check_5c978e7381f0_26 x :=
  supported_iff check_5c978e7381f0_26 x
example : tests check_5c978e7381f0_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c978e7381f0_28 : Rule := ⟨"5c978e7381f0_28", .criminal, "构成犯罪的"⟩
theorem rule_5c978e7381f0_28 (x : Evidence) :
    review check_5c978e7381f0_28 x = .criminal ↔ supported check_5c978e7381f0_28 x :=
  supported_iff check_5c978e7381f0_28 x
example : tests check_5c978e7381f0_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0137303619b7_52 : Rule := ⟨"0137303619b7_52", .criminal, "构成犯罪的"⟩
theorem rule_0137303619b7_52 (x : Evidence) :
    review check_0137303619b7_52 x = .criminal ↔ supported check_0137303619b7_52 x :=
  supported_iff check_0137303619b7_52 x
example : tests check_0137303619b7_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e375e61cdda_50 : Rule := ⟨"2e375e61cdda_50", .criminal, "构成犯罪的"⟩
theorem rule_2e375e61cdda_50 (x : Evidence) :
    review check_2e375e61cdda_50 x = .criminal ↔ supported check_2e375e61cdda_50 x :=
  supported_iff check_2e375e61cdda_50 x
example : tests check_2e375e61cdda_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0ae82183e88_24 : Rule := ⟨"d0ae82183e88_24", .criminal, "构成犯罪的"⟩
theorem rule_d0ae82183e88_24 (x : Evidence) :
    review check_d0ae82183e88_24 x = .criminal ↔ supported check_d0ae82183e88_24 x :=
  supported_iff check_d0ae82183e88_24 x
example : tests check_d0ae82183e88_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0ae82183e88_26 : Rule := ⟨"d0ae82183e88_26", .criminal, "构成犯罪的"⟩
theorem rule_d0ae82183e88_26 (x : Evidence) :
    review check_d0ae82183e88_26 x = .criminal ↔ supported check_d0ae82183e88_26 x :=
  supported_iff check_d0ae82183e88_26 x
example : tests check_d0ae82183e88_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0ae82183e88_27 : Rule := ⟨"d0ae82183e88_27", .criminal, "构成犯罪的"⟩
theorem rule_d0ae82183e88_27 (x : Evidence) :
    review check_d0ae82183e88_27 x = .criminal ↔ supported check_d0ae82183e88_27 x :=
  supported_iff check_d0ae82183e88_27 x
example : tests check_d0ae82183e88_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd7fc4f3f073_30 : Rule := ⟨"cd7fc4f3f073_30", .criminal, "构成犯罪的"⟩
theorem rule_cd7fc4f3f073_30 (x : Evidence) :
    review check_cd7fc4f3f073_30 x = .criminal ↔ supported check_cd7fc4f3f073_30 x :=
  supported_iff check_cd7fc4f3f073_30 x
example : tests check_cd7fc4f3f073_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f143edc13b5_41 : Rule := ⟨"7f143edc13b5_41", .criminal, "构成犯罪的"⟩
theorem rule_7f143edc13b5_41 (x : Evidence) :
    review check_7f143edc13b5_41 x = .criminal ↔ supported check_7f143edc13b5_41 x :=
  supported_iff check_7f143edc13b5_41 x
example : tests check_7f143edc13b5_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f143edc13b5_42 : Rule := ⟨"7f143edc13b5_42", .criminal, "构成犯罪的"⟩
theorem rule_7f143edc13b5_42 (x : Evidence) :
    review check_7f143edc13b5_42 x = .criminal ↔ supported check_7f143edc13b5_42 x :=
  supported_iff check_7f143edc13b5_42 x
example : tests check_7f143edc13b5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3771ea957b4_34 : Rule := ⟨"a3771ea957b4_34", .criminal, "构成犯罪的"⟩
theorem rule_a3771ea957b4_34 (x : Evidence) :
    review check_a3771ea957b4_34 x = .criminal ↔ supported check_a3771ea957b4_34 x :=
  supported_iff check_a3771ea957b4_34 x
example : tests check_a3771ea957b4_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_d731baccf2d4_9 : Rule := ⟨"d731baccf2d4_9", .judicial, "构成犯罪的"⟩
theorem rule_d731baccf2d4_9 (x : Evidence) :
    review check_d731baccf2d4_9 x = .judicial ↔ supported check_d731baccf2d4_9 x :=
  supported_iff check_d731baccf2d4_9 x
example : tests check_d731baccf2d4_9 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9b994ca9f88_59 : Rule := ⟨"c9b994ca9f88_59", .criminal, "构成犯罪的"⟩
theorem rule_c9b994ca9f88_59 (x : Evidence) :
    review check_c9b994ca9f88_59 x = .criminal ↔ supported check_c9b994ca9f88_59 x :=
  supported_iff check_c9b994ca9f88_59 x
example : tests check_c9b994ca9f88_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_094226f769fc_61 : Rule := ⟨"094226f769fc_61", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_094226f769fc_61 (x : Evidence) :
    review check_094226f769fc_61 x = .follow ↔ supported check_094226f769fc_61 x :=
  supported_iff check_094226f769fc_61 x
example : tests check_094226f769fc_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ddd2fef7141_49 : Rule := ⟨"0ddd2fef7141_49", .criminal, "构成犯罪的"⟩
theorem rule_0ddd2fef7141_49 (x : Evidence) :
    review check_0ddd2fef7141_49 x = .criminal ↔ supported check_0ddd2fef7141_49 x :=
  supported_iff check_0ddd2fef7141_49 x
example : tests check_0ddd2fef7141_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ddd2fef7141_50 : Rule := ⟨"0ddd2fef7141_50", .criminal, "构成犯罪的"⟩
theorem rule_0ddd2fef7141_50 (x : Evidence) :
    review check_0ddd2fef7141_50 x = .criminal ↔ supported check_0ddd2fef7141_50 x :=
  supported_iff check_0ddd2fef7141_50 x
example : tests check_0ddd2fef7141_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ddd2fef7141_52 : Rule := ⟨"0ddd2fef7141_52", .criminal, "构成犯罪的"⟩
theorem rule_0ddd2fef7141_52 (x : Evidence) :
    review check_0ddd2fef7141_52 x = .criminal ↔ supported check_0ddd2fef7141_52 x :=
  supported_iff check_0ddd2fef7141_52 x
example : tests check_0ddd2fef7141_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12d8829bab6e_64 : Rule := ⟨"12d8829bab6e_64", .criminal, "构成犯罪的"⟩
theorem rule_12d8829bab6e_64 (x : Evidence) :
    review check_12d8829bab6e_64 x = .criminal ↔ supported check_12d8829bab6e_64 x :=
  supported_iff check_12d8829bab6e_64 x
example : tests check_12d8829bab6e_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_178af47c225c_47 : Rule := ⟨"178af47c225c_47", .criminal, "构成犯罪的"⟩
theorem rule_178af47c225c_47 (x : Evidence) :
    review check_178af47c225c_47 x = .criminal ↔ supported check_178af47c225c_47 x :=
  supported_iff check_178af47c225c_47 x
example : tests check_178af47c225c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42084d06dd79_29 : Rule := ⟨"42084d06dd79_29", .criminal, "构成犯罪的"⟩
theorem rule_42084d06dd79_29 (x : Evidence) :
    review check_42084d06dd79_29 x = .criminal ↔ supported check_42084d06dd79_29 x :=
  supported_iff check_42084d06dd79_29 x
example : tests check_42084d06dd79_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42084d06dd79_32 : Rule := ⟨"42084d06dd79_32", .criminal, "构成犯罪的"⟩
theorem rule_42084d06dd79_32 (x : Evidence) :
    review check_42084d06dd79_32 x = .criminal ↔ supported check_42084d06dd79_32 x :=
  supported_iff check_42084d06dd79_32 x
example : tests check_42084d06dd79_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42084d06dd79_34 : Rule := ⟨"42084d06dd79_34", .criminal, "构成犯罪的"⟩
theorem rule_42084d06dd79_34 (x : Evidence) :
    review check_42084d06dd79_34 x = .criminal ↔ supported check_42084d06dd79_34 x :=
  supported_iff check_42084d06dd79_34 x
example : tests check_42084d06dd79_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93c79d4d222c_41 : Rule := ⟨"93c79d4d222c_41", .criminal, "构成犯罪的"⟩
theorem rule_93c79d4d222c_41 (x : Evidence) :
    review check_93c79d4d222c_41 x = .criminal ↔ supported check_93c79d4d222c_41 x :=
  supported_iff check_93c79d4d222c_41 x
example : tests check_93c79d4d222c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93c79d4d222c_43 : Rule := ⟨"93c79d4d222c_43", .criminal, "构成犯罪的"⟩
theorem rule_93c79d4d222c_43 (x : Evidence) :
    review check_93c79d4d222c_43 x = .criminal ↔ supported check_93c79d4d222c_43 x :=
  supported_iff check_93c79d4d222c_43 x
example : tests check_93c79d4d222c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d625ad9909b8_28 : Rule := ⟨"d625ad9909b8_28", .criminal, "构成犯罪的"⟩
theorem rule_d625ad9909b8_28 (x : Evidence) :
    review check_d625ad9909b8_28 x = .criminal ↔ supported check_d625ad9909b8_28 x :=
  supported_iff check_d625ad9909b8_28 x
example : tests check_d625ad9909b8_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d625ad9909b8_31 : Rule := ⟨"d625ad9909b8_31", .criminal, "构成犯罪的"⟩
theorem rule_d625ad9909b8_31 (x : Evidence) :
    review check_d625ad9909b8_31 x = .criminal ↔ supported check_d625ad9909b8_31 x :=
  supported_iff check_d625ad9909b8_31 x
example : tests check_d625ad9909b8_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe38963de0b1_56 : Rule := ⟨"fe38963de0b1_56", .criminal, "构成犯罪的"⟩
theorem rule_fe38963de0b1_56 (x : Evidence) :
    review check_fe38963de0b1_56 x = .criminal ↔ supported check_fe38963de0b1_56 x :=
  supported_iff check_fe38963de0b1_56 x
example : tests check_fe38963de0b1_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe38963de0b1_58 : Rule := ⟨"fe38963de0b1_58", .criminal, "构成犯罪的"⟩
theorem rule_fe38963de0b1_58 (x : Evidence) :
    review check_fe38963de0b1_58 x = .criminal ↔ supported check_fe38963de0b1_58 x :=
  supported_iff check_fe38963de0b1_58 x
example : tests check_fe38963de0b1_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe38963de0b1_61 : Rule := ⟨"fe38963de0b1_61", .criminal, "构成犯罪的"⟩
theorem rule_fe38963de0b1_61 (x : Evidence) :
    review check_fe38963de0b1_61 x = .criminal ↔ supported check_fe38963de0b1_61 x :=
  supported_iff check_fe38963de0b1_61 x
example : tests check_fe38963de0b1_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5afa12e380ba_43 : Rule := ⟨"5afa12e380ba_43", .criminal, "构成犯罪的"⟩
theorem rule_5afa12e380ba_43 (x : Evidence) :
    review check_5afa12e380ba_43 x = .criminal ↔ supported check_5afa12e380ba_43 x :=
  supported_iff check_5afa12e380ba_43 x
example : tests check_5afa12e380ba_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5afa12e380ba_44 : Rule := ⟨"5afa12e380ba_44", .criminal, "构成犯罪的"⟩
theorem rule_5afa12e380ba_44 (x : Evidence) :
    review check_5afa12e380ba_44 x = .criminal ↔ supported check_5afa12e380ba_44 x :=
  supported_iff check_5afa12e380ba_44 x
example : tests check_5afa12e380ba_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_c6ceb3512dff_33 : Rule := ⟨"c6ceb3512dff_33", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_c6ceb3512dff_33 (x : Evidence) :
    review check_c6ceb3512dff_33 x = .follow ↔ supported check_c6ceb3512dff_33 x :=
  supported_iff check_c6ceb3512dff_33 x
example : tests check_c6ceb3512dff_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a64179e8574b_31 : Rule := ⟨"a64179e8574b_31", .criminal, "构成犯罪的"⟩
theorem rule_a64179e8574b_31 (x : Evidence) :
    review check_a64179e8574b_31 x = .criminal ↔ supported check_a64179e8574b_31 x :=
  supported_iff check_a64179e8574b_31 x
example : tests check_a64179e8574b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a64179e8574b_34 : Rule := ⟨"a64179e8574b_34", .criminal, "构成犯罪的"⟩
theorem rule_a64179e8574b_34 (x : Evidence) :
    review check_a64179e8574b_34 x = .criminal ↔ supported check_a64179e8574b_34 x :=
  supported_iff check_a64179e8574b_34 x
example : tests check_a64179e8574b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第七十一条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_9283ed4b6456_71 : Rule := ⟨"9283ed4b6456_71", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_9283ed4b6456_71 (x : Evidence) :
    review check_9283ed4b6456_71 x = .follow ↔ supported check_9283ed4b6456_71 x :=
  supported_iff check_9283ed4b6456_71 x
example : tests check_9283ed4b6456_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_205d0eab00a0_2 : Rule := ⟨"205d0eab00a0_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_205d0eab00a0_2 (x : Evidence) :
    review check_205d0eab00a0_2 x = .follow ↔ supported check_205d0eab00a0_2 x :=
  supported_iff check_205d0eab00a0_2 x
example : tests check_205d0eab00a0_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_205d0eab00a0_63 : Rule := ⟨"205d0eab00a0_63", .criminal, "构成犯罪的"⟩
theorem rule_205d0eab00a0_63 (x : Evidence) :
    review check_205d0eab00a0_63 x = .criminal ↔ supported check_205d0eab00a0_63 x :=
  supported_iff check_205d0eab00a0_63 x
example : tests check_205d0eab00a0_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee9f3207d4c1_67 : Rule := ⟨"ee9f3207d4c1_67", .criminal, "构成犯罪的"⟩
theorem rule_ee9f3207d4c1_67 (x : Evidence) :
    review check_ee9f3207d4c1_67 x = .criminal ↔ supported check_ee9f3207d4c1_67 x :=
  supported_iff check_ee9f3207d4c1_67 x
example : tests check_ee9f3207d4c1_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第七十八条（节选）　违反本条例规定的其他行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_81c1a6dd6b79_78 : Rule := ⟨"81c1a6dd6b79_78", .administrative, "违反本条例规定的其他行为，法律、行政法规已有规定的"⟩
theorem rule_81c1a6dd6b79_78 (x : Evidence) :
    review check_81c1a6dd6b79_78 x = .follow ↔ supported check_81c1a6dd6b79_78 x :=
  supported_iff check_81c1a6dd6b79_78 x
example : tests check_81c1a6dd6b79_78 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_128de23a49b2_51 : Rule := ⟨"128de23a49b2_51", .criminal, "构成犯罪的"⟩
theorem rule_128de23a49b2_51 (x : Evidence) :
    review check_128de23a49b2_51 x = .criminal ↔ supported check_128de23a49b2_51 x :=
  supported_iff check_128de23a49b2_51 x
example : tests check_128de23a49b2_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62e00ae2e86d_42 : Rule := ⟨"62e00ae2e86d_42", .criminal, "构成犯罪的"⟩
theorem rule_62e00ae2e86d_42 (x : Evidence) :
    review check_62e00ae2e86d_42 x = .criminal ↔ supported check_62e00ae2e86d_42 x :=
  supported_iff check_62e00ae2e86d_42 x
example : tests check_62e00ae2e86d_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edd9a7f1d50c_47 : Rule := ⟨"edd9a7f1d50c_47", .criminal, "构成犯罪的"⟩
theorem rule_edd9a7f1d50c_47 (x : Evidence) :
    review check_edd9a7f1d50c_47 x = .criminal ↔ supported check_edd9a7f1d50c_47 x :=
  supported_iff check_edd9a7f1d50c_47 x
example : tests check_edd9a7f1d50c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b9a2175b1ed_64 : Rule := ⟨"8b9a2175b1ed_64", .criminal, "构成犯罪的"⟩
theorem rule_8b9a2175b1ed_64 (x : Evidence) :
    review check_8b9a2175b1ed_64 x = .criminal ↔ supported check_8b9a2175b1ed_64 x :=
  supported_iff check_8b9a2175b1ed_64 x
example : tests check_8b9a2175b1ed_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十四条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0713ee63705a_84 : Rule := ⟨"0713ee63705a_84", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_0713ee63705a_84 (x : Evidence) :
    review check_0713ee63705a_84 x = .criminal ↔ supported check_0713ee63705a_84 x :=
  supported_iff check_0713ee63705a_84 x
example : tests check_0713ee63705a_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_204ded70c591_49 : Rule := ⟨"204ded70c591_49", .criminal, "构成犯罪的"⟩
theorem rule_204ded70c591_49 (x : Evidence) :
    review check_204ded70c591_49 x = .criminal ↔ supported check_204ded70c591_49 x :=
  supported_iff check_204ded70c591_49 x
example : tests check_204ded70c591_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_701435618c7e_22 : Rule := ⟨"701435618c7e_22", .criminal, "构成犯罪的"⟩
theorem rule_701435618c7e_22 (x : Evidence) :
    review check_701435618c7e_22 x = .criminal ↔ supported check_701435618c7e_22 x :=
  supported_iff check_701435618c7e_22 x
example : tests check_701435618c7e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_701435618c7e_25 : Rule := ⟨"701435618c7e_25", .criminal, "构成犯罪的"⟩
theorem rule_701435618c7e_25 (x : Evidence) :
    review check_701435618c7e_25 x = .criminal ↔ supported check_701435618c7e_25 x :=
  supported_iff check_701435618c7e_25 x
example : tests check_701435618c7e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72943cdb3206_74 : Rule := ⟨"72943cdb3206_74", .criminal, "构成犯罪的"⟩
theorem rule_72943cdb3206_74 (x : Evidence) :
    review check_72943cdb3206_74 x = .criminal ↔ supported check_72943cdb3206_74 x :=
  supported_iff check_72943cdb3206_74 x
example : tests check_72943cdb3206_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9a2d7f9d701_63 : Rule := ⟨"c9a2d7f9d701_63", .criminal, "构成犯罪的"⟩
theorem rule_c9a2d7f9d701_63 (x : Evidence) :
    review check_c9a2d7f9d701_63 x = .criminal ↔ supported check_c9a2d7f9d701_63 x :=
  supported_iff check_c9a2d7f9d701_63 x
example : tests check_c9a2d7f9d701_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98777e5c8912_39 : Rule := ⟨"98777e5c8912_39", .criminal, "构成犯罪的"⟩
theorem rule_98777e5c8912_39 (x : Evidence) :
    review check_98777e5c8912_39 x = .criminal ↔ supported check_98777e5c8912_39 x :=
  supported_iff check_98777e5c8912_39 x
example : tests check_98777e5c8912_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98777e5c8912_40 : Rule := ⟨"98777e5c8912_40", .criminal, "构成犯罪的"⟩
theorem rule_98777e5c8912_40 (x : Evidence) :
    review check_98777e5c8912_40 x = .criminal ↔ supported check_98777e5c8912_40 x :=
  supported_iff check_98777e5c8912_40 x
example : tests check_98777e5c8912_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efb3addc320f_48 : Rule := ⟨"efb3addc320f_48", .criminal, "构成犯罪的"⟩
theorem rule_efb3addc320f_48 (x : Evidence) :
    review check_efb3addc320f_48 x = .criminal ↔ supported check_efb3addc320f_48 x :=
  supported_iff check_efb3addc320f_48 x
example : tests check_efb3addc320f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e731cc5329d4_67 : Rule := ⟨"e731cc5329d4_67", .criminal, "构成犯罪的"⟩
theorem rule_e731cc5329d4_67 (x : Evidence) :
    review check_e731cc5329d4_67 x = .criminal ↔ supported check_e731cc5329d4_67 x :=
  supported_iff check_e731cc5329d4_67 x
example : tests check_e731cc5329d4_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e731cc5329d4_68 : Rule := ⟨"e731cc5329d4_68", .criminal, "构成犯罪的"⟩
theorem rule_e731cc5329d4_68 (x : Evidence) :
    review check_e731cc5329d4_68 x = .criminal ↔ supported check_e731cc5329d4_68 x :=
  supported_iff check_e731cc5329d4_68 x
example : tests check_e731cc5329d4_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e731cc5329d4_69 : Rule := ⟨"e731cc5329d4_69", .criminal, "构成犯罪的"⟩
theorem rule_e731cc5329d4_69 (x : Evidence) :
    review check_e731cc5329d4_69 x = .criminal ↔ supported check_e731cc5329d4_69 x :=
  supported_iff check_e731cc5329d4_69 x
example : tests check_e731cc5329d4_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_e731cc5329d4_70 : Rule := ⟨"e731cc5329d4_70", .criminal, "构成犯罪的"⟩
theorem rule_e731cc5329d4_70 (x : Evidence) :
    review check_e731cc5329d4_70 x = .criminal ↔ supported check_e731cc5329d4_70 x :=
  supported_iff check_e731cc5329d4_70 x
example : tests check_e731cc5329d4_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16c5d607e5bb_96 : Rule := ⟨"16c5d607e5bb_96", .criminal, "构成犯罪的"⟩
theorem rule_16c5d607e5bb_96 (x : Evidence) :
    review check_16c5d607e5bb_96 x = .criminal ↔ supported check_16c5d607e5bb_96 x :=
  supported_iff check_16c5d607e5bb_96 x
example : tests check_16c5d607e5bb_96 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_111af4b3a8ea_62 : Rule := ⟨"111af4b3a8ea_62", .criminal, "构成犯罪的"⟩
theorem rule_111af4b3a8ea_62 (x : Evidence) :
    review check_111af4b3a8ea_62 x = .criminal ↔ supported check_111af4b3a8ea_62 x :=
  supported_iff check_111af4b3a8ea_62 x
example : tests check_111af4b3a8ea_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第七十五条（节选）　违反本条例规定，法律、行政法规另有处罚规定的，从其规定；
法律行政法规转致
-/
def check_111af4b3a8ea_75 : Rule := ⟨"111af4b3a8ea_75", .administrative, "违反本条例规定，法律、行政法规另有处罚规定的"⟩
theorem rule_111af4b3a8ea_75 (x : Evidence) :
    review check_111af4b3a8ea_75 x = .follow ↔ supported check_111af4b3a8ea_75 x :=
  supported_iff check_111af4b3a8ea_75 x
example : tests check_111af4b3a8ea_75 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2f8cfbacd3c_23 : Rule := ⟨"a2f8cfbacd3c_23", .criminal, "构成犯罪的"⟩
theorem rule_a2f8cfbacd3c_23 (x : Evidence) :
    review check_a2f8cfbacd3c_23 x = .criminal ↔ supported check_a2f8cfbacd3c_23 x :=
  supported_iff check_a2f8cfbacd3c_23 x
example : tests check_a2f8cfbacd3c_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3679e52960b_49 : Rule := ⟨"a3679e52960b_49", .criminal, "构成犯罪的"⟩
theorem rule_a3679e52960b_49 (x : Evidence) :
    review check_a3679e52960b_49 x = .criminal ↔ supported check_a3679e52960b_49 x :=
  supported_iff check_a3679e52960b_49 x
example : tests check_a3679e52960b_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5f2a07c0d2c5_25 : Rule := ⟨"5f2a07c0d2c5_25", .judicial, "构成犯罪的"⟩
theorem rule_5f2a07c0d2c5_25 (x : Evidence) :
    review check_5f2a07c0d2c5_25 x = .judicial ↔ supported check_5f2a07c0d2c5_25 x :=
  supported_iff check_5f2a07c0d2c5_25 x
example : tests check_5f2a07c0d2c5_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8362e02d1fea_40 : Rule := ⟨"8362e02d1fea_40", .criminal, "构成犯罪的"⟩
theorem rule_8362e02d1fea_40 (x : Evidence) :
    review check_8362e02d1fea_40 x = .criminal ↔ supported check_8362e02d1fea_40 x :=
  supported_iff check_8362e02d1fea_40 x
example : tests check_8362e02d1fea_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63b1c111e238_38 : Rule := ⟨"63b1c111e238_38", .criminal, "构成犯罪的"⟩
theorem rule_63b1c111e238_38 (x : Evidence) :
    review check_63b1c111e238_38 x = .criminal ↔ supported check_63b1c111e238_38 x :=
  supported_iff check_63b1c111e238_38 x
example : tests check_63b1c111e238_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2b559d2d279_46 : Rule := ⟨"b2b559d2d279_46", .criminal, "构成犯罪的"⟩
theorem rule_b2b559d2d279_46 (x : Evidence) :
    review check_b2b559d2d279_46 x = .criminal ↔ supported check_b2b559d2d279_46 x :=
  supported_iff check_b2b559d2d279_46 x
example : tests check_b2b559d2d279_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49adac10ca29_23 : Rule := ⟨"49adac10ca29_23", .criminal, "构成犯罪的"⟩
theorem rule_49adac10ca29_23 (x : Evidence) :
    review check_49adac10ca29_23 x = .criminal ↔ supported check_49adac10ca29_23 x :=
  supported_iff check_49adac10ca29_23 x
example : tests check_49adac10ca29_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfdf99c13294_68 : Rule := ⟨"cfdf99c13294_68", .criminal, "构成犯罪的"⟩
theorem rule_cfdf99c13294_68 (x : Evidence) :
    review check_cfdf99c13294_68 x = .criminal ↔ supported check_cfdf99c13294_68 x :=
  supported_iff check_cfdf99c13294_68 x
example : tests check_cfdf99c13294_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第七十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_cfdf99c13294_72 : Rule := ⟨"cfdf99c13294_72", .judicial, "构成犯罪的"⟩
theorem rule_cfdf99c13294_72 (x : Evidence) :
    review check_cfdf99c13294_72 x = .judicial ↔ supported check_cfdf99c13294_72 x :=
  supported_iff check_cfdf99c13294_72 x
example : tests check_cfdf99c13294_72 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39d6bb55eb58_26 : Rule := ⟨"39d6bb55eb58_26", .criminal, "构成犯罪的"⟩
theorem rule_39d6bb55eb58_26 (x : Evidence) :
    review check_39d6bb55eb58_26 x = .criminal ↔ supported check_39d6bb55eb58_26 x :=
  supported_iff check_39d6bb55eb58_26 x
example : tests check_39d6bb55eb58_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c27ae4528192_13 : Rule := ⟨"c27ae4528192_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_c27ae4528192_13 (x : Evidence) :
    review check_c27ae4528192_13 x = .follow ↔ supported check_c27ae4528192_13 x :=
  supported_iff check_c27ae4528192_13 x
example : tests check_c27ae4528192_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c27ae4528192_23 : Rule := ⟨"c27ae4528192_23", .criminal, "构成犯罪的"⟩
theorem rule_c27ae4528192_23 (x : Evidence) :
    review check_c27ae4528192_23 x = .criminal ↔ supported check_c27ae4528192_23 x :=
  supported_iff check_c27ae4528192_23 x
example : tests check_c27ae4528192_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c27ae4528192_27 : Rule := ⟨"c27ae4528192_27", .criminal, "构成犯罪的"⟩
theorem rule_c27ae4528192_27 (x : Evidence) :
    review check_c27ae4528192_27 x = .criminal ↔ supported check_c27ae4528192_27 x :=
  supported_iff check_c27ae4528192_27 x
example : tests check_c27ae4528192_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a338067dce67_25 : Rule := ⟨"a338067dce67_25", .criminal, "构成犯罪的"⟩
theorem rule_a338067dce67_25 (x : Evidence) :
    review check_a338067dce67_25 x = .criminal ↔ supported check_a338067dce67_25 x :=
  supported_iff check_a338067dce67_25 x
example : tests check_a338067dce67_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50416c5d08e1_81 : Rule := ⟨"50416c5d08e1_81", .criminal, "构成犯罪的"⟩
theorem rule_50416c5d08e1_81 (x : Evidence) :
    review check_50416c5d08e1_81 x = .criminal ↔ supported check_50416c5d08e1_81 x :=
  supported_iff check_50416c5d08e1_81 x
example : tests check_50416c5d08e1_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64f30e7d3c81_57 : Rule := ⟨"64f30e7d3c81_57", .criminal, "构成犯罪的"⟩
theorem rule_64f30e7d3c81_57 (x : Evidence) :
    review check_64f30e7d3c81_57 x = .criminal ↔ supported check_64f30e7d3c81_57 x :=
  supported_iff check_64f30e7d3c81_57 x
example : tests check_64f30e7d3c81_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71241f330ea1_63 : Rule := ⟨"71241f330ea1_63", .criminal, "构成犯罪的"⟩
theorem rule_71241f330ea1_63 (x : Evidence) :
    review check_71241f330ea1_63 x = .criminal ↔ supported check_71241f330ea1_63 x :=
  supported_iff check_71241f330ea1_63 x
example : tests check_71241f330ea1_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_71241f330ea1_64 : Rule := ⟨"71241f330ea1_64", .criminal, "构成犯罪的"⟩
theorem rule_71241f330ea1_64 (x : Evidence) :
    review check_71241f330ea1_64 x = .criminal ↔ supported check_71241f330ea1_64 x :=
  supported_iff check_71241f330ea1_64 x
example : tests check_71241f330ea1_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6db9c955604_53 : Rule := ⟨"e6db9c955604_53", .criminal, "构成犯罪的"⟩
theorem rule_e6db9c955604_53 (x : Evidence) :
    review check_e6db9c955604_53 x = .criminal ↔ supported check_e6db9c955604_53 x :=
  supported_iff check_e6db9c955604_53 x
example : tests check_e6db9c955604_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3ca36c8df5f_30 : Rule := ⟨"e3ca36c8df5f_30", .criminal, "构成犯罪的"⟩
theorem rule_e3ca36c8df5f_30 (x : Evidence) :
    review check_e3ca36c8df5f_30 x = .criminal ↔ supported check_e3ca36c8df5f_30 x :=
  supported_iff check_e3ca36c8df5f_30 x
example : tests check_e3ca36c8df5f_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3a2385d78f22_39 : Rule := ⟨"3a2385d78f22_39", .judicial, "构成犯罪的"⟩
theorem rule_3a2385d78f22_39 (x : Evidence) :
    review check_3a2385d78f22_39 x = .judicial ↔ supported check_3a2385d78f22_39 x :=
  supported_iff check_3a2385d78f22_39 x
example : tests check_3a2385d78f22_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第八十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_85c95cf21135_80 : Rule := ⟨"85c95cf21135_80", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_85c95cf21135_80 (x : Evidence) :
    review check_85c95cf21135_80 x = .follow ↔ supported check_85c95cf21135_80 x :=
  supported_iff check_85c95cf21135_80 x
example : tests check_85c95cf21135_80 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_011995cd4a72_51 : Rule := ⟨"011995cd4a72_51", .criminal, "构成犯罪的"⟩
theorem rule_011995cd4a72_51 (x : Evidence) :
    review check_011995cd4a72_51 x = .criminal ↔ supported check_011995cd4a72_51 x :=
  supported_iff check_011995cd4a72_51 x
example : tests check_011995cd4a72_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a75f6250797_35 : Rule := ⟨"8a75f6250797_35", .criminal, "构成犯罪的"⟩
theorem rule_8a75f6250797_35 (x : Evidence) :
    review check_8a75f6250797_35 x = .criminal ↔ supported check_8a75f6250797_35 x :=
  supported_iff check_8a75f6250797_35 x
example : tests check_8a75f6250797_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a75f6250797_37 : Rule := ⟨"8a75f6250797_37", .criminal, "构成犯罪的"⟩
theorem rule_8a75f6250797_37 (x : Evidence) :
    review check_8a75f6250797_37 x = .criminal ↔ supported check_8a75f6250797_37 x :=
  supported_iff check_8a75f6250797_37 x
example : tests check_8a75f6250797_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a75f6250797_38 : Rule := ⟨"8a75f6250797_38", .criminal, "构成犯罪的"⟩
theorem rule_8a75f6250797_38 (x : Evidence) :
    review check_8a75f6250797_38 x = .criminal ↔ supported check_8a75f6250797_38 x :=
  supported_iff check_8a75f6250797_38 x
example : tests check_8a75f6250797_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a75f6250797_39 : Rule := ⟨"8a75f6250797_39", .criminal, "构成犯罪的"⟩
theorem rule_8a75f6250797_39 (x : Evidence) :
    review check_8a75f6250797_39 x = .criminal ↔ supported check_8a75f6250797_39 x :=
  supported_iff check_8a75f6250797_39 x
example : tests check_8a75f6250797_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2d6edecef1c_49 : Rule := ⟨"a2d6edecef1c_49", .criminal, "构成犯罪的"⟩
theorem rule_a2d6edecef1c_49 (x : Evidence) :
    review check_a2d6edecef1c_49 x = .criminal ↔ supported check_a2d6edecef1c_49 x :=
  supported_iff check_a2d6edecef1c_49 x
example : tests check_a2d6edecef1c_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2d6edecef1c_55 : Rule := ⟨"a2d6edecef1c_55", .criminal, "构成犯罪的"⟩
theorem rule_a2d6edecef1c_55 (x : Evidence) :
    review check_a2d6edecef1c_55 x = .criminal ↔ supported check_a2d6edecef1c_55 x :=
  supported_iff check_a2d6edecef1c_55 x
example : tests check_a2d6edecef1c_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有规定的，从其规定；
法律行政法规转致
-/
def check_a72f1bb9e6b2_47 : Rule := ⟨"a72f1bb9e6b2_47", .administrative, "违反本条例规定的其他行为，法律、行政法规已有规定的"⟩
theorem rule_a72f1bb9e6b2_47 (x : Evidence) :
    review check_a72f1bb9e6b2_47 x = .follow ↔ supported check_a72f1bb9e6b2_47 x :=
  supported_iff check_a72f1bb9e6b2_47 x
example : tests check_a72f1bb9e6b2_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_861609c9625e_42 : Rule := ⟨"861609c9625e_42", .judicial, "构成犯罪的"⟩
theorem rule_861609c9625e_42 (x : Evidence) :
    review check_861609c9625e_42 x = .judicial ↔ supported check_861609c9625e_42 x :=
  supported_iff check_861609c9625e_42 x
example : tests check_861609c9625e_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b963c3a0416f_48 : Rule := ⟨"b963c3a0416f_48", .criminal, "构成犯罪的"⟩
theorem rule_b963c3a0416f_48 (x : Evidence) :
    review check_b963c3a0416f_48 x = .criminal ↔ supported check_b963c3a0416f_48 x :=
  supported_iff check_b963c3a0416f_48 x
example : tests check_b963c3a0416f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59bcded3f42a_41 : Rule := ⟨"59bcded3f42a_41", .criminal, "构成犯罪的"⟩
theorem rule_59bcded3f42a_41 (x : Evidence) :
    review check_59bcded3f42a_41 x = .criminal ↔ supported check_59bcded3f42a_41 x :=
  supported_iff check_59bcded3f42a_41 x
example : tests check_59bcded3f42a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59bcded3f42a_43 : Rule := ⟨"59bcded3f42a_43", .criminal, "构成犯罪的"⟩
theorem rule_59bcded3f42a_43 (x : Evidence) :
    review check_59bcded3f42a_43 x = .criminal ↔ supported check_59bcded3f42a_43 x :=
  supported_iff check_59bcded3f42a_43 x
example : tests check_59bcded3f42a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59bcded3f42a_45 : Rule := ⟨"59bcded3f42a_45", .criminal, "构成犯罪的"⟩
theorem rule_59bcded3f42a_45 (x : Evidence) :
    review check_59bcded3f42a_45 x = .criminal ↔ supported check_59bcded3f42a_45 x :=
  supported_iff check_59bcded3f42a_45 x
example : tests check_59bcded3f42a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59bcded3f42a_46 : Rule := ⟨"59bcded3f42a_46", .criminal, "构成犯罪的"⟩
theorem rule_59bcded3f42a_46 (x : Evidence) :
    review check_59bcded3f42a_46 x = .criminal ↔ supported check_59bcded3f42a_46 x :=
  supported_iff check_59bcded3f42a_46 x
example : tests check_59bcded3f42a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eba6ccc7c2d7_58 : Rule := ⟨"eba6ccc7c2d7_58", .criminal, "构成犯罪的"⟩
theorem rule_eba6ccc7c2d7_58 (x : Evidence) :
    review check_eba6ccc7c2d7_58 x = .criminal ↔ supported check_eba6ccc7c2d7_58 x :=
  supported_iff check_eba6ccc7c2d7_58 x
example : tests check_eba6ccc7c2d7_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eba6ccc7c2d7_60 : Rule := ⟨"eba6ccc7c2d7_60", .criminal, "构成犯罪的"⟩
theorem rule_eba6ccc7c2d7_60 (x : Evidence) :
    review check_eba6ccc7c2d7_60 x = .criminal ↔ supported check_eba6ccc7c2d7_60 x :=
  supported_iff check_eba6ccc7c2d7_60 x
example : tests check_eba6ccc7c2d7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78aeaaba71f9_41 : Rule := ⟨"78aeaaba71f9_41", .criminal, "构成犯罪的"⟩
theorem rule_78aeaaba71f9_41 (x : Evidence) :
    review check_78aeaaba71f9_41 x = .criminal ↔ supported check_78aeaaba71f9_41 x :=
  supported_iff check_78aeaaba71f9_41 x
example : tests check_78aeaaba71f9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78aeaaba71f9_42 : Rule := ⟨"78aeaaba71f9_42", .criminal, "构成犯罪的"⟩
theorem rule_78aeaaba71f9_42 (x : Evidence) :
    review check_78aeaaba71f9_42 x = .criminal ↔ supported check_78aeaaba71f9_42 x :=
  supported_iff check_78aeaaba71f9_42 x
example : tests check_78aeaaba71f9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31b9e74b77e8_38 : Rule := ⟨"31b9e74b77e8_38", .criminal, "构成犯罪的"⟩
theorem rule_31b9e74b77e8_38 (x : Evidence) :
    review check_31b9e74b77e8_38 x = .criminal ↔ supported check_31b9e74b77e8_38 x :=
  supported_iff check_31b9e74b77e8_38 x
example : tests check_31b9e74b77e8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、行政法规有规定的，从其规定。
法律行政法规转致
-/
def check_f6a8a87281b7_69 : Rule := ⟨"f6a8a87281b7_69", .administrative, "违反本条例规定的行为，法律、行政法规有规定的"⟩
theorem rule_f6a8a87281b7_69 (x : Evidence) :
    review check_f6a8a87281b7_69 x = .follow ↔ supported check_f6a8a87281b7_69 x :=
  supported_iff check_f6a8a87281b7_69 x
example : tests check_f6a8a87281b7_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e597296f2b7a_2 : Rule := ⟨"e597296f2b7a_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e597296f2b7a_2 (x : Evidence) :
    review check_e597296f2b7a_2 x = .follow ↔ supported check_e597296f2b7a_2 x :=
  supported_iff check_e597296f2b7a_2 x
example : tests check_e597296f2b7a_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e597296f2b7a_38 : Rule := ⟨"e597296f2b7a_38", .criminal, "构成犯罪的"⟩
theorem rule_e597296f2b7a_38 (x : Evidence) :
    review check_e597296f2b7a_38 x = .criminal ↔ supported check_e597296f2b7a_38 x :=
  supported_iff check_e597296f2b7a_38 x
example : tests check_e597296f2b7a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e597296f2b7a_42 : Rule := ⟨"e597296f2b7a_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e597296f2b7a_42 (x : Evidence) :
    review check_e597296f2b7a_42 x = .follow ↔ supported check_e597296f2b7a_42 x :=
  supported_iff check_e597296f2b7a_42 x
example : tests check_e597296f2b7a_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c2b09fcee1e_50 : Rule := ⟨"7c2b09fcee1e_50", .criminal, "构成犯罪的"⟩
theorem rule_7c2b09fcee1e_50 (x : Evidence) :
    review check_7c2b09fcee1e_50 x = .criminal ↔ supported check_7c2b09fcee1e_50 x :=
  supported_iff check_7c2b09fcee1e_50 x
example : tests check_7c2b09fcee1e_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27b0267123e0_36 : Rule := ⟨"27b0267123e0_36", .criminal, "构成犯罪的"⟩
theorem rule_27b0267123e0_36 (x : Evidence) :
    review check_27b0267123e0_36 x = .criminal ↔ supported check_27b0267123e0_36 x :=
  supported_iff check_27b0267123e0_36 x
example : tests check_27b0267123e0_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fc163dd2369_65 : Rule := ⟨"2fc163dd2369_65", .criminal, "构成犯罪的"⟩
theorem rule_2fc163dd2369_65 (x : Evidence) :
    review check_2fc163dd2369_65 x = .criminal ↔ supported check_2fc163dd2369_65 x :=
  supported_iff check_2fc163dd2369_65 x
example : tests check_2fc163dd2369_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f3c9167d9fc_58 : Rule := ⟨"6f3c9167d9fc_58", .criminal, "构成犯罪的"⟩
theorem rule_6f3c9167d9fc_58 (x : Evidence) :
    review check_6f3c9167d9fc_58 x = .criminal ↔ supported check_6f3c9167d9fc_58 x :=
  supported_iff check_6f3c9167d9fc_58 x
example : tests check_6f3c9167d9fc_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f3c9167d9fc_59 : Rule := ⟨"6f3c9167d9fc_59", .criminal, "构成犯罪的"⟩
theorem rule_6f3c9167d9fc_59 (x : Evidence) :
    review check_6f3c9167d9fc_59 x = .criminal ↔ supported check_6f3c9167d9fc_59 x :=
  supported_iff check_6f3c9167d9fc_59 x
example : tests check_6f3c9167d9fc_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd176c1254da_48 : Rule := ⟨"cd176c1254da_48", .criminal, "构成犯罪的"⟩
theorem rule_cd176c1254da_48 (x : Evidence) :
    review check_cd176c1254da_48 x = .criminal ↔ supported check_cd176c1254da_48 x :=
  supported_iff check_cd176c1254da_48 x
example : tests check_cd176c1254da_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e832468b6ebf_2 : Rule := ⟨"e832468b6ebf_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e832468b6ebf_2 (x : Evidence) :
    review check_e832468b6ebf_2 x = .follow ↔ supported check_e832468b6ebf_2 x :=
  supported_iff check_e832468b6ebf_2 x
example : tests check_e832468b6ebf_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_a2ba1dbb9968_9 : Rule := ⟨"a2ba1dbb9968_9", .regulations, "法律、法规另有规定的"⟩
theorem rule_a2ba1dbb9968_9 (x : Evidence) :
    review check_a2ba1dbb9968_9 x = .follow ↔ supported check_a2ba1dbb9968_9 x :=
  supported_iff check_a2ba1dbb9968_9 x
example : tests check_a2ba1dbb9968_9 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2ba1dbb9968_35 : Rule := ⟨"a2ba1dbb9968_35", .criminal, "构成犯罪的"⟩
theorem rule_a2ba1dbb9968_35 (x : Evidence) :
    review check_a2ba1dbb9968_35 x = .criminal ↔ supported check_a2ba1dbb9968_35 x :=
  supported_iff check_a2ba1dbb9968_35 x
example : tests check_a2ba1dbb9968_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68f1d18be020_20 : Rule := ⟨"68f1d18be020_20", .criminal, "构成犯罪的"⟩
theorem rule_68f1d18be020_20 (x : Evidence) :
    review check_68f1d18be020_20 x = .criminal ↔ supported check_68f1d18be020_20 x :=
  supported_iff check_68f1d18be020_20 x
example : tests check_68f1d18be020_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68f1d18be020_21 : Rule := ⟨"68f1d18be020_21", .criminal, "构成犯罪的"⟩
theorem rule_68f1d18be020_21 (x : Evidence) :
    review check_68f1d18be020_21 x = .criminal ↔ supported check_68f1d18be020_21 x :=
  supported_iff check_68f1d18be020_21 x
example : tests check_68f1d18be020_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aadfa7586b43_64 : Rule := ⟨"aadfa7586b43_64", .criminal, "构成犯罪的"⟩
theorem rule_aadfa7586b43_64 (x : Evidence) :
    review check_aadfa7586b43_64 x = .criminal ↔ supported check_aadfa7586b43_64 x :=
  supported_iff check_aadfa7586b43_64 x
example : tests check_aadfa7586b43_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第七十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_eec7fa385f1c_73 : Rule := ⟨"eec7fa385f1c_73", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_eec7fa385f1c_73 (x : Evidence) :
    review check_eec7fa385f1c_73 x = .follow ↔ supported check_eec7fa385f1c_73 x :=
  supported_iff check_eec7fa385f1c_73 x
example : tests check_eec7fa385f1c_73 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abfd3a490c9c_48 : Rule := ⟨"abfd3a490c9c_48", .criminal, "构成犯罪的"⟩
theorem rule_abfd3a490c9c_48 (x : Evidence) :
    review check_abfd3a490c9c_48 x = .criminal ↔ supported check_abfd3a490c9c_48 x :=
  supported_iff check_abfd3a490c9c_48 x
example : tests check_abfd3a490c9c_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1e3bca57542_51 : Rule := ⟨"a1e3bca57542_51", .criminal, "构成犯罪的"⟩
theorem rule_a1e3bca57542_51 (x : Evidence) :
    review check_a1e3bca57542_51 x = .criminal ↔ supported check_a1e3bca57542_51 x :=
  supported_iff check_a1e3bca57542_51 x
example : tests check_a1e3bca57542_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a1e3bca57542_55 : Rule := ⟨"a1e3bca57542_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a1e3bca57542_55 (x : Evidence) :
    review check_a1e3bca57542_55 x = .follow ↔ supported check_a1e3bca57542_55 x :=
  supported_iff check_a1e3bca57542_55 x
example : tests check_a1e3bca57542_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b40629d06a8d_34 : Rule := ⟨"b40629d06a8d_34", .criminal, "构成犯罪的"⟩
theorem rule_b40629d06a8d_34 (x : Evidence) :
    review check_b40629d06a8d_34 x = .criminal ↔ supported check_b40629d06a8d_34 x :=
  supported_iff check_b40629d06a8d_34 x
example : tests check_b40629d06a8d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f605177db084_42 : Rule := ⟨"f605177db084_42", .criminal, "构成犯罪的"⟩
theorem rule_f605177db084_42 (x : Evidence) :
    review check_f605177db084_42 x = .criminal ↔ supported check_f605177db084_42 x :=
  supported_iff check_f605177db084_42 x
example : tests check_f605177db084_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6271251644c5_58 : Rule := ⟨"6271251644c5_58", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6271251644c5_58 (x : Evidence) :
    review check_6271251644c5_58 x = .follow ↔ supported check_6271251644c5_58 x :=
  supported_iff check_6271251644c5_58 x
example : tests check_6271251644c5_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11bc839b1335_68 : Rule := ⟨"11bc839b1335_68", .criminal, "构成犯罪的"⟩
theorem rule_11bc839b1335_68 (x : Evidence) :
    review check_11bc839b1335_68 x = .criminal ↔ supported check_11bc839b1335_68 x :=
  supported_iff check_11bc839b1335_68 x
example : tests check_11bc839b1335_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cba8fe9d43a_58 : Rule := ⟨"7cba8fe9d43a_58", .criminal, "构成犯罪的"⟩
theorem rule_7cba8fe9d43a_58 (x : Evidence) :
    review check_7cba8fe9d43a_58 x = .criminal ↔ supported check_7cba8fe9d43a_58 x :=
  supported_iff check_7cba8fe9d43a_58 x
example : tests check_7cba8fe9d43a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十八条（节选）　违反本条例规定，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_5929cc01053f_38 : Rule := ⟨"5929cc01053f_38", .regulations, "违反本条例规定，法律、法规另有处罚规定的"⟩
theorem rule_5929cc01053f_38 (x : Evidence) :
    review check_5929cc01053f_38 x = .follow ↔ supported check_5929cc01053f_38 x :=
  supported_iff check_5929cc01053f_38 x
example : tests check_5929cc01053f_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5929cc01053f_48 : Rule := ⟨"5929cc01053f_48", .criminal, "构成犯罪的"⟩
theorem rule_5929cc01053f_48 (x : Evidence) :
    review check_5929cc01053f_48 x = .criminal ↔ supported check_5929cc01053f_48 x :=
  supported_iff check_5929cc01053f_48 x
example : tests check_5929cc01053f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66b50374a6d6_60 : Rule := ⟨"66b50374a6d6_60", .criminal, "构成犯罪的"⟩
theorem rule_66b50374a6d6_60 (x : Evidence) :
    review check_66b50374a6d6_60 x = .criminal ↔ supported check_66b50374a6d6_60 x :=
  supported_iff check_66b50374a6d6_60 x
example : tests check_66b50374a6d6_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6bc2931737d_59 : Rule := ⟨"e6bc2931737d_59", .criminal, "构成犯罪的"⟩
theorem rule_e6bc2931737d_59 (x : Evidence) :
    review check_e6bc2931737d_59 x = .criminal ↔ supported check_e6bc2931737d_59 x :=
  supported_iff check_e6bc2931737d_59 x
example : tests check_e6bc2931737d_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6bc2931737d_66 : Rule := ⟨"e6bc2931737d_66", .criminal, "构成犯罪的"⟩
theorem rule_e6bc2931737d_66 (x : Evidence) :
    review check_e6bc2931737d_66 x = .criminal ↔ supported check_e6bc2931737d_66 x :=
  supported_iff check_e6bc2931737d_66 x
example : tests check_e6bc2931737d_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_b5e7776a47e1_16 : Rule := ⟨"b5e7776a47e1_16", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_b5e7776a47e1_16 (x : Evidence) :
    review check_b5e7776a47e1_16 x = .follow ↔ supported check_b5e7776a47e1_16 x :=
  supported_iff check_b5e7776a47e1_16 x
example : tests check_b5e7776a47e1_16 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
