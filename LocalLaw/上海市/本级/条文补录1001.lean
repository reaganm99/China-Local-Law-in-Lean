import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_762eb46939fe_30 : Rule := ⟨"762eb46939fe_30", .criminal, "构成犯罪的"⟩
theorem rule_762eb46939fe_30 (x : Evidence) :
    review check_762eb46939fe_30 x = .criminal ↔ supported check_762eb46939fe_30 x :=
  supported_iff check_762eb46939fe_30 x
example : tests check_762eb46939fe_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf55877ae53a_38 : Rule := ⟨"bf55877ae53a_38", .criminal, "构成犯罪的"⟩
theorem rule_bf55877ae53a_38 (x : Evidence) :
    review check_bf55877ae53a_38 x = .criminal ↔ supported check_bf55877ae53a_38 x :=
  supported_iff check_bf55877ae53a_38 x
example : tests check_bf55877ae53a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2bfa62861a85_30 : Rule := ⟨"2bfa62861a85_30", .criminal, "构成犯罪的"⟩
theorem rule_2bfa62861a85_30 (x : Evidence) :
    review check_2bfa62861a85_30 x = .criminal ↔ supported check_2bfa62861a85_30 x :=
  supported_iff check_2bfa62861a85_30 x
example : tests check_2bfa62861a85_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_33c7f98e845e_36 : Rule := ⟨"33c7f98e845e_36", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_33c7f98e845e_36 (x : Evidence) :
    review check_33c7f98e845e_36 x = .follow ↔ supported check_33c7f98e845e_36 x :=
  supported_iff check_33c7f98e845e_36 x
example : tests check_33c7f98e845e_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33c7f98e845e_38 : Rule := ⟨"33c7f98e845e_38", .criminal, "构成犯罪的"⟩
theorem rule_33c7f98e845e_38 (x : Evidence) :
    review check_33c7f98e845e_38 x = .criminal ↔ supported check_33c7f98e845e_38 x :=
  supported_iff check_33c7f98e845e_38 x
example : tests check_33c7f98e845e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_911c981b2ee7_22 : Rule := ⟨"911c981b2ee7_22", .criminal, "构成犯罪的"⟩
theorem rule_911c981b2ee7_22 (x : Evidence) :
    review check_911c981b2ee7_22 x = .criminal ↔ supported check_911c981b2ee7_22 x :=
  supported_iff check_911c981b2ee7_22 x
example : tests check_911c981b2ee7_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_911c981b2ee7_23 : Rule := ⟨"911c981b2ee7_23", .criminal, "构成犯罪的"⟩
theorem rule_911c981b2ee7_23 (x : Evidence) :
    review check_911c981b2ee7_23 x = .criminal ↔ supported check_911c981b2ee7_23 x :=
  supported_iff check_911c981b2ee7_23 x
example : tests check_911c981b2ee7_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2515c7d45b79_49 : Rule := ⟨"2515c7d45b79_49", .criminal, "构成犯罪的"⟩
theorem rule_2515c7d45b79_49 (x : Evidence) :
    review check_2515c7d45b79_49 x = .criminal ↔ supported check_2515c7d45b79_49 x :=
  supported_iff check_2515c7d45b79_49 x
example : tests check_2515c7d45b79_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_638d23623fa4_47 : Rule := ⟨"638d23623fa4_47", .criminal, "构成犯罪的"⟩
theorem rule_638d23623fa4_47 (x : Evidence) :
    review check_638d23623fa4_47 x = .criminal ↔ supported check_638d23623fa4_47 x :=
  supported_iff check_638d23623fa4_47 x
example : tests check_638d23623fa4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9f983cac7d49_97 : Rule := ⟨"9f983cac7d49_97", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_9f983cac7d49_97 (x : Evidence) :
    review check_9f983cac7d49_97 x = .follow ↔ supported check_9f983cac7d49_97 x :=
  supported_iff check_9f983cac7d49_97 x
example : tests check_9f983cac7d49_97 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ef1299d72aa_19 : Rule := ⟨"0ef1299d72aa_19", .criminal, "构成犯罪的"⟩
theorem rule_0ef1299d72aa_19 (x : Evidence) :
    review check_0ef1299d72aa_19 x = .criminal ↔ supported check_0ef1299d72aa_19 x :=
  supported_iff check_0ef1299d72aa_19 x
example : tests check_0ef1299d72aa_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9246deba8e8_63 : Rule := ⟨"c9246deba8e8_63", .criminal, "构成犯罪的"⟩
theorem rule_c9246deba8e8_63 (x : Evidence) :
    review check_c9246deba8e8_63 x = .criminal ↔ supported check_c9246deba8e8_63 x :=
  supported_iff check_c9246deba8e8_63 x
example : tests check_c9246deba8e8_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5ebc768aea75_51 : Rule := ⟨"5ebc768aea75_51", .regulations, "法律、法规另有规定的"⟩
theorem rule_5ebc768aea75_51 (x : Evidence) :
    review check_5ebc768aea75_51 x = .follow ↔ supported check_5ebc768aea75_51 x :=
  supported_iff check_5ebc768aea75_51 x
example : tests check_5ebc768aea75_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ebc768aea75_68 : Rule := ⟨"5ebc768aea75_68", .criminal, "构成犯罪的"⟩
theorem rule_5ebc768aea75_68 (x : Evidence) :
    review check_5ebc768aea75_68 x = .criminal ↔ supported check_5ebc768aea75_68 x :=
  supported_iff check_5ebc768aea75_68 x
example : tests check_5ebc768aea75_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40a5d7374c2c_44 : Rule := ⟨"40a5d7374c2c_44", .criminal, "构成犯罪的"⟩
theorem rule_40a5d7374c2c_44 (x : Evidence) :
    review check_40a5d7374c2c_44 x = .criminal ↔ supported check_40a5d7374c2c_44 x :=
  supported_iff check_40a5d7374c2c_44 x
example : tests check_40a5d7374c2c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_475433db1909_45 : Rule := ⟨"475433db1909_45", .criminal, "构成犯罪的"⟩
theorem rule_475433db1909_45 (x : Evidence) :
    review check_475433db1909_45 x = .criminal ↔ supported check_475433db1909_45 x :=
  supported_iff check_475433db1909_45 x
example : tests check_475433db1909_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十八条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_6fc2556db1f8_38 : Rule := ⟨"6fc2556db1f8_38", .statutes, "法律另有规定的"⟩
theorem rule_6fc2556db1f8_38 (x : Evidence) :
    review check_6fc2556db1f8_38 x = .follow ↔ supported check_6fc2556db1f8_38 x :=
  supported_iff check_6fc2556db1f8_38 x
example : tests check_6fc2556db1f8_38 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_3530722c2e52_2 : Rule := ⟨"3530722c2e52_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_3530722c2e52_2 (x : Evidence) :
    review check_3530722c2e52_2 x = .follow ↔ supported check_3530722c2e52_2 x :=
  supported_iff check_3530722c2e52_2 x
