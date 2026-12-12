import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da67c7d32c61_27 : Rule := ⟨"da67c7d32c61_27", .criminal, "构成犯罪的"⟩
theorem rule_da67c7d32c61_27 (x : Evidence) :
    review check_da67c7d32c61_27 x = .criminal ↔ supported check_da67c7d32c61_27 x :=
  supported_iff check_da67c7d32c61_27 x
example : tests check_da67c7d32c61_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_da67c7d32c61_28 : Rule := ⟨"da67c7d32c61_28", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_da67c7d32c61_28 (x : Evidence) :
    review check_da67c7d32c61_28 x = .follow ↔ supported check_da67c7d32c61_28 x :=
  supported_iff check_da67c7d32c61_28 x
example : tests check_da67c7d32c61_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da67c7d32c61_31 : Rule := ⟨"da67c7d32c61_31", .criminal, "构成犯罪的"⟩
theorem rule_da67c7d32c61_31 (x : Evidence) :
    review check_da67c7d32c61_31 x = .criminal ↔ supported check_da67c7d32c61_31 x :=
  supported_iff check_da67c7d32c61_31 x
example : tests check_da67c7d32c61_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7f5119d8a14_52 : Rule := ⟨"f7f5119d8a14_52", .criminal, "构成犯罪的"⟩
theorem rule_f7f5119d8a14_52 (x : Evidence) :
    review check_f7f5119d8a14_52 x = .criminal ↔ supported check_f7f5119d8a14_52 x :=
  supported_iff check_f7f5119d8a14_52 x
example : tests check_f7f5119d8a14_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c552c996af78_59 : Rule := ⟨"c552c996af78_59", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c552c996af78_59 (x : Evidence) :
    review check_c552c996af78_59 x = .follow ↔ supported check_c552c996af78_59 x :=
  supported_iff check_c552c996af78_59 x
example : tests check_c552c996af78_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8cf4d2f42fa4_54 : Rule := ⟨"8cf4d2f42fa4_54", .judicial, "构成犯罪的"⟩
theorem rule_8cf4d2f42fa4_54 (x : Evidence) :
    review check_8cf4d2f42fa4_54 x = .judicial ↔ supported check_8cf4d2f42fa4_54 x :=
  supported_iff check_8cf4d2f42fa4_54 x
example : tests check_8cf4d2f42fa4_54 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8cf4d2f42fa4_56 : Rule := ⟨"8cf4d2f42fa4_56", .judicial, "构成犯罪的"⟩
theorem rule_8cf4d2f42fa4_56 (x : Evidence) :
    review check_8cf4d2f42fa4_56 x = .judicial ↔ supported check_8cf4d2f42fa4_56 x :=
  supported_iff check_8cf4d2f42fa4_56 x
example : tests check_8cf4d2f42fa4_56 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8cf4d2f42fa4_57 : Rule := ⟨"8cf4d2f42fa4_57", .judicial, "构成犯罪的"⟩
theorem rule_8cf4d2f42fa4_57 (x : Evidence) :
    review check_8cf4d2f42fa4_57 x = .judicial ↔ supported check_8cf4d2f42fa4_57 x :=
  supported_iff check_8cf4d2f42fa4_57 x
example : tests check_8cf4d2f42fa4_57 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_8cf4d2f42fa4_58 : Rule := ⟨"8cf4d2f42fa4_58", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_8cf4d2f42fa4_58 (x : Evidence) :
    review check_8cf4d2f42fa4_58 x = .follow ↔ supported check_8cf4d2f42fa4_58 x :=
  supported_iff check_8cf4d2f42fa4_58 x
example : tests check_8cf4d2f42fa4_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十一条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3da6f85d14c_31 : Rule := ⟨"e3da6f85d14c_31", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_e3da6f85d14c_31 (x : Evidence) :
    review check_e3da6f85d14c_31 x = .judicial ↔ supported check_e3da6f85d14c_31 x :=
  supported_iff check_e3da6f85d14c_31 x
example : tests check_e3da6f85d14c_31 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3da6f85d14c_34 : Rule := ⟨"e3da6f85d14c_34", .judicial, "构成犯罪的"⟩
theorem rule_e3da6f85d14c_34 (x : Evidence) :
    review check_e3da6f85d14c_34 x = .judicial ↔ supported check_e3da6f85d14c_34 x :=
  supported_iff check_e3da6f85d14c_34 x
example : tests check_e3da6f85d14c_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d5e7ec4a0ea_52 : Rule := ⟨"0d5e7ec4a0ea_52", .criminal, "构成犯罪的"⟩
theorem rule_0d5e7ec4a0ea_52 (x : Evidence) :
    review check_0d5e7ec4a0ea_52 x = .criminal ↔ supported check_0d5e7ec4a0ea_52 x :=
  supported_iff check_0d5e7ec4a0ea_52 x
example : tests check_0d5e7ec4a0ea_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99a20e2e8c05_48 : Rule := ⟨"99a20e2e8c05_48", .criminal, "构成犯罪的"⟩
theorem rule_99a20e2e8c05_48 (x : Evidence) :
    review check_99a20e2e8c05_48 x = .criminal ↔ supported check_99a20e2e8c05_48 x :=
  supported_iff check_99a20e2e8c05_48 x
example : tests check_99a20e2e8c05_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99a20e2e8c05_49 : Rule := ⟨"99a20e2e8c05_49", .criminal, "构成犯罪的"⟩
theorem rule_99a20e2e8c05_49 (x : Evidence) :
    review check_99a20e2e8c05_49 x = .criminal ↔ supported check_99a20e2e8c05_49 x :=
  supported_iff check_99a20e2e8c05_49 x
example : tests check_99a20e2e8c05_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5ca6a00e416d_50 : Rule := ⟨"5ca6a00e416d_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5ca6a00e416d_50 (x : Evidence) :
    review check_5ca6a00e416d_50 x = .follow ↔ supported check_5ca6a00e416d_50 x :=
  supported_iff check_5ca6a00e416d_50 x
example : tests check_5ca6a00e416d_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_96f5d98f296a_51 : Rule := ⟨"96f5d98f296a_51", .judicial, "构成犯罪的"⟩
theorem rule_96f5d98f296a_51 (x : Evidence) :
    review check_96f5d98f296a_51 x = .judicial ↔ supported check_96f5d98f296a_51 x :=
  supported_iff check_96f5d98f296a_51 x
example : tests check_96f5d98f296a_51 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十二条（节选）　违反本条例的行为，法律、行政法规另有处罚规定的，从其规定。
法律行政法规转致
-/
def check_96f5d98f296a_52 : Rule := ⟨"96f5d98f296a_52", .administrative, "违反本条例的行为，法律、行政法规另有处罚规定的"⟩
theorem rule_96f5d98f296a_52 (x : Evidence) :
    review check_96f5d98f296a_52 x = .follow ↔ supported check_96f5d98f296a_52 x :=
  supported_iff check_96f5d98f296a_52 x
