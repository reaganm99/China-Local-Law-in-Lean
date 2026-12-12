import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1374f146715e_58 : Rule := ⟨"1374f146715e_58", .criminal, "构成犯罪的"⟩
theorem rule_1374f146715e_58 (x : Evidence) :
    review check_1374f146715e_58 x = .criminal ↔ supported check_1374f146715e_58 x :=
  supported_iff check_1374f146715e_58 x
example : tests check_1374f146715e_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1374f146715e_59 : Rule := ⟨"1374f146715e_59", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_1374f146715e_59 (x : Evidence) :
    review check_1374f146715e_59 x = .follow ↔ supported check_1374f146715e_59 x :=
  supported_iff check_1374f146715e_59 x
example : tests check_1374f146715e_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2642e249346_23 : Rule := ⟨"e2642e249346_23", .criminal, "构成犯罪的"⟩
theorem rule_e2642e249346_23 (x : Evidence) :
    review check_e2642e249346_23 x = .criminal ↔ supported check_e2642e249346_23 x :=
  supported_iff check_e2642e249346_23 x
example : tests check_e2642e249346_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2642e249346_26 : Rule := ⟨"e2642e249346_26", .criminal, "构成犯罪的"⟩
theorem rule_e2642e249346_26 (x : Evidence) :
    review check_e2642e249346_26 x = .criminal ↔ supported check_e2642e249346_26 x :=
  supported_iff check_e2642e249346_26 x
example : tests check_e2642e249346_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dd93ce1ee1b_41 : Rule := ⟨"1dd93ce1ee1b_41", .criminal, "构成犯罪的"⟩
theorem rule_1dd93ce1ee1b_41 (x : Evidence) :
    review check_1dd93ce1ee1b_41 x = .criminal ↔ supported check_1dd93ce1ee1b_41 x :=
  supported_iff check_1dd93ce1ee1b_41 x
example : tests check_1dd93ce1ee1b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dd93ce1ee1b_42 : Rule := ⟨"1dd93ce1ee1b_42", .criminal, "构成犯罪的"⟩
theorem rule_1dd93ce1ee1b_42 (x : Evidence) :
    review check_1dd93ce1ee1b_42 x = .criminal ↔ supported check_1dd93ce1ee1b_42 x :=
  supported_iff check_1dd93ce1ee1b_42 x
example : tests check_1dd93ce1ee1b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c11c48ceb4c5_23 : Rule := ⟨"c11c48ceb4c5_23", .criminal, "构成犯罪的"⟩
theorem rule_c11c48ceb4c5_23 (x : Evidence) :
    review check_c11c48ceb4c5_23 x = .criminal ↔ supported check_c11c48ceb4c5_23 x :=
  supported_iff check_c11c48ceb4c5_23 x
example : tests check_c11c48ceb4c5_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66861cdfde92_38 : Rule := ⟨"66861cdfde92_38", .criminal, "构成犯罪的"⟩
theorem rule_66861cdfde92_38 (x : Evidence) :
    review check_66861cdfde92_38 x = .criminal ↔ supported check_66861cdfde92_38 x :=
  supported_iff check_66861cdfde92_38 x
example : tests check_66861cdfde92_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_e4657d5ccd5d_31 : Rule := ⟨"e4657d5ccd5d_31", .criminal, "构成犯罪的"⟩
theorem rule_e4657d5ccd5d_31 (x : Evidence) :
    review check_e4657d5ccd5d_31 x = .criminal ↔ supported check_e4657d5ccd5d_31 x :=
  supported_iff check_e4657d5ccd5d_31 x
example : tests check_e4657d5ccd5d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三十三条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_e4657d5ccd5d_33 : Rule := ⟨"e4657d5ccd5d_33", .criminal, "构成犯罪的"⟩
theorem rule_e4657d5ccd5d_33 (x : Evidence) :
    review check_e4657d5ccd5d_33 x = .criminal ↔ supported check_e4657d5ccd5d_33 x :=
  supported_iff check_e4657d5ccd5d_33 x
example : tests check_e4657d5ccd5d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37542dca459f_21 : Rule := ⟨"37542dca459f_21", .criminal, "构成犯罪的"⟩
theorem rule_37542dca459f_21 (x : Evidence) :
    review check_37542dca459f_21 x = .criminal ↔ supported check_37542dca459f_21 x :=
  supported_iff check_37542dca459f_21 x
