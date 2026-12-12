import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2916068213cd_39 : Rule := ⟨"2916068213cd_39", .criminal, "构成犯罪的"⟩
theorem rule_2916068213cd_39 (x : Evidence) :
    review check_2916068213cd_39 x = .criminal ↔ supported check_2916068213cd_39 x :=
  supported_iff check_2916068213cd_39 x
example : tests check_2916068213cd_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1194d1dd4b28_33 : Rule := ⟨"1194d1dd4b28_33", .criminal, "构成犯罪的"⟩
theorem rule_1194d1dd4b28_33 (x : Evidence) :
    review check_1194d1dd4b28_33 x = .criminal ↔ supported check_1194d1dd4b28_33 x :=
  supported_iff check_1194d1dd4b28_33 x
example : tests check_1194d1dd4b28_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1194d1dd4b28_34 : Rule := ⟨"1194d1dd4b28_34", .criminal, "构成犯罪的"⟩
theorem rule_1194d1dd4b28_34 (x : Evidence) :
    review check_1194d1dd4b28_34 x = .criminal ↔ supported check_1194d1dd4b28_34 x :=
  supported_iff check_1194d1dd4b28_34 x
example : tests check_1194d1dd4b28_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8312104dc2c_19 : Rule := ⟨"a8312104dc2c_19", .criminal, "构成犯罪的"⟩
theorem rule_a8312104dc2c_19 (x : Evidence) :
    review check_a8312104dc2c_19 x = .criminal ↔ supported check_a8312104dc2c_19 x :=
  supported_iff check_a8312104dc2c_19 x
example : tests check_a8312104dc2c_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44b241a4025d_43 : Rule := ⟨"44b241a4025d_43", .criminal, "构成犯罪的"⟩
theorem rule_44b241a4025d_43 (x : Evidence) :
    review check_44b241a4025d_43 x = .criminal ↔ supported check_44b241a4025d_43 x :=
  supported_iff check_44b241a4025d_43 x
example : tests check_44b241a4025d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_673dbdadd69f_15 : Rule := ⟨"673dbdadd69f_15", .judicial, "构成犯罪的"⟩
theorem rule_673dbdadd69f_15 (x : Evidence) :
    review check_673dbdadd69f_15 x = .judicial ↔ supported check_673dbdadd69f_15 x :=
  supported_iff check_673dbdadd69f_15 x
example : tests check_673dbdadd69f_15 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_673dbdadd69f_17 : Rule := ⟨"673dbdadd69f_17", .judicial, "构成犯罪的"⟩
theorem rule_673dbdadd69f_17 (x : Evidence) :
    review check_673dbdadd69f_17 x = .judicial ↔ supported check_673dbdadd69f_17 x :=
  supported_iff check_673dbdadd69f_17 x
example : tests check_673dbdadd69f_17 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_673dbdadd69f_19 : Rule := ⟨"673dbdadd69f_19", .criminal, "构成犯罪的"⟩
theorem rule_673dbdadd69f_19 (x : Evidence) :
    review check_673dbdadd69f_19 x = .criminal ↔ supported check_673dbdadd69f_19 x :=
  supported_iff check_673dbdadd69f_19 x
example : tests check_673dbdadd69f_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b53a8b4113ec_37 : Rule := ⟨"b53a8b4113ec_37", .criminal, "构成犯罪的"⟩
theorem rule_b53a8b4113ec_37 (x : Evidence) :
    review check_b53a8b4113ec_37 x = .criminal ↔ supported check_b53a8b4113ec_37 x :=
  supported_iff check_b53a8b4113ec_37 x
example : tests check_b53a8b4113ec_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_45a90e957fdf_37 : Rule := ⟨"45a90e957fdf_37", .criminal, "构成犯罪的"⟩
theorem rule_45a90e957fdf_37 (x : Evidence) :
    review check_45a90e957fdf_37 x = .criminal ↔ supported check_45a90e957fdf_37 x :=
  supported_iff check_45a90e957fdf_37 x
example : tests check_45a90e957fdf_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0da9261f43f9_28 : Rule := ⟨"0da9261f43f9_28", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0da9261f43f9_28 (x : Evidence) :
    review check_0da9261f43f9_28 x = .follow ↔ supported check_0da9261f43f9_28 x :=
  supported_iff check_0da9261f43f9_28 x
example : tests check_0da9261f43f9_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c4cde2b26c8_30 : Rule := ⟨"3c4cde2b26c8_30", .criminal, "构成犯罪的"⟩
theorem rule_3c4cde2b26c8_30 (x : Evidence) :
    review check_3c4cde2b26c8_30 x = .criminal ↔ supported check_3c4cde2b26c8_30 x :=
  supported_iff check_3c4cde2b26c8_30 x
example : tests check_3c4cde2b26c8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c4cde2b26c8_31 : Rule := ⟨"3c4cde2b26c8_31", .criminal, "构成犯罪的"⟩
theorem rule_3c4cde2b26c8_31 (x : Evidence) :
    review check_3c4cde2b26c8_31 x = .criminal ↔ supported check_3c4cde2b26c8_31 x :=
  supported_iff check_3c4cde2b26c8_31 x