example : tests check_96f5d98f296a_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_96f5d98f296a_54 : Rule := ⟨"96f5d98f296a_54", .judicial, "构成犯罪的"⟩
theorem rule_96f5d98f296a_54 (x : Evidence) :
    review check_96f5d98f296a_54 x = .judicial ↔ supported check_96f5d98f296a_54 x :=
  supported_iff check_96f5d98f296a_54 x
example : tests check_96f5d98f296a_54 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b7a54b5d0b4a_18 : Rule := ⟨"b7a54b5d0b4a_18", .judicial, "构成犯罪的"⟩
theorem rule_b7a54b5d0b4a_18 (x : Evidence) :
    review check_b7a54b5d0b4a_18 x = .judicial ↔ supported check_b7a54b5d0b4a_18 x :=
  supported_iff check_b7a54b5d0b4a_18 x
example : tests check_b7a54b5d0b4a_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b7a54b5d0b4a_19 : Rule := ⟨"b7a54b5d0b4a_19", .judicial, "构成犯罪的"⟩
theorem rule_b7a54b5d0b4a_19 (x : Evidence) :
    review check_b7a54b5d0b4a_19 x = .judicial ↔ supported check_b7a54b5d0b4a_19 x :=
  supported_iff check_b7a54b5d0b4a_19 x
example : tests check_b7a54b5d0b4a_19 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b7a54b5d0b4a_21 : Rule := ⟨"b7a54b5d0b4a_21", .judicial, "构成犯罪的"⟩
theorem rule_b7a54b5d0b4a_21 (x : Evidence) :
    review check_b7a54b5d0b4a_21 x = .judicial ↔ supported check_b7a54b5d0b4a_21 x :=
  supported_iff check_b7a54b5d0b4a_21 x
example : tests check_b7a54b5d0b4a_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_754ec10b081f_61 : Rule := ⟨"754ec10b081f_61", .criminal, "构成犯罪的"⟩
theorem rule_754ec10b081f_61 (x : Evidence) :
    review check_754ec10b081f_61 x = .criminal ↔ supported check_754ec10b081f_61 x :=
  supported_iff check_754ec10b081f_61 x
example : tests check_754ec10b081f_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_754ec10b081f_64 : Rule := ⟨"754ec10b081f_64", .criminal, "构成犯罪的"⟩
theorem rule_754ec10b081f_64 (x : Evidence) :
    review check_754ec10b081f_64 x = .criminal ↔ supported check_754ec10b081f_64 x :=
  supported_iff check_754ec10b081f_64 x
example : tests check_754ec10b081f_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_754ec10b081f_65 : Rule := ⟨"754ec10b081f_65", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_754ec10b081f_65 (x : Evidence) :
    review check_754ec10b081f_65 x = .follow ↔ supported check_754ec10b081f_65 x :=
  supported_iff check_754ec10b081f_65 x
example : tests check_754ec10b081f_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4856bd18d1e6_51 : Rule := ⟨"4856bd18d1e6_51", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4856bd18d1e6_51 (x : Evidence) :
    review check_4856bd18d1e6_51 x = .follow ↔ supported check_4856bd18d1e6_51 x :=
  supported_iff check_4856bd18d1e6_51 x
example : tests check_4856bd18d1e6_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_d932bb9df816_65 : Rule := ⟨"d932bb9df816_65", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_d932bb9df816_65 (x : Evidence) :
    review check_d932bb9df816_65 x = .follow ↔ supported check_d932bb9df816_65 x :=
  supported_iff check_d932bb9df816_65 x
example : tests check_d932bb9df816_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_d932bb9df816_66 : Rule := ⟨"d932bb9df816_66", .judicial, "构成犯罪的"⟩
theorem rule_d932bb9df816_66 (x : Evidence) :
    review check_d932bb9df816_66 x = .judicial ↔ supported check_d932bb9df816_66 x :=
  supported_iff check_d932bb9df816_66 x
example : tests check_d932bb9df816_66 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ac112346eb59_36 : Rule := ⟨"ac112346eb59_36", .judicial, "构成犯罪的"⟩
theorem rule_ac112346eb59_36 (x : Evidence) :
    review check_ac112346eb59_36 x = .judicial ↔ supported check_ac112346eb59_36 x :=
  supported_iff check_ac112346eb59_36 x
example : tests check_ac112346eb59_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_a2b3d4085241_79 : Rule := ⟨"a2b3d4085241_79", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_a2b3d4085241_79 (x : Evidence) :
    review check_a2b3d4085241_79 x = .follow ↔ supported check_a2b3d4085241_79 x :=
  supported_iff check_a2b3d4085241_79 x
example : tests check_a2b3d4085241_79 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_711a5c838513_32 : Rule := ⟨"711a5c838513_32", .criminal, "构成犯罪的"⟩
theorem rule_711a5c838513_32 (x : Evidence) :
    review check_711a5c838513_32 x = .criminal ↔ supported check_711a5c838513_32 x :=
  supported_iff check_711a5c838513_32 x
example : tests check_711a5c838513_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第五十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_10a1aa0ae19d_59 : Rule := ⟨"10a1aa0ae19d_59", .judicial, "构成犯罪的"⟩
theorem rule_10a1aa0ae19d_59 (x : Evidence) :
    review check_10a1aa0ae19d_59 x = .judicial ↔ supported check_10a1aa0ae19d_59 x :=
  supported_iff check_10a1aa0ae19d_59 x
example : tests check_10a1aa0ae19d_59 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de60116f8dbe_25 : Rule := ⟨"de60116f8dbe_25", .criminal, "构成犯罪的"⟩
theorem rule_de60116f8dbe_25 (x : Evidence) :
    review check_de60116f8dbe_25 x = .criminal ↔ supported check_de60116f8dbe_25 x :=
  supported_iff check_de60116f8dbe_25 x
example : tests check_de60116f8dbe_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de60116f8dbe_26 : Rule := ⟨"de60116f8dbe_26", .criminal, "构成犯罪的"⟩
theorem rule_de60116f8dbe_26 (x : Evidence) :
    review check_de60116f8dbe_26 x = .criminal ↔ supported check_de60116f8dbe_26 x :=
  supported_iff check_de60116f8dbe_26 x
example : tests check_de60116f8dbe_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_de60116f8dbe_27 : Rule := ⟨"de60116f8dbe_27", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_de60116f8dbe_27 (x : Evidence) :
    review check_de60116f8dbe_27 x = .follow ↔ supported check_de60116f8dbe_27 x :=
  supported_iff check_de60116f8dbe_27 x