example : tests check_37542dca459f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cf88e5d32b3_51 : Rule := ⟨"7cf88e5d32b3_51", .criminal, "构成犯罪的"⟩
theorem rule_7cf88e5d32b3_51 (x : Evidence) :
    review check_7cf88e5d32b3_51 x = .criminal ↔ supported check_7cf88e5d32b3_51 x :=
  supported_iff check_7cf88e5d32b3_51 x
example : tests check_7cf88e5d32b3_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cf88e5d32b3_53 : Rule := ⟨"7cf88e5d32b3_53", .criminal, "构成犯罪的"⟩
theorem rule_7cf88e5d32b3_53 (x : Evidence) :
    review check_7cf88e5d32b3_53 x = .criminal ↔ supported check_7cf88e5d32b3_53 x :=
  supported_iff check_7cf88e5d32b3_53 x
example : tests check_7cf88e5d32b3_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2d8f4d6441a_58 : Rule := ⟨"f2d8f4d6441a_58", .criminal, "构成犯罪的"⟩
theorem rule_f2d8f4d6441a_58 (x : Evidence) :
    review check_f2d8f4d6441a_58 x = .criminal ↔ supported check_f2d8f4d6441a_58 x :=
  supported_iff check_f2d8f4d6441a_58 x
example : tests check_f2d8f4d6441a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2495461dbe2_49 : Rule := ⟨"d2495461dbe2_49", .criminal, "构成犯罪的"⟩
theorem rule_d2495461dbe2_49 (x : Evidence) :
    review check_d2495461dbe2_49 x = .criminal ↔ supported check_d2495461dbe2_49 x :=
  supported_iff check_d2495461dbe2_49 x
example : tests check_d2495461dbe2_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb6f50f8b131_35 : Rule := ⟨"bb6f50f8b131_35", .criminal, "构成犯罪的"⟩
theorem rule_bb6f50f8b131_35 (x : Evidence) :
    review check_bb6f50f8b131_35 x = .criminal ↔ supported check_bb6f50f8b131_35 x :=
  supported_iff check_bb6f50f8b131_35 x
example : tests check_bb6f50f8b131_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f130a0cf90e_67 : Rule := ⟨"2f130a0cf90e_67", .criminal, "构成犯罪的"⟩
theorem rule_2f130a0cf90e_67 (x : Evidence) :
    review check_2f130a0cf90e_67 x = .criminal ↔ supported check_2f130a0cf90e_67 x :=
  supported_iff check_2f130a0cf90e_67 x
example : tests check_2f130a0cf90e_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f130a0cf90e_68 : Rule := ⟨"2f130a0cf90e_68", .criminal, "构成犯罪的"⟩
theorem rule_2f130a0cf90e_68 (x : Evidence) :
    review check_2f130a0cf90e_68 x = .criminal ↔ supported check_2f130a0cf90e_68 x :=
  supported_iff check_2f130a0cf90e_68 x
example : tests check_2f130a0cf90e_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第四十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_0567c9cbefc0_40 : Rule := ⟨"0567c9cbefc0_40", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_0567c9cbefc0_40 (x : Evidence) :
    review check_0567c9cbefc0_40 x = .criminal ↔ supported check_0567c9cbefc0_40 x :=
  supported_iff check_0567c9cbefc0_40 x
example : tests check_0567c9cbefc0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60221131462e_25 : Rule := ⟨"60221131462e_25", .criminal, "构成犯罪的"⟩
theorem rule_60221131462e_25 (x : Evidence) :
    review check_60221131462e_25 x = .criminal ↔ supported check_60221131462e_25 x :=
  supported_iff check_60221131462e_25 x
example : tests check_60221131462e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e391dbe112de_43 : Rule := ⟨"e391dbe112de_43", .criminal, "构成犯罪的"⟩
theorem rule_e391dbe112de_43 (x : Evidence) :
    review check_e391dbe112de_43 x = .criminal ↔ supported check_e391dbe112de_43 x :=
  supported_iff check_e391dbe112de_43 x
example : tests check_e391dbe112de_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_2429ea763ce3_48 : Rule := ⟨"2429ea763ce3_48", .criminal, "构成犯罪的"⟩
theorem rule_2429ea763ce3_48 (x : Evidence) :
    review check_2429ea763ce3_48 x = .criminal ↔ supported check_2429ea763ce3_48 x :=
  supported_iff check_2429ea763ce3_48 x
example : tests check_2429ea763ce3_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1efe5e31b9a_51 : Rule := ⟨"a1efe5e31b9a_51", .criminal, "构成犯罪的"⟩
theorem rule_a1efe5e31b9a_51 (x : Evidence) :
    review check_a1efe5e31b9a_51 x = .criminal ↔ supported check_a1efe5e31b9a_51 x :=
  supported_iff check_a1efe5e31b9a_51 x
