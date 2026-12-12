import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_86ca08137400_28 : Rule := ⟨"86ca08137400_28", .judicial, "构成犯罪的"⟩
theorem rule_86ca08137400_28 (x : Evidence) :
    review check_86ca08137400_28 x = .judicial ↔ supported check_86ca08137400_28 x :=
  supported_iff check_86ca08137400_28 x
example : tests check_86ca08137400_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f0485f73fb01_42 : Rule := ⟨"f0485f73fb01_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f0485f73fb01_42 (x : Evidence) :
    review check_f0485f73fb01_42 x = .follow ↔ supported check_f0485f73fb01_42 x :=
  supported_iff check_f0485f73fb01_42 x
example : tests check_f0485f73fb01_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0485f73fb01_46 : Rule := ⟨"f0485f73fb01_46", .criminal, "构成犯罪的"⟩
theorem rule_f0485f73fb01_46 (x : Evidence) :
    review check_f0485f73fb01_46 x = .criminal ↔ supported check_f0485f73fb01_46 x :=
  supported_iff check_f0485f73fb01_46 x
example : tests check_f0485f73fb01_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a212e78adea_18 : Rule := ⟨"2a212e78adea_18", .criminal, "构成犯罪的"⟩
theorem rule_2a212e78adea_18 (x : Evidence) :
    review check_2a212e78adea_18 x = .criminal ↔ supported check_2a212e78adea_18 x :=
  supported_iff check_2a212e78adea_18 x
example : tests check_2a212e78adea_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_a34320c337fa_14 : Rule := ⟨"a34320c337fa_14", .regulations, "法律、法规另有规定的"⟩
theorem rule_a34320c337fa_14 (x : Evidence) :
    review check_a34320c337fa_14 x = .follow ↔ supported check_a34320c337fa_14 x :=
  supported_iff check_a34320c337fa_14 x
example : tests check_a34320c337fa_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a34320c337fa_34 : Rule := ⟨"a34320c337fa_34", .criminal, "构成犯罪的"⟩
theorem rule_a34320c337fa_34 (x : Evidence) :
    review check_a34320c337fa_34 x = .criminal ↔ supported check_a34320c337fa_34 x :=
  supported_iff check_a34320c337fa_34 x
example : tests check_a34320c337fa_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a34320c337fa_35 : Rule := ⟨"a34320c337fa_35", .criminal, "构成犯罪的"⟩
theorem rule_a34320c337fa_35 (x : Evidence) :
    review check_a34320c337fa_35 x = .criminal ↔ supported check_a34320c337fa_35 x :=
  supported_iff check_a34320c337fa_35 x
example : tests check_a34320c337fa_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fc0418839e1d_42 : Rule := ⟨"fc0418839e1d_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fc0418839e1d_42 (x : Evidence) :
    review check_fc0418839e1d_42 x = .follow ↔ supported check_fc0418839e1d_42 x :=
  supported_iff check_fc0418839e1d_42 x
example : tests check_fc0418839e1d_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c2dd2bc45fb5_55 : Rule := ⟨"c2dd2bc45fb5_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c2dd2bc45fb5_55 (x : Evidence) :
    review check_c2dd2bc45fb5_55 x = .follow ↔ supported check_c2dd2bc45fb5_55 x :=
  supported_iff check_c2dd2bc45fb5_55 x
example : tests check_c2dd2bc45fb5_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2dd2bc45fb5_59 : Rule := ⟨"c2dd2bc45fb5_59", .criminal, "构成犯罪的"⟩
theorem rule_c2dd2bc45fb5_59 (x : Evidence) :
    review check_c2dd2bc45fb5_59 x = .criminal ↔ supported check_c2dd2bc45fb5_59 x :=
  supported_iff check_c2dd2bc45fb5_59 x
example : tests check_c2dd2bc45fb5_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第六十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0bcad175eeac_60 : Rule := ⟨"0bcad175eeac_60", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0bcad175eeac_60 (x : Evidence) :
    review check_0bcad175eeac_60 x = .follow ↔ supported check_0bcad175eeac_60 x :=
  supported_iff check_0bcad175eeac_60 x
example : tests check_0bcad175eeac_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2395f509a9ed_62 : Rule := ⟨"2395f509a9ed_62", .criminal, "构成犯罪的"⟩
theorem rule_2395f509a9ed_62 (x : Evidence) :
    review check_2395f509a9ed_62 x = .criminal ↔ supported check_2395f509a9ed_62 x :=
  supported_iff check_2395f509a9ed_62 x
example : tests check_2395f509a9ed_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5960372a926a_55 : Rule := ⟨"5960372a926a_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5960372a926a_55 (x : Evidence) :
    review check_5960372a926a_55 x = .follow ↔ supported check_5960372a926a_55 x :=
  supported_iff check_5960372a926a_55 x