example : tests check_de60116f8dbe_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c4b4f35d218b_45 : Rule := ⟨"c4b4f35d218b_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c4b4f35d218b_45 (x : Evidence) :
    review check_c4b4f35d218b_45 x = .follow ↔ supported check_c4b4f35d218b_45 x :=
  supported_iff check_c4b4f35d218b_45 x
example : tests check_c4b4f35d218b_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3e0ed22b841_64 : Rule := ⟨"d3e0ed22b841_64", .criminal, "构成犯罪的"⟩
theorem rule_d3e0ed22b841_64 (x : Evidence) :
    review check_d3e0ed22b841_64 x = .criminal ↔ supported check_d3e0ed22b841_64 x :=
  supported_iff check_d3e0ed22b841_64 x
example : tests check_d3e0ed22b841_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d3e0ed22b841_65 : Rule := ⟨"d3e0ed22b841_65", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d3e0ed22b841_65 (x : Evidence) :
    review check_d3e0ed22b841_65 x = .follow ↔ supported check_d3e0ed22b841_65 x :=
  supported_iff check_d3e0ed22b841_65 x
example : tests check_d3e0ed22b841_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_956a310048d6_22 : Rule := ⟨"956a310048d6_22", .criminal, "构成犯罪的"⟩
theorem rule_956a310048d6_22 (x : Evidence) :
    review check_956a310048d6_22 x = .criminal ↔ supported check_956a310048d6_22 x :=
  supported_iff check_956a310048d6_22 x
example : tests check_956a310048d6_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_956a310048d6_23 : Rule := ⟨"956a310048d6_23", .criminal, "构成犯罪的"⟩
theorem rule_956a310048d6_23 (x : Evidence) :
    review check_956a310048d6_23 x = .criminal ↔ supported check_956a310048d6_23 x :=
  supported_iff check_956a310048d6_23 x
example : tests check_956a310048d6_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_956a310048d6_25 : Rule := ⟨"956a310048d6_25", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_956a310048d6_25 (x : Evidence) :
    review check_956a310048d6_25 x = .follow ↔ supported check_956a310048d6_25 x :=
  supported_iff check_956a310048d6_25 x
example : tests check_956a310048d6_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b81869629ec6_45 : Rule := ⟨"b81869629ec6_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b81869629ec6_45 (x : Evidence) :
    review check_b81869629ec6_45 x = .follow ↔ supported check_b81869629ec6_45 x :=
  supported_iff check_b81869629ec6_45 x
example : tests check_b81869629ec6_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_081fce7e2528_49 : Rule := ⟨"081fce7e2528_49", .criminal, "构成犯罪的"⟩
theorem rule_081fce7e2528_49 (x : Evidence) :
    review check_081fce7e2528_49 x = .criminal ↔ supported check_081fce7e2528_49 x :=
  supported_iff check_081fce7e2528_49 x
example : tests check_081fce7e2528_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_081fce7e2528_51 : Rule := ⟨"081fce7e2528_51", .criminal, "构成犯罪的"⟩
theorem rule_081fce7e2528_51 (x : Evidence) :
    review check_081fce7e2528_51 x = .criminal ↔ supported check_081fce7e2528_51 x :=
  supported_iff check_081fce7e2528_51 x
example : tests check_081fce7e2528_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b507347d699a_50 : Rule := ⟨"b507347d699a_50", .criminal, "构成犯罪的"⟩
theorem rule_b507347d699a_50 (x : Evidence) :
    review check_b507347d699a_50 x = .criminal ↔ supported check_b507347d699a_50 x :=
  supported_iff check_b507347d699a_50 x
example : tests check_b507347d699a_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e73d1826ba70_29 : Rule := ⟨"e73d1826ba70_29", .criminal, "构成犯罪的"⟩
theorem rule_e73d1826ba70_29 (x : Evidence) :
    review check_e73d1826ba70_29 x = .criminal ↔ supported check_e73d1826ba70_29 x :=
  supported_iff check_e73d1826ba70_29 x
example : tests check_e73d1826ba70_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e73d1826ba70_30 : Rule := ⟨"e73d1826ba70_30", .criminal, "构成犯罪的"⟩
theorem rule_e73d1826ba70_30 (x : Evidence) :
    review check_e73d1826ba70_30 x = .criminal ↔ supported check_e73d1826ba70_30 x :=
  supported_iff check_e73d1826ba70_30 x
example : tests check_e73d1826ba70_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6f3bf14badb0_62 : Rule := ⟨"6f3bf14badb0_62", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6f3bf14badb0_62 (x : Evidence) :
    review check_6f3bf14badb0_62 x = .follow ↔ supported check_6f3bf14badb0_62 x :=
  supported_iff check_6f3bf14badb0_62 x
example : tests check_6f3bf14badb0_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17f1625481ff_33 : Rule := ⟨"17f1625481ff_33", .criminal, "构成犯罪的"⟩
theorem rule_17f1625481ff_33 (x : Evidence) :
    review check_17f1625481ff_33 x = .criminal ↔ supported check_17f1625481ff_33 x :=
  supported_iff check_17f1625481ff_33 x
example : tests check_17f1625481ff_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17f1625481ff_39 : Rule := ⟨"17f1625481ff_39", .criminal, "构成犯罪的"⟩
theorem rule_17f1625481ff_39 (x : Evidence) :
    review check_17f1625481ff_39 x = .criminal ↔ supported check_17f1625481ff_39 x :=
  supported_iff check_17f1625481ff_39 x
example : tests check_17f1625481ff_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_550fe6edd2e0_38 : Rule := ⟨"550fe6edd2e0_38", .criminal, "构成犯罪的"⟩
theorem rule_550fe6edd2e0_38 (x : Evidence) :
    review check_550fe6edd2e0_38 x = .criminal ↔ supported check_550fe6edd2e0_38 x :=
  supported_iff check_550fe6edd2e0_38 x
example : tests check_550fe6edd2e0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5cbe3c1717c0_57 : Rule := ⟨"5cbe3c1717c0_57", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5cbe3c1717c0_57 (x : Evidence) :
    review check_5cbe3c1717c0_57 x = .follow ↔ supported check_5cbe3c1717c0_57 x :=
  supported_iff check_5cbe3c1717c0_57 x
example : tests check_5cbe3c1717c0_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b07df037f05a_28 : Rule := ⟨"b07df037f05a_28", .judicial, "构成犯罪的"⟩
theorem rule_b07df037f05a_28 (x : Evidence) :
    review check_b07df037f05a_28 x = .judicial ↔ supported check_b07df037f05a_28 x :=
  supported_iff check_b07df037f05a_28 x
example : tests check_b07df037f05a_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c3dff007c0a_49 : Rule := ⟨"7c3dff007c0a_49", .criminal, "构成犯罪的"⟩
theorem rule_7c3dff007c0a_49 (x : Evidence) :
    review check_7c3dff007c0a_49 x = .criminal ↔ supported check_7c3dff007c0a_49 x :=
  supported_iff check_7c3dff007c0a_49 x