example : tests check_a1efe5e31b9a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四十五条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_986a460e49dd_45 : Rule := ⟨"986a460e49dd_45", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_986a460e49dd_45 (x : Evidence) :
    review check_986a460e49dd_45 x = .judicial ↔ supported check_986a460e49dd_45 x :=
  supported_iff check_986a460e49dd_45 x
example : tests check_986a460e49dd_45 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98dd6e7f29af_54 : Rule := ⟨"98dd6e7f29af_54", .criminal, "构成犯罪的"⟩
theorem rule_98dd6e7f29af_54 (x : Evidence) :
    review check_98dd6e7f29af_54 x = .criminal ↔ supported check_98dd6e7f29af_54 x :=
  supported_iff check_98dd6e7f29af_54 x
example : tests check_98dd6e7f29af_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_98dd6e7f29af_56 : Rule := ⟨"98dd6e7f29af_56", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_98dd6e7f29af_56 (x : Evidence) :
    review check_98dd6e7f29af_56 x = .follow ↔ supported check_98dd6e7f29af_56 x :=
  supported_iff check_98dd6e7f29af_56 x
example : tests check_98dd6e7f29af_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c9e04c59817_20 : Rule := ⟨"6c9e04c59817_20", .criminal, "构成犯罪的"⟩
theorem rule_6c9e04c59817_20 (x : Evidence) :
    review check_6c9e04c59817_20 x = .criminal ↔ supported check_6c9e04c59817_20 x :=
  supported_iff check_6c9e04c59817_20 x
example : tests check_6c9e04c59817_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cc8d1f1f843_34 : Rule := ⟨"7cc8d1f1f843_34", .criminal, "构成犯罪的"⟩
theorem rule_7cc8d1f1f843_34 (x : Evidence) :
    review check_7cc8d1f1f843_34 x = .criminal ↔ supported check_7cc8d1f1f843_34 x :=
  supported_iff check_7cc8d1f1f843_34 x
example : tests check_7cc8d1f1f843_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cc8d1f1f843_37 : Rule := ⟨"7cc8d1f1f843_37", .criminal, "构成犯罪的"⟩
theorem rule_7cc8d1f1f843_37 (x : Evidence) :
    review check_7cc8d1f1f843_37 x = .criminal ↔ supported check_7cc8d1f1f843_37 x :=
  supported_iff check_7cc8d1f1f843_37 x
example : tests check_7cc8d1f1f843_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d54bd2d8dd6_55 : Rule := ⟨"0d54bd2d8dd6_55", .criminal, "构成犯罪的"⟩
theorem rule_0d54bd2d8dd6_55 (x : Evidence) :
    review check_0d54bd2d8dd6_55 x = .criminal ↔ supported check_0d54bd2d8dd6_55 x :=
  supported_iff check_0d54bd2d8dd6_55 x
example : tests check_0d54bd2d8dd6_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc39fc899056_32 : Rule := ⟨"cc39fc899056_32", .criminal, "构成犯罪的"⟩
theorem rule_cc39fc899056_32 (x : Evidence) :
    review check_cc39fc899056_32 x = .criminal ↔ supported check_cc39fc899056_32 x :=
  supported_iff check_cc39fc899056_32 x
example : tests check_cc39fc899056_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e37fe7aefd50_27 : Rule := ⟨"e37fe7aefd50_27", .criminal, "构成犯罪的"⟩
theorem rule_e37fe7aefd50_27 (x : Evidence) :
    review check_e37fe7aefd50_27 x = .criminal ↔ supported check_e37fe7aefd50_27 x :=
  supported_iff check_e37fe7aefd50_27 x
example : tests check_e37fe7aefd50_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe5935cf430c_21 : Rule := ⟨"fe5935cf430c_21", .criminal, "构成犯罪的"⟩
theorem rule_fe5935cf430c_21 (x : Evidence) :
    review check_fe5935cf430c_21 x = .criminal ↔ supported check_fe5935cf430c_21 x :=
  supported_iff check_fe5935cf430c_21 x
example : tests check_fe5935cf430c_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_62c7126ac2c4_26 : Rule := ⟨"62c7126ac2c4_26", .judicial, "构成犯罪的"⟩
theorem rule_62c7126ac2c4_26 (x : Evidence) :
    review check_62c7126ac2c4_26 x = .judicial ↔ supported check_62c7126ac2c4_26 x :=
  supported_iff check_62c7126ac2c4_26 x