example : tests check_5960372a926a_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fe2ad679a073_77 : Rule := ⟨"fe2ad679a073_77", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fe2ad679a073_77 (x : Evidence) :
    review check_fe2ad679a073_77 x = .follow ↔ supported check_fe2ad679a073_77 x :=
  supported_iff check_fe2ad679a073_77 x
example : tests check_fe2ad679a073_77 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe2ad679a073_83 : Rule := ⟨"fe2ad679a073_83", .criminal, "构成犯罪的"⟩
theorem rule_fe2ad679a073_83 (x : Evidence) :
    review check_fe2ad679a073_83 x = .criminal ↔ supported check_fe2ad679a073_83 x :=
  supported_iff check_fe2ad679a073_83 x
example : tests check_fe2ad679a073_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b348a4d7de94_52 : Rule := ⟨"b348a4d7de94_52", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b348a4d7de94_52 (x : Evidence) :
    review check_b348a4d7de94_52 x = .follow ↔ supported check_b348a4d7de94_52 x :=
  supported_iff check_b348a4d7de94_52 x
example : tests check_b348a4d7de94_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b348a4d7de94_56 : Rule := ⟨"b348a4d7de94_56", .criminal, "构成犯罪的"⟩
theorem rule_b348a4d7de94_56 (x : Evidence) :
    review check_b348a4d7de94_56 x = .criminal ↔ supported check_b348a4d7de94_56 x :=
  supported_iff check_b348a4d7de94_56 x
example : tests check_b348a4d7de94_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_730129860432_42 : Rule := ⟨"730129860432_42", .criminal, "构成犯罪的"⟩
theorem rule_730129860432_42 (x : Evidence) :
    review check_730129860432_42 x = .criminal ↔ supported check_730129860432_42 x :=
  supported_iff check_730129860432_42 x
example : tests check_730129860432_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_62377885dc7e_30 : Rule := ⟨"62377885dc7e_30", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_62377885dc7e_30 (x : Evidence) :
    review check_62377885dc7e_30 x = .follow ↔ supported check_62377885dc7e_30 x :=
  supported_iff check_62377885dc7e_30 x
example : tests check_62377885dc7e_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_633b3e8c3d07_44 : Rule := ⟨"633b3e8c3d07_44", .criminal, "构成犯罪的"⟩
theorem rule_633b3e8c3d07_44 (x : Evidence) :
    review check_633b3e8c3d07_44 x = .criminal ↔ supported check_633b3e8c3d07_44 x :=
  supported_iff check_633b3e8c3d07_44 x
example : tests check_633b3e8c3d07_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_04ff206d1311_24 : Rule := ⟨"04ff206d1311_24", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_04ff206d1311_24 (x : Evidence) :
    review check_04ff206d1311_24 x = .follow ↔ supported check_04ff206d1311_24 x :=
  supported_iff check_04ff206d1311_24 x
example : tests check_04ff206d1311_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04ff206d1311_30 : Rule := ⟨"04ff206d1311_30", .criminal, "构成犯罪的"⟩
theorem rule_04ff206d1311_30 (x : Evidence) :
    review check_04ff206d1311_30 x = .criminal ↔ supported check_04ff206d1311_30 x :=
  supported_iff check_04ff206d1311_30 x
example : tests check_04ff206d1311_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十二条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_7b2fa61a8f39_12 : Rule := ⟨"7b2fa61a8f39_12", .statutes, "法律另有规定的"⟩
theorem rule_7b2fa61a8f39_12 (x : Evidence) :
    review check_7b2fa61a8f39_12 x = .follow ↔ supported check_7b2fa61a8f39_12 x :=
  supported_iff check_7b2fa61a8f39_12 x
example : tests check_7b2fa61a8f39_12 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1c723a84d3c9_21 : Rule := ⟨"1c723a84d3c9_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1c723a84d3c9_21 (x : Evidence) :
    review check_1c723a84d3c9_21 x = .follow ↔ supported check_1c723a84d3c9_21 x :=
  supported_iff check_1c723a84d3c9_21 x
example : tests check_1c723a84d3c9_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c723a84d3c9_23 : Rule := ⟨"1c723a84d3c9_23", .criminal, "构成犯罪的"⟩
theorem rule_1c723a84d3c9_23 (x : Evidence) :
    review check_1c723a84d3c9_23 x = .criminal ↔ supported check_1c723a84d3c9_23 x :=
  supported_iff check_1c723a84d3c9_23 x
