import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2bcc2f292a39_28 : Rule := ⟨"2bcc2f292a39_28", .criminal, "构成犯罪的"⟩
theorem rule_2bcc2f292a39_28 (x : Evidence) :
    review check_2bcc2f292a39_28 x = .criminal ↔ supported check_2bcc2f292a39_28 x :=
  supported_iff check_2bcc2f292a39_28 x
example : tests check_2bcc2f292a39_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2bcc2f292a39_29 : Rule := ⟨"2bcc2f292a39_29", .criminal, "构成犯罪的"⟩
theorem rule_2bcc2f292a39_29 (x : Evidence) :
    review check_2bcc2f292a39_29 x = .criminal ↔ supported check_2bcc2f292a39_29 x :=
  supported_iff check_2bcc2f292a39_29 x
example : tests check_2bcc2f292a39_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_f9dae1a85e8b_25 : Rule := ⟨"f9dae1a85e8b_25", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_f9dae1a85e8b_25 (x : Evidence) :
    review check_f9dae1a85e8b_25 x = .follow ↔ supported check_f9dae1a85e8b_25 x :=
  supported_iff check_f9dae1a85e8b_25 x
example : tests check_f9dae1a85e8b_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9dae1a85e8b_26 : Rule := ⟨"f9dae1a85e8b_26", .criminal, "构成犯罪的"⟩
theorem rule_f9dae1a85e8b_26 (x : Evidence) :
    review check_f9dae1a85e8b_26 x = .criminal ↔ supported check_f9dae1a85e8b_26 x :=
  supported_iff check_f9dae1a85e8b_26 x
example : tests check_f9dae1a85e8b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d63762267307_50 : Rule := ⟨"d63762267307_50", .criminal, "构成犯罪的"⟩
theorem rule_d63762267307_50 (x : Evidence) :
    review check_d63762267307_50 x = .criminal ↔ supported check_d63762267307_50 x :=
  supported_iff check_d63762267307_50 x
example : tests check_d63762267307_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e033b96895f6_24 : Rule := ⟨"e033b96895f6_24", .criminal, "构成犯罪的"⟩
theorem rule_e033b96895f6_24 (x : Evidence) :
    review check_e033b96895f6_24 x = .criminal ↔ supported check_e033b96895f6_24 x :=
  supported_iff check_e033b96895f6_24 x
example : tests check_e033b96895f6_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_989a2c6474d8_39 : Rule := ⟨"989a2c6474d8_39", .criminal, "构成犯罪的"⟩
theorem rule_989a2c6474d8_39 (x : Evidence) :
    review check_989a2c6474d8_39 x = .criminal ↔ supported check_989a2c6474d8_39 x :=
  supported_iff check_989a2c6474d8_39 x
example : tests check_989a2c6474d8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_314241a8136c_54 : Rule := ⟨"314241a8136c_54", .criminal, "构成犯罪的"⟩
theorem rule_314241a8136c_54 (x : Evidence) :
    review check_314241a8136c_54 x = .criminal ↔ supported check_314241a8136c_54 x :=
  supported_iff check_314241a8136c_54 x
example : tests check_314241a8136c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_314241a8136c_55 : Rule := ⟨"314241a8136c_55", .criminal, "构成犯罪的"⟩
theorem rule_314241a8136c_55 (x : Evidence) :
    review check_314241a8136c_55 x = .criminal ↔ supported check_314241a8136c_55 x :=
  supported_iff check_314241a8136c_55 x
example : tests check_314241a8136c_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95439ec4bd5f_34 : Rule := ⟨"95439ec4bd5f_34", .criminal, "构成犯罪的"⟩
theorem rule_95439ec4bd5f_34 (x : Evidence) :
    review check_95439ec4bd5f_34 x = .criminal ↔ supported check_95439ec4bd5f_34 x :=
  supported_iff check_95439ec4bd5f_34 x