example : tests check_62c7126ac2c4_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c80b917b285_38 : Rule := ⟨"8c80b917b285_38", .criminal, "构成犯罪的"⟩
theorem rule_8c80b917b285_38 (x : Evidence) :
    review check_8c80b917b285_38 x = .criminal ↔ supported check_8c80b917b285_38 x :=
  supported_iff check_8c80b917b285_38 x
example : tests check_8c80b917b285_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eb3f11d76c3_22 : Rule := ⟨"9eb3f11d76c3_22", .criminal, "构成犯罪的"⟩
theorem rule_9eb3f11d76c3_22 (x : Evidence) :
    review check_9eb3f11d76c3_22 x = .criminal ↔ supported check_9eb3f11d76c3_22 x :=
  supported_iff check_9eb3f11d76c3_22 x
example : tests check_9eb3f11d76c3_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b3a1814a6e5_24 : Rule := ⟨"2b3a1814a6e5_24", .criminal, "构成犯罪的"⟩
theorem rule_2b3a1814a6e5_24 (x : Evidence) :
    review check_2b3a1814a6e5_24 x = .criminal ↔ supported check_2b3a1814a6e5_24 x :=
  supported_iff check_2b3a1814a6e5_24 x
example : tests check_2b3a1814a6e5_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b3a1814a6e5_25 : Rule := ⟨"2b3a1814a6e5_25", .criminal, "构成犯罪的"⟩
theorem rule_2b3a1814a6e5_25 (x : Evidence) :
    review check_2b3a1814a6e5_25 x = .criminal ↔ supported check_2b3a1814a6e5_25 x :=
  supported_iff check_2b3a1814a6e5_25 x
example : tests check_2b3a1814a6e5_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d4d502c67ce_39 : Rule := ⟨"4d4d502c67ce_39", .criminal, "构成犯罪的"⟩
theorem rule_4d4d502c67ce_39 (x : Evidence) :
    review check_4d4d502c67ce_39 x = .criminal ↔ supported check_4d4d502c67ce_39 x :=
  supported_iff check_4d4d502c67ce_39 x
example : tests check_4d4d502c67ce_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea5a2d1917e1_30 : Rule := ⟨"ea5a2d1917e1_30", .criminal, "构成犯罪的"⟩
theorem rule_ea5a2d1917e1_30 (x : Evidence) :
    review check_ea5a2d1917e1_30 x = .criminal ↔ supported check_ea5a2d1917e1_30 x :=
  supported_iff check_ea5a2d1917e1_30 x
example : tests check_ea5a2d1917e1_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f70145dd7620_33 : Rule := ⟨"f70145dd7620_33", .judicial, "构成犯罪的"⟩
theorem rule_f70145dd7620_33 (x : Evidence) :
    review check_f70145dd7620_33 x = .judicial ↔ supported check_f70145dd7620_33 x :=
  supported_iff check_f70145dd7620_33 x
example : tests check_f70145dd7620_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55810b30d087_38 : Rule := ⟨"55810b30d087_38", .criminal, "构成犯罪的"⟩
theorem rule_55810b30d087_38 (x : Evidence) :
    review check_55810b30d087_38 x = .criminal ↔ supported check_55810b30d087_38 x :=
  supported_iff check_55810b30d087_38 x
example : tests check_55810b30d087_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a94f6905ce35_25 : Rule := ⟨"a94f6905ce35_25", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_a94f6905ce35_25 (x : Evidence) :
    review check_a94f6905ce35_25 x = .follow ↔ supported check_a94f6905ce35_25 x :=
  supported_iff check_a94f6905ce35_25 x
example : tests check_a94f6905ce35_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a94f6905ce35_27 : Rule := ⟨"a94f6905ce35_27", .criminal, "构成犯罪的"⟩
theorem rule_a94f6905ce35_27 (x : Evidence) :
    review check_a94f6905ce35_27 x = .criminal ↔ supported check_a94f6905ce35_27 x :=
  supported_iff check_a94f6905ce35_27 x
example : tests check_a94f6905ce35_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72b2a6ac4a80_31 : Rule := ⟨"72b2a6ac4a80_31", .criminal, "构成犯罪的"⟩
theorem rule_72b2a6ac4a80_31 (x : Evidence) :
    review check_72b2a6ac4a80_31 x = .criminal ↔ supported check_72b2a6ac4a80_31 x :=
  supported_iff check_72b2a6ac4a80_31 x
example : tests check_72b2a6ac4a80_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0c4013472330_38 : Rule := ⟨"0c4013472330_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0c4013472330_38 (x : Evidence) :
    review check_0c4013472330_38 x = .follow ↔ supported check_0c4013472330_38 x :=
  supported_iff check_0c4013472330_38 x