example : tests check_1c723a84d3c9_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第二十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7da12695197_21 : Rule := ⟨"f7da12695197_21", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_f7da12695197_21 (x : Evidence) :
    review check_f7da12695197_21 x = .criminal ↔ supported check_f7da12695197_21 x :=
  supported_iff check_f7da12695197_21 x
example : tests check_f7da12695197_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7da12695197_22 : Rule := ⟨"f7da12695197_22", .criminal, "构成犯罪的"⟩
theorem rule_f7da12695197_22 (x : Evidence) :
    review check_f7da12695197_22 x = .criminal ↔ supported check_f7da12695197_22 x :=
  supported_iff check_f7da12695197_22 x
example : tests check_f7da12695197_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1df5fb211bee_19 : Rule := ⟨"1df5fb211bee_19", .criminal, "构成犯罪的"⟩
theorem rule_1df5fb211bee_19 (x : Evidence) :
    review check_1df5fb211bee_19 x = .criminal ↔ supported check_1df5fb211bee_19 x :=
  supported_iff check_1df5fb211bee_19 x
example : tests check_1df5fb211bee_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6990b51241d3_33 : Rule := ⟨"6990b51241d3_33", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_6990b51241d3_33 (x : Evidence) :
    review check_6990b51241d3_33 x = .follow ↔ supported check_6990b51241d3_33 x :=
  supported_iff check_6990b51241d3_33 x
example : tests check_6990b51241d3_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6990b51241d3_37 : Rule := ⟨"6990b51241d3_37", .criminal, "构成犯罪的"⟩
theorem rule_6990b51241d3_37 (x : Evidence) :
    review check_6990b51241d3_37 x = .criminal ↔ supported check_6990b51241d3_37 x :=
  supported_iff check_6990b51241d3_37 x
example : tests check_6990b51241d3_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_de15729894bf_45 : Rule := ⟨"de15729894bf_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_de15729894bf_45 (x : Evidence) :
    review check_de15729894bf_45 x = .follow ↔ supported check_de15729894bf_45 x :=
  supported_iff check_de15729894bf_45 x
example : tests check_de15729894bf_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de15729894bf_50 : Rule := ⟨"de15729894bf_50", .criminal, "构成犯罪的"⟩
theorem rule_de15729894bf_50 (x : Evidence) :
    review check_de15729894bf_50 x = .criminal ↔ supported check_de15729894bf_50 x :=
  supported_iff check_de15729894bf_50 x
example : tests check_de15729894bf_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_58fa8103b34b_47 : Rule := ⟨"58fa8103b34b_47", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_58fa8103b34b_47 (x : Evidence) :
    review check_58fa8103b34b_47 x = .follow ↔ supported check_58fa8103b34b_47 x :=
  supported_iff check_58fa8103b34b_47 x
example : tests check_58fa8103b34b_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58fa8103b34b_48 : Rule := ⟨"58fa8103b34b_48", .criminal, "构成犯罪的"⟩
theorem rule_58fa8103b34b_48 (x : Evidence) :
    review check_58fa8103b34b_48 x = .criminal ↔ supported check_58fa8103b34b_48 x :=
  supported_iff check_58fa8103b34b_48 x
example : tests check_58fa8103b34b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9df9532956e3_40 : Rule := ⟨"9df9532956e3_40", .criminal, "构成犯罪的"⟩
theorem rule_9df9532956e3_40 (x : Evidence) :
    review check_9df9532956e3_40 x = .criminal ↔ supported check_9df9532956e3_40 x :=
  supported_iff check_9df9532956e3_40 x
example : tests check_9df9532956e3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e1b40d7d1d8a_2 : Rule := ⟨"e1b40d7d1d8a_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_e1b40d7d1d8a_2 (x : Evidence) :
    review check_e1b40d7d1d8a_2 x = .follow ↔ supported check_e1b40d7d1d8a_2 x :=
  supported_iff check_e1b40d7d1d8a_2 x
example : tests check_e1b40d7d1d8a_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f080900bd144_37 : Rule := ⟨"f080900bd144_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f080900bd144_37 (x : Evidence) :
    review check_f080900bd144_37 x = .follow ↔ supported check_f080900bd144_37 x :=
  supported_iff check_f080900bd144_37 x
example : tests check_f080900bd144_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f080900bd144_41 : Rule := ⟨"f080900bd144_41", .criminal, "构成犯罪的"⟩
theorem rule_f080900bd144_41 (x : Evidence) :
    review check_f080900bd144_41 x = .criminal ↔ supported check_f080900bd144_41 x :=
  supported_iff check_f080900bd144_41 x
example : tests check_f080900bd144_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a43f45a88a07_30 : Rule := ⟨"a43f45a88a07_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a43f45a88a07_30 (x : Evidence) :
    review check_a43f45a88a07_30 x = .follow ↔ supported check_a43f45a88a07_30 x :=
  supported_iff check_a43f45a88a07_30 x