example : tests check_3c4cde2b26c8_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_869b89dc5a13_37 : Rule := ⟨"869b89dc5a13_37", .criminal, "构成犯罪的"⟩
theorem rule_869b89dc5a13_37 (x : Evidence) :
    review check_869b89dc5a13_37 x = .criminal ↔ supported check_869b89dc5a13_37 x :=
  supported_iff check_869b89dc5a13_37 x
example : tests check_869b89dc5a13_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34028403cd11_39 : Rule := ⟨"34028403cd11_39", .criminal, "构成犯罪的"⟩
theorem rule_34028403cd11_39 (x : Evidence) :
    review check_34028403cd11_39 x = .criminal ↔ supported check_34028403cd11_39 x :=
  supported_iff check_34028403cd11_39 x
example : tests check_34028403cd11_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2190882a59d1_35 : Rule := ⟨"2190882a59d1_35", .criminal, "构成犯罪的"⟩
theorem rule_2190882a59d1_35 (x : Evidence) :
    review check_2190882a59d1_35 x = .criminal ↔ supported check_2190882a59d1_35 x :=
  supported_iff check_2190882a59d1_35 x
example : tests check_2190882a59d1_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d17c1adf523_25 : Rule := ⟨"7d17c1adf523_25", .criminal, "构成犯罪的"⟩
theorem rule_7d17c1adf523_25 (x : Evidence) :
    review check_7d17c1adf523_25 x = .criminal ↔ supported check_7d17c1adf523_25 x :=
  supported_iff check_7d17c1adf523_25 x
example : tests check_7d17c1adf523_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d17c1adf523_26 : Rule := ⟨"7d17c1adf523_26", .criminal, "构成犯罪的"⟩
theorem rule_7d17c1adf523_26 (x : Evidence) :
    review check_7d17c1adf523_26 x = .criminal ↔ supported check_7d17c1adf523_26 x :=
  supported_iff check_7d17c1adf523_26 x
example : tests check_7d17c1adf523_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cfac0445d67_29 : Rule := ⟨"1cfac0445d67_29", .criminal, "构成犯罪的"⟩
theorem rule_1cfac0445d67_29 (x : Evidence) :
    review check_1cfac0445d67_29 x = .criminal ↔ supported check_1cfac0445d67_29 x :=
  supported_iff check_1cfac0445d67_29 x
example : tests check_1cfac0445d67_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cfac0445d67_30 : Rule := ⟨"1cfac0445d67_30", .criminal, "构成犯罪的"⟩
theorem rule_1cfac0445d67_30 (x : Evidence) :
    review check_1cfac0445d67_30 x = .criminal ↔ supported check_1cfac0445d67_30 x :=
  supported_iff check_1cfac0445d67_30 x
example : tests check_1cfac0445d67_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cfac0445d67_31 : Rule := ⟨"1cfac0445d67_31", .criminal, "构成犯罪的"⟩
theorem rule_1cfac0445d67_31 (x : Evidence) :
    review check_1cfac0445d67_31 x = .criminal ↔ supported check_1cfac0445d67_31 x :=
  supported_iff check_1cfac0445d67_31 x
example : tests check_1cfac0445d67_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d18d4c4b1a83_42 : Rule := ⟨"d18d4c4b1a83_42", .criminal, "构成犯罪的"⟩
theorem rule_d18d4c4b1a83_42 (x : Evidence) :
    review check_d18d4c4b1a83_42 x = .criminal ↔ supported check_d18d4c4b1a83_42 x :=
  supported_iff check_d18d4c4b1a83_42 x
example : tests check_d18d4c4b1a83_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c80f74b9c063_51 : Rule := ⟨"c80f74b9c063_51", .criminal, "构成犯罪的"⟩
theorem rule_c80f74b9c063_51 (x : Evidence) :
    review check_c80f74b9c063_51 x = .criminal ↔ supported check_c80f74b9c063_51 x :=
  supported_iff check_c80f74b9c063_51 x
example : tests check_c80f74b9c063_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_76d5e200440f_3 : Rule := ⟨"76d5e200440f_3", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_76d5e200440f_3 (x : Evidence) :
    review check_76d5e200440f_3 x = .follow ↔ supported check_76d5e200440f_3 x :=
  supported_iff check_76d5e200440f_3 x
example : tests check_76d5e200440f_3 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_76d5e200440f_21 : Rule := ⟨"76d5e200440f_21", .judicial, "构成犯罪的"⟩
theorem rule_76d5e200440f_21 (x : Evidence) :
    review check_76d5e200440f_21 x = .judicial ↔ supported check_76d5e200440f_21 x :=
  supported_iff check_76d5e200440f_21 x
example : tests check_76d5e200440f_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dcc74973216_20 : Rule := ⟨"4dcc74973216_20", .criminal, "构成犯罪的"⟩
theorem rule_4dcc74973216_20 (x : Evidence) :
    review check_4dcc74973216_20 x = .criminal ↔ supported check_4dcc74973216_20 x :=
  supported_iff check_4dcc74973216_20 x