example : tests check_3530722c2e52_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3530722c2e52_31 : Rule := ⟨"3530722c2e52_31", .criminal, "构成犯罪的"⟩
theorem rule_3530722c2e52_31 (x : Evidence) :
    review check_3530722c2e52_31 x = .criminal ↔ supported check_3530722c2e52_31 x :=
  supported_iff check_3530722c2e52_31 x
example : tests check_3530722c2e52_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4a32d80851a_24 : Rule := ⟨"b4a32d80851a_24", .criminal, "构成犯罪的"⟩
theorem rule_b4a32d80851a_24 (x : Evidence) :
    review check_b4a32d80851a_24 x = .criminal ↔ supported check_b4a32d80851a_24 x :=
  supported_iff check_b4a32d80851a_24 x
example : tests check_b4a32d80851a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22cbefb63cac_21 : Rule := ⟨"22cbefb63cac_21", .criminal, "构成犯罪的"⟩
theorem rule_22cbefb63cac_21 (x : Evidence) :
    review check_22cbefb63cac_21 x = .criminal ↔ supported check_22cbefb63cac_21 x :=
  supported_iff check_22cbefb63cac_21 x
example : tests check_22cbefb63cac_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_b064a02fb8d5_40 : Rule := ⟨"b064a02fb8d5_40", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_b064a02fb8d5_40 (x : Evidence) :
    review check_b064a02fb8d5_40 x = .follow ↔ supported check_b064a02fb8d5_40 x :=
  supported_iff check_b064a02fb8d5_40 x
example : tests check_b064a02fb8d5_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b064a02fb8d5_41 : Rule := ⟨"b064a02fb8d5_41", .criminal, "构成犯罪的"⟩
theorem rule_b064a02fb8d5_41 (x : Evidence) :
    review check_b064a02fb8d5_41 x = .criminal ↔ supported check_b064a02fb8d5_41 x :=
  supported_iff check_b064a02fb8d5_41 x
example : tests check_b064a02fb8d5_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6db54d7417f6_21 : Rule := ⟨"6db54d7417f6_21", .criminal, "构成犯罪的"⟩
theorem rule_6db54d7417f6_21 (x : Evidence) :
    review check_6db54d7417f6_21 x = .criminal ↔ supported check_6db54d7417f6_21 x :=
  supported_iff check_6db54d7417f6_21 x
example : tests check_6db54d7417f6_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aed97cad5d74_50 : Rule := ⟨"aed97cad5d74_50", .criminal, "构成犯罪的"⟩
theorem rule_aed97cad5d74_50 (x : Evidence) :
    review check_aed97cad5d74_50 x = .criminal ↔ supported check_aed97cad5d74_50 x :=
  supported_iff check_aed97cad5d74_50 x
example : tests check_aed97cad5d74_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aed97cad5d74_51 : Rule := ⟨"aed97cad5d74_51", .criminal, "构成犯罪的"⟩
theorem rule_aed97cad5d74_51 (x : Evidence) :
    review check_aed97cad5d74_51 x = .criminal ↔ supported check_aed97cad5d74_51 x :=
  supported_iff check_aed97cad5d74_51 x
example : tests check_aed97cad5d74_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebc060a6c84f_82 : Rule := ⟨"ebc060a6c84f_82", .criminal, "构成犯罪的"⟩
theorem rule_ebc060a6c84f_82 (x : Evidence) :
    review check_ebc060a6c84f_82 x = .criminal ↔ supported check_ebc060a6c84f_82 x :=
  supported_iff check_ebc060a6c84f_82 x
example : tests check_ebc060a6c84f_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebc060a6c84f_83 : Rule := ⟨"ebc060a6c84f_83", .criminal, "构成犯罪的"⟩
theorem rule_ebc060a6c84f_83 (x : Evidence) :
    review check_ebc060a6c84f_83 x = .criminal ↔ supported check_ebc060a6c84f_83 x :=
  supported_iff check_ebc060a6c84f_83 x
example : tests check_ebc060a6c84f_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3130a318148_20 : Rule := ⟨"e3130a318148_20", .criminal, "构成犯罪的"⟩
theorem rule_e3130a318148_20 (x : Evidence) :
    review check_e3130a318148_20 x = .criminal ↔ supported check_e3130a318148_20 x :=
  supported_iff check_e3130a318148_20 x
example : tests check_e3130a318148_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3130a318148_21 : Rule := ⟨"e3130a318148_21", .criminal, "构成犯罪的"⟩
theorem rule_e3130a318148_21 (x : Evidence) :
    review check_e3130a318148_21 x = .criminal ↔ supported check_e3130a318148_21 x :=
  supported_iff check_e3130a318148_21 x
example : tests check_e3130a318148_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59b5edb871ff_68 : Rule := ⟨"59b5edb871ff_68", .criminal, "构成犯罪的"⟩
theorem rule_59b5edb871ff_68 (x : Evidence) :
    review check_59b5edb871ff_68 x = .criminal ↔ supported check_59b5edb871ff_68 x :=
  supported_iff check_59b5edb871ff_68 x
example : tests check_59b5edb871ff_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90f9289fdf52_27 : Rule := ⟨"90f9289fdf52_27", .criminal, "构成犯罪的"⟩
theorem rule_90f9289fdf52_27 (x : Evidence) :
    review check_90f9289fdf52_27 x = .criminal ↔ supported check_90f9289fdf52_27 x :=
  supported_iff check_90f9289fdf52_27 x
example : tests check_90f9289fdf52_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90f9289fdf52_29 : Rule := ⟨"90f9289fdf52_29", .criminal, "构成犯罪的"⟩
theorem rule_90f9289fdf52_29 (x : Evidence) :
    review check_90f9289fdf52_29 x = .criminal ↔ supported check_90f9289fdf52_29 x :=
  supported_iff check_90f9289fdf52_29 x
example : tests check_90f9289fdf52_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90f9289fdf52_31 : Rule := ⟨"90f9289fdf52_31", .criminal, "构成犯罪的"⟩
theorem rule_90f9289fdf52_31 (x : Evidence) :
    review check_90f9289fdf52_31 x = .criminal ↔ supported check_90f9289fdf52_31 x :=
  supported_iff check_90f9289fdf52_31 x
example : tests check_90f9289fdf52_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_69c4d6e20a33_37 : Rule := ⟨"69c4d6e20a33_37", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_69c4d6e20a33_37 (x : Evidence) :
    review check_69c4d6e20a33_37 x = .follow ↔ supported check_69c4d6e20a33_37 x :=
  supported_iff check_69c4d6e20a33_37 x