example : tests check_a43f45a88a07_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a43f45a88a07_33 : Rule := ⟨"a43f45a88a07_33", .criminal, "构成犯罪的"⟩
theorem rule_a43f45a88a07_33 (x : Evidence) :
    review check_a43f45a88a07_33 x = .criminal ↔ supported check_a43f45a88a07_33 x :=
  supported_iff check_a43f45a88a07_33 x
example : tests check_a43f45a88a07_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d1d6580b7926_39 : Rule := ⟨"d1d6580b7926_39", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_d1d6580b7926_39 (x : Evidence) :
    review check_d1d6580b7926_39 x = .follow ↔ supported check_d1d6580b7926_39 x :=
  supported_iff check_d1d6580b7926_39 x
example : tests check_d1d6580b7926_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1d6580b7926_42 : Rule := ⟨"d1d6580b7926_42", .criminal, "构成犯罪的"⟩
theorem rule_d1d6580b7926_42 (x : Evidence) :
    review check_d1d6580b7926_42 x = .criminal ↔ supported check_d1d6580b7926_42 x :=
  supported_iff check_d1d6580b7926_42 x
example : tests check_d1d6580b7926_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十六条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a9176b608e05_46 : Rule := ⟨"a9176b608e05_46", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_a9176b608e05_46 (x : Evidence) :
    review check_a9176b608e05_46 x = .follow ↔ supported check_a9176b608e05_46 x :=
  supported_iff check_a9176b608e05_46 x
example : tests check_a9176b608e05_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9176b608e05_48 : Rule := ⟨"a9176b608e05_48", .criminal, "构成犯罪的"⟩
theorem rule_a9176b608e05_48 (x : Evidence) :
    review check_a9176b608e05_48 x = .criminal ↔ supported check_a9176b608e05_48 x :=
  supported_iff check_a9176b608e05_48 x
example : tests check_a9176b608e05_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e2051e25932_27 : Rule := ⟨"2e2051e25932_27", .criminal, "构成犯罪的"⟩
theorem rule_2e2051e25932_27 (x : Evidence) :
    review check_2e2051e25932_27 x = .criminal ↔ supported check_2e2051e25932_27 x :=
  supported_iff check_2e2051e25932_27 x
example : tests check_2e2051e25932_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b777bb285ffe_37 : Rule := ⟨"b777bb285ffe_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b777bb285ffe_37 (x : Evidence) :
    review check_b777bb285ffe_37 x = .follow ↔ supported check_b777bb285ffe_37 x :=
  supported_iff check_b777bb285ffe_37 x
example : tests check_b777bb285ffe_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1eea07e43284_23 : Rule := ⟨"1eea07e43284_23", .criminal, "构成犯罪的"⟩
theorem rule_1eea07e43284_23 (x : Evidence) :
    review check_1eea07e43284_23 x = .criminal ↔ supported check_1eea07e43284_23 x :=
  supported_iff check_1eea07e43284_23 x
example : tests check_1eea07e43284_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1eea07e43284_26 : Rule := ⟨"1eea07e43284_26", .criminal, "构成犯罪的"⟩
theorem rule_1eea07e43284_26 (x : Evidence) :
    review check_1eea07e43284_26 x = .criminal ↔ supported check_1eea07e43284_26 x :=
  supported_iff check_1eea07e43284_26 x
example : tests check_1eea07e43284_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8cac99031325_49 : Rule := ⟨"8cac99031325_49", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_8cac99031325_49 (x : Evidence) :
    review check_8cac99031325_49 x = .follow ↔ supported check_8cac99031325_49 x :=
  supported_iff check_8cac99031325_49 x
example : tests check_8cac99031325_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cac99031325_54 : Rule := ⟨"8cac99031325_54", .criminal, "构成犯罪的"⟩
theorem rule_8cac99031325_54 (x : Evidence) :
    review check_8cac99031325_54 x = .criminal ↔ supported check_8cac99031325_54 x :=
  supported_iff check_8cac99031325_54 x
example : tests check_8cac99031325_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36d476ebea05_23 : Rule := ⟨"36d476ebea05_23", .criminal, "构成犯罪的"⟩
theorem rule_36d476ebea05_23 (x : Evidence) :
    review check_36d476ebea05_23 x = .criminal ↔ supported check_36d476ebea05_23 x :=
  supported_iff check_36d476ebea05_23 x
example : tests check_36d476ebea05_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36d476ebea05_24 : Rule := ⟨"36d476ebea05_24", .criminal, "构成犯罪的"⟩
theorem rule_36d476ebea05_24 (x : Evidence) :
    review check_36d476ebea05_24 x = .criminal ↔ supported check_36d476ebea05_24 x :=
  supported_iff check_36d476ebea05_24 x