example : tests check_4dcc74973216_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dcc74973216_22 : Rule := ⟨"4dcc74973216_22", .criminal, "构成犯罪的"⟩
theorem rule_4dcc74973216_22 (x : Evidence) :
    review check_4dcc74973216_22 x = .criminal ↔ supported check_4dcc74973216_22 x :=
  supported_iff check_4dcc74973216_22 x
example : tests check_4dcc74973216_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dcc74973216_23 : Rule := ⟨"4dcc74973216_23", .criminal, "构成犯罪的"⟩
theorem rule_4dcc74973216_23 (x : Evidence) :
    review check_4dcc74973216_23 x = .criminal ↔ supported check_4dcc74973216_23 x :=
  supported_iff check_4dcc74973216_23 x
example : tests check_4dcc74973216_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a23e6517915b_34 : Rule := ⟨"a23e6517915b_34", .criminal, "构成犯罪的"⟩
theorem rule_a23e6517915b_34 (x : Evidence) :
    review check_a23e6517915b_34 x = .criminal ↔ supported check_a23e6517915b_34 x :=
  supported_iff check_a23e6517915b_34 x
example : tests check_a23e6517915b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f247cf0f2efd_39 : Rule := ⟨"f247cf0f2efd_39", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f247cf0f2efd_39 (x : Evidence) :
    review check_f247cf0f2efd_39 x = .follow ↔ supported check_f247cf0f2efd_39 x :=
  supported_iff check_f247cf0f2efd_39 x
example : tests check_f247cf0f2efd_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d2f422ff47c_44 : Rule := ⟨"9d2f422ff47c_44", .criminal, "构成犯罪的"⟩
theorem rule_9d2f422ff47c_44 (x : Evidence) :
    review check_9d2f422ff47c_44 x = .criminal ↔ supported check_9d2f422ff47c_44 x :=
  supported_iff check_9d2f422ff47c_44 x
example : tests check_9d2f422ff47c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d2f422ff47c_46 : Rule := ⟨"9d2f422ff47c_46", .criminal, "构成犯罪的"⟩
theorem rule_9d2f422ff47c_46 (x : Evidence) :
    review check_9d2f422ff47c_46 x = .criminal ↔ supported check_9d2f422ff47c_46 x :=
  supported_iff check_9d2f422ff47c_46 x
example : tests check_9d2f422ff47c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39a4b2aab65b_46 : Rule := ⟨"39a4b2aab65b_46", .criminal, "构成犯罪的"⟩
theorem rule_39a4b2aab65b_46 (x : Evidence) :
    review check_39a4b2aab65b_46 x = .criminal ↔ supported check_39a4b2aab65b_46 x :=
  supported_iff check_39a4b2aab65b_46 x
example : tests check_39a4b2aab65b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39a4b2aab65b_49 : Rule := ⟨"39a4b2aab65b_49", .criminal, "构成犯罪的"⟩
theorem rule_39a4b2aab65b_49 (x : Evidence) :
    review check_39a4b2aab65b_49 x = .criminal ↔ supported check_39a4b2aab65b_49 x :=
  supported_iff check_39a4b2aab65b_49 x
example : tests check_39a4b2aab65b_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99c123dc9228_35 : Rule := ⟨"99c123dc9228_35", .criminal, "构成犯罪的"⟩
theorem rule_99c123dc9228_35 (x : Evidence) :
    review check_99c123dc9228_35 x = .criminal ↔ supported check_99c123dc9228_35 x :=
  supported_iff check_99c123dc9228_35 x
example : tests check_99c123dc9228_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c22238d545_28 : Rule := ⟨"48c22238d545_28", .criminal, "构成犯罪的"⟩
theorem rule_48c22238d545_28 (x : Evidence) :
    review check_48c22238d545_28 x = .criminal ↔ supported check_48c22238d545_28 x :=
  supported_iff check_48c22238d545_28 x
example : tests check_48c22238d545_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第三十五条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc4674586c53_35 : Rule := ⟨"fc4674586c53_35", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc4674586c53_35 (x : Evidence) :
    review check_fc4674586c53_35 x = .follow ↔ supported check_fc4674586c53_35 x :=
  supported_iff check_fc4674586c53_35 x
example : tests check_fc4674586c53_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1c5fb2e22f5_51 : Rule := ⟨"b1c5fb2e22f5_51", .criminal, "构成犯罪的"⟩
theorem rule_b1c5fb2e22f5_51 (x : Evidence) :
    review check_b1c5fb2e22f5_51 x = .criminal ↔ supported check_b1c5fb2e22f5_51 x :=
  supported_iff check_b1c5fb2e22f5_51 x
example : tests check_b1c5fb2e22f5_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1fc0502039e_25 : Rule := ⟨"b1fc0502039e_25", .criminal, "构成犯罪的"⟩
theorem rule_b1fc0502039e_25 (x : Evidence) :
    review check_b1fc0502039e_25 x = .criminal ↔ supported check_b1fc0502039e_25 x :=
  supported_iff check_b1fc0502039e_25 x
example : tests check_b1fc0502039e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4067b4996b07_47 : Rule := ⟨"4067b4996b07_47", .criminal, "构成犯罪的"⟩
theorem rule_4067b4996b07_47 (x : Evidence) :
    review check_4067b4996b07_47 x = .criminal ↔ supported check_4067b4996b07_47 x :=
  supported_iff check_4067b4996b07_47 x