example : tests check_95439ec4bd5f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fb030bb8a9d_37 : Rule := ⟨"1fb030bb8a9d_37", .criminal, "构成犯罪的"⟩
theorem rule_1fb030bb8a9d_37 (x : Evidence) :
    review check_1fb030bb8a9d_37 x = .criminal ↔ supported check_1fb030bb8a9d_37 x :=
  supported_iff check_1fb030bb8a9d_37 x
example : tests check_1fb030bb8a9d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_849a9b82c6da_29 : Rule := ⟨"849a9b82c6da_29", .criminal, "构成犯罪的"⟩
theorem rule_849a9b82c6da_29 (x : Evidence) :
    review check_849a9b82c6da_29 x = .criminal ↔ supported check_849a9b82c6da_29 x :=
  supported_iff check_849a9b82c6da_29 x
example : tests check_849a9b82c6da_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_849a9b82c6da_30 : Rule := ⟨"849a9b82c6da_30", .criminal, "构成犯罪的"⟩
theorem rule_849a9b82c6da_30 (x : Evidence) :
    review check_849a9b82c6da_30 x = .criminal ↔ supported check_849a9b82c6da_30 x :=
  supported_iff check_849a9b82c6da_30 x
example : tests check_849a9b82c6da_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f8648c4fb3c6_15 : Rule := ⟨"f8648c4fb3c6_15", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f8648c4fb3c6_15 (x : Evidence) :
    review check_f8648c4fb3c6_15 x = .follow ↔ supported check_f8648c4fb3c6_15 x :=
  supported_iff check_f8648c4fb3c6_15 x
example : tests check_f8648c4fb3c6_15 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8648c4fb3c6_37 : Rule := ⟨"f8648c4fb3c6_37", .criminal, "构成犯罪的"⟩
theorem rule_f8648c4fb3c6_37 (x : Evidence) :
    review check_f8648c4fb3c6_37 x = .criminal ↔ supported check_f8648c4fb3c6_37 x :=
  supported_iff check_f8648c4fb3c6_37 x
example : tests check_f8648c4fb3c6_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f8648c4fb3c6_39 : Rule := ⟨"f8648c4fb3c6_39", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_f8648c4fb3c6_39 (x : Evidence) :
    review check_f8648c4fb3c6_39 x = .follow ↔ supported check_f8648c4fb3c6_39 x :=
  supported_iff check_f8648c4fb3c6_39 x
example : tests check_f8648c4fb3c6_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_56aa018d56cd_13 : Rule := ⟨"56aa018d56cd_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_56aa018d56cd_13 (x : Evidence) :
    review check_56aa018d56cd_13 x = .follow ↔ supported check_56aa018d56cd_13 x :=
  supported_iff check_56aa018d56cd_13 x
example : tests check_56aa018d56cd_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc9b53592022_45 : Rule := ⟨"bc9b53592022_45", .criminal, "构成犯罪的"⟩
theorem rule_bc9b53592022_45 (x : Evidence) :
    review check_bc9b53592022_45 x = .criminal ↔ supported check_bc9b53592022_45 x :=
  supported_iff check_bc9b53592022_45 x
example : tests check_bc9b53592022_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc9b53592022_46 : Rule := ⟨"bc9b53592022_46", .criminal, "构成犯罪的"⟩
theorem rule_bc9b53592022_46 (x : Evidence) :
    review check_bc9b53592022_46 x = .criminal ↔ supported check_bc9b53592022_46 x :=
  supported_iff check_bc9b53592022_46 x
example : tests check_bc9b53592022_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ada2b8e38d2_40 : Rule := ⟨"7ada2b8e38d2_40", .criminal, "构成犯罪的"⟩
theorem rule_7ada2b8e38d2_40 (x : Evidence) :
    review check_7ada2b8e38d2_40 x = .criminal ↔ supported check_7ada2b8e38d2_40 x :=
  supported_iff check_7ada2b8e38d2_40 x
example : tests check_7ada2b8e38d2_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b2c1eed80d09_44 : Rule := ⟨"b2c1eed80d09_44", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b2c1eed80d09_44 (x : Evidence) :
    review check_b2c1eed80d09_44 x = .follow ↔ supported check_b2c1eed80d09_44 x :=
  supported_iff check_b2c1eed80d09_44 x