example : tests check_36d476ebea05_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dab65973c46_50 : Rule := ⟨"9dab65973c46_50", .criminal, "构成犯罪的"⟩
theorem rule_9dab65973c46_50 (x : Evidence) :
    review check_9dab65973c46_50 x = .criminal ↔ supported check_9dab65973c46_50 x :=
  supported_iff check_9dab65973c46_50 x
example : tests check_9dab65973c46_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5d58f81c4c83_41 : Rule := ⟨"5d58f81c4c83_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5d58f81c4c83_41 (x : Evidence) :
    review check_5d58f81c4c83_41 x = .follow ↔ supported check_5d58f81c4c83_41 x :=
  supported_iff check_5d58f81c4c83_41 x
example : tests check_5d58f81c4c83_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d58f81c4c83_46 : Rule := ⟨"5d58f81c4c83_46", .criminal, "构成犯罪的"⟩
theorem rule_5d58f81c4c83_46 (x : Evidence) :
    review check_5d58f81c4c83_46 x = .criminal ↔ supported check_5d58f81c4c83_46 x :=
  supported_iff check_5d58f81c4c83_46 x
example : tests check_5d58f81c4c83_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6104692c48a8_25 : Rule := ⟨"6104692c48a8_25", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_6104692c48a8_25 (x : Evidence) :
    review check_6104692c48a8_25 x = .follow ↔ supported check_6104692c48a8_25 x :=
  supported_iff check_6104692c48a8_25 x
example : tests check_6104692c48a8_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6104692c48a8_28 : Rule := ⟨"6104692c48a8_28", .criminal, "构成犯罪的"⟩
theorem rule_6104692c48a8_28 (x : Evidence) :
    review check_6104692c48a8_28 x = .criminal ↔ supported check_6104692c48a8_28 x :=
  supported_iff check_6104692c48a8_28 x
example : tests check_6104692c48a8_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_841d0bc83b42_22 : Rule := ⟨"841d0bc83b42_22", .criminal, "构成犯罪的"⟩
theorem rule_841d0bc83b42_22 (x : Evidence) :
    review check_841d0bc83b42_22 x = .criminal ↔ supported check_841d0bc83b42_22 x :=
  supported_iff check_841d0bc83b42_22 x
example : tests check_841d0bc83b42_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d4fabcc0b2f3_62 : Rule := ⟨"d4fabcc0b2f3_62", .regulations, "法律、法规另有规定的"⟩
theorem rule_d4fabcc0b2f3_62 (x : Evidence) :
    review check_d4fabcc0b2f3_62 x = .follow ↔ supported check_d4fabcc0b2f3_62 x :=
  supported_iff check_d4fabcc0b2f3_62 x
example : tests check_d4fabcc0b2f3_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d4fabcc0b2f3_65 : Rule := ⟨"d4fabcc0b2f3_65", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d4fabcc0b2f3_65 (x : Evidence) :
    review check_d4fabcc0b2f3_65 x = .follow ↔ supported check_d4fabcc0b2f3_65 x :=
  supported_iff check_d4fabcc0b2f3_65 x
example : tests check_d4fabcc0b2f3_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d4fabcc0b2f3_69 : Rule := ⟨"d4fabcc0b2f3_69", .regulations, "法律、法规另有规定的"⟩
theorem rule_d4fabcc0b2f3_69 (x : Evidence) :
    review check_d4fabcc0b2f3_69 x = .follow ↔ supported check_d4fabcc0b2f3_69 x :=
  supported_iff check_d4fabcc0b2f3_69 x
example : tests check_d4fabcc0b2f3_69 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92cac1c3cecb_44 : Rule := ⟨"92cac1c3cecb_44", .criminal, "构成犯罪的"⟩
theorem rule_92cac1c3cecb_44 (x : Evidence) :
    review check_92cac1c3cecb_44 x = .criminal ↔ supported check_92cac1c3cecb_44 x :=
  supported_iff check_92cac1c3cecb_44 x
example : tests check_92cac1c3cecb_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9154d71e5356_40 : Rule := ⟨"9154d71e5356_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9154d71e5356_40 (x : Evidence) :
    review check_9154d71e5356_40 x = .follow ↔ supported check_9154d71e5356_40 x :=
  supported_iff check_9154d71e5356_40 x
example : tests check_9154d71e5356_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9154d71e5356_44 : Rule := ⟨"9154d71e5356_44", .criminal, "构成犯罪的"⟩
theorem rule_9154d71e5356_44 (x : Evidence) :
    review check_9154d71e5356_44 x = .criminal ↔ supported check_9154d71e5356_44 x :=
  supported_iff check_9154d71e5356_44 x