example : tests check_7c3dff007c0a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7c3dff007c0a_59 : Rule := ⟨"7c3dff007c0a_59", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_7c3dff007c0a_59 (x : Evidence) :
    review check_7c3dff007c0a_59 x = .follow ↔ supported check_7c3dff007c0a_59 x :=
  supported_iff check_7c3dff007c0a_59 x
example : tests check_7c3dff007c0a_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第六十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7c3dff007c0a_61 : Rule := ⟨"7c3dff007c0a_61", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7c3dff007c0a_61 (x : Evidence) :
    review check_7c3dff007c0a_61 x = .follow ↔ supported check_7c3dff007c0a_61 x :=
  supported_iff check_7c3dff007c0a_61 x
example : tests check_7c3dff007c0a_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_370b732889c7_48 : Rule := ⟨"370b732889c7_48", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_370b732889c7_48 (x : Evidence) :
    review check_370b732889c7_48 x = .follow ↔ supported check_370b732889c7_48 x :=
  supported_iff check_370b732889c7_48 x
example : tests check_370b732889c7_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d676c5667999_46 : Rule := ⟨"d676c5667999_46", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d676c5667999_46 (x : Evidence) :
    review check_d676c5667999_46 x = .follow ↔ supported check_d676c5667999_46 x :=
  supported_iff check_d676c5667999_46 x
example : tests check_d676c5667999_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36bb073df22f_47 : Rule := ⟨"36bb073df22f_47", .criminal, "构成犯罪的"⟩
theorem rule_36bb073df22f_47 (x : Evidence) :
    review check_36bb073df22f_47 x = .criminal ↔ supported check_36bb073df22f_47 x :=
  supported_iff check_36bb073df22f_47 x
example : tests check_36bb073df22f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_9243aba48f93_60 : Rule := ⟨"9243aba48f93_60", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_9243aba48f93_60 (x : Evidence) :
    review check_9243aba48f93_60 x = .follow ↔ supported check_9243aba48f93_60 x :=
  supported_iff check_9243aba48f93_60 x
example : tests check_9243aba48f93_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9243aba48f93_62 : Rule := ⟨"9243aba48f93_62", .criminal, "构成犯罪的"⟩
theorem rule_9243aba48f93_62 (x : Evidence) :
    review check_9243aba48f93_62 x = .criminal ↔ supported check_9243aba48f93_62 x :=
  supported_iff check_9243aba48f93_62 x
example : tests check_9243aba48f93_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第五十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_2e08932e9c88_58 : Rule := ⟨"2e08932e9c88_58", .judicial, "构成犯罪的"⟩
theorem rule_2e08932e9c88_58 (x : Evidence) :
    review check_2e08932e9c88_58 x = .judicial ↔ supported check_2e08932e9c88_58 x :=
  supported_iff check_2e08932e9c88_58 x
example : tests check_2e08932e9c88_58 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e08932e9c88_60 : Rule := ⟨"2e08932e9c88_60", .criminal, "构成犯罪的"⟩
theorem rule_2e08932e9c88_60 (x : Evidence) :
    review check_2e08932e9c88_60 x = .criminal ↔ supported check_2e08932e9c88_60 x :=
  supported_iff check_2e08932e9c88_60 x
example : tests check_2e08932e9c88_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_791e915abcf8_45 : Rule := ⟨"791e915abcf8_45", .criminal, "构成犯罪的"⟩
theorem rule_791e915abcf8_45 (x : Evidence) :
    review check_791e915abcf8_45 x = .criminal ↔ supported check_791e915abcf8_45 x :=
  supported_iff check_791e915abcf8_45 x
example : tests check_791e915abcf8_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_08a127f5685d_54 : Rule := ⟨"08a127f5685d_54", .judicial, "构成犯罪的"⟩
theorem rule_08a127f5685d_54 (x : Evidence) :
    review check_08a127f5685d_54 x = .judicial ↔ supported check_08a127f5685d_54 x :=
  supported_iff check_08a127f5685d_54 x
example : tests check_08a127f5685d_54 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_08a127f5685d_55 : Rule := ⟨"08a127f5685d_55", .judicial, "构成犯罪的"⟩
theorem rule_08a127f5685d_55 (x : Evidence) :
    review check_08a127f5685d_55 x = .judicial ↔ supported check_08a127f5685d_55 x :=
  supported_iff check_08a127f5685d_55 x
example : tests check_08a127f5685d_55 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_472d861e4bd9_43 : Rule := ⟨"472d861e4bd9_43", .criminal, "构成犯罪的"⟩
theorem rule_472d861e4bd9_43 (x : Evidence) :
    review check_472d861e4bd9_43 x = .criminal ↔ supported check_472d861e4bd9_43 x :=
  supported_iff check_472d861e4bd9_43 x
example : tests check_472d861e4bd9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2445d4f8a228_50 : Rule := ⟨"2445d4f8a228_50", .criminal, "构成犯罪的"⟩
theorem rule_2445d4f8a228_50 (x : Evidence) :
    review check_2445d4f8a228_50 x = .criminal ↔ supported check_2445d4f8a228_50 x :=
  supported_iff check_2445d4f8a228_50 x
example : tests check_2445d4f8a228_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71781dd3b785_40 : Rule := ⟨"71781dd3b785_40", .criminal, "构成犯罪的"⟩
theorem rule_71781dd3b785_40 (x : Evidence) :
    review check_71781dd3b785_40 x = .criminal ↔ supported check_71781dd3b785_40 x :=
  supported_iff check_71781dd3b785_40 x
example : tests check_71781dd3b785_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81c10b79a073_73 : Rule := ⟨"81c10b79a073_73", .criminal, "构成犯罪的"⟩
theorem rule_81c10b79a073_73 (x : Evidence) :
    review check_81c10b79a073_73 x = .criminal ↔ supported check_81c10b79a073_73 x :=
  supported_iff check_81c10b79a073_73 x
example : tests check_81c10b79a073_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81c10b79a073_78 : Rule := ⟨"81c10b79a073_78", .criminal, "构成犯罪的"⟩
theorem rule_81c10b79a073_78 (x : Evidence) :
    review check_81c10b79a073_78 x = .criminal ↔ supported check_81c10b79a073_78 x :=
  supported_iff check_81c10b79a073_78 x
example : tests check_81c10b79a073_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_580eaeaf8397_69 : Rule := ⟨"580eaeaf8397_69", .criminal, "构成犯罪的"⟩
theorem rule_580eaeaf8397_69 (x : Evidence) :
    review check_580eaeaf8397_69 x = .criminal ↔ supported check_580eaeaf8397_69 x :=
  supported_iff check_580eaeaf8397_69 x