example : tests check_69c4d6e20a33_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69c4d6e20a33_38 : Rule := ⟨"69c4d6e20a33_38", .criminal, "构成犯罪的"⟩
theorem rule_69c4d6e20a33_38 (x : Evidence) :
    review check_69c4d6e20a33_38 x = .criminal ↔ supported check_69c4d6e20a33_38 x :=
  supported_iff check_69c4d6e20a33_38 x
example : tests check_69c4d6e20a33_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69c4d6e20a33_40 : Rule := ⟨"69c4d6e20a33_40", .criminal, "构成犯罪的"⟩
theorem rule_69c4d6e20a33_40 (x : Evidence) :
    review check_69c4d6e20a33_40 x = .criminal ↔ supported check_69c4d6e20a33_40 x :=
  supported_iff check_69c4d6e20a33_40 x
example : tests check_69c4d6e20a33_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69c4d6e20a33_42 : Rule := ⟨"69c4d6e20a33_42", .criminal, "构成犯罪的"⟩
theorem rule_69c4d6e20a33_42 (x : Evidence) :
    review check_69c4d6e20a33_42 x = .criminal ↔ supported check_69c4d6e20a33_42 x :=
  supported_iff check_69c4d6e20a33_42 x
example : tests check_69c4d6e20a33_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a738fb39af4d_72 : Rule := ⟨"a738fb39af4d_72", .criminal, "构成犯罪的"⟩
theorem rule_a738fb39af4d_72 (x : Evidence) :
    review check_a738fb39af4d_72 x = .criminal ↔ supported check_a738fb39af4d_72 x :=
  supported_iff check_a738fb39af4d_72 x
example : tests check_a738fb39af4d_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd4abe27c286_56 : Rule := ⟨"bd4abe27c286_56", .criminal, "构成犯罪的"⟩
theorem rule_bd4abe27c286_56 (x : Evidence) :
    review check_bd4abe27c286_56 x = .criminal ↔ supported check_bd4abe27c286_56 x :=
  supported_iff check_bd4abe27c286_56 x
example : tests check_bd4abe27c286_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百零八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47edc0560861_108 : Rule := ⟨"47edc0560861_108", .criminal, "构成犯罪的"⟩
theorem rule_47edc0560861_108 (x : Evidence) :
    review check_47edc0560861_108 x = .criminal ↔ supported check_47edc0560861_108 x :=
  supported_iff check_47edc0560861_108 x
example : tests check_47edc0560861_108 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9bb66f7a66d1_37 : Rule := ⟨"9bb66f7a66d1_37", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_9bb66f7a66d1_37 (x : Evidence) :
    review check_9bb66f7a66d1_37 x = .follow ↔ supported check_9bb66f7a66d1_37 x :=
  supported_iff check_9bb66f7a66d1_37 x
example : tests check_9bb66f7a66d1_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d51453dc2516_24 : Rule := ⟨"d51453dc2516_24", .criminal, "构成犯罪的"⟩
theorem rule_d51453dc2516_24 (x : Evidence) :
    review check_d51453dc2516_24 x = .criminal ↔ supported check_d51453dc2516_24 x :=
  supported_iff check_d51453dc2516_24 x
example : tests check_d51453dc2516_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d51453dc2516_26 : Rule := ⟨"d51453dc2516_26", .criminal, "构成犯罪的"⟩
theorem rule_d51453dc2516_26 (x : Evidence) :
    review check_d51453dc2516_26 x = .criminal ↔ supported check_d51453dc2516_26 x :=
  supported_iff check_d51453dc2516_26 x
example : tests check_d51453dc2516_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第五十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_b73823c17155_51 : Rule := ⟨"b73823c17155_51", .criminal, "构成犯罪的"⟩
theorem rule_b73823c17155_51 (x : Evidence) :
    review check_b73823c17155_51 x = .criminal ↔ supported check_b73823c17155_51 x :=
  supported_iff check_b73823c17155_51 x
example : tests check_b73823c17155_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce5b2d44e722_64 : Rule := ⟨"ce5b2d44e722_64", .criminal, "构成犯罪的"⟩
theorem rule_ce5b2d44e722_64 (x : Evidence) :
    review check_ce5b2d44e722_64 x = .criminal ↔ supported check_ce5b2d44e722_64 x :=
  supported_iff check_ce5b2d44e722_64 x
example : tests check_ce5b2d44e722_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce5b2d44e722_65 : Rule := ⟨"ce5b2d44e722_65", .criminal, "构成犯罪的"⟩
theorem rule_ce5b2d44e722_65 (x : Evidence) :
    review check_ce5b2d44e722_65 x = .criminal ↔ supported check_ce5b2d44e722_65 x :=
  supported_iff check_ce5b2d44e722_65 x
example : tests check_ce5b2d44e722_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99fe222c87bb_36 : Rule := ⟨"99fe222c87bb_36", .criminal, "构成犯罪的"⟩
theorem rule_99fe222c87bb_36 (x : Evidence) :
    review check_99fe222c87bb_36 x = .criminal ↔ supported check_99fe222c87bb_36 x :=
  supported_iff check_99fe222c87bb_36 x
example : tests check_99fe222c87bb_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bb476508a3b_41 : Rule := ⟨"7bb476508a3b_41", .criminal, "构成犯罪的"⟩
theorem rule_7bb476508a3b_41 (x : Evidence) :
    review check_7bb476508a3b_41 x = .criminal ↔ supported check_7bb476508a3b_41 x :=
  supported_iff check_7bb476508a3b_41 x
example : tests check_7bb476508a3b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13ae36e893e8_30 : Rule := ⟨"13ae36e893e8_30", .criminal, "构成犯罪的"⟩
theorem rule_13ae36e893e8_30 (x : Evidence) :
    review check_13ae36e893e8_30 x = .criminal ↔ supported check_13ae36e893e8_30 x :=
  supported_iff check_13ae36e893e8_30 x
example : tests check_13ae36e893e8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13ae36e893e8_32 : Rule := ⟨"13ae36e893e8_32", .criminal, "构成犯罪的"⟩
theorem rule_13ae36e893e8_32 (x : Evidence) :
    review check_13ae36e893e8_32 x = .criminal ↔ supported check_13ae36e893e8_32 x :=
  supported_iff check_13ae36e893e8_32 x
example : tests check_13ae36e893e8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13ae36e893e8_33 : Rule := ⟨"13ae36e893e8_33", .criminal, "构成犯罪的"⟩
theorem rule_13ae36e893e8_33 (x : Evidence) :
    review check_13ae36e893e8_33 x = .criminal ↔ supported check_13ae36e893e8_33 x :=
  supported_iff check_13ae36e893e8_33 x
example : tests check_13ae36e893e8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_494cf19965a3_26 : Rule := ⟨"494cf19965a3_26", .criminal, "构成犯罪的"⟩
theorem rule_494cf19965a3_26 (x : Evidence) :
    review check_494cf19965a3_26 x = .criminal ↔ supported check_494cf19965a3_26 x :=
  supported_iff check_494cf19965a3_26 x