example : tests check_0c4013472330_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c4013472330_41 : Rule := ⟨"0c4013472330_41", .criminal, "构成犯罪的"⟩
theorem rule_0c4013472330_41 (x : Evidence) :
    review check_0c4013472330_41 x = .criminal ↔ supported check_0c4013472330_41 x :=
  supported_iff check_0c4013472330_41 x
example : tests check_0c4013472330_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba83d0091929_31 : Rule := ⟨"ba83d0091929_31", .criminal, "构成犯罪的"⟩
theorem rule_ba83d0091929_31 (x : Evidence) :
    review check_ba83d0091929_31 x = .criminal ↔ supported check_ba83d0091929_31 x :=
  supported_iff check_ba83d0091929_31 x
example : tests check_ba83d0091929_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba83d0091929_33 : Rule := ⟨"ba83d0091929_33", .criminal, "构成犯罪的"⟩
theorem rule_ba83d0091929_33 (x : Evidence) :
    review check_ba83d0091929_33 x = .criminal ↔ supported check_ba83d0091929_33 x :=
  supported_iff check_ba83d0091929_33 x
example : tests check_ba83d0091929_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第三十五条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ba83d0091929_35 : Rule := ⟨"ba83d0091929_35", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_ba83d0091929_35 (x : Evidence) :
    review check_ba83d0091929_35 x = .follow ↔ supported check_ba83d0091929_35 x :=
  supported_iff check_ba83d0091929_35 x
example : tests check_ba83d0091929_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06c0477e609c_31 : Rule := ⟨"06c0477e609c_31", .criminal, "构成犯罪的"⟩
theorem rule_06c0477e609c_31 (x : Evidence) :
    review check_06c0477e609c_31 x = .criminal ↔ supported check_06c0477e609c_31 x :=
  supported_iff check_06c0477e609c_31 x
example : tests check_06c0477e609c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14b30ad9922a_48 : Rule := ⟨"14b30ad9922a_48", .criminal, "构成犯罪的"⟩
theorem rule_14b30ad9922a_48 (x : Evidence) :
    review check_14b30ad9922a_48 x = .criminal ↔ supported check_14b30ad9922a_48 x :=
  supported_iff check_14b30ad9922a_48 x
example : tests check_14b30ad9922a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8911e70accc4_38 : Rule := ⟨"8911e70accc4_38", .criminal, "构成犯罪的"⟩
theorem rule_8911e70accc4_38 (x : Evidence) :
    review check_8911e70accc4_38 x = .criminal ↔ supported check_8911e70accc4_38 x :=
  supported_iff check_8911e70accc4_38 x
example : tests check_8911e70accc4_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8911e70accc4_39 : Rule := ⟨"8911e70accc4_39", .criminal, "构成犯罪的"⟩
theorem rule_8911e70accc4_39 (x : Evidence) :
    review check_8911e70accc4_39 x = .criminal ↔ supported check_8911e70accc4_39 x :=
  supported_iff check_8911e70accc4_39 x
example : tests check_8911e70accc4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8911e70accc4_40 : Rule := ⟨"8911e70accc4_40", .criminal, "构成犯罪的"⟩
theorem rule_8911e70accc4_40 (x : Evidence) :
    review check_8911e70accc4_40 x = .criminal ↔ supported check_8911e70accc4_40 x :=
  supported_iff check_8911e70accc4_40 x
example : tests check_8911e70accc4_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8911e70accc4_41 : Rule := ⟨"8911e70accc4_41", .criminal, "构成犯罪的"⟩
theorem rule_8911e70accc4_41 (x : Evidence) :
    review check_8911e70accc4_41 x = .criminal ↔ supported check_8911e70accc4_41 x :=
  supported_iff check_8911e70accc4_41 x
example : tests check_8911e70accc4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4208d65eeef_39 : Rule := ⟨"b4208d65eeef_39", .criminal, "构成犯罪的"⟩
theorem rule_b4208d65eeef_39 (x : Evidence) :
    review check_b4208d65eeef_39 x = .criminal ↔ supported check_b4208d65eeef_39 x :=
  supported_iff check_b4208d65eeef_39 x
example : tests check_b4208d65eeef_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_12142d42b192_18 : Rule := ⟨"12142d42b192_18", .criminal, "构成犯罪的"⟩
theorem rule_12142d42b192_18 (x : Evidence) :
    review check_12142d42b192_18 x = .criminal ↔ supported check_12142d42b192_18 x :=
  supported_iff check_12142d42b192_18 x
example : tests check_12142d42b192_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