example : tests check_4067b4996b07_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72f84cd5052d_27 : Rule := ⟨"72f84cd5052d_27", .criminal, "构成犯罪的"⟩
theorem rule_72f84cd5052d_27 (x : Evidence) :
    review check_72f84cd5052d_27 x = .criminal ↔ supported check_72f84cd5052d_27 x :=
  supported_iff check_72f84cd5052d_27 x
example : tests check_72f84cd5052d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643b93908dd5_35 : Rule := ⟨"643b93908dd5_35", .criminal, "构成犯罪的"⟩
theorem rule_643b93908dd5_35 (x : Evidence) :
    review check_643b93908dd5_35 x = .criminal ↔ supported check_643b93908dd5_35 x :=
  supported_iff check_643b93908dd5_35 x
example : tests check_643b93908dd5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643b93908dd5_36 : Rule := ⟨"643b93908dd5_36", .criminal, "构成犯罪的"⟩
theorem rule_643b93908dd5_36 (x : Evidence) :
    review check_643b93908dd5_36 x = .criminal ↔ supported check_643b93908dd5_36 x :=
  supported_iff check_643b93908dd5_36 x
example : tests check_643b93908dd5_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33a8cb61dc35_29 : Rule := ⟨"33a8cb61dc35_29", .criminal, "构成犯罪的"⟩
theorem rule_33a8cb61dc35_29 (x : Evidence) :
    review check_33a8cb61dc35_29 x = .criminal ↔ supported check_33a8cb61dc35_29 x :=
  supported_iff check_33a8cb61dc35_29 x
example : tests check_33a8cb61dc35_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85db4955626b_34 : Rule := ⟨"85db4955626b_34", .criminal, "构成犯罪的"⟩
theorem rule_85db4955626b_34 (x : Evidence) :
    review check_85db4955626b_34 x = .criminal ↔ supported check_85db4955626b_34 x :=
  supported_iff check_85db4955626b_34 x
example : tests check_85db4955626b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47a5c4ea0190_37 : Rule := ⟨"47a5c4ea0190_37", .criminal, "构成犯罪的"⟩
theorem rule_47a5c4ea0190_37 (x : Evidence) :
    review check_47a5c4ea0190_37 x = .criminal ↔ supported check_47a5c4ea0190_37 x :=
  supported_iff check_47a5c4ea0190_37 x
example : tests check_47a5c4ea0190_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47a5c4ea0190_38 : Rule := ⟨"47a5c4ea0190_38", .criminal, "构成犯罪的"⟩
theorem rule_47a5c4ea0190_38 (x : Evidence) :
    review check_47a5c4ea0190_38 x = .criminal ↔ supported check_47a5c4ea0190_38 x :=
  supported_iff check_47a5c4ea0190_38 x
example : tests check_47a5c4ea0190_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd41d37ee818_27 : Rule := ⟨"fd41d37ee818_27", .criminal, "构成犯罪的"⟩
theorem rule_fd41d37ee818_27 (x : Evidence) :
    review check_fd41d37ee818_27 x = .criminal ↔ supported check_fd41d37ee818_27 x :=
  supported_iff check_fd41d37ee818_27 x
example : tests check_fd41d37ee818_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec2268f15ef2_27 : Rule := ⟨"ec2268f15ef2_27", .criminal, "构成犯罪的"⟩
theorem rule_ec2268f15ef2_27 (x : Evidence) :
    review check_ec2268f15ef2_27 x = .criminal ↔ supported check_ec2268f15ef2_27 x :=
  supported_iff check_ec2268f15ef2_27 x
example : tests check_ec2268f15ef2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第三十条（节选）　违反本办法规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_edab4d55ca21_30 : Rule := ⟨"edab4d55ca21_30", .judicial, "违反本办法规定，构成犯罪的"⟩
theorem rule_edab4d55ca21_30 (x : Evidence) :
    review check_edab4d55ca21_30 x = .judicial ↔ supported check_edab4d55ca21_30 x :=
  supported_iff check_edab4d55ca21_30 x
example : tests check_edab4d55ca21_30 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第二十条（节选）　对违反本规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_908427f30307_20 : Rule := ⟨"908427f30307_20", .regulations, "对违反本规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_908427f30307_20 (x : Evidence) :
    review check_908427f30307_20 x = .follow ↔ supported check_908427f30307_20 x :=
  supported_iff check_908427f30307_20 x
example : tests check_908427f30307_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7a7aa1d3ac1_37 : Rule := ⟨"a7a7aa1d3ac1_37", .criminal, "构成犯罪的"⟩
theorem rule_a7a7aa1d3ac1_37 (x : Evidence) :
    review check_a7a7aa1d3ac1_37 x = .criminal ↔ supported check_a7a7aa1d3ac1_37 x :=
  supported_iff check_a7a7aa1d3ac1_37 x