example : tests check_494cf19965a3_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_494cf19965a3_27 : Rule := ⟨"494cf19965a3_27", .criminal, "构成犯罪的"⟩
theorem rule_494cf19965a3_27 (x : Evidence) :
    review check_494cf19965a3_27 x = .criminal ↔ supported check_494cf19965a3_27 x :=
  supported_iff check_494cf19965a3_27 x
example : tests check_494cf19965a3_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f1af66b8aff_34 : Rule := ⟨"4f1af66b8aff_34", .criminal, "构成犯罪的"⟩
theorem rule_4f1af66b8aff_34 (x : Evidence) :
    review check_4f1af66b8aff_34 x = .criminal ↔ supported check_4f1af66b8aff_34 x :=
  supported_iff check_4f1af66b8aff_34 x
example : tests check_4f1af66b8aff_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca0bdcdcb82c_40 : Rule := ⟨"ca0bdcdcb82c_40", .criminal, "构成犯罪的"⟩
theorem rule_ca0bdcdcb82c_40 (x : Evidence) :
    review check_ca0bdcdcb82c_40 x = .criminal ↔ supported check_ca0bdcdcb82c_40 x :=
  supported_iff check_ca0bdcdcb82c_40 x
example : tests check_ca0bdcdcb82c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定；
法律行政法规转致
-/
def check_973b23b2ff80_34 : Rule := ⟨"973b23b2ff80_34", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_973b23b2ff80_34 (x : Evidence) :
    review check_973b23b2ff80_34 x = .follow ↔ supported check_973b23b2ff80_34 x :=
  supported_iff check_973b23b2ff80_34 x
example : tests check_973b23b2ff80_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_973b23b2ff80_41 : Rule := ⟨"973b23b2ff80_41", .criminal, "构成犯罪的"⟩
theorem rule_973b23b2ff80_41 (x : Evidence) :
    review check_973b23b2ff80_41 x = .criminal ↔ supported check_973b23b2ff80_41 x :=
  supported_iff check_973b23b2ff80_41 x
example : tests check_973b23b2ff80_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_655bb45f217c_32 : Rule := ⟨"655bb45f217c_32", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_655bb45f217c_32 (x : Evidence) :
    review check_655bb45f217c_32 x = .follow ↔ supported check_655bb45f217c_32 x :=
  supported_iff check_655bb45f217c_32 x
example : tests check_655bb45f217c_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_655bb45f217c_36 : Rule := ⟨"655bb45f217c_36", .criminal, "构成犯罪的"⟩
theorem rule_655bb45f217c_36 (x : Evidence) :
    review check_655bb45f217c_36 x = .criminal ↔ supported check_655bb45f217c_36 x :=
  supported_iff check_655bb45f217c_36 x
example : tests check_655bb45f217c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f9563f9fdfd6_55 : Rule := ⟨"f9563f9fdfd6_55", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f9563f9fdfd6_55 (x : Evidence) :
    review check_f9563f9fdfd6_55 x = .follow ↔ supported check_f9563f9fdfd6_55 x :=
  supported_iff check_f9563f9fdfd6_55 x
example : tests check_f9563f9fdfd6_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60170d42a2fb_69 : Rule := ⟨"60170d42a2fb_69", .criminal, "构成犯罪的"⟩
theorem rule_60170d42a2fb_69 (x : Evidence) :
    review check_60170d42a2fb_69 x = .criminal ↔ supported check_60170d42a2fb_69 x :=
  supported_iff check_60170d42a2fb_69 x
example : tests check_60170d42a2fb_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1af9d7fab8a_61 : Rule := ⟨"c1af9d7fab8a_61", .criminal, "构成犯罪的"⟩
theorem rule_c1af9d7fab8a_61 (x : Evidence) :
    review check_c1af9d7fab8a_61 x = .criminal ↔ supported check_c1af9d7fab8a_61 x :=
  supported_iff check_c1af9d7fab8a_61 x
example : tests check_c1af9d7fab8a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1af9d7fab8a_67 : Rule := ⟨"c1af9d7fab8a_67", .criminal, "构成犯罪的"⟩
theorem rule_c1af9d7fab8a_67 (x : Evidence) :
    review check_c1af9d7fab8a_67 x = .criminal ↔ supported check_c1af9d7fab8a_67 x :=
  supported_iff check_c1af9d7fab8a_67 x
example : tests check_c1af9d7fab8a_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52431c4bad2c_83 : Rule := ⟨"52431c4bad2c_83", .criminal, "构成犯罪的"⟩
theorem rule_52431c4bad2c_83 (x : Evidence) :
    review check_52431c4bad2c_83 x = .criminal ↔ supported check_52431c4bad2c_83 x :=
  supported_iff check_52431c4bad2c_83 x
example : tests check_52431c4bad2c_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第八十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_52431c4bad2c_89 : Rule := ⟨"52431c4bad2c_89", .regulations, "法律、法规另有规定的"⟩
theorem rule_52431c4bad2c_89 (x : Evidence) :
    review check_52431c4bad2c_89 x = .follow ↔ supported check_52431c4bad2c_89 x :=
  supported_iff check_52431c4bad2c_89 x
example : tests check_52431c4bad2c_89 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d24e8c610dab_57 : Rule := ⟨"d24e8c610dab_57", .criminal, "构成犯罪的"⟩
theorem rule_d24e8c610dab_57 (x : Evidence) :
    review check_d24e8c610dab_57 x = .criminal ↔ supported check_d24e8c610dab_57 x :=
  supported_iff check_d24e8c610dab_57 x
example : tests check_d24e8c610dab_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d24e8c610dab_58 : Rule := ⟨"d24e8c610dab_58", .criminal, "构成犯罪的"⟩
theorem rule_d24e8c610dab_58 (x : Evidence) :
    review check_d24e8c610dab_58 x = .criminal ↔ supported check_d24e8c610dab_58 x :=
  supported_iff check_d24e8c610dab_58 x
example : tests check_d24e8c610dab_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aad980fae7a9_49 : Rule := ⟨"aad980fae7a9_49", .criminal, "构成犯罪的"⟩
theorem rule_aad980fae7a9_49 (x : Evidence) :
    review check_aad980fae7a9_49 x = .criminal ↔ supported check_aad980fae7a9_49 x :=
  supported_iff check_aad980fae7a9_49 x
example : tests check_aad980fae7a9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ddbce27c6e02_34 : Rule := ⟨"ddbce27c6e02_34", .criminal, "构成犯罪的"⟩
theorem rule_ddbce27c6e02_34 (x : Evidence) :
    review check_ddbce27c6e02_34 x = .criminal ↔ supported check_ddbce27c6e02_34 x :=
  supported_iff check_ddbce27c6e02_34 x