example : tests check_b2c1eed80d09_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0b7f11ad147_38 : Rule := ⟨"e0b7f11ad147_38", .criminal, "构成犯罪的"⟩
theorem rule_e0b7f11ad147_38 (x : Evidence) :
    review check_e0b7f11ad147_38 x = .criminal ↔ supported check_e0b7f11ad147_38 x :=
  supported_iff check_e0b7f11ad147_38 x
example : tests check_e0b7f11ad147_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fe057337e06_59 : Rule := ⟨"9fe057337e06_59", .criminal, "构成犯罪的"⟩
theorem rule_9fe057337e06_59 (x : Evidence) :
    review check_9fe057337e06_59 x = .criminal ↔ supported check_9fe057337e06_59 x :=
  supported_iff check_9fe057337e06_59 x
example : tests check_9fe057337e06_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fe057337e06_61 : Rule := ⟨"9fe057337e06_61", .criminal, "构成犯罪的"⟩
theorem rule_9fe057337e06_61 (x : Evidence) :
    review check_9fe057337e06_61 x = .criminal ↔ supported check_9fe057337e06_61 x :=
  supported_iff check_9fe057337e06_61 x
example : tests check_9fe057337e06_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_683f3652a228_34 : Rule := ⟨"683f3652a228_34", .criminal, "构成犯罪的"⟩
theorem rule_683f3652a228_34 (x : Evidence) :
    review check_683f3652a228_34 x = .criminal ↔ supported check_683f3652a228_34 x :=
  supported_iff check_683f3652a228_34 x
example : tests check_683f3652a228_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b731d81dfe0d_44 : Rule := ⟨"b731d81dfe0d_44", .criminal, "构成犯罪的"⟩
theorem rule_b731d81dfe0d_44 (x : Evidence) :
    review check_b731d81dfe0d_44 x = .criminal ↔ supported check_b731d81dfe0d_44 x :=
  supported_iff check_b731d81dfe0d_44 x
example : tests check_b731d81dfe0d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b731d81dfe0d_55 : Rule := ⟨"b731d81dfe0d_55", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b731d81dfe0d_55 (x : Evidence) :
    review check_b731d81dfe0d_55 x = .follow ↔ supported check_b731d81dfe0d_55 x :=
  supported_iff check_b731d81dfe0d_55 x
example : tests check_b731d81dfe0d_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9068056a7dfd_43 : Rule := ⟨"9068056a7dfd_43", .criminal, "构成犯罪的"⟩
theorem rule_9068056a7dfd_43 (x : Evidence) :
    review check_9068056a7dfd_43 x = .criminal ↔ supported check_9068056a7dfd_43 x :=
  supported_iff check_9068056a7dfd_43 x
example : tests check_9068056a7dfd_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9068056a7dfd_45 : Rule := ⟨"9068056a7dfd_45", .criminal, "构成犯罪的"⟩
theorem rule_9068056a7dfd_45 (x : Evidence) :
    review check_9068056a7dfd_45 x = .criminal ↔ supported check_9068056a7dfd_45 x :=
  supported_iff check_9068056a7dfd_45 x
example : tests check_9068056a7dfd_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9068056a7dfd_46 : Rule := ⟨"9068056a7dfd_46", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9068056a7dfd_46 (x : Evidence) :
    review check_9068056a7dfd_46 x = .follow ↔ supported check_9068056a7dfd_46 x :=
  supported_iff check_9068056a7dfd_46 x
example : tests check_9068056a7dfd_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe97ab6ebb28_20 : Rule := ⟨"fe97ab6ebb28_20", .criminal, "构成犯罪的"⟩
theorem rule_fe97ab6ebb28_20 (x : Evidence) :
    review check_fe97ab6ebb28_20 x = .criminal ↔ supported check_fe97ab6ebb28_20 x :=
  supported_iff check_fe97ab6ebb28_20 x