example : tests check_a7a7aa1d3ac1_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3a45e4edce13_46 : Rule := ⟨"3a45e4edce13_46", .judicial, "构成犯罪的"⟩
theorem rule_3a45e4edce13_46 (x : Evidence) :
    review check_3a45e4edce13_46 x = .judicial ↔ supported check_3a45e4edce13_46 x :=
  supported_iff check_3a45e4edce13_46 x
example : tests check_3a45e4edce13_46 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abcd02e455d4_36 : Rule := ⟨"abcd02e455d4_36", .criminal, "构成犯罪的"⟩
theorem rule_abcd02e455d4_36 (x : Evidence) :
    review check_abcd02e455d4_36 x = .criminal ↔ supported check_abcd02e455d4_36 x :=
  supported_iff check_abcd02e455d4_36 x
example : tests check_abcd02e455d4_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7d028f60503_45 : Rule := ⟨"c7d028f60503_45", .criminal, "构成犯罪的"⟩
theorem rule_c7d028f60503_45 (x : Evidence) :
    review check_c7d028f60503_45 x = .criminal ↔ supported check_c7d028f60503_45 x :=
  supported_iff check_c7d028f60503_45 x
example : tests check_c7d028f60503_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f3a8252a692_29 : Rule := ⟨"1f3a8252a692_29", .criminal, "构成犯罪的"⟩
theorem rule_1f3a8252a692_29 (x : Evidence) :
    review check_1f3a8252a692_29 x = .criminal ↔ supported check_1f3a8252a692_29 x :=
  supported_iff check_1f3a8252a692_29 x
example : tests check_1f3a8252a692_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f3a8252a692_30 : Rule := ⟨"1f3a8252a692_30", .criminal, "构成犯罪的"⟩
theorem rule_1f3a8252a692_30 (x : Evidence) :
    review check_1f3a8252a692_30 x = .criminal ↔ supported check_1f3a8252a692_30 x :=
  supported_iff check_1f3a8252a692_30 x
example : tests check_1f3a8252a692_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b23c350477b5_25 : Rule := ⟨"b23c350477b5_25", .criminal, "构成犯罪的"⟩
theorem rule_b23c350477b5_25 (x : Evidence) :
    review check_b23c350477b5_25 x = .criminal ↔ supported check_b23c350477b5_25 x :=
  supported_iff check_b23c350477b5_25 x
example : tests check_b23c350477b5_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_466adab482f1_9 : Rule := ⟨"466adab482f1_9", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_466adab482f1_9 (x : Evidence) :
    review check_466adab482f1_9 x = .follow ↔ supported check_466adab482f1_9 x :=
  supported_iff check_466adab482f1_9 x
example : tests check_466adab482f1_9 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62f449e0197c_43 : Rule := ⟨"62f449e0197c_43", .criminal, "构成犯罪的"⟩
theorem rule_62f449e0197c_43 (x : Evidence) :
    review check_62f449e0197c_43 x = .criminal ↔ supported check_62f449e0197c_43 x :=
  supported_iff check_62f449e0197c_43 x
example : tests check_62f449e0197c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b96e9738f0e_16 : Rule := ⟨"5b96e9738f0e_16", .criminal, "构成犯罪的"⟩
theorem rule_5b96e9738f0e_16 (x : Evidence) :
    review check_5b96e9738f0e_16 x = .criminal ↔ supported check_5b96e9738f0e_16 x :=
  supported_iff check_5b96e9738f0e_16 x
example : tests check_5b96e9738f0e_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd04f3864540_24 : Rule := ⟨"fd04f3864540_24", .criminal, "构成犯罪的"⟩
theorem rule_fd04f3864540_24 (x : Evidence) :
    review check_fd04f3864540_24 x = .criminal ↔ supported check_fd04f3864540_24 x :=
  supported_iff check_fd04f3864540_24 x
example : tests check_fd04f3864540_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_476285bee129_27 : Rule := ⟨"476285bee129_27", .criminal, "构成犯罪的"⟩
theorem rule_476285bee129_27 (x : Evidence) :
    review check_476285bee129_27 x = .criminal ↔ supported check_476285bee129_27 x :=
  supported_iff check_476285bee129_27 x
example : tests check_476285bee129_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38973eedc423_38 : Rule := ⟨"38973eedc423_38", .criminal, "构成犯罪的"⟩
theorem rule_38973eedc423_38 (x : Evidence) :
    review check_38973eedc423_38 x = .criminal ↔ supported check_38973eedc423_38 x :=
  supported_iff check_38973eedc423_38 x
example : tests check_38973eedc423_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b05063f65c1_34 : Rule := ⟨"3b05063f65c1_34", .criminal, "构成犯罪的"⟩
theorem rule_3b05063f65c1_34 (x : Evidence) :
    review check_3b05063f65c1_34 x = .criminal ↔ supported check_3b05063f65c1_34 x :=
  supported_iff check_3b05063f65c1_34 x
example : tests check_3b05063f65c1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74947b0dd3d5_42 : Rule := ⟨"74947b0dd3d5_42", .criminal, "构成犯罪的"⟩
theorem rule_74947b0dd3d5_42 (x : Evidence) :
    review check_74947b0dd3d5_42 x = .criminal ↔ supported check_74947b0dd3d5_42 x :=
  supported_iff check_74947b0dd3d5_42 x
