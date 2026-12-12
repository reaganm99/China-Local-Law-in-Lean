import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f46e00aabba_38 : Rule := ⟨"3f46e00aabba_38", .criminal, "构成犯罪的"⟩
theorem rule_3f46e00aabba_38 (x : Evidence) :
    review check_3f46e00aabba_38 x = .criminal ↔ supported check_3f46e00aabba_38 x :=
  supported_iff check_3f46e00aabba_38 x
example : tests check_3f46e00aabba_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3672ba66ac04_26 : Rule := ⟨"3672ba66ac04_26", .criminal, "构成犯罪的"⟩
theorem rule_3672ba66ac04_26 (x : Evidence) :
    review check_3672ba66ac04_26 x = .criminal ↔ supported check_3672ba66ac04_26 x :=
  supported_iff check_3672ba66ac04_26 x
example : tests check_3672ba66ac04_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3672ba66ac04_31 : Rule := ⟨"3672ba66ac04_31", .criminal, "构成犯罪的"⟩
theorem rule_3672ba66ac04_31 (x : Evidence) :
    review check_3672ba66ac04_31 x = .criminal ↔ supported check_3672ba66ac04_31 x :=
  supported_iff check_3672ba66ac04_31 x
example : tests check_3672ba66ac04_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第十条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_00c9a1bca066_10 : Rule := ⟨"00c9a1bca066_10", .criminal, "构成犯罪的"⟩
theorem rule_00c9a1bca066_10 (x : Evidence) :
    review check_00c9a1bca066_10 x = .criminal ↔ supported check_00c9a1bca066_10 x :=
  supported_iff check_00c9a1bca066_10 x
example : tests check_00c9a1bca066_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e50890532d3_49 : Rule := ⟨"2e50890532d3_49", .criminal, "构成犯罪的"⟩
theorem rule_2e50890532d3_49 (x : Evidence) :
    review check_2e50890532d3_49 x = .criminal ↔ supported check_2e50890532d3_49 x :=
  supported_iff check_2e50890532d3_49 x
example : tests check_2e50890532d3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e50890532d3_50 : Rule := ⟨"2e50890532d3_50", .criminal, "构成犯罪的"⟩
theorem rule_2e50890532d3_50 (x : Evidence) :
    review check_2e50890532d3_50 x = .criminal ↔ supported check_2e50890532d3_50 x :=
  supported_iff check_2e50890532d3_50 x
example : tests check_2e50890532d3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_706c2240a204_36 : Rule := ⟨"706c2240a204_36", .criminal, "构成犯罪的"⟩
theorem rule_706c2240a204_36 (x : Evidence) :
    review check_706c2240a204_36 x = .criminal ↔ supported check_706c2240a204_36 x :=
  supported_iff check_706c2240a204_36 x
example : tests check_706c2240a204_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_706c2240a204_37 : Rule := ⟨"706c2240a204_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_706c2240a204_37 (x : Evidence) :
    review check_706c2240a204_37 x = .follow ↔ supported check_706c2240a204_37 x :=
  supported_iff check_706c2240a204_37 x
example : tests check_706c2240a204_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20d1ccc376ad_42 : Rule := ⟨"20d1ccc376ad_42", .criminal, "构成犯罪的"⟩
theorem rule_20d1ccc376ad_42 (x : Evidence) :
    review check_20d1ccc376ad_42 x = .criminal ↔ supported check_20d1ccc376ad_42 x :=
  supported_iff check_20d1ccc376ad_42 x
example : tests check_20d1ccc376ad_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20d1ccc376ad_45 : Rule := ⟨"20d1ccc376ad_45", .criminal, "构成犯罪的"⟩
theorem rule_20d1ccc376ad_45 (x : Evidence) :
    review check_20d1ccc376ad_45 x = .criminal ↔ supported check_20d1ccc376ad_45 x :=
  supported_iff check_20d1ccc376ad_45 x