example : tests check_ddbce27c6e02_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fb7a48fcc14_43 : Rule := ⟨"0fb7a48fcc14_43", .criminal, "构成犯罪的"⟩
theorem rule_0fb7a48fcc14_43 (x : Evidence) :
    review check_0fb7a48fcc14_43 x = .criminal ↔ supported check_0fb7a48fcc14_43 x :=
  supported_iff check_0fb7a48fcc14_43 x
example : tests check_0fb7a48fcc14_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fb7a48fcc14_44 : Rule := ⟨"0fb7a48fcc14_44", .criminal, "构成犯罪的"⟩
theorem rule_0fb7a48fcc14_44 (x : Evidence) :
    review check_0fb7a48fcc14_44 x = .criminal ↔ supported check_0fb7a48fcc14_44 x :=
  supported_iff check_0fb7a48fcc14_44 x
example : tests check_0fb7a48fcc14_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第四十三条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_65cd11a7a5ee_43 : Rule := ⟨"65cd11a7a5ee_43", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_65cd11a7a5ee_43 (x : Evidence) :
    review check_65cd11a7a5ee_43 x = .follow ↔ supported check_65cd11a7a5ee_43 x :=
  supported_iff check_65cd11a7a5ee_43 x
example : tests check_65cd11a7a5ee_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第三十二条（节选）　违反本办法的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_363926a23f66_32 : Rule := ⟨"363926a23f66_32", .administrative, "违反本办法的行为，法律、行政法规已有规定的"⟩
theorem rule_363926a23f66_32 (x : Evidence) :
    review check_363926a23f66_32 x = .follow ↔ supported check_363926a23f66_32 x :=
  supported_iff check_363926a23f66_32 x
example : tests check_363926a23f66_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5883591698f6_35 : Rule := ⟨"5883591698f6_35", .criminal, "构成犯罪的"⟩
theorem rule_5883591698f6_35 (x : Evidence) :
    review check_5883591698f6_35 x = .criminal ↔ supported check_5883591698f6_35 x :=
  supported_iff check_5883591698f6_35 x
example : tests check_5883591698f6_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_473182527b7b_41 : Rule := ⟨"473182527b7b_41", .criminal, "构成犯罪的"⟩
theorem rule_473182527b7b_41 (x : Evidence) :
    review check_473182527b7b_41 x = .criminal ↔ supported check_473182527b7b_41 x :=
  supported_iff check_473182527b7b_41 x
example : tests check_473182527b7b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ff44c957235_31 : Rule := ⟨"6ff44c957235_31", .criminal, "构成犯罪的"⟩
theorem rule_6ff44c957235_31 (x : Evidence) :
    review check_6ff44c957235_31 x = .criminal ↔ supported check_6ff44c957235_31 x :=
  supported_iff check_6ff44c957235_31 x
example : tests check_6ff44c957235_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cec54cbf2876_80 : Rule := ⟨"cec54cbf2876_80", .criminal, "构成犯罪的"⟩
theorem rule_cec54cbf2876_80 (x : Evidence) :
    review check_cec54cbf2876_80 x = .criminal ↔ supported check_cec54cbf2876_80 x :=
  supported_iff check_cec54cbf2876_80 x
example : tests check_cec54cbf2876_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_104aa92e6ec7_54 : Rule := ⟨"104aa92e6ec7_54", .criminal, "构成犯罪的"⟩
theorem rule_104aa92e6ec7_54 (x : Evidence) :
    review check_104aa92e6ec7_54 x = .criminal ↔ supported check_104aa92e6ec7_54 x :=
  supported_iff check_104aa92e6ec7_54 x
example : tests check_104aa92e6ec7_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35b03af98b37_41 : Rule := ⟨"35b03af98b37_41", .criminal, "构成犯罪的"⟩
theorem rule_35b03af98b37_41 (x : Evidence) :
    review check_35b03af98b37_41 x = .criminal ↔ supported check_35b03af98b37_41 x :=
  supported_iff check_35b03af98b37_41 x
example : tests check_35b03af98b37_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_35b03af98b37_43 : Rule := ⟨"35b03af98b37_43", .administrative, "违反本条例规定的其他行为，法律、行政法规已有处罚规定的"⟩
theorem rule_35b03af98b37_43 (x : Evidence) :
    review check_35b03af98b37_43 x = .follow ↔ supported check_35b03af98b37_43 x :=
  supported_iff check_35b03af98b37_43 x
example : tests check_35b03af98b37_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c911e051243c_19 : Rule := ⟨"c911e051243c_19", .criminal, "构成犯罪的"⟩
theorem rule_c911e051243c_19 (x : Evidence) :
    review check_c911e051243c_19 x = .criminal ↔ supported check_c911e051243c_19 x :=
  supported_iff check_c911e051243c_19 x
example : tests check_c911e051243c_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第六十条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_d7062fcb715b_60 : Rule := ⟨"d7062fcb715b_60", .administrative, "违反本条例的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_d7062fcb715b_60 (x : Evidence) :
    review check_d7062fcb715b_60 x = .follow ↔ supported check_d7062fcb715b_60 x :=
  supported_iff check_d7062fcb715b_60 x
example : tests check_d7062fcb715b_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_881baf7c18cf_41 : Rule := ⟨"881baf7c18cf_41", .criminal, "构成犯罪的"⟩
theorem rule_881baf7c18cf_41 (x : Evidence) :
    review check_881baf7c18cf_41 x = .criminal ↔ supported check_881baf7c18cf_41 x :=
  supported_iff check_881baf7c18cf_41 x
example : tests check_881baf7c18cf_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c72788648042_69 : Rule := ⟨"c72788648042_69", .criminal, "构成犯罪的"⟩
theorem rule_c72788648042_69 (x : Evidence) :
    review check_c72788648042_69 x = .criminal ↔ supported check_c72788648042_69 x :=
  supported_iff check_c72788648042_69 x
example : tests check_c72788648042_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c0142faf49a_24 : Rule := ⟨"2c0142faf49a_24", .criminal, "构成犯罪的"⟩
theorem rule_2c0142faf49a_24 (x : Evidence) :
    review check_2c0142faf49a_24 x = .criminal ↔ supported check_2c0142faf49a_24 x :=
  supported_iff check_2c0142faf49a_24 x
example : tests check_2c0142faf49a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c0142faf49a_26 : Rule := ⟨"2c0142faf49a_26", .criminal, "构成犯罪的"⟩
theorem rule_2c0142faf49a_26 (x : Evidence) :
    review check_2c0142faf49a_26 x = .criminal ↔ supported check_2c0142faf49a_26 x :=
  supported_iff check_2c0142faf49a_26 x
example : tests check_2c0142faf49a_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_074fa8033073_21 : Rule := ⟨"074fa8033073_21", .criminal, "构成犯罪的"⟩
theorem rule_074fa8033073_21 (x : Evidence) :
    review check_074fa8033073_21 x = .criminal ↔ supported check_074fa8033073_21 x :=
  supported_iff check_074fa8033073_21 x