example : tests check_9154d71e5356_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32129975602c_15 : Rule := ⟨"32129975602c_15", .criminal, "构成犯罪的"⟩
theorem rule_32129975602c_15 (x : Evidence) :
    review check_32129975602c_15 x = .criminal ↔ supported check_32129975602c_15 x :=
  supported_iff check_32129975602c_15 x
example : tests check_32129975602c_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3bcc3d766935_40 : Rule := ⟨"3bcc3d766935_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3bcc3d766935_40 (x : Evidence) :
    review check_3bcc3d766935_40 x = .follow ↔ supported check_3bcc3d766935_40 x :=
  supported_iff check_3bcc3d766935_40 x
example : tests check_3bcc3d766935_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bcc3d766935_43 : Rule := ⟨"3bcc3d766935_43", .criminal, "构成犯罪的"⟩
theorem rule_3bcc3d766935_43 (x : Evidence) :
    review check_3bcc3d766935_43 x = .criminal ↔ supported check_3bcc3d766935_43 x :=
  supported_iff check_3bcc3d766935_43 x
example : tests check_3bcc3d766935_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_11feb2690c8f_36 : Rule := ⟨"11feb2690c8f_36", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_11feb2690c8f_36 (x : Evidence) :
    review check_11feb2690c8f_36 x = .follow ↔ supported check_11feb2690c8f_36 x :=
  supported_iff check_11feb2690c8f_36 x
example : tests check_11feb2690c8f_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11feb2690c8f_38 : Rule := ⟨"11feb2690c8f_38", .criminal, "构成犯罪的"⟩
theorem rule_11feb2690c8f_38 (x : Evidence) :
    review check_11feb2690c8f_38 x = .criminal ↔ supported check_11feb2690c8f_38 x :=
  supported_iff check_11feb2690c8f_38 x
example : tests check_11feb2690c8f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_00c0b51e63f3_24 : Rule := ⟨"00c0b51e63f3_24", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_00c0b51e63f3_24 (x : Evidence) :
    review check_00c0b51e63f3_24 x = .follow ↔ supported check_00c0b51e63f3_24 x :=
  supported_iff check_00c0b51e63f3_24 x
example : tests check_00c0b51e63f3_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00c0b51e63f3_26 : Rule := ⟨"00c0b51e63f3_26", .criminal, "构成犯罪的"⟩
theorem rule_00c0b51e63f3_26 (x : Evidence) :
    review check_00c0b51e63f3_26 x = .criminal ↔ supported check_00c0b51e63f3_26 x :=
  supported_iff check_00c0b51e63f3_26 x
example : tests check_00c0b51e63f3_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第四十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cc9c866624d6_40 : Rule := ⟨"cc9c866624d6_40", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_cc9c866624d6_40 (x : Evidence) :
    review check_cc9c866624d6_40 x = .follow ↔ supported check_cc9c866624d6_40 x :=
  supported_iff check_cc9c866624d6_40 x
example : tests check_cc9c866624d6_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc9c866624d6_48 : Rule := ⟨"cc9c866624d6_48", .criminal, "构成犯罪的"⟩
theorem rule_cc9c866624d6_48 (x : Evidence) :
    review check_cc9c866624d6_48 x = .criminal ↔ supported check_cc9c866624d6_48 x :=
  supported_iff check_cc9c866624d6_48 x
example : tests check_cc9c866624d6_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e1a12cb1528a_34 : Rule := ⟨"e1a12cb1528a_34", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e1a12cb1528a_34 (x : Evidence) :
    review check_e1a12cb1528a_34 x = .follow ↔ supported check_e1a12cb1528a_34 x :=
  supported_iff check_e1a12cb1528a_34 x
example : tests check_e1a12cb1528a_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_e1a12cb1528a_38 : Rule := ⟨"e1a12cb1528a_38", .criminal, "构成犯罪的"⟩
theorem rule_e1a12cb1528a_38 (x : Evidence) :
    review check_e1a12cb1528a_38 x = .criminal ↔ supported check_e1a12cb1528a_38 x :=
  supported_iff check_e1a12cb1528a_38 x
example : tests check_e1a12cb1528a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4caa582a66f_22 : Rule := ⟨"e4caa582a66f_22", .criminal, "构成犯罪的"⟩
theorem rule_e4caa582a66f_22 (x : Evidence) :
    review check_e4caa582a66f_22 x = .criminal ↔ supported check_e4caa582a66f_22 x :=
  supported_iff check_e4caa582a66f_22 x