example : tests check_74947b0dd3d5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4af416641b6_24 : Rule := ⟨"d4af416641b6_24", .criminal, "构成犯罪的"⟩
theorem rule_d4af416641b6_24 (x : Evidence) :
    review check_d4af416641b6_24 x = .criminal ↔ supported check_d4af416641b6_24 x :=
  supported_iff check_d4af416641b6_24 x
example : tests check_d4af416641b6_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f565fc4ebdf5_21 : Rule := ⟨"f565fc4ebdf5_21", .criminal, "构成犯罪的"⟩
theorem rule_f565fc4ebdf5_21 (x : Evidence) :
    review check_f565fc4ebdf5_21 x = .criminal ↔ supported check_f565fc4ebdf5_21 x :=
  supported_iff check_f565fc4ebdf5_21 x
example : tests check_f565fc4ebdf5_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9719d3949c56_63 : Rule := ⟨"9719d3949c56_63", .criminal, "构成犯罪的"⟩
theorem rule_9719d3949c56_63 (x : Evidence) :
    review check_9719d3949c56_63 x = .criminal ↔ supported check_9719d3949c56_63 x :=
  supported_iff check_9719d3949c56_63 x
example : tests check_9719d3949c56_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9719d3949c56_65 : Rule := ⟨"9719d3949c56_65", .criminal, "构成犯罪的"⟩
theorem rule_9719d3949c56_65 (x : Evidence) :
    review check_9719d3949c56_65 x = .criminal ↔ supported check_9719d3949c56_65 x :=
  supported_iff check_9719d3949c56_65 x
example : tests check_9719d3949c56_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_9719d3949c56_68 : Rule := ⟨"9719d3949c56_68", .regulations, "法律、法规另有规定的"⟩
theorem rule_9719d3949c56_68 (x : Evidence) :
    review check_9719d3949c56_68 x = .follow ↔ supported check_9719d3949c56_68 x :=
  supported_iff check_9719d3949c56_68 x
example : tests check_9719d3949c56_68 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_98b21cedf5d7_2 : Rule := ⟨"98b21cedf5d7_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_98b21cedf5d7_2 (x : Evidence) :
    review check_98b21cedf5d7_2 x = .follow ↔ supported check_98b21cedf5d7_2 x :=
  supported_iff check_98b21cedf5d7_2 x
example : tests check_98b21cedf5d7_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e5077812212_26 : Rule := ⟨"1e5077812212_26", .criminal, "构成犯罪的"⟩
theorem rule_1e5077812212_26 (x : Evidence) :
    review check_1e5077812212_26 x = .criminal ↔ supported check_1e5077812212_26 x :=
  supported_iff check_1e5077812212_26 x
example : tests check_1e5077812212_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_120c656d809b_35 : Rule := ⟨"120c656d809b_35", .judicial, "构成犯罪的"⟩
theorem rule_120c656d809b_35 (x : Evidence) :
    review check_120c656d809b_35 x = .judicial ↔ supported check_120c656d809b_35 x :=
  supported_iff check_120c656d809b_35 x
example : tests check_120c656d809b_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e37cac71110d_24 : Rule := ⟨"e37cac71110d_24", .criminal, "构成犯罪的"⟩
theorem rule_e37cac71110d_24 (x : Evidence) :
    review check_e37cac71110d_24 x = .criminal ↔ supported check_e37cac71110d_24 x :=
  supported_iff check_e37cac71110d_24 x
example : tests check_e37cac71110d_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6cb45b649f8_68 : Rule := ⟨"f6cb45b649f8_68", .criminal, "构成犯罪的"⟩
theorem rule_f6cb45b649f8_68 (x : Evidence) :
    review check_f6cb45b649f8_68 x = .criminal ↔ supported check_f6cb45b649f8_68 x :=
  supported_iff check_f6cb45b649f8_68 x
example : tests check_f6cb45b649f8_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6cb45b649f8_70 : Rule := ⟨"f6cb45b649f8_70", .criminal, "构成犯罪的"⟩
theorem rule_f6cb45b649f8_70 (x : Evidence) :
    review check_f6cb45b649f8_70 x = .criminal ↔ supported check_f6cb45b649f8_70 x :=
  supported_iff check_f6cb45b649f8_70 x
example : tests check_f6cb45b649f8_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42e9a6b7bb1e_44 : Rule := ⟨"42e9a6b7bb1e_44", .criminal, "构成犯罪的"⟩
theorem rule_42e9a6b7bb1e_44 (x : Evidence) :
    review check_42e9a6b7bb1e_44 x = .criminal ↔ supported check_42e9a6b7bb1e_44 x :=
  supported_iff check_42e9a6b7bb1e_44 x
example : tests check_42e9a6b7bb1e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05bbd60d7081_20 : Rule := ⟨"05bbd60d7081_20", .criminal, "构成犯罪的"⟩
theorem rule_05bbd60d7081_20 (x : Evidence) :
    review check_05bbd60d7081_20 x = .criminal ↔ supported check_05bbd60d7081_20 x :=
  supported_iff check_05bbd60d7081_20 x