example : tests check_074fa8033073_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_73ae098bb7c2_21 : Rule := ⟨"73ae098bb7c2_21", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_73ae098bb7c2_21 (x : Evidence) :
    review check_73ae098bb7c2_21 x = .follow ↔ supported check_73ae098bb7c2_21 x :=
  supported_iff check_73ae098bb7c2_21 x
example : tests check_73ae098bb7c2_21 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十六条（节选）　违反本条例规定，法律、行政法规有规定的，从其规定。
法律行政法规转致
-/
def check_73ae098bb7c2_86 : Rule := ⟨"73ae098bb7c2_86", .administrative, "违反本条例规定，法律、行政法规有规定的"⟩
theorem rule_73ae098bb7c2_86 (x : Evidence) :
    review check_73ae098bb7c2_86 x = .follow ↔ supported check_73ae098bb7c2_86 x :=
  supported_iff check_73ae098bb7c2_86 x
example : tests check_73ae098bb7c2_86 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_108575d75441_37 : Rule := ⟨"108575d75441_37", .criminal, "构成犯罪的"⟩
theorem rule_108575d75441_37 (x : Evidence) :
    review check_108575d75441_37 x = .criminal ↔ supported check_108575d75441_37 x :=
  supported_iff check_108575d75441_37 x
example : tests check_108575d75441_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_016c7267f7f9_42 : Rule := ⟨"016c7267f7f9_42", .criminal, "构成犯罪的"⟩
theorem rule_016c7267f7f9_42 (x : Evidence) :
    review check_016c7267f7f9_42 x = .criminal ↔ supported check_016c7267f7f9_42 x :=
  supported_iff check_016c7267f7f9_42 x
example : tests check_016c7267f7f9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e522a675232f_73 : Rule := ⟨"e522a675232f_73", .criminal, "构成犯罪的"⟩
theorem rule_e522a675232f_73 (x : Evidence) :
    review check_e522a675232f_73 x = .criminal ↔ supported check_e522a675232f_73 x :=
  supported_iff check_e522a675232f_73 x
example : tests check_e522a675232f_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8ffd735b1987_22 : Rule := ⟨"8ffd735b1987_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_8ffd735b1987_22 (x : Evidence) :
    review check_8ffd735b1987_22 x = .follow ↔ supported check_8ffd735b1987_22 x :=
  supported_iff check_8ffd735b1987_22 x
example : tests check_8ffd735b1987_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ffd735b1987_79 : Rule := ⟨"8ffd735b1987_79", .criminal, "构成犯罪的"⟩
theorem rule_8ffd735b1987_79 (x : Evidence) :
    review check_8ffd735b1987_79 x = .criminal ↔ supported check_8ffd735b1987_79 x :=
  supported_iff check_8ffd735b1987_79 x
example : tests check_8ffd735b1987_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十六条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c997d5bb5253_76 : Rule := ⟨"c997d5bb5253_76", .criminal, "构成犯罪的"⟩
theorem rule_c997d5bb5253_76 (x : Evidence) :
    review check_c997d5bb5253_76 x = .criminal ↔ supported check_c997d5bb5253_76 x :=
  supported_iff check_c997d5bb5253_76 x
example : tests check_c997d5bb5253_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c997d5bb5253_84 : Rule := ⟨"c997d5bb5253_84", .criminal, "构成犯罪的"⟩
theorem rule_c997d5bb5253_84 (x : Evidence) :
    review check_c997d5bb5253_84 x = .criminal ↔ supported check_c997d5bb5253_84 x :=
  supported_iff check_c997d5bb5253_84 x
example : tests check_c997d5bb5253_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c997d5bb5253_86 : Rule := ⟨"c997d5bb5253_86", .criminal, "构成犯罪的"⟩
theorem rule_c997d5bb5253_86 (x : Evidence) :
    review check_c997d5bb5253_86 x = .criminal ↔ supported check_c997d5bb5253_86 x :=
  supported_iff check_c997d5bb5253_86 x
example : tests check_c997d5bb5253_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4b3f4024383_42 : Rule := ⟨"d4b3f4024383_42", .criminal, "构成犯罪的"⟩
theorem rule_d4b3f4024383_42 (x : Evidence) :
    review check_d4b3f4024383_42 x = .criminal ↔ supported check_d4b3f4024383_42 x :=
  supported_iff check_d4b3f4024383_42 x
example : tests check_d4b3f4024383_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5645e67f5b6_56 : Rule := ⟨"d5645e67f5b6_56", .criminal, "构成犯罪的"⟩
theorem rule_d5645e67f5b6_56 (x : Evidence) :
    review check_d5645e67f5b6_56 x = .criminal ↔ supported check_d5645e67f5b6_56 x :=
  supported_iff check_d5645e67f5b6_56 x
example : tests check_d5645e67f5b6_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7efc45a17005_39 : Rule := ⟨"7efc45a17005_39", .criminal, "构成犯罪的"⟩
theorem rule_7efc45a17005_39 (x : Evidence) :
    review check_7efc45a17005_39 x = .criminal ↔ supported check_7efc45a17005_39 x :=
  supported_iff check_7efc45a17005_39 x
example : tests check_7efc45a17005_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39929d89fc2b_34 : Rule := ⟨"39929d89fc2b_34", .criminal, "构成犯罪的"⟩
theorem rule_39929d89fc2b_34 (x : Evidence) :
    review check_39929d89fc2b_34 x = .criminal ↔ supported check_39929d89fc2b_34 x :=
  supported_iff check_39929d89fc2b_34 x
example : tests check_39929d89fc2b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23c078f79e1b_33 : Rule := ⟨"23c078f79e1b_33", .criminal, "构成犯罪的"⟩
theorem rule_23c078f79e1b_33 (x : Evidence) :
    review check_23c078f79e1b_33 x = .criminal ↔ supported check_23c078f79e1b_33 x :=
  supported_iff check_23c078f79e1b_33 x
example : tests check_23c078f79e1b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_a263785f8cf4_51 : Rule := ⟨"a263785f8cf4_51", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_a263785f8cf4_51 (x : Evidence) :
    review check_a263785f8cf4_51 x = .follow ↔ supported check_a263785f8cf4_51 x :=
  supported_iff check_a263785f8cf4_51 x
example : tests check_a263785f8cf4_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c452535b2b0c_85 : Rule := ⟨"c452535b2b0c_85", .criminal, "构成犯罪的"⟩
theorem rule_c452535b2b0c_85 (x : Evidence) :
    review check_c452535b2b0c_85 x = .criminal ↔ supported check_c452535b2b0c_85 x :=
  supported_iff check_c452535b2b0c_85 x