example : tests check_e4caa582a66f_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bf401be61809_48 : Rule := ⟨"bf401be61809_48", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_bf401be61809_48 (x : Evidence) :
    review check_bf401be61809_48 x = .follow ↔ supported check_bf401be61809_48 x :=
  supported_iff check_bf401be61809_48 x
example : tests check_bf401be61809_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf401be61809_54 : Rule := ⟨"bf401be61809_54", .criminal, "构成犯罪的"⟩
theorem rule_bf401be61809_54 (x : Evidence) :
    review check_bf401be61809_54 x = .criminal ↔ supported check_bf401be61809_54 x :=
  supported_iff check_bf401be61809_54 x
example : tests check_bf401be61809_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e4260a4354b5_39 : Rule := ⟨"e4260a4354b5_39", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e4260a4354b5_39 (x : Evidence) :
    review check_e4260a4354b5_39 x = .follow ↔ supported check_e4260a4354b5_39 x :=
  supported_iff check_e4260a4354b5_39 x
example : tests check_e4260a4354b5_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4260a4354b5_45 : Rule := ⟨"e4260a4354b5_45", .criminal, "构成犯罪的"⟩
theorem rule_e4260a4354b5_45 (x : Evidence) :
    review check_e4260a4354b5_45 x = .criminal ↔ supported check_e4260a4354b5_45 x :=
  supported_iff check_e4260a4354b5_45 x
example : tests check_e4260a4354b5_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9844a72defe_13 : Rule := ⟨"c9844a72defe_13", .criminal, "构成犯罪的"⟩
theorem rule_c9844a72defe_13 (x : Evidence) :
    review check_c9844a72defe_13 x = .criminal ↔ supported check_c9844a72defe_13 x :=
  supported_iff check_c9844a72defe_13 x
example : tests check_c9844a72defe_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0e1e336e9ed1_16 : Rule := ⟨"0e1e336e9ed1_16", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0e1e336e9ed1_16 (x : Evidence) :
    review check_0e1e336e9ed1_16 x = .follow ↔ supported check_0e1e336e9ed1_16 x :=
  supported_iff check_0e1e336e9ed1_16 x
example : tests check_0e1e336e9ed1_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_106e6fd3205b_10 : Rule := ⟨"106e6fd3205b_10", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_106e6fd3205b_10 (x : Evidence) :
    review check_106e6fd3205b_10 x = .follow ↔ supported check_106e6fd3205b_10 x :=
  supported_iff check_106e6fd3205b_10 x
example : tests check_106e6fd3205b_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十七条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_89dce6e46fe9_67 : Rule := ⟨"89dce6e46fe9_67", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_89dce6e46fe9_67 (x : Evidence) :
    review check_89dce6e46fe9_67 x = .follow ↔ supported check_89dce6e46fe9_67 x :=
  supported_iff check_89dce6e46fe9_67 x
example : tests check_89dce6e46fe9_67 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89dce6e46fe9_68 : Rule := ⟨"89dce6e46fe9_68", .criminal, "构成犯罪的"⟩
theorem rule_89dce6e46fe9_68 (x : Evidence) :
    review check_89dce6e46fe9_68 x = .criminal ↔ supported check_89dce6e46fe9_68 x :=
  supported_iff check_89dce6e46fe9_68 x
example : tests check_89dce6e46fe9_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89dce6e46fe9_69 : Rule := ⟨"89dce6e46fe9_69", .criminal, "构成犯罪的"⟩
theorem rule_89dce6e46fe9_69 (x : Evidence) :
    review check_89dce6e46fe9_69 x = .criminal ↔ supported check_89dce6e46fe9_69 x :=
  supported_iff check_89dce6e46fe9_69 x
example : tests check_89dce6e46fe9_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d5bf01dbb330_43 : Rule := ⟨"d5bf01dbb330_43", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d5bf01dbb330_43 (x : Evidence) :
    review check_d5bf01dbb330_43 x = .follow ↔ supported check_d5bf01dbb330_43 x :=
  supported_iff check_d5bf01dbb330_43 x
example : tests check_d5bf01dbb330_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5bf01dbb330_44 : Rule := ⟨"d5bf01dbb330_44", .criminal, "构成犯罪的"⟩
theorem rule_d5bf01dbb330_44 (x : Evidence) :
    review check_d5bf01dbb330_44 x = .criminal ↔ supported check_d5bf01dbb330_44 x :=
  supported_iff check_d5bf01dbb330_44 x
example : tests check_d5bf01dbb330_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第三十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_768ada05973f_32 : Rule := ⟨"768ada05973f_32", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_768ada05973f_32 (x : Evidence) :
    review check_768ada05973f_32 x = .follow ↔ supported check_768ada05973f_32 x :=
  supported_iff check_768ada05973f_32 x