example : tests check_580eaeaf8397_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_580eaeaf8397_70 : Rule := ⟨"580eaeaf8397_70", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_580eaeaf8397_70 (x : Evidence) :
    review check_580eaeaf8397_70 x = .follow ↔ supported check_580eaeaf8397_70 x :=
  supported_iff check_580eaeaf8397_70 x
example : tests check_580eaeaf8397_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4ca281ff9f8d_32 : Rule := ⟨"4ca281ff9f8d_32", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4ca281ff9f8d_32 (x : Evidence) :
    review check_4ca281ff9f8d_32 x = .follow ↔ supported check_4ca281ff9f8d_32 x :=
  supported_iff check_4ca281ff9f8d_32 x
example : tests check_4ca281ff9f8d_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ca281ff9f8d_33 : Rule := ⟨"4ca281ff9f8d_33", .criminal, "构成犯罪的"⟩
theorem rule_4ca281ff9f8d_33 (x : Evidence) :
    review check_4ca281ff9f8d_33 x = .criminal ↔ supported check_4ca281ff9f8d_33 x :=
  supported_iff check_4ca281ff9f8d_33 x
example : tests check_4ca281ff9f8d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ca281ff9f8d_35 : Rule := ⟨"4ca281ff9f8d_35", .criminal, "构成犯罪的"⟩
theorem rule_4ca281ff9f8d_35 (x : Evidence) :
    review check_4ca281ff9f8d_35 x = .criminal ↔ supported check_4ca281ff9f8d_35 x :=
  supported_iff check_4ca281ff9f8d_35 x
example : tests check_4ca281ff9f8d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第六十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a97f9804cb12_67 : Rule := ⟨"a97f9804cb12_67", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a97f9804cb12_67 (x : Evidence) :
    review check_a97f9804cb12_67 x = .follow ↔ supported check_a97f9804cb12_67 x :=
  supported_iff check_a97f9804cb12_67 x
example : tests check_a97f9804cb12_67 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c35710361adb_43 : Rule := ⟨"c35710361adb_43", .criminal, "构成犯罪的"⟩
theorem rule_c35710361adb_43 (x : Evidence) :
    review check_c35710361adb_43 x = .criminal ↔ supported check_c35710361adb_43 x :=
  supported_iff check_c35710361adb_43 x
example : tests check_c35710361adb_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c35710361adb_44 : Rule := ⟨"c35710361adb_44", .criminal, "构成犯罪的"⟩
theorem rule_c35710361adb_44 (x : Evidence) :
    review check_c35710361adb_44 x = .criminal ↔ supported check_c35710361adb_44 x :=
  supported_iff check_c35710361adb_44 x
example : tests check_c35710361adb_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四十五条（节选）　违反本条例的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_c35710361adb_45 : Rule := ⟨"c35710361adb_45", .regulations, "违反本条例的其他行为，法律、法规有处罚规定的"⟩
theorem rule_c35710361adb_45 (x : Evidence) :
    review check_c35710361adb_45 x = .follow ↔ supported check_c35710361adb_45 x :=
  supported_iff check_c35710361adb_45 x
example : tests check_c35710361adb_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bdb5d66fb2b_59 : Rule := ⟨"4bdb5d66fb2b_59", .criminal, "构成犯罪的"⟩
theorem rule_4bdb5d66fb2b_59 (x : Evidence) :
    review check_4bdb5d66fb2b_59 x = .criminal ↔ supported check_4bdb5d66fb2b_59 x :=
  supported_iff check_4bdb5d66fb2b_59 x
example : tests check_4bdb5d66fb2b_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第六十二条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4bdb5d66fb2b_62 : Rule := ⟨"4bdb5d66fb2b_62", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4bdb5d66fb2b_62 (x : Evidence) :
    review check_4bdb5d66fb2b_62 x = .follow ↔ supported check_4bdb5d66fb2b_62 x :=
  supported_iff check_4bdb5d66fb2b_62 x
example : tests check_4bdb5d66fb2b_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第三十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b125842349c3_30 : Rule := ⟨"b125842349c3_30", .judicial, "构成犯罪的"⟩
theorem rule_b125842349c3_30 (x : Evidence) :
    review check_b125842349c3_30 x = .judicial ↔ supported check_b125842349c3_30 x :=
  supported_iff check_b125842349c3_30 x
example : tests check_b125842349c3_30 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_62363bf19671_33 : Rule := ⟨"62363bf19671_33", .criminal, "构成犯罪的"⟩
theorem rule_62363bf19671_33 (x : Evidence) :
    review check_62363bf19671_33 x = .criminal ↔ supported check_62363bf19671_33 x :=
  supported_iff check_62363bf19671_33 x
example : tests check_62363bf19671_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第五十四条（节选）　对违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b9076149f48b_54 : Rule := ⟨"b9076149f48b_54", .regulations, "对违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b9076149f48b_54 (x : Evidence) :
    review check_b9076149f48b_54 x = .follow ↔ supported check_b9076149f48b_54 x :=
  supported_iff check_b9076149f48b_54 x
example : tests check_b9076149f48b_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十八条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ea4629deffd2_58 : Rule := ⟨"ea4629deffd2_58", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_ea4629deffd2_58 (x : Evidence) :
    review check_ea4629deffd2_58 x = .follow ↔ supported check_ea4629deffd2_58 x :=
  supported_iff check_ea4629deffd2_58 x
example : tests check_ea4629deffd2_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十五条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9820746e7b81_35 : Rule := ⟨"9820746e7b81_35", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_9820746e7b81_35 (x : Evidence) :
    review check_9820746e7b81_35 x = .follow ↔ supported check_9820746e7b81_35 x :=
  supported_iff check_9820746e7b81_35 x
example : tests check_9820746e7b81_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十四条（节选）　违反本办法规定的其他行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_c41f018e438d_24 : Rule := ⟨"c41f018e438d_24", .regulations, "违反本办法规定的其他行为，法律、法规另有处罚规定的"⟩
theorem rule_c41f018e438d_24 (x : Evidence) :
    review check_c41f018e438d_24 x = .follow ↔ supported check_c41f018e438d_24 x :=
  supported_iff check_c41f018e438d_24 x
example : tests check_c41f018e438d_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1882bff3fd14_48 : Rule := ⟨"1882bff3fd14_48", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1882bff3fd14_48 (x : Evidence) :
    review check_1882bff3fd14_48 x = .follow ↔ supported check_1882bff3fd14_48 x :=
  supported_iff check_1882bff3fd14_48 x
example : tests check_1882bff3fd14_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第六十二条（节选）　违反本办法规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_1882bff3fd14_62 : Rule := ⟨"1882bff3fd14_62", .administrative, "违反本办法规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_1882bff3fd14_62 (x : Evidence) :
    review check_1882bff3fd14_62 x = .follow ↔ supported check_1882bff3fd14_62 x :=
  supported_iff check_1882bff3fd14_62 x