example : tests check_c452535b2b0c_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c452535b2b0c_86 : Rule := ⟨"c452535b2b0c_86", .criminal, "构成犯罪的"⟩
theorem rule_c452535b2b0c_86 (x : Evidence) :
    review check_c452535b2b0c_86 x = .criminal ↔ supported check_c452535b2b0c_86 x :=
  supported_iff check_c452535b2b0c_86 x
example : tests check_c452535b2b0c_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c452535b2b0c_87 : Rule := ⟨"c452535b2b0c_87", .criminal, "构成犯罪的"⟩
theorem rule_c452535b2b0c_87 (x : Evidence) :
    review check_c452535b2b0c_87 x = .criminal ↔ supported check_c452535b2b0c_87 x :=
  supported_iff check_c452535b2b0c_87 x
example : tests check_c452535b2b0c_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aca421d320bd_47 : Rule := ⟨"aca421d320bd_47", .criminal, "构成犯罪的"⟩
theorem rule_aca421d320bd_47 (x : Evidence) :
    review check_aca421d320bd_47 x = .criminal ↔ supported check_aca421d320bd_47 x :=
  supported_iff check_aca421d320bd_47 x
example : tests check_aca421d320bd_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d1bc764b829_39 : Rule := ⟨"3d1bc764b829_39", .criminal, "构成犯罪的"⟩
theorem rule_3d1bc764b829_39 (x : Evidence) :
    review check_3d1bc764b829_39 x = .criminal ↔ supported check_3d1bc764b829_39 x :=
  supported_iff check_3d1bc764b829_39 x
example : tests check_3d1bc764b829_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e8be50d9280_44 : Rule := ⟨"8e8be50d9280_44", .criminal, "构成犯罪的"⟩
theorem rule_8e8be50d9280_44 (x : Evidence) :
    review check_8e8be50d9280_44 x = .criminal ↔ supported check_8e8be50d9280_44 x :=
  supported_iff check_8e8be50d9280_44 x
example : tests check_8e8be50d9280_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15b03ef2e8b_46 : Rule := ⟨"b15b03ef2e8b_46", .criminal, "构成犯罪的"⟩
theorem rule_b15b03ef2e8b_46 (x : Evidence) :
    review check_b15b03ef2e8b_46 x = .criminal ↔ supported check_b15b03ef2e8b_46 x :=
  supported_iff check_b15b03ef2e8b_46 x
example : tests check_b15b03ef2e8b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8babb139263a_40 : Rule := ⟨"8babb139263a_40", .criminal, "构成犯罪的"⟩
theorem rule_8babb139263a_40 (x : Evidence) :
    review check_8babb139263a_40 x = .criminal ↔ supported check_8babb139263a_40 x :=
  supported_iff check_8babb139263a_40 x
example : tests check_8babb139263a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8babb139263a_41 : Rule := ⟨"8babb139263a_41", .criminal, "构成犯罪的"⟩
theorem rule_8babb139263a_41 (x : Evidence) :
    review check_8babb139263a_41 x = .criminal ↔ supported check_8babb139263a_41 x :=
  supported_iff check_8babb139263a_41 x
example : tests check_8babb139263a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f4f5dee5a30b_2 : Rule := ⟨"f4f5dee5a30b_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f4f5dee5a30b_2 (x : Evidence) :
    review check_f4f5dee5a30b_2 x = .follow ↔ supported check_f4f5dee5a30b_2 x :=
  supported_iff check_f4f5dee5a30b_2 x
example : tests check_f4f5dee5a30b_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f4f5dee5a30b_76 : Rule := ⟨"f4f5dee5a30b_76", .regulations, "法律、法规另有规定的"⟩
theorem rule_f4f5dee5a30b_76 (x : Evidence) :
    review check_f4f5dee5a30b_76 x = .follow ↔ supported check_f4f5dee5a30b_76 x :=
  supported_iff check_f4f5dee5a30b_76 x
example : tests check_f4f5dee5a30b_76 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4f5dee5a30b_82 : Rule := ⟨"f4f5dee5a30b_82", .criminal, "构成犯罪的"⟩
theorem rule_f4f5dee5a30b_82 (x : Evidence) :
    review check_f4f5dee5a30b_82 x = .criminal ↔ supported check_f4f5dee5a30b_82 x :=
  supported_iff check_f4f5dee5a30b_82 x
example : tests check_f4f5dee5a30b_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75d74e810280_28 : Rule := ⟨"75d74e810280_28", .criminal, "构成犯罪的"⟩
theorem rule_75d74e810280_28 (x : Evidence) :
    review check_75d74e810280_28 x = .criminal ↔ supported check_75d74e810280_28 x :=
  supported_iff check_75d74e810280_28 x
example : tests check_75d74e810280_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ff6f9b14ffd_24 : Rule := ⟨"0ff6f9b14ffd_24", .criminal, "构成犯罪的"⟩
theorem rule_0ff6f9b14ffd_24 (x : Evidence) :
    review check_0ff6f9b14ffd_24 x = .criminal ↔ supported check_0ff6f9b14ffd_24 x :=
  supported_iff check_0ff6f9b14ffd_24 x
example : tests check_0ff6f9b14ffd_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_177d5a71248a_61 : Rule := ⟨"177d5a71248a_61", .criminal, "构成犯罪的"⟩
theorem rule_177d5a71248a_61 (x : Evidence) :
    review check_177d5a71248a_61 x = .criminal ↔ supported check_177d5a71248a_61 x :=
  supported_iff check_177d5a71248a_61 x
example : tests check_177d5a71248a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_998b11a0c8b4_49 : Rule := ⟨"998b11a0c8b4_49", .criminal, "构成犯罪的"⟩
theorem rule_998b11a0c8b4_49 (x : Evidence) :
    review check_998b11a0c8b4_49 x = .criminal ↔ supported check_998b11a0c8b4_49 x :=
  supported_iff check_998b11a0c8b4_49 x
example : tests check_998b11a0c8b4_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_645beb1a974f_20 : Rule := ⟨"645beb1a974f_20", .criminal, "构成犯罪的"⟩
theorem rule_645beb1a974f_20 (x : Evidence) :
    review check_645beb1a974f_20 x = .criminal ↔ supported check_645beb1a974f_20 x :=
  supported_iff check_645beb1a974f_20 x
example : tests check_645beb1a974f_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_645beb1a974f_25 : Rule := ⟨"645beb1a974f_25", .criminal, "构成犯罪的"⟩
theorem rule_645beb1a974f_25 (x : Evidence) :
    review check_645beb1a974f_25 x = .criminal ↔ supported check_645beb1a974f_25 x :=
  supported_iff check_645beb1a974f_25 x
example : tests check_645beb1a974f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_467b73f31d73_34 : Rule := ⟨"467b73f31d73_34", .criminal, "构成犯罪的"⟩
theorem rule_467b73f31d73_34 (x : Evidence) :
    review check_467b73f31d73_34 x = .criminal ↔ supported check_467b73f31d73_34 x :=
  supported_iff check_467b73f31d73_34 x