example : tests check_20d1ccc376ad_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20d1ccc376ad_46 : Rule := ⟨"20d1ccc376ad_46", .criminal, "构成犯罪的"⟩
theorem rule_20d1ccc376ad_46 (x : Evidence) :
    review check_20d1ccc376ad_46 x = .criminal ↔ supported check_20d1ccc376ad_46 x :=
  supported_iff check_20d1ccc376ad_46 x
example : tests check_20d1ccc376ad_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41179af19f2f_42 : Rule := ⟨"41179af19f2f_42", .criminal, "构成犯罪的"⟩
theorem rule_41179af19f2f_42 (x : Evidence) :
    review check_41179af19f2f_42 x = .criminal ↔ supported check_41179af19f2f_42 x :=
  supported_iff check_41179af19f2f_42 x
example : tests check_41179af19f2f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e342a16ff523_41 : Rule := ⟨"e342a16ff523_41", .criminal, "构成犯罪的"⟩
theorem rule_e342a16ff523_41 (x : Evidence) :
    review check_e342a16ff523_41 x = .criminal ↔ supported check_e342a16ff523_41 x :=
  supported_iff check_e342a16ff523_41 x
example : tests check_e342a16ff523_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2665932de1b0_56 : Rule := ⟨"2665932de1b0_56", .criminal, "构成犯罪的"⟩
theorem rule_2665932de1b0_56 (x : Evidence) :
    review check_2665932de1b0_56 x = .criminal ↔ supported check_2665932de1b0_56 x :=
  supported_iff check_2665932de1b0_56 x
example : tests check_2665932de1b0_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a96037fe70b4_24 : Rule := ⟨"a96037fe70b4_24", .criminal, "构成犯罪的"⟩
theorem rule_a96037fe70b4_24 (x : Evidence) :
    review check_a96037fe70b4_24 x = .criminal ↔ supported check_a96037fe70b4_24 x :=
  supported_iff check_a96037fe70b4_24 x
example : tests check_a96037fe70b4_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a96037fe70b4_25 : Rule := ⟨"a96037fe70b4_25", .criminal, "构成犯罪的"⟩
theorem rule_a96037fe70b4_25 (x : Evidence) :
    review check_a96037fe70b4_25 x = .criminal ↔ supported check_a96037fe70b4_25 x :=
  supported_iff check_a96037fe70b4_25 x
example : tests check_a96037fe70b4_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65ffe5cd980a_37 : Rule := ⟨"65ffe5cd980a_37", .criminal, "构成犯罪的"⟩
theorem rule_65ffe5cd980a_37 (x : Evidence) :
    review check_65ffe5cd980a_37 x = .criminal ↔ supported check_65ffe5cd980a_37 x :=
  supported_iff check_65ffe5cd980a_37 x
example : tests check_65ffe5cd980a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e302e78354fc_49 : Rule := ⟨"e302e78354fc_49", .criminal, "构成犯罪的"⟩
theorem rule_e302e78354fc_49 (x : Evidence) :
    review check_e302e78354fc_49 x = .criminal ↔ supported check_e302e78354fc_49 x :=
  supported_iff check_e302e78354fc_49 x
example : tests check_e302e78354fc_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e302e78354fc_51 : Rule := ⟨"e302e78354fc_51", .criminal, "构成犯罪的"⟩
theorem rule_e302e78354fc_51 (x : Evidence) :
    review check_e302e78354fc_51 x = .criminal ↔ supported check_e302e78354fc_51 x :=
  supported_iff check_e302e78354fc_51 x
example : tests check_e302e78354fc_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_757fea11c5aa_29 : Rule := ⟨"757fea11c5aa_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_757fea11c5aa_29 (x : Evidence) :
    review check_757fea11c5aa_29 x = .follow ↔ supported check_757fea11c5aa_29 x :=
  supported_iff check_757fea11c5aa_29 x
example : tests check_757fea11c5aa_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a9ad7149e42_20 : Rule := ⟨"3a9ad7149e42_20", .criminal, "构成犯罪的"⟩
theorem rule_3a9ad7149e42_20 (x : Evidence) :
    review check_3a9ad7149e42_20 x = .criminal ↔ supported check_3a9ad7149e42_20 x :=
  supported_iff check_3a9ad7149e42_20 x