example : tests check_fe97ab6ebb28_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe97ab6ebb28_21 : Rule := ⟨"fe97ab6ebb28_21", .criminal, "构成犯罪的"⟩
theorem rule_fe97ab6ebb28_21 (x : Evidence) :
    review check_fe97ab6ebb28_21 x = .criminal ↔ supported check_fe97ab6ebb28_21 x :=
  supported_iff check_fe97ab6ebb28_21 x
example : tests check_fe97ab6ebb28_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_805215e0c397_22 : Rule := ⟨"805215e0c397_22", .criminal, "构成犯罪的"⟩
theorem rule_805215e0c397_22 (x : Evidence) :
    review check_805215e0c397_22 x = .criminal ↔ supported check_805215e0c397_22 x :=
  supported_iff check_805215e0c397_22 x
example : tests check_805215e0c397_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8e5cba23f30_50 : Rule := ⟨"b8e5cba23f30_50", .criminal, "构成犯罪的"⟩
theorem rule_b8e5cba23f30_50 (x : Evidence) :
    review check_b8e5cba23f30_50 x = .criminal ↔ supported check_b8e5cba23f30_50 x :=
  supported_iff check_b8e5cba23f30_50 x
example : tests check_b8e5cba23f30_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7299504fe63b_36 : Rule := ⟨"7299504fe63b_36", .criminal, "构成犯罪的"⟩
theorem rule_7299504fe63b_36 (x : Evidence) :
    review check_7299504fe63b_36 x = .criminal ↔ supported check_7299504fe63b_36 x :=
  supported_iff check_7299504fe63b_36 x
example : tests check_7299504fe63b_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_1205c19a06f3_40 : Rule := ⟨"1205c19a06f3_40", .criminal, "构成犯罪的"⟩
theorem rule_1205c19a06f3_40 (x : Evidence) :
    review check_1205c19a06f3_40 x = .criminal ↔ supported check_1205c19a06f3_40 x :=
  supported_iff check_1205c19a06f3_40 x
example : tests check_1205c19a06f3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ef9a32d987f_21 : Rule := ⟨"2ef9a32d987f_21", .criminal, "构成犯罪的"⟩
theorem rule_2ef9a32d987f_21 (x : Evidence) :
    review check_2ef9a32d987f_21 x = .criminal ↔ supported check_2ef9a32d987f_21 x :=
  supported_iff check_2ef9a32d987f_21 x
example : tests check_2ef9a32d987f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_846d07661d62_36 : Rule := ⟨"846d07661d62_36", .criminal, "构成犯罪的"⟩
theorem rule_846d07661d62_36 (x : Evidence) :
    review check_846d07661d62_36 x = .criminal ↔ supported check_846d07661d62_36 x :=
  supported_iff check_846d07661d62_36 x
example : tests check_846d07661d62_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89fe06818301_44 : Rule := ⟨"89fe06818301_44", .criminal, "构成犯罪的"⟩
theorem rule_89fe06818301_44 (x : Evidence) :
    review check_89fe06818301_44 x = .criminal ↔ supported check_89fe06818301_44 x :=
  supported_iff check_89fe06818301_44 x
example : tests check_89fe06818301_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_966939bbf22f_36 : Rule := ⟨"966939bbf22f_36", .criminal, "构成犯罪的"⟩
theorem rule_966939bbf22f_36 (x : Evidence) :
    review check_966939bbf22f_36 x = .criminal ↔ supported check_966939bbf22f_36 x :=
  supported_iff check_966939bbf22f_36 x
example : tests check_966939bbf22f_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4e1f81339bd_29 : Rule := ⟨"f4e1f81339bd_29", .criminal, "构成犯罪的"⟩
theorem rule_f4e1f81339bd_29 (x : Evidence) :
    review check_f4e1f81339bd_29 x = .criminal ↔ supported check_f4e1f81339bd_29 x :=
  supported_iff check_f4e1f81339bd_29 x