example : tests check_467b73f31d73_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_467b73f31d73_35 : Rule := ⟨"467b73f31d73_35", .criminal, "构成犯罪的"⟩
theorem rule_467b73f31d73_35 (x : Evidence) :
    review check_467b73f31d73_35 x = .criminal ↔ supported check_467b73f31d73_35 x :=
  supported_iff check_467b73f31d73_35 x
example : tests check_467b73f31d73_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_467b73f31d73_38 : Rule := ⟨"467b73f31d73_38", .criminal, "构成犯罪的"⟩
theorem rule_467b73f31d73_38 (x : Evidence) :
    review check_467b73f31d73_38 x = .criminal ↔ supported check_467b73f31d73_38 x :=
  supported_iff check_467b73f31d73_38 x
example : tests check_467b73f31d73_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_5065a928fc91_74 : Rule := ⟨"5065a928fc91_74", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_5065a928fc91_74 (x : Evidence) :
    review check_5065a928fc91_74 x = .follow ↔ supported check_5065a928fc91_74 x :=
  supported_iff check_5065a928fc91_74 x
example : tests check_5065a928fc91_74 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a75a1106ebe2_50 : Rule := ⟨"a75a1106ebe2_50", .criminal, "构成犯罪的"⟩
theorem rule_a75a1106ebe2_50 (x : Evidence) :
    review check_a75a1106ebe2_50 x = .criminal ↔ supported check_a75a1106ebe2_50 x :=
  supported_iff check_a75a1106ebe2_50 x
example : tests check_a75a1106ebe2_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a75a1106ebe2_53 : Rule := ⟨"a75a1106ebe2_53", .criminal, "构成犯罪的"⟩
theorem rule_a75a1106ebe2_53 (x : Evidence) :
    review check_a75a1106ebe2_53 x = .criminal ↔ supported check_a75a1106ebe2_53 x :=
  supported_iff check_a75a1106ebe2_53 x
example : tests check_a75a1106ebe2_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f63336d1b683_53 : Rule := ⟨"f63336d1b683_53", .criminal, "构成犯罪的"⟩
theorem rule_f63336d1b683_53 (x : Evidence) :
    review check_f63336d1b683_53 x = .criminal ↔ supported check_f63336d1b683_53 x :=
  supported_iff check_f63336d1b683_53 x
example : tests check_f63336d1b683_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b665fd80fd95_39 : Rule := ⟨"b665fd80fd95_39", .criminal, "构成犯罪的"⟩
theorem rule_b665fd80fd95_39 (x : Evidence) :
    review check_b665fd80fd95_39 x = .criminal ↔ supported check_b665fd80fd95_39 x :=
  supported_iff check_b665fd80fd95_39 x
example : tests check_b665fd80fd95_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十九条（节选）　违反本规定的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_4634fbdddd88_29 : Rule := ⟨"4634fbdddd88_29", .administrative, "违反本规定的行为，法律、行政法规已有规定的"⟩
theorem rule_4634fbdddd88_29 (x : Evidence) :
    review check_4634fbdddd88_29 x = .follow ↔ supported check_4634fbdddd88_29 x :=
  supported_iff check_4634fbdddd88_29 x
example : tests check_4634fbdddd88_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4634fbdddd88_32 : Rule := ⟨"4634fbdddd88_32", .criminal, "构成犯罪的"⟩
theorem rule_4634fbdddd88_32 (x : Evidence) :
    review check_4634fbdddd88_32 x = .criminal ↔ supported check_4634fbdddd88_32 x :=
  supported_iff check_4634fbdddd88_32 x
example : tests check_4634fbdddd88_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_65323869b786_49 : Rule := ⟨"65323869b786_49", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_65323869b786_49 (x : Evidence) :
    review check_65323869b786_49 x = .follow ↔ supported check_65323869b786_49 x :=
  supported_iff check_65323869b786_49 x
example : tests check_65323869b786_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa1fa3a5574d_72 : Rule := ⟨"fa1fa3a5574d_72", .criminal, "构成犯罪的"⟩
theorem rule_fa1fa3a5574d_72 (x : Evidence) :
    review check_fa1fa3a5574d_72 x = .criminal ↔ supported check_fa1fa3a5574d_72 x :=
  supported_iff check_fa1fa3a5574d_72 x
example : tests check_fa1fa3a5574d_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed8919f13dc8_41 : Rule := ⟨"ed8919f13dc8_41", .criminal, "构成犯罪的"⟩
theorem rule_ed8919f13dc8_41 (x : Evidence) :
    review check_ed8919f13dc8_41 x = .criminal ↔ supported check_ed8919f13dc8_41 x :=
  supported_iff check_ed8919f13dc8_41 x
example : tests check_ed8919f13dc8_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37432314a98e_55 : Rule := ⟨"37432314a98e_55", .criminal, "构成犯罪的"⟩
theorem rule_37432314a98e_55 (x : Evidence) :
    review check_37432314a98e_55 x = .criminal ↔ supported check_37432314a98e_55 x :=
  supported_iff check_37432314a98e_55 x
example : tests check_37432314a98e_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e2b9ecad8a81_18 : Rule := ⟨"e2b9ecad8a81_18", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e2b9ecad8a81_18 (x : Evidence) :
    review check_e2b9ecad8a81_18 x = .follow ↔ supported check_e2b9ecad8a81_18 x :=
  supported_iff check_e2b9ecad8a81_18 x
example : tests check_e2b9ecad8a81_18 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2b9ecad8a81_70 : Rule := ⟨"e2b9ecad8a81_70", .criminal, "构成犯罪的"⟩
theorem rule_e2b9ecad8a81_70 (x : Evidence) :
    review check_e2b9ecad8a81_70 x = .criminal ↔ supported check_e2b9ecad8a81_70 x :=
  supported_iff check_e2b9ecad8a81_70 x
example : tests check_e2b9ecad8a81_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e65e32e17f3_40 : Rule := ⟨"7e65e32e17f3_40", .criminal, "构成犯罪的"⟩
theorem rule_7e65e32e17f3_40 (x : Evidence) :
    review check_7e65e32e17f3_40 x = .criminal ↔ supported check_7e65e32e17f3_40 x :=
  supported_iff check_7e65e32e17f3_40 x
example : tests check_7e65e32e17f3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e3e8cbd58a1_50 : Rule := ⟨"2e3e8cbd58a1_50", .criminal, "构成犯罪的"⟩
theorem rule_2e3e8cbd58a1_50 (x : Evidence) :
    review check_2e3e8cbd58a1_50 x = .criminal ↔ supported check_2e3e8cbd58a1_50 x :=
  supported_iff check_2e3e8cbd58a1_50 x
example : tests check_2e3e8cbd58a1_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