example : tests check_3a9ad7149e42_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f68e13a011d1_23 : Rule := ⟨"f68e13a011d1_23", .criminal, "构成犯罪的"⟩
theorem rule_f68e13a011d1_23 (x : Evidence) :
    review check_f68e13a011d1_23 x = .criminal ↔ supported check_f68e13a011d1_23 x :=
  supported_iff check_f68e13a011d1_23 x
example : tests check_f68e13a011d1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c08150552c65_40 : Rule := ⟨"c08150552c65_40", .criminal, "构成犯罪的"⟩
theorem rule_c08150552c65_40 (x : Evidence) :
    review check_c08150552c65_40 x = .criminal ↔ supported check_c08150552c65_40 x :=
  supported_iff check_c08150552c65_40 x
example : tests check_c08150552c65_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e4aec44149c_48 : Rule := ⟨"8e4aec44149c_48", .criminal, "构成犯罪的"⟩
theorem rule_8e4aec44149c_48 (x : Evidence) :
    review check_8e4aec44149c_48 x = .criminal ↔ supported check_8e4aec44149c_48 x :=
  supported_iff check_8e4aec44149c_48 x
example : tests check_8e4aec44149c_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e4aec44149c_49 : Rule := ⟨"8e4aec44149c_49", .criminal, "构成犯罪的"⟩
theorem rule_8e4aec44149c_49 (x : Evidence) :
    review check_8e4aec44149c_49 x = .criminal ↔ supported check_8e4aec44149c_49 x :=
  supported_iff check_8e4aec44149c_49 x
example : tests check_8e4aec44149c_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c9f19a6f197_20 : Rule := ⟨"7c9f19a6f197_20", .criminal, "构成犯罪的"⟩
theorem rule_7c9f19a6f197_20 (x : Evidence) :
    review check_7c9f19a6f197_20 x = .criminal ↔ supported check_7c9f19a6f197_20 x :=
  supported_iff check_7c9f19a6f197_20 x
example : tests check_7c9f19a6f197_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc71a3922a2c_62 : Rule := ⟨"cc71a3922a2c_62", .criminal, "构成犯罪的"⟩
theorem rule_cc71a3922a2c_62 (x : Evidence) :
    review check_cc71a3922a2c_62 x = .criminal ↔ supported check_cc71a3922a2c_62 x :=
  supported_iff check_cc71a3922a2c_62 x
example : tests check_cc71a3922a2c_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aebbb4524b01_58 : Rule := ⟨"aebbb4524b01_58", .criminal, "构成犯罪的"⟩
theorem rule_aebbb4524b01_58 (x : Evidence) :
    review check_aebbb4524b01_58 x = .criminal ↔ supported check_aebbb4524b01_58 x :=
  supported_iff check_aebbb4524b01_58 x
example : tests check_aebbb4524b01_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aebbb4524b01_63 : Rule := ⟨"aebbb4524b01_63", .criminal, "构成犯罪的"⟩
theorem rule_aebbb4524b01_63 (x : Evidence) :
    review check_aebbb4524b01_63 x = .criminal ↔ supported check_aebbb4524b01_63 x :=
  supported_iff check_aebbb4524b01_63 x
example : tests check_aebbb4524b01_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bc8565d3c73d_57 : Rule := ⟨"bc8565d3c73d_57", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bc8565d3c73d_57 (x : Evidence) :
    review check_bc8565d3c73d_57 x = .follow ↔ supported check_bc8565d3c73d_57 x :=
  supported_iff check_bc8565d3c73d_57 x
example : tests check_bc8565d3c73d_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc8565d3c73d_61 : Rule := ⟨"bc8565d3c73d_61", .criminal, "构成犯罪的"⟩
theorem rule_bc8565d3c73d_61 (x : Evidence) :
    review check_bc8565d3c73d_61 x = .criminal ↔ supported check_bc8565d3c73d_61 x :=
  supported_iff check_bc8565d3c73d_61 x