example : tests check_1882bff3fd14_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14f4b20b85f3_44 : Rule := ⟨"14f4b20b85f3_44", .criminal, "构成犯罪的"⟩
theorem rule_14f4b20b85f3_44 (x : Evidence) :
    review check_14f4b20b85f3_44 x = .criminal ↔ supported check_14f4b20b85f3_44 x :=
  supported_iff check_14f4b20b85f3_44 x
example : tests check_14f4b20b85f3_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第三十四条（节选）　违反本办法规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_46d9e6c60d7d_34 : Rule := ⟨"46d9e6c60d7d_34", .regulations, "违反本办法规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_46d9e6c60d7d_34 (x : Evidence) :
    review check_46d9e6c60d7d_34 x = .follow ↔ supported check_46d9e6c60d7d_34 x :=
  supported_iff check_46d9e6c60d7d_34 x
example : tests check_46d9e6c60d7d_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1e5dcf0eaa52_45 : Rule := ⟨"1e5dcf0eaa52_45", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1e5dcf0eaa52_45 (x : Evidence) :
    review check_1e5dcf0eaa52_45 x = .follow ↔ supported check_1e5dcf0eaa52_45 x :=
  supported_iff check_1e5dcf0eaa52_45 x
example : tests check_1e5dcf0eaa52_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e5dcf0eaa52_50 : Rule := ⟨"1e5dcf0eaa52_50", .criminal, "构成犯罪的"⟩
theorem rule_1e5dcf0eaa52_50 (x : Evidence) :
    review check_1e5dcf0eaa52_50 x = .criminal ↔ supported check_1e5dcf0eaa52_50 x :=
  supported_iff check_1e5dcf0eaa52_50 x
example : tests check_1e5dcf0eaa52_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e5dcf0eaa52_51 : Rule := ⟨"1e5dcf0eaa52_51", .criminal, "构成犯罪的"⟩
theorem rule_1e5dcf0eaa52_51 (x : Evidence) :
    review check_1e5dcf0eaa52_51 x = .criminal ↔ supported check_1e5dcf0eaa52_51 x :=
  supported_iff check_1e5dcf0eaa52_51 x
example : tests check_1e5dcf0eaa52_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00cac4a9806e_21 : Rule := ⟨"00cac4a9806e_21", .criminal, "构成犯罪的"⟩
theorem rule_00cac4a9806e_21 (x : Evidence) :
    review check_00cac4a9806e_21 x = .criminal ↔ supported check_00cac4a9806e_21 x :=
  supported_iff check_00cac4a9806e_21 x
example : tests check_00cac4a9806e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00cac4a9806e_22 : Rule := ⟨"00cac4a9806e_22", .criminal, "构成犯罪的"⟩
theorem rule_00cac4a9806e_22 (x : Evidence) :
    review check_00cac4a9806e_22 x = .criminal ↔ supported check_00cac4a9806e_22 x :=
  supported_iff check_00cac4a9806e_22 x
example : tests check_00cac4a9806e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十二条（节选）　违反本办法的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_cea0dbc5abea_72 : Rule := ⟨"cea0dbc5abea_72", .administrative, "违反本办法的行为，法律、行政法规有处罚规定的"⟩
theorem rule_cea0dbc5abea_72 (x : Evidence) :
    review check_cea0dbc5abea_72 x = .follow ↔ supported check_cea0dbc5abea_72 x :=
  supported_iff check_cea0dbc5abea_72 x
example : tests check_cea0dbc5abea_72 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_cea0dbc5abea_75 : Rule := ⟨"cea0dbc5abea_75", .judicial, "构成犯罪的"⟩
theorem rule_cea0dbc5abea_75 (x : Evidence) :
    review check_cea0dbc5abea_75 x = .judicial ↔ supported check_cea0dbc5abea_75 x :=
  supported_iff check_cea0dbc5abea_75 x
example : tests check_cea0dbc5abea_75 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c5cd8c48b6_66 : Rule := ⟨"22c5cd8c48b6_66", .criminal, "构成犯罪的"⟩
theorem rule_22c5cd8c48b6_66 (x : Evidence) :
    review check_22c5cd8c48b6_66 x = .criminal ↔ supported check_22c5cd8c48b6_66 x :=
  supported_iff check_22c5cd8c48b6_66 x
example : tests check_22c5cd8c48b6_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c5cd8c48b6_67 : Rule := ⟨"22c5cd8c48b6_67", .criminal, "构成犯罪的"⟩
theorem rule_22c5cd8c48b6_67 (x : Evidence) :
    review check_22c5cd8c48b6_67 x = .criminal ↔ supported check_22c5cd8c48b6_67 x :=
  supported_iff check_22c5cd8c48b6_67 x
example : tests check_22c5cd8c48b6_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十八条（节选）　违反本办法规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_22c5cd8c48b6_68 : Rule := ⟨"22c5cd8c48b6_68", .administrative, "违反本办法规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_22c5cd8c48b6_68 (x : Evidence) :
    review check_22c5cd8c48b6_68 x = .follow ↔ supported check_22c5cd8c48b6_68 x :=
  supported_iff check_22c5cd8c48b6_68 x
example : tests check_22c5cd8c48b6_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bed25dc007e5_55 : Rule := ⟨"bed25dc007e5_55", .criminal, "构成犯罪的"⟩
theorem rule_bed25dc007e5_55 (x : Evidence) :
    review check_bed25dc007e5_55 x = .criminal ↔ supported check_bed25dc007e5_55 x :=
  supported_iff check_bed25dc007e5_55 x
example : tests check_bed25dc007e5_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9bcc500c60e1_41 : Rule := ⟨"9bcc500c60e1_41", .judicial, "构成犯罪的"⟩
theorem rule_9bcc500c60e1_41 (x : Evidence) :
    review check_9bcc500c60e1_41 x = .judicial ↔ supported check_9bcc500c60e1_41 x :=
  supported_iff check_9bcc500c60e1_41 x
example : tests check_9bcc500c60e1_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9bcc500c60e1_42 : Rule := ⟨"9bcc500c60e1_42", .judicial, "构成犯罪的"⟩
theorem rule_9bcc500c60e1_42 (x : Evidence) :
    review check_9bcc500c60e1_42 x = .judicial ↔ supported check_9bcc500c60e1_42 x :=
  supported_iff check_9bcc500c60e1_42 x
example : tests check_9bcc500c60e1_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十三条（节选）　违反本办法的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_9bcc500c60e1_43 : Rule := ⟨"9bcc500c60e1_43", .regulations, "违反本办法的其他行为，法律、法规有处罚规定的"⟩
theorem rule_9bcc500c60e1_43 (x : Evidence) :
    review check_9bcc500c60e1_43 x = .follow ↔ supported check_9bcc500c60e1_43 x :=
  supported_iff check_9bcc500c60e1_43 x