example : tests check_f4e1f81339bd_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_30b2145e9465_63 : Rule := ⟨"30b2145e9465_63", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_30b2145e9465_63 (x : Evidence) :
    review check_30b2145e9465_63 x = .follow ↔ supported check_30b2145e9465_63 x :=
  supported_iff check_30b2145e9465_63 x
example : tests check_30b2145e9465_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_09c65fb6cccb_34 : Rule := ⟨"09c65fb6cccb_34", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_09c65fb6cccb_34 (x : Evidence) :
    review check_09c65fb6cccb_34 x = .follow ↔ supported check_09c65fb6cccb_34 x :=
  supported_iff check_09c65fb6cccb_34 x
example : tests check_09c65fb6cccb_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9134a8b2eaa8_30 : Rule := ⟨"9134a8b2eaa8_30", .criminal, "构成犯罪的"⟩
theorem rule_9134a8b2eaa8_30 (x : Evidence) :
    review check_9134a8b2eaa8_30 x = .criminal ↔ supported check_9134a8b2eaa8_30 x :=
  supported_iff check_9134a8b2eaa8_30 x
example : tests check_9134a8b2eaa8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9134a8b2eaa8_32 : Rule := ⟨"9134a8b2eaa8_32", .criminal, "构成犯罪的"⟩
theorem rule_9134a8b2eaa8_32 (x : Evidence) :
    review check_9134a8b2eaa8_32 x = .criminal ↔ supported check_9134a8b2eaa8_32 x :=
  supported_iff check_9134a8b2eaa8_32 x
example : tests check_9134a8b2eaa8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52a38d29d67c_45 : Rule := ⟨"52a38d29d67c_45", .criminal, "构成犯罪的"⟩
theorem rule_52a38d29d67c_45 (x : Evidence) :
    review check_52a38d29d67c_45 x = .criminal ↔ supported check_52a38d29d67c_45 x :=
  supported_iff check_52a38d29d67c_45 x
example : tests check_52a38d29d67c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_d9b6de488bcc_52 : Rule := ⟨"d9b6de488bcc_52", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_d9b6de488bcc_52 (x : Evidence) :
    review check_d9b6de488bcc_52 x = .follow ↔ supported check_d9b6de488bcc_52 x :=
  supported_iff check_d9b6de488bcc_52 x
example : tests check_d9b6de488bcc_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9b6de488bcc_54 : Rule := ⟨"d9b6de488bcc_54", .criminal, "构成犯罪的"⟩
theorem rule_d9b6de488bcc_54 (x : Evidence) :
    review check_d9b6de488bcc_54 x = .criminal ↔ supported check_d9b6de488bcc_54 x :=
  supported_iff check_d9b6de488bcc_54 x
example : tests check_d9b6de488bcc_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十九条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2131391aadc_19 : Rule := ⟨"d2131391aadc_19", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_d2131391aadc_19 (x : Evidence) :
    review check_d2131391aadc_19 x = .follow ↔ supported check_d2131391aadc_19 x :=
  supported_iff check_d2131391aadc_19 x
example : tests check_d2131391aadc_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2131391aadc_23 : Rule := ⟨"d2131391aadc_23", .criminal, "构成犯罪的"⟩
theorem rule_d2131391aadc_23 (x : Evidence) :
    review check_d2131391aadc_23 x = .criminal ↔ supported check_d2131391aadc_23 x :=
  supported_iff check_d2131391aadc_23 x
example : tests check_d2131391aadc_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_8e05d4791ce3_45 : Rule := ⟨"8e05d4791ce3_45", .regulations, "违反本条例规定的其他行为，法律、法规有规定的"⟩
theorem rule_8e05d4791ce3_45 (x : Evidence) :
    review check_8e05d4791ce3_45 x = .follow ↔ supported check_8e05d4791ce3_45 x :=
  supported_iff check_8e05d4791ce3_45 x
example : tests check_8e05d4791ce3_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e05d4791ce3_46 : Rule := ⟨"8e05d4791ce3_46", .criminal, "构成犯罪的"⟩
theorem rule_8e05d4791ce3_46 (x : Evidence) :
    review check_8e05d4791ce3_46 x = .criminal ↔ supported check_8e05d4791ce3_46 x :=
  supported_iff check_8e05d4791ce3_46 x