example : tests check_bc8565d3c73d_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd4160b97f50_28 : Rule := ⟨"fd4160b97f50_28", .criminal, "构成犯罪的"⟩
theorem rule_fd4160b97f50_28 (x : Evidence) :
    review check_fd4160b97f50_28 x = .criminal ↔ supported check_fd4160b97f50_28 x :=
  supported_iff check_fd4160b97f50_28 x
example : tests check_fd4160b97f50_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1358dffe842e_24 : Rule := ⟨"1358dffe842e_24", .criminal, "构成犯罪的"⟩
theorem rule_1358dffe842e_24 (x : Evidence) :
    review check_1358dffe842e_24 x = .criminal ↔ supported check_1358dffe842e_24 x :=
  supported_iff check_1358dffe842e_24 x
example : tests check_1358dffe842e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1358dffe842e_25 : Rule := ⟨"1358dffe842e_25", .criminal, "构成犯罪的"⟩
theorem rule_1358dffe842e_25 (x : Evidence) :
    review check_1358dffe842e_25 x = .criminal ↔ supported check_1358dffe842e_25 x :=
  supported_iff check_1358dffe842e_25 x
example : tests check_1358dffe842e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1358dffe842e_26 : Rule := ⟨"1358dffe842e_26", .criminal, "构成犯罪的"⟩
theorem rule_1358dffe842e_26 (x : Evidence) :
    review check_1358dffe842e_26 x = .criminal ↔ supported check_1358dffe842e_26 x :=
  supported_iff check_1358dffe842e_26 x
example : tests check_1358dffe842e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb6c914ff5f0_14 : Rule := ⟨"cb6c914ff5f0_14", .criminal, "构成犯罪的"⟩
theorem rule_cb6c914ff5f0_14 (x : Evidence) :
    review check_cb6c914ff5f0_14 x = .criminal ↔ supported check_cb6c914ff5f0_14 x :=
  supported_iff check_cb6c914ff5f0_14 x
example : tests check_cb6c914ff5f0_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb6c914ff5f0_16 : Rule := ⟨"cb6c914ff5f0_16", .criminal, "构成犯罪的"⟩
theorem rule_cb6c914ff5f0_16 (x : Evidence) :
    review check_cb6c914ff5f0_16 x = .criminal ↔ supported check_cb6c914ff5f0_16 x :=
  supported_iff check_cb6c914ff5f0_16 x
example : tests check_cb6c914ff5f0_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2626df5d829c_29 : Rule := ⟨"2626df5d829c_29", .criminal, "构成犯罪的"⟩
theorem rule_2626df5d829c_29 (x : Evidence) :
    review check_2626df5d829c_29 x = .criminal ↔ supported check_2626df5d829c_29 x :=
  supported_iff check_2626df5d829c_29 x
example : tests check_2626df5d829c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2626df5d829c_31 : Rule := ⟨"2626df5d829c_31", .criminal, "构成犯罪的"⟩
theorem rule_2626df5d829c_31 (x : Evidence) :
    review check_2626df5d829c_31 x = .criminal ↔ supported check_2626df5d829c_31 x :=
  supported_iff check_2626df5d829c_31 x
example : tests check_2626df5d829c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98ce71ba8d75_29 : Rule := ⟨"98ce71ba8d75_29", .criminal, "构成犯罪的"⟩
theorem rule_98ce71ba8d75_29 (x : Evidence) :
    review check_98ce71ba8d75_29 x = .criminal ↔ supported check_98ce71ba8d75_29 x :=
  supported_iff check_98ce71ba8d75_29 x
example : tests check_98ce71ba8d75_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98ce71ba8d75_30 : Rule := ⟨"98ce71ba8d75_30", .criminal, "构成犯罪的"⟩
theorem rule_98ce71ba8d75_30 (x : Evidence) :
    review check_98ce71ba8d75_30 x = .criminal ↔ supported check_98ce71ba8d75_30 x :=
  supported_iff check_98ce71ba8d75_30 x
example : tests check_98ce71ba8d75_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