example : tests check_9bcc500c60e1_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5824505e4a11_61 : Rule := ⟨"5824505e4a11_61", .criminal, "构成犯罪的"⟩
theorem rule_5824505e4a11_61 (x : Evidence) :
    review check_5824505e4a11_61 x = .criminal ↔ supported check_5824505e4a11_61 x :=
  supported_iff check_5824505e4a11_61 x
example : tests check_5824505e4a11_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第三十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_94e5dbdee1f6_31 : Rule := ⟨"94e5dbdee1f6_31", .judicial, "构成犯罪的"⟩
theorem rule_94e5dbdee1f6_31 (x : Evidence) :
    review check_94e5dbdee1f6_31 x = .judicial ↔ supported check_94e5dbdee1f6_31 x :=
  supported_iff check_94e5dbdee1f6_31 x
example : tests check_94e5dbdee1f6_31 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c99d627fbe_53 : Rule := ⟨"22c99d627fbe_53", .criminal, "构成犯罪的"⟩
theorem rule_22c99d627fbe_53 (x : Evidence) :
    review check_22c99d627fbe_53 x = .criminal ↔ supported check_22c99d627fbe_53 x :=
  supported_iff check_22c99d627fbe_53 x
example : tests check_22c99d627fbe_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十七条（节选）　违反本办法规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca61f025824a_37 : Rule := ⟨"ca61f025824a_37", .criminal, "违反本办法规定，构成犯罪的"⟩
theorem rule_ca61f025824a_37 (x : Evidence) :
    review check_ca61f025824a_37 x = .criminal ↔ supported check_ca61f025824a_37 x :=
  supported_iff check_ca61f025824a_37 x
example : tests check_ca61f025824a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16098ed68b90_50 : Rule := ⟨"16098ed68b90_50", .criminal, "构成犯罪的"⟩
theorem rule_16098ed68b90_50 (x : Evidence) :
    review check_16098ed68b90_50 x = .criminal ↔ supported check_16098ed68b90_50 x :=
  supported_iff check_16098ed68b90_50 x
example : tests check_16098ed68b90_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6130e969ab9d_18 : Rule := ⟨"6130e969ab9d_18", .criminal, "构成犯罪的"⟩
theorem rule_6130e969ab9d_18 (x : Evidence) :
    review check_6130e969ab9d_18 x = .criminal ↔ supported check_6130e969ab9d_18 x :=
  supported_iff check_6130e969ab9d_18 x
example : tests check_6130e969ab9d_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6130e969ab9d_19 : Rule := ⟨"6130e969ab9d_19", .criminal, "构成犯罪的"⟩
theorem rule_6130e969ab9d_19 (x : Evidence) :
    review check_6130e969ab9d_19 x = .criminal ↔ supported check_6130e969ab9d_19 x :=
  supported_iff check_6130e969ab9d_19 x
example : tests check_6130e969ab9d_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8db80da7842_67 : Rule := ⟨"d8db80da7842_67", .criminal, "构成犯罪的"⟩
theorem rule_d8db80da7842_67 (x : Evidence) :
    review check_d8db80da7842_67 x = .criminal ↔ supported check_d8db80da7842_67 x :=
  supported_iff check_d8db80da7842_67 x
example : tests check_d8db80da7842_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8db80da7842_71 : Rule := ⟨"d8db80da7842_71", .criminal, "构成犯罪的"⟩
theorem rule_d8db80da7842_71 (x : Evidence) :
    review check_d8db80da7842_71 x = .criminal ↔ supported check_d8db80da7842_71 x :=
  supported_iff check_d8db80da7842_71 x
example : tests check_d8db80da7842_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_732fcf0854bd_49 : Rule := ⟨"732fcf0854bd_49", .criminal, "构成犯罪的"⟩
theorem rule_732fcf0854bd_49 (x : Evidence) :
    review check_732fcf0854bd_49 x = .criminal ↔ supported check_732fcf0854bd_49 x :=
  supported_iff check_732fcf0854bd_49 x
example : tests check_732fcf0854bd_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_732fcf0854bd_50 : Rule := ⟨"732fcf0854bd_50", .criminal, "构成犯罪的"⟩
theorem rule_732fcf0854bd_50 (x : Evidence) :
    review check_732fcf0854bd_50 x = .criminal ↔ supported check_732fcf0854bd_50 x :=
  supported_iff check_732fcf0854bd_50 x
example : tests check_732fcf0854bd_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7d01ea47b07_55 : Rule := ⟨"f7d01ea47b07_55", .criminal, "构成犯罪的"⟩
theorem rule_f7d01ea47b07_55 (x : Evidence) :
    review check_f7d01ea47b07_55 x = .criminal ↔ supported check_f7d01ea47b07_55 x :=
  supported_iff check_f7d01ea47b07_55 x
example : tests check_f7d01ea47b07_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十六条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0c9f6a7a60d7_36 : Rule := ⟨"0c9f6a7a60d7_36", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0c9f6a7a60d7_36 (x : Evidence) :
    review check_0c9f6a7a60d7_36 x = .follow ↔ supported check_0c9f6a7a60d7_36 x :=
  supported_iff check_0c9f6a7a60d7_36 x
example : tests check_0c9f6a7a60d7_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b330a62c6896_34 : Rule := ⟨"b330a62c6896_34", .criminal, "构成犯罪的"⟩
theorem rule_b330a62c6896_34 (x : Evidence) :
    review check_b330a62c6896_34 x = .criminal ↔ supported check_b330a62c6896_34 x :=
  supported_iff check_b330a62c6896_34 x
example : tests check_b330a62c6896_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fe6b905fee2_40 : Rule := ⟨"0fe6b905fee2_40", .criminal, "构成犯罪的"⟩
theorem rule_0fe6b905fee2_40 (x : Evidence) :
    review check_0fe6b905fee2_40 x = .criminal ↔ supported check_0fe6b905fee2_40 x :=
  supported_iff check_0fe6b905fee2_40 x
example : tests check_0fe6b905fee2_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十四条（节选）　违反本办法规定的行为，法律、法规有处罚规定的，从其规定；
法律法规转致
-/
def check_0fe6b905fee2_44 : Rule := ⟨"0fe6b905fee2_44", .regulations, "违反本办法规定的行为，法律、法规有处罚规定的"⟩
theorem rule_0fe6b905fee2_44 (x : Evidence) :
    review check_0fe6b905fee2_44 x = .follow ↔ supported check_0fe6b905fee2_44 x :=
  supported_iff check_0fe6b905fee2_44 x