example : tests check_05bbd60d7081_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f909db27834b_45 : Rule := ⟨"f909db27834b_45", .criminal, "构成犯罪的"⟩
theorem rule_f909db27834b_45 (x : Evidence) :
    review check_f909db27834b_45 x = .criminal ↔ supported check_f909db27834b_45 x :=
  supported_iff check_f909db27834b_45 x
example : tests check_f909db27834b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6201debd981a_33 : Rule := ⟨"6201debd981a_33", .criminal, "构成犯罪的"⟩
theorem rule_6201debd981a_33 (x : Evidence) :
    review check_6201debd981a_33 x = .criminal ↔ supported check_6201debd981a_33 x :=
  supported_iff check_6201debd981a_33 x
example : tests check_6201debd981a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6201debd981a_34 : Rule := ⟨"6201debd981a_34", .criminal, "构成犯罪的"⟩
theorem rule_6201debd981a_34 (x : Evidence) :
    review check_6201debd981a_34 x = .criminal ↔ supported check_6201debd981a_34 x :=
  supported_iff check_6201debd981a_34 x
example : tests check_6201debd981a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_891491d45673_43 : Rule := ⟨"891491d45673_43", .criminal, "构成犯罪的"⟩
theorem rule_891491d45673_43 (x : Evidence) :
    review check_891491d45673_43 x = .criminal ↔ supported check_891491d45673_43 x :=
  supported_iff check_891491d45673_43 x
example : tests check_891491d45673_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd3023166bb4_22 : Rule := ⟨"fd3023166bb4_22", .criminal, "构成犯罪的"⟩
theorem rule_fd3023166bb4_22 (x : Evidence) :
    review check_fd3023166bb4_22 x = .criminal ↔ supported check_fd3023166bb4_22 x :=
  supported_iff check_fd3023166bb4_22 x
example : tests check_fd3023166bb4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01b09441d620_39 : Rule := ⟨"01b09441d620_39", .criminal, "构成犯罪的"⟩
theorem rule_01b09441d620_39 (x : Evidence) :
    review check_01b09441d620_39 x = .criminal ↔ supported check_01b09441d620_39 x :=
  supported_iff check_01b09441d620_39 x
example : tests check_01b09441d620_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01b09441d620_40 : Rule := ⟨"01b09441d620_40", .criminal, "构成犯罪的"⟩
theorem rule_01b09441d620_40 (x : Evidence) :
    review check_01b09441d620_40 x = .criminal ↔ supported check_01b09441d620_40 x :=
  supported_iff check_01b09441d620_40 x
example : tests check_01b09441d620_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b68416f482f4_56 : Rule := ⟨"b68416f482f4_56", .criminal, "构成犯罪的"⟩
theorem rule_b68416f482f4_56 (x : Evidence) :
    review check_b68416f482f4_56 x = .criminal ↔ supported check_b68416f482f4_56 x :=
  supported_iff check_b68416f482f4_56 x
example : tests check_b68416f482f4_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b68416f482f4_58 : Rule := ⟨"b68416f482f4_58", .criminal, "构成犯罪的"⟩
theorem rule_b68416f482f4_58 (x : Evidence) :
    review check_b68416f482f4_58 x = .criminal ↔ supported check_b68416f482f4_58 x :=
  supported_iff check_b68416f482f4_58 x
example : tests check_b68416f482f4_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76716ab7445e_34 : Rule := ⟨"76716ab7445e_34", .criminal, "构成犯罪的"⟩
theorem rule_76716ab7445e_34 (x : Evidence) :
    review check_76716ab7445e_34 x = .criminal ↔ supported check_76716ab7445e_34 x :=
  supported_iff check_76716ab7445e_34 x
example : tests check_76716ab7445e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea90f1dccf19_31 : Rule := ⟨"ea90f1dccf19_31", .criminal, "构成犯罪的"⟩
theorem rule_ea90f1dccf19_31 (x : Evidence) :
    review check_ea90f1dccf19_31 x = .criminal ↔ supported check_ea90f1dccf19_31 x :=
  supported_iff check_ea90f1dccf19_31 x
example : tests check_ea90f1dccf19_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e36a742b807_30 : Rule := ⟨"0e36a742b807_30", .criminal, "构成犯罪的"⟩
theorem rule_0e36a742b807_30 (x : Evidence) :
    review check_0e36a742b807_30 x = .criminal ↔ supported check_0e36a742b807_30 x :=
  supported_iff check_0e36a742b807_30 x
example : tests check_0e36a742b807_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e36a742b807_31 : Rule := ⟨"0e36a742b807_31", .criminal, "构成犯罪的"⟩
theorem rule_0e36a742b807_31 (x : Evidence) :
    review check_0e36a742b807_31 x = .criminal ↔ supported check_0e36a742b807_31 x :=
  supported_iff check_0e36a742b807_31 x
example : tests check_0e36a742b807_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_012111d661a3_33 : Rule := ⟨"012111d661a3_33", .criminal, "构成犯罪的"⟩
theorem rule_012111d661a3_33 (x : Evidence) :
    review check_012111d661a3_33 x = .criminal ↔ supported check_012111d661a3_33 x :=
  supported_iff check_012111d661a3_33 x