example : tests check_768ada05973f_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_768ada05973f_34 : Rule := ⟨"768ada05973f_34", .criminal, "构成犯罪的"⟩
theorem rule_768ada05973f_34 (x : Evidence) :
    review check_768ada05973f_34 x = .criminal ↔ supported check_768ada05973f_34 x :=
  supported_iff check_768ada05973f_34 x
example : tests check_768ada05973f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b805f67a0e0e_51 : Rule := ⟨"b805f67a0e0e_51", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_b805f67a0e0e_51 (x : Evidence) :
    review check_b805f67a0e0e_51 x = .follow ↔ supported check_b805f67a0e0e_51 x :=
  supported_iff check_b805f67a0e0e_51 x
example : tests check_b805f67a0e0e_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b805f67a0e0e_56 : Rule := ⟨"b805f67a0e0e_56", .criminal, "构成犯罪的"⟩
theorem rule_b805f67a0e0e_56 (x : Evidence) :
    review check_b805f67a0e0e_56 x = .criminal ↔ supported check_b805f67a0e0e_56 x :=
  supported_iff check_b805f67a0e0e_56 x
example : tests check_b805f67a0e0e_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b805f67a0e0e_57 : Rule := ⟨"b805f67a0e0e_57", .criminal, "构成犯罪的"⟩
theorem rule_b805f67a0e0e_57 (x : Evidence) :
    review check_b805f67a0e0e_57 x = .criminal ↔ supported check_b805f67a0e0e_57 x :=
  supported_iff check_b805f67a0e0e_57 x
example : tests check_b805f67a0e0e_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第四十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8c99fac24514_48 : Rule := ⟨"8c99fac24514_48", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_8c99fac24514_48 (x : Evidence) :
    review check_8c99fac24514_48 x = .follow ↔ supported check_8c99fac24514_48 x :=
  supported_iff check_8c99fac24514_48 x
example : tests check_8c99fac24514_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c99fac24514_56 : Rule := ⟨"8c99fac24514_56", .criminal, "构成犯罪的"⟩
theorem rule_8c99fac24514_56 (x : Evidence) :
    review check_8c99fac24514_56 x = .criminal ↔ supported check_8c99fac24514_56 x :=
  supported_iff check_8c99fac24514_56 x
example : tests check_8c99fac24514_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_03489d847355_34 : Rule := ⟨"03489d847355_34", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_03489d847355_34 (x : Evidence) :
    review check_03489d847355_34 x = .follow ↔ supported check_03489d847355_34 x :=
  supported_iff check_03489d847355_34 x
example : tests check_03489d847355_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0f3546ea7ea9_15 : Rule := ⟨"0f3546ea7ea9_15", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0f3546ea7ea9_15 (x : Evidence) :
    review check_0f3546ea7ea9_15 x = .follow ↔ supported check_0f3546ea7ea9_15 x :=
  supported_iff check_0f3546ea7ea9_15 x
example : tests check_0f3546ea7ea9_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f3546ea7ea9_17 : Rule := ⟨"0f3546ea7ea9_17", .criminal, "构成犯罪的"⟩
theorem rule_0f3546ea7ea9_17 (x : Evidence) :
    review check_0f3546ea7ea9_17 x = .criminal ↔ supported check_0f3546ea7ea9_17 x :=
  supported_iff check_0f3546ea7ea9_17 x
example : tests check_0f3546ea7ea9_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_82c769c05924_33 : Rule := ⟨"82c769c05924_33", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_82c769c05924_33 (x : Evidence) :
    review check_82c769c05924_33 x = .follow ↔ supported check_82c769c05924_33 x :=
  supported_iff check_82c769c05924_33 x
example : tests check_82c769c05924_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82c769c05924_35 : Rule := ⟨"82c769c05924_35", .criminal, "构成犯罪的"⟩
theorem rule_82c769c05924_35 (x : Evidence) :
    review check_82c769c05924_35 x = .criminal ↔ supported check_82c769c05924_35 x :=
  supported_iff check_82c769c05924_35 x
example : tests check_82c769c05924_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_188240b1d970_26 : Rule := ⟨"188240b1d970_26", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_188240b1d970_26 (x : Evidence) :
    review check_188240b1d970_26 x = .follow ↔ supported check_188240b1d970_26 x :=
  supported_iff check_188240b1d970_26 x
example : tests check_188240b1d970_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_188240b1d970_28 : Rule := ⟨"188240b1d970_28", .criminal, "构成犯罪的"⟩
theorem rule_188240b1d970_28 (x : Evidence) :
    review check_188240b1d970_28 x = .criminal ↔ supported check_188240b1d970_28 x :=
  supported_iff check_188240b1d970_28 x
example : tests check_188240b1d970_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