example : tests check_0fe6b905fee2_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十八条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_77f92a76a749_38 : Rule := ⟨"77f92a76a749_38", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_77f92a76a749_38 (x : Evidence) :
    review check_77f92a76a749_38 x = .follow ↔ supported check_77f92a76a749_38 x :=
  supported_iff check_77f92a76a749_38 x
example : tests check_77f92a76a749_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75cde207c4a6_23 : Rule := ⟨"75cde207c4a6_23", .criminal, "构成犯罪的"⟩
theorem rule_75cde207c4a6_23 (x : Evidence) :
    review check_75cde207c4a6_23 x = .criminal ↔ supported check_75cde207c4a6_23 x :=
  supported_iff check_75cde207c4a6_23 x
example : tests check_75cde207c4a6_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75cde207c4a6_24 : Rule := ⟨"75cde207c4a6_24", .criminal, "构成犯罪的"⟩
theorem rule_75cde207c4a6_24 (x : Evidence) :
    review check_75cde207c4a6_24 x = .criminal ↔ supported check_75cde207c4a6_24 x :=
  supported_iff check_75cde207c4a6_24 x
example : tests check_75cde207c4a6_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_75cde207c4a6_25 : Rule := ⟨"75cde207c4a6_25", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_75cde207c4a6_25 (x : Evidence) :
    review check_75cde207c4a6_25 x = .follow ↔ supported check_75cde207c4a6_25 x :=
  supported_iff check_75cde207c4a6_25 x
example : tests check_75cde207c4a6_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_561be661a124_60 : Rule := ⟨"561be661a124_60", .criminal, "构成犯罪的"⟩
theorem rule_561be661a124_60 (x : Evidence) :
    review check_561be661a124_60 x = .criminal ↔ supported check_561be661a124_60 x :=
  supported_iff check_561be661a124_60 x
example : tests check_561be661a124_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_561be661a124_62 : Rule := ⟨"561be661a124_62", .criminal, "构成犯罪的"⟩
theorem rule_561be661a124_62 (x : Evidence) :
    review check_561be661a124_62 x = .criminal ↔ supported check_561be661a124_62 x :=
  supported_iff check_561be661a124_62 x
example : tests check_561be661a124_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第六十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_561be661a124_63 : Rule := ⟨"561be661a124_63", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_561be661a124_63 (x : Evidence) :
    review check_561be661a124_63 x = .follow ↔ supported check_561be661a124_63 x :=
  supported_iff check_561be661a124_63 x
example : tests check_561be661a124_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_30978083a6d0_26 : Rule := ⟨"30978083a6d0_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_30978083a6d0_26 (x : Evidence) :
    review check_30978083a6d0_26 x = .follow ↔ supported check_30978083a6d0_26 x :=
  supported_iff check_30978083a6d0_26 x
example : tests check_30978083a6d0_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3a5f625d69f_34 : Rule := ⟨"d3a5f625d69f_34", .criminal, "构成犯罪的"⟩
theorem rule_d3a5f625d69f_34 (x : Evidence) :
    review check_d3a5f625d69f_34 x = .criminal ↔ supported check_d3a5f625d69f_34 x :=
  supported_iff check_d3a5f625d69f_34 x
example : tests check_d3a5f625d69f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3a5f625d69f_35 : Rule := ⟨"d3a5f625d69f_35", .criminal, "构成犯罪的"⟩
theorem rule_d3a5f625d69f_35 (x : Evidence) :
    review check_d3a5f625d69f_35 x = .criminal ↔ supported check_d3a5f625d69f_35 x :=
  supported_iff check_d3a5f625d69f_35 x
example : tests check_d3a5f625d69f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d3a5f625d69f_38 : Rule := ⟨"d3a5f625d69f_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d3a5f625d69f_38 (x : Evidence) :
    review check_d3a5f625d69f_38 x = .follow ↔ supported check_d3a5f625d69f_38 x :=
  supported_iff check_d3a5f625d69f_38 x
example : tests check_d3a5f625d69f_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08393770acca_33 : Rule := ⟨"08393770acca_33", .criminal, "构成犯罪的"⟩
theorem rule_08393770acca_33 (x : Evidence) :
    review check_08393770acca_33 x = .criminal ↔ supported check_08393770acca_33 x :=
  supported_iff check_08393770acca_33 x
example : tests check_08393770acca_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08393770acca_34 : Rule := ⟨"08393770acca_34", .criminal, "构成犯罪的"⟩
theorem rule_08393770acca_34 (x : Evidence) :
    review check_08393770acca_34 x = .criminal ↔ supported check_08393770acca_34 x :=
  supported_iff check_08393770acca_34 x
example : tests check_08393770acca_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_08393770acca_35 : Rule := ⟨"08393770acca_35", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_08393770acca_35 (x : Evidence) :
    review check_08393770acca_35 x = .follow ↔ supported check_08393770acca_35 x :=
  supported_iff check_08393770acca_35 x
example : tests check_08393770acca_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_08393770acca_36 : Rule := ⟨"08393770acca_36", .judicial, "构成犯罪的"⟩
theorem rule_08393770acca_36 (x : Evidence) :
    review check_08393770acca_36 x = .judicial ↔ supported check_08393770acca_36 x :=
  supported_iff check_08393770acca_36 x
example : tests check_08393770acca_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7e62a9b07b49_45 : Rule := ⟨"7e62a9b07b49_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7e62a9b07b49_45 (x : Evidence) :
    review check_7e62a9b07b49_45 x = .follow ↔ supported check_7e62a9b07b49_45 x :=
  supported_iff check_7e62a9b07b49_45 x
example : tests check_7e62a9b07b49_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_7e62a9b07b49_47 : Rule := ⟨"7e62a9b07b49_47", .judicial, "构成犯罪的"⟩
theorem rule_7e62a9b07b49_47 (x : Evidence) :
    review check_7e62a9b07b49_47 x = .judicial ↔ supported check_7e62a9b07b49_47 x :=
  supported_iff check_7e62a9b07b49_47 x
example : tests check_7e62a9b07b49_47 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_7e62a9b07b49_48 : Rule := ⟨"7e62a9b07b49_48", .judicial, "构成犯罪的"⟩
theorem rule_7e62a9b07b49_48 (x : Evidence) :
    review check_7e62a9b07b49_48 x = .judicial ↔ supported check_7e62a9b07b49_48 x :=
  supported_iff check_7e62a9b07b49_48 x
example : tests check_7e62a9b07b49_48 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第八十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_942a65b11222_89 : Rule := ⟨"942a65b11222_89", .criminal, "构成犯罪的"⟩
theorem rule_942a65b11222_89 (x : Evidence) :
    review check_942a65b11222_89 x = .criminal ↔ supported check_942a65b11222_89 x :=
  supported_iff check_942a65b11222_89 x
example : tests check_942a65b11222_89 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