example : tests check_012111d661a3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2212b37bff8f_24 : Rule := ⟨"2212b37bff8f_24", .criminal, "构成犯罪的"⟩
theorem rule_2212b37bff8f_24 (x : Evidence) :
    review check_2212b37bff8f_24 x = .criminal ↔ supported check_2212b37bff8f_24 x :=
  supported_iff check_2212b37bff8f_24 x
example : tests check_2212b37bff8f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2212b37bff8f_25 : Rule := ⟨"2212b37bff8f_25", .criminal, "构成犯罪的"⟩
theorem rule_2212b37bff8f_25 (x : Evidence) :
    review check_2212b37bff8f_25 x = .criminal ↔ supported check_2212b37bff8f_25 x :=
  supported_iff check_2212b37bff8f_25 x
example : tests check_2212b37bff8f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e02ce192b2c_26 : Rule := ⟨"8e02ce192b2c_26", .criminal, "构成犯罪的"⟩
theorem rule_8e02ce192b2c_26 (x : Evidence) :
    review check_8e02ce192b2c_26 x = .criminal ↔ supported check_8e02ce192b2c_26 x :=
  supported_iff check_8e02ce192b2c_26 x
example : tests check_8e02ce192b2c_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e02ce192b2c_27 : Rule := ⟨"8e02ce192b2c_27", .criminal, "构成犯罪的"⟩
theorem rule_8e02ce192b2c_27 (x : Evidence) :
    review check_8e02ce192b2c_27 x = .criminal ↔ supported check_8e02ce192b2c_27 x :=
  supported_iff check_8e02ce192b2c_27 x
example : tests check_8e02ce192b2c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e02ce192b2c_28 : Rule := ⟨"8e02ce192b2c_28", .criminal, "构成犯罪的"⟩
theorem rule_8e02ce192b2c_28 (x : Evidence) :
    review check_8e02ce192b2c_28 x = .criminal ↔ supported check_8e02ce192b2c_28 x :=
  supported_iff check_8e02ce192b2c_28 x
example : tests check_8e02ce192b2c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59148009aa74_26 : Rule := ⟨"59148009aa74_26", .criminal, "构成犯罪的"⟩
theorem rule_59148009aa74_26 (x : Evidence) :
    review check_59148009aa74_26 x = .criminal ↔ supported check_59148009aa74_26 x :=
  supported_iff check_59148009aa74_26 x
example : tests check_59148009aa74_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59148009aa74_28 : Rule := ⟨"59148009aa74_28", .criminal, "构成犯罪的"⟩
theorem rule_59148009aa74_28 (x : Evidence) :
    review check_59148009aa74_28 x = .criminal ↔ supported check_59148009aa74_28 x :=
  supported_iff check_59148009aa74_28 x
example : tests check_59148009aa74_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08176057a61a_19 : Rule := ⟨"08176057a61a_19", .criminal, "构成犯罪的"⟩
theorem rule_08176057a61a_19 (x : Evidence) :
    review check_08176057a61a_19 x = .criminal ↔ supported check_08176057a61a_19 x :=
  supported_iff check_08176057a61a_19 x
example : tests check_08176057a61a_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32d2c9be3bea_47 : Rule := ⟨"32d2c9be3bea_47", .criminal, "构成犯罪的"⟩
theorem rule_32d2c9be3bea_47 (x : Evidence) :
    review check_32d2c9be3bea_47 x = .criminal ↔ supported check_32d2c9be3bea_47 x :=
  supported_iff check_32d2c9be3bea_47 x
example : tests check_32d2c9be3bea_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae299a7a036a_33 : Rule := ⟨"ae299a7a036a_33", .criminal, "构成犯罪的"⟩
theorem rule_ae299a7a036a_33 (x : Evidence) :
    review check_ae299a7a036a_33 x = .criminal ↔ supported check_ae299a7a036a_33 x :=
  supported_iff check_ae299a7a036a_33 x
example : tests check_ae299a7a036a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae299a7a036a_34 : Rule := ⟨"ae299a7a036a_34", .criminal, "构成犯罪的"⟩
theorem rule_ae299a7a036a_34 (x : Evidence) :
    review check_ae299a7a036a_34 x = .criminal ↔ supported check_ae299a7a036a_34 x :=
  supported_iff check_ae299a7a036a_34 x
example : tests check_ae299a7a036a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f6c61f49d03_43 : Rule := ⟨"7f6c61f49d03_43", .criminal, "构成犯罪的"⟩
theorem rule_7f6c61f49d03_43 (x : Evidence) :
    review check_7f6c61f49d03_43 x = .criminal ↔ supported check_7f6c61f49d03_43 x :=
  supported_iff check_7f6c61f49d03_43 x
example : tests check_7f6c61f49d03_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_416b856e0530_37 : Rule := ⟨"416b856e0530_37", .criminal, "构成犯罪的"⟩
theorem rule_416b856e0530_37 (x : Evidence) :
    review check_416b856e0530_37 x = .criminal ↔ supported check_416b856e0530_37 x :=
  supported_iff check_416b856e0530_37 x
example : tests check_416b856e0530_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