example : tests check_8e05d4791ce3_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2b58e7ec9d4_38 : Rule := ⟨"a2b58e7ec9d4_38", .criminal, "构成犯罪的"⟩
theorem rule_a2b58e7ec9d4_38 (x : Evidence) :
    review check_a2b58e7ec9d4_38 x = .criminal ↔ supported check_a2b58e7ec9d4_38 x :=
  supported_iff check_a2b58e7ec9d4_38 x
example : tests check_a2b58e7ec9d4_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f78206499c73_23 : Rule := ⟨"f78206499c73_23", .criminal, "构成犯罪的"⟩
theorem rule_f78206499c73_23 (x : Evidence) :
    review check_f78206499c73_23 x = .criminal ↔ supported check_f78206499c73_23 x :=
  supported_iff check_f78206499c73_23 x
example : tests check_f78206499c73_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f78206499c73_24 : Rule := ⟨"f78206499c73_24", .criminal, "构成犯罪的"⟩
theorem rule_f78206499c73_24 (x : Evidence) :
    review check_f78206499c73_24 x = .criminal ↔ supported check_f78206499c73_24 x :=
  supported_iff check_f78206499c73_24 x
example : tests check_f78206499c73_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55771e4f3040_37 : Rule := ⟨"55771e4f3040_37", .criminal, "构成犯罪的"⟩
theorem rule_55771e4f3040_37 (x : Evidence) :
    review check_55771e4f3040_37 x = .criminal ↔ supported check_55771e4f3040_37 x :=
  supported_iff check_55771e4f3040_37 x
example : tests check_55771e4f3040_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_b32455d340b4_45 : Rule := ⟨"b32455d340b4_45", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_b32455d340b4_45 (x : Evidence) :
    review check_b32455d340b4_45 x = .follow ↔ supported check_b32455d340b4_45 x :=
  supported_iff check_b32455d340b4_45 x
example : tests check_b32455d340b4_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e3c948f57b0_55 : Rule := ⟨"5e3c948f57b0_55", .criminal, "构成犯罪的"⟩
theorem rule_5e3c948f57b0_55 (x : Evidence) :
    review check_5e3c948f57b0_55 x = .criminal ↔ supported check_5e3c948f57b0_55 x :=
  supported_iff check_5e3c948f57b0_55 x
example : tests check_5e3c948f57b0_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e3c948f57b0_56 : Rule := ⟨"5e3c948f57b0_56", .criminal, "构成犯罪的"⟩
theorem rule_5e3c948f57b0_56 (x : Evidence) :
    review check_5e3c948f57b0_56 x = .criminal ↔ supported check_5e3c948f57b0_56 x :=
  supported_iff check_5e3c948f57b0_56 x
example : tests check_5e3c948f57b0_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_961704906fb9_45 : Rule := ⟨"961704906fb9_45", .criminal, "构成犯罪的"⟩
theorem rule_961704906fb9_45 (x : Evidence) :
    review check_961704906fb9_45 x = .criminal ↔ supported check_961704906fb9_45 x :=
  supported_iff check_961704906fb9_45 x
example : tests check_961704906fb9_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7574ffbe1e09_29 : Rule := ⟨"7574ffbe1e09_29", .criminal, "构成犯罪的"⟩
theorem rule_7574ffbe1e09_29 (x : Evidence) :
    review check_7574ffbe1e09_29 x = .criminal ↔ supported check_7574ffbe1e09_29 x :=
  supported_iff check_7574ffbe1e09_29 x
example : tests check_7574ffbe1e09_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_673143c14a88_22 : Rule := ⟨"673143c14a88_22", .criminal, "构成犯罪的"⟩
theorem rule_673143c14a88_22 (x : Evidence) :
    review check_673143c14a88_22 x = .criminal ↔ supported check_673143c14a88_22 x :=
  supported_iff check_673143c14a88_22 x
example : tests check_673143c14a88_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
