import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二十三条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_812a4f9f750c_23 : Rule := ⟨"812a4f9f750c_23", .criminal, "构成犯罪的"⟩
theorem rule_812a4f9f750c_23 (x : Evidence) :
    review check_812a4f9f750c_23 x = .criminal ↔ supported check_812a4f9f750c_23 x :=
  supported_iff check_812a4f9f750c_23 x
example : tests check_812a4f9f750c_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_812a4f9f750c_24 : Rule := ⟨"812a4f9f750c_24", .judicial, "构成犯罪的"⟩
theorem rule_812a4f9f750c_24 (x : Evidence) :
    review check_812a4f9f750c_24 x = .judicial ↔ supported check_812a4f9f750c_24 x :=
  supported_iff check_812a4f9f750c_24 x
example : tests check_812a4f9f750c_24 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a52e78b2d8da_22 : Rule := ⟨"a52e78b2d8da_22", .judicial, "构成犯罪的"⟩
theorem rule_a52e78b2d8da_22 (x : Evidence) :
    review check_a52e78b2d8da_22 x = .judicial ↔ supported check_a52e78b2d8da_22 x :=
  supported_iff check_a52e78b2d8da_22 x
example : tests check_a52e78b2d8da_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d04c90d55be5_51 : Rule := ⟨"d04c90d55be5_51", .criminal, "构成犯罪的"⟩
theorem rule_d04c90d55be5_51 (x : Evidence) :
    review check_d04c90d55be5_51 x = .criminal ↔ supported check_d04c90d55be5_51 x :=
  supported_iff check_d04c90d55be5_51 x
example : tests check_d04c90d55be5_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50c38a60dc92_52 : Rule := ⟨"50c38a60dc92_52", .criminal, "构成犯罪的"⟩
theorem rule_50c38a60dc92_52 (x : Evidence) :
    review check_50c38a60dc92_52 x = .criminal ↔ supported check_50c38a60dc92_52 x :=
  supported_iff check_50c38a60dc92_52 x
example : tests check_50c38a60dc92_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50c38a60dc92_53 : Rule := ⟨"50c38a60dc92_53", .criminal, "构成犯罪的"⟩
theorem rule_50c38a60dc92_53 (x : Evidence) :
    review check_50c38a60dc92_53 x = .criminal ↔ supported check_50c38a60dc92_53 x :=
  supported_iff check_50c38a60dc92_53 x
example : tests check_50c38a60dc92_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8abb7fa66e9d_20 : Rule := ⟨"8abb7fa66e9d_20", .criminal, "构成犯罪的"⟩
theorem rule_8abb7fa66e9d_20 (x : Evidence) :
    review check_8abb7fa66e9d_20 x = .criminal ↔ supported check_8abb7fa66e9d_20 x :=
  supported_iff check_8abb7fa66e9d_20 x
example : tests check_8abb7fa66e9d_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4624ad00a18e_55 : Rule := ⟨"4624ad00a18e_55", .criminal, "构成犯罪的"⟩
theorem rule_4624ad00a18e_55 (x : Evidence) :
    review check_4624ad00a18e_55 x = .criminal ↔ supported check_4624ad00a18e_55 x :=
  supported_iff check_4624ad00a18e_55 x
example : tests check_4624ad00a18e_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4624ad00a18e_56 : Rule := ⟨"4624ad00a18e_56", .criminal, "构成犯罪的"⟩
theorem rule_4624ad00a18e_56 (x : Evidence) :
    review check_4624ad00a18e_56 x = .criminal ↔ supported check_4624ad00a18e_56 x :=
  supported_iff check_4624ad00a18e_56 x
example : tests check_4624ad00a18e_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1924b68527be_48 : Rule := ⟨"1924b68527be_48", .criminal, "构成犯罪的"⟩
theorem rule_1924b68527be_48 (x : Evidence) :
    review check_1924b68527be_48 x = .criminal ↔ supported check_1924b68527be_48 x :=
  supported_iff check_1924b68527be_48 x
example : tests check_1924b68527be_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1924b68527be_51 : Rule := ⟨"1924b68527be_51", .criminal, "构成犯罪的"⟩
theorem rule_1924b68527be_51 (x : Evidence) :
    review check_1924b68527be_51 x = .criminal ↔ supported check_1924b68527be_51 x :=
  supported_iff check_1924b68527be_51 x
example : tests check_1924b68527be_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1924b68527be_52 : Rule := ⟨"1924b68527be_52", .criminal, "构成犯罪的"⟩
theorem rule_1924b68527be_52 (x : Evidence) :
    review check_1924b68527be_52 x = .criminal ↔ supported check_1924b68527be_52 x :=
  supported_iff check_1924b68527be_52 x
example : tests check_1924b68527be_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46c110c3a547_54 : Rule := ⟨"46c110c3a547_54", .criminal, "构成犯罪的"⟩
theorem rule_46c110c3a547_54 (x : Evidence) :
    review check_46c110c3a547_54 x = .criminal ↔ supported check_46c110c3a547_54 x :=
  supported_iff check_46c110c3a547_54 x
example : tests check_46c110c3a547_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a7bb120f123_72 : Rule := ⟨"7a7bb120f123_72", .criminal, "构成犯罪的"⟩
theorem rule_7a7bb120f123_72 (x : Evidence) :
    review check_7a7bb120f123_72 x = .criminal ↔ supported check_7a7bb120f123_72 x :=
  supported_iff check_7a7bb120f123_72 x
example : tests check_7a7bb120f123_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b8e5a0b6768_73 : Rule := ⟨"7b8e5a0b6768_73", .criminal, "构成犯罪的"⟩
theorem rule_7b8e5a0b6768_73 (x : Evidence) :
    review check_7b8e5a0b6768_73 x = .criminal ↔ supported check_7b8e5a0b6768_73 x :=
  supported_iff check_7b8e5a0b6768_73 x
example : tests check_7b8e5a0b6768_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5659c0141131_58 : Rule := ⟨"5659c0141131_58", .criminal, "构成犯罪的"⟩
theorem rule_5659c0141131_58 (x : Evidence) :
    review check_5659c0141131_58 x = .criminal ↔ supported check_5659c0141131_58 x :=
  supported_iff check_5659c0141131_58 x
example : tests check_5659c0141131_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5659c0141131_60 : Rule := ⟨"5659c0141131_60", .criminal, "构成犯罪的"⟩
theorem rule_5659c0141131_60 (x : Evidence) :
    review check_5659c0141131_60 x = .criminal ↔ supported check_5659c0141131_60 x :=
  supported_iff check_5659c0141131_60 x
example : tests check_5659c0141131_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5659c0141131_61 : Rule := ⟨"5659c0141131_61", .criminal, "构成犯罪的"⟩
theorem rule_5659c0141131_61 (x : Evidence) :
    review check_5659c0141131_61 x = .criminal ↔ supported check_5659c0141131_61 x :=
  supported_iff check_5659c0141131_61 x
example : tests check_5659c0141131_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2bc483dbde76_37 : Rule := ⟨"2bc483dbde76_37", .criminal, "构成犯罪的"⟩
theorem rule_2bc483dbde76_37 (x : Evidence) :
    review check_2bc483dbde76_37 x = .criminal ↔ supported check_2bc483dbde76_37 x :=
  supported_iff check_2bc483dbde76_37 x
example : tests check_2bc483dbde76_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60469e0e59da_47 : Rule := ⟨"60469e0e59da_47", .criminal, "构成犯罪的"⟩
theorem rule_60469e0e59da_47 (x : Evidence) :
    review check_60469e0e59da_47 x = .criminal ↔ supported check_60469e0e59da_47 x :=
  supported_iff check_60469e0e59da_47 x
example : tests check_60469e0e59da_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60469e0e59da_49 : Rule := ⟨"60469e0e59da_49", .criminal, "构成犯罪的"⟩
theorem rule_60469e0e59da_49 (x : Evidence) :
    review check_60469e0e59da_49 x = .criminal ↔ supported check_60469e0e59da_49 x :=
  supported_iff check_60469e0e59da_49 x
example : tests check_60469e0e59da_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60469e0e59da_50 : Rule := ⟨"60469e0e59da_50", .criminal, "构成犯罪的"⟩
theorem rule_60469e0e59da_50 (x : Evidence) :
    review check_60469e0e59da_50 x = .criminal ↔ supported check_60469e0e59da_50 x :=
  supported_iff check_60469e0e59da_50 x
example : tests check_60469e0e59da_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60469e0e59da_51 : Rule := ⟨"60469e0e59da_51", .criminal, "构成犯罪的"⟩
theorem rule_60469e0e59da_51 (x : Evidence) :
    review check_60469e0e59da_51 x = .criminal ↔ supported check_60469e0e59da_51 x :=
  supported_iff check_60469e0e59da_51 x
example : tests check_60469e0e59da_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0499cfb75e65_44 : Rule := ⟨"0499cfb75e65_44", .criminal, "构成犯罪的"⟩
theorem rule_0499cfb75e65_44 (x : Evidence) :
    review check_0499cfb75e65_44 x = .criminal ↔ supported check_0499cfb75e65_44 x :=
  supported_iff check_0499cfb75e65_44 x
example : tests check_0499cfb75e65_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0499cfb75e65_45 : Rule := ⟨"0499cfb75e65_45", .criminal, "构成犯罪的"⟩
theorem rule_0499cfb75e65_45 (x : Evidence) :
    review check_0499cfb75e65_45 x = .criminal ↔ supported check_0499cfb75e65_45 x :=
  supported_iff check_0499cfb75e65_45 x
example : tests check_0499cfb75e65_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_4837add5bd72_39 : Rule := ⟨"4837add5bd72_39", .judicial, "构成犯罪的"⟩
theorem rule_4837add5bd72_39 (x : Evidence) :
    review check_4837add5bd72_39 x = .judicial ↔ supported check_4837add5bd72_39 x :=
  supported_iff check_4837add5bd72_39 x
example : tests check_4837add5bd72_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83574a9fca6b_32 : Rule := ⟨"83574a9fca6b_32", .criminal, "构成犯罪的"⟩
theorem rule_83574a9fca6b_32 (x : Evidence) :
    review check_83574a9fca6b_32 x = .criminal ↔ supported check_83574a9fca6b_32 x :=
  supported_iff check_83574a9fca6b_32 x
example : tests check_83574a9fca6b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d8c3a79e706_51 : Rule := ⟨"3d8c3a79e706_51", .criminal, "构成犯罪的"⟩
theorem rule_3d8c3a79e706_51 (x : Evidence) :
    review check_3d8c3a79e706_51 x = .criminal ↔ supported check_3d8c3a79e706_51 x :=
  supported_iff check_3d8c3a79e706_51 x
example : tests check_3d8c3a79e706_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c585ace03d55_52 : Rule := ⟨"c585ace03d55_52", .criminal, "构成犯罪的"⟩
theorem rule_c585ace03d55_52 (x : Evidence) :
    review check_c585ace03d55_52 x = .criminal ↔ supported check_c585ace03d55_52 x :=
  supported_iff check_c585ace03d55_52 x
example : tests check_c585ace03d55_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d09ea93f6dae_43 : Rule := ⟨"d09ea93f6dae_43", .criminal, "构成犯罪的"⟩
theorem rule_d09ea93f6dae_43 (x : Evidence) :
    review check_d09ea93f6dae_43 x = .criminal ↔ supported check_d09ea93f6dae_43 x :=
  supported_iff check_d09ea93f6dae_43 x
example : tests check_d09ea93f6dae_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d09ea93f6dae_45 : Rule := ⟨"d09ea93f6dae_45", .criminal, "构成犯罪的"⟩
theorem rule_d09ea93f6dae_45 (x : Evidence) :
    review check_d09ea93f6dae_45 x = .criminal ↔ supported check_d09ea93f6dae_45 x :=
  supported_iff check_d09ea93f6dae_45 x
example : tests check_d09ea93f6dae_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_d7341324dec9_41 : Rule := ⟨"d7341324dec9_41", .criminal, "构成犯罪的"⟩
theorem rule_d7341324dec9_41 (x : Evidence) :
    review check_d7341324dec9_41 x = .criminal ↔ supported check_d7341324dec9_41 x :=
  supported_iff check_d7341324dec9_41 x
example : tests check_d7341324dec9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7341324dec9_42 : Rule := ⟨"d7341324dec9_42", .criminal, "构成犯罪的"⟩
theorem rule_d7341324dec9_42 (x : Evidence) :
    review check_d7341324dec9_42 x = .criminal ↔ supported check_d7341324dec9_42 x :=
  supported_iff check_d7341324dec9_42 x
example : tests check_d7341324dec9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第三十条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_f912aa76fab2_30 : Rule := ⟨"f912aa76fab2_30", .judicial, "构成犯罪的"⟩
theorem rule_f912aa76fab2_30 (x : Evidence) :
    review check_f912aa76fab2_30 x = .judicial ↔ supported check_f912aa76fab2_30 x :=
  supported_iff check_f912aa76fab2_30 x
example : tests check_f912aa76fab2_30 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_f912aa76fab2_32 : Rule := ⟨"f912aa76fab2_32", .judicial, "构成犯罪的"⟩
theorem rule_f912aa76fab2_32 (x : Evidence) :
    review check_f912aa76fab2_32 x = .judicial ↔ supported check_f912aa76fab2_32 x :=
  supported_iff check_f912aa76fab2_32 x
example : tests check_f912aa76fab2_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_818527fe48c0_58 : Rule := ⟨"818527fe48c0_58", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_818527fe48c0_58 (x : Evidence) :
    review check_818527fe48c0_58 x = .follow ↔ supported check_818527fe48c0_58 x :=
  supported_iff check_818527fe48c0_58 x
example : tests check_818527fe48c0_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定；
法律行政法规转致
-/
def check_3654ed5b08b4_40 : Rule := ⟨"3654ed5b08b4_40", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_3654ed5b08b4_40 (x : Evidence) :
    review check_3654ed5b08b4_40 x = .follow ↔ supported check_3654ed5b08b4_40 x :=
  supported_iff check_3654ed5b08b4_40 x
example : tests check_3654ed5b08b4_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e23d8a78fae_42 : Rule := ⟨"3e23d8a78fae_42", .criminal, "构成犯罪的"⟩
theorem rule_3e23d8a78fae_42 (x : Evidence) :
    review check_3e23d8a78fae_42 x = .criminal ↔ supported check_3e23d8a78fae_42 x :=
  supported_iff check_3e23d8a78fae_42 x
example : tests check_3e23d8a78fae_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d8205710ad5_49 : Rule := ⟨"2d8205710ad5_49", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_2d8205710ad5_49 (x : Evidence) :
    review check_2d8205710ad5_49 x = .criminal ↔ supported check_2d8205710ad5_49 x :=
  supported_iff check_2d8205710ad5_49 x
example : tests check_2d8205710ad5_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e8b5130c80e_38 : Rule := ⟨"1e8b5130c80e_38", .criminal, "构成犯罪的"⟩
theorem rule_1e8b5130c80e_38 (x : Evidence) :
    review check_1e8b5130c80e_38 x = .criminal ↔ supported check_1e8b5130c80e_38 x :=
  supported_iff check_1e8b5130c80e_38 x
example : tests check_1e8b5130c80e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_fc175734a1ee_78 : Rule := ⟨"fc175734a1ee_78", .criminal, "构成犯罪的"⟩
theorem rule_fc175734a1ee_78 (x : Evidence) :
    review check_fc175734a1ee_78 x = .criminal ↔ supported check_fc175734a1ee_78 x :=
  supported_iff check_fc175734a1ee_78 x
example : tests check_fc175734a1ee_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c433f1e91c9_34 : Rule := ⟨"3c433f1e91c9_34", .criminal, "构成犯罪的"⟩
theorem rule_3c433f1e91c9_34 (x : Evidence) :
    review check_3c433f1e91c9_34 x = .criminal ↔ supported check_3c433f1e91c9_34 x :=
  supported_iff check_3c433f1e91c9_34 x
example : tests check_3c433f1e91c9_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38d11e89674b_48 : Rule := ⟨"38d11e89674b_48", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_38d11e89674b_48 (x : Evidence) :
    review check_38d11e89674b_48 x = .criminal ↔ supported check_38d11e89674b_48 x :=
  supported_iff check_38d11e89674b_48 x
example : tests check_38d11e89674b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_7e9aa5386f95_35 : Rule := ⟨"7e9aa5386f95_35", .regulations, "法律、法规另有规定的"⟩
theorem rule_7e9aa5386f95_35 (x : Evidence) :
    review check_7e9aa5386f95_35 x = .follow ↔ supported check_7e9aa5386f95_35 x :=
  supported_iff check_7e9aa5386f95_35 x
example : tests check_7e9aa5386f95_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_7e9aa5386f95_55 : Rule := ⟨"7e9aa5386f95_55", .criminal, "构成犯罪的"⟩
theorem rule_7e9aa5386f95_55 (x : Evidence) :
    review check_7e9aa5386f95_55 x = .criminal ↔ supported check_7e9aa5386f95_55 x :=
  supported_iff check_7e9aa5386f95_55 x
example : tests check_7e9aa5386f95_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ca52f429a69_45 : Rule := ⟨"0ca52f429a69_45", .criminal, "构成犯罪的"⟩
theorem rule_0ca52f429a69_45 (x : Evidence) :
    review check_0ca52f429a69_45 x = .criminal ↔ supported check_0ca52f429a69_45 x :=
  supported_iff check_0ca52f429a69_45 x
example : tests check_0ca52f429a69_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa9cb7ce2361_54 : Rule := ⟨"fa9cb7ce2361_54", .criminal, "构成犯罪的"⟩
theorem rule_fa9cb7ce2361_54 (x : Evidence) :
    review check_fa9cb7ce2361_54 x = .criminal ↔ supported check_fa9cb7ce2361_54 x :=
  supported_iff check_fa9cb7ce2361_54 x
example : tests check_fa9cb7ce2361_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60fdad97aa85_39 : Rule := ⟨"60fdad97aa85_39", .criminal, "构成犯罪的"⟩
theorem rule_60fdad97aa85_39 (x : Evidence) :
    review check_60fdad97aa85_39 x = .criminal ↔ supported check_60fdad97aa85_39 x :=
  supported_iff check_60fdad97aa85_39 x
example : tests check_60fdad97aa85_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ad0fbf75278_32 : Rule := ⟨"1ad0fbf75278_32", .criminal, "构成犯罪的"⟩
theorem rule_1ad0fbf75278_32 (x : Evidence) :
    review check_1ad0fbf75278_32 x = .criminal ↔ supported check_1ad0fbf75278_32 x :=
  supported_iff check_1ad0fbf75278_32 x
example : tests check_1ad0fbf75278_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ad0fbf75278_35 : Rule := ⟨"1ad0fbf75278_35", .criminal, "构成犯罪的"⟩
theorem rule_1ad0fbf75278_35 (x : Evidence) :
    review check_1ad0fbf75278_35 x = .criminal ↔ supported check_1ad0fbf75278_35 x :=
  supported_iff check_1ad0fbf75278_35 x
example : tests check_1ad0fbf75278_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ff4c66268bc_38 : Rule := ⟨"1ff4c66268bc_38", .criminal, "构成犯罪的"⟩
theorem rule_1ff4c66268bc_38 (x : Evidence) :
    review check_1ff4c66268bc_38 x = .criminal ↔ supported check_1ff4c66268bc_38 x :=
  supported_iff check_1ff4c66268bc_38 x
example : tests check_1ff4c66268bc_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第四十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f642563e0525_40 : Rule := ⟨"f642563e0525_40", .judicial, "构成犯罪的"⟩
theorem rule_f642563e0525_40 (x : Evidence) :
    review check_f642563e0525_40 x = .judicial ↔ supported check_f642563e0525_40 x :=
  supported_iff check_f642563e0525_40 x
example : tests check_f642563e0525_40 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f642563e0525_43 : Rule := ⟨"f642563e0525_43", .criminal, "构成犯罪的"⟩
theorem rule_f642563e0525_43 (x : Evidence) :
    review check_f642563e0525_43 x = .criminal ↔ supported check_f642563e0525_43 x :=
  supported_iff check_f642563e0525_43 x
example : tests check_f642563e0525_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76896c41a232_27 : Rule := ⟨"76896c41a232_27", .criminal, "构成犯罪的"⟩
theorem rule_76896c41a232_27 (x : Evidence) :
    review check_76896c41a232_27 x = .criminal ↔ supported check_76896c41a232_27 x :=
  supported_iff check_76896c41a232_27 x
example : tests check_76896c41a232_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76896c41a232_28 : Rule := ⟨"76896c41a232_28", .criminal, "构成犯罪的"⟩
theorem rule_76896c41a232_28 (x : Evidence) :
    review check_76896c41a232_28 x = .criminal ↔ supported check_76896c41a232_28 x :=
  supported_iff check_76896c41a232_28 x
example : tests check_76896c41a232_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76896c41a232_31 : Rule := ⟨"76896c41a232_31", .criminal, "构成犯罪的"⟩
theorem rule_76896c41a232_31 (x : Evidence) :
    review check_76896c41a232_31 x = .criminal ↔ supported check_76896c41a232_31 x :=
  supported_iff check_76896c41a232_31 x
example : tests check_76896c41a232_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第三十三条（节选）　违反本办法规定的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_beb67fa0e75a_33 : Rule := ⟨"beb67fa0e75a_33", .administrative, "违反本办法规定的行为，法律、行政法规已有规定的"⟩
theorem rule_beb67fa0e75a_33 (x : Evidence) :
    review check_beb67fa0e75a_33 x = .follow ↔ supported check_beb67fa0e75a_33 x :=
  supported_iff check_beb67fa0e75a_33 x
example : tests check_beb67fa0e75a_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68763c07e918_28 : Rule := ⟨"68763c07e918_28", .criminal, "构成犯罪的"⟩
theorem rule_68763c07e918_28 (x : Evidence) :
    review check_68763c07e918_28 x = .criminal ↔ supported check_68763c07e918_28 x :=
  supported_iff check_68763c07e918_28 x
example : tests check_68763c07e918_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35b941641280_53 : Rule := ⟨"35b941641280_53", .criminal, "构成犯罪的"⟩
theorem rule_35b941641280_53 (x : Evidence) :
    review check_35b941641280_53 x = .criminal ↔ supported check_35b941641280_53 x :=
  supported_iff check_35b941641280_53 x
example : tests check_35b941641280_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_6af593f55ae3_29 : Rule := ⟨"6af593f55ae3_29", .judicial, "构成犯罪的"⟩
theorem rule_6af593f55ae3_29 (x : Evidence) :
    review check_6af593f55ae3_29 x = .judicial ↔ supported check_6af593f55ae3_29 x :=
  supported_iff check_6af593f55ae3_29 x
example : tests check_6af593f55ae3_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_bc76a49b776c_25 : Rule := ⟨"bc76a49b776c_25", .judicial, "构成犯罪的"⟩
theorem rule_bc76a49b776c_25 (x : Evidence) :
    review check_bc76a49b776c_25 x = .judicial ↔ supported check_bc76a49b776c_25 x :=
  supported_iff check_bc76a49b776c_25 x
example : tests check_bc76a49b776c_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_bc76a49b776c_28 : Rule := ⟨"bc76a49b776c_28", .judicial, "构成犯罪的"⟩
theorem rule_bc76a49b776c_28 (x : Evidence) :
    review check_bc76a49b776c_28 x = .judicial ↔ supported check_bc76a49b776c_28 x :=
  supported_iff check_bc76a49b776c_28 x
example : tests check_bc76a49b776c_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_bc76a49b776c_29 : Rule := ⟨"bc76a49b776c_29", .judicial, "构成犯罪的"⟩
theorem rule_bc76a49b776c_29 (x : Evidence) :
    review check_bc76a49b776c_29 x = .judicial ↔ supported check_bc76a49b776c_29 x :=
  supported_iff check_bc76a49b776c_29 x
example : tests check_bc76a49b776c_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_510bd08061f5_37 : Rule := ⟨"510bd08061f5_37", .judicial, "构成犯罪的"⟩
theorem rule_510bd08061f5_37 (x : Evidence) :
    review check_510bd08061f5_37 x = .judicial ↔ supported check_510bd08061f5_37 x :=
  supported_iff check_510bd08061f5_37 x
example : tests check_510bd08061f5_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_79b0a8d5c013_36 : Rule := ⟨"79b0a8d5c013_36", .judicial, "构成犯罪的"⟩
theorem rule_79b0a8d5c013_36 (x : Evidence) :
    review check_79b0a8d5c013_36 x = .judicial ↔ supported check_79b0a8d5c013_36 x :=
  supported_iff check_79b0a8d5c013_36 x
example : tests check_79b0a8d5c013_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7d5f7ad694b_45 : Rule := ⟨"f7d5f7ad694b_45", .criminal, "构成犯罪的"⟩
theorem rule_f7d5f7ad694b_45 (x : Evidence) :
    review check_f7d5f7ad694b_45 x = .criminal ↔ supported check_f7d5f7ad694b_45 x :=
  supported_iff check_f7d5f7ad694b_45 x
example : tests check_f7d5f7ad694b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d42be48565b9_32 : Rule := ⟨"d42be48565b9_32", .criminal, "构成犯罪的"⟩
theorem rule_d42be48565b9_32 (x : Evidence) :
    review check_d42be48565b9_32 x = .criminal ↔ supported check_d42be48565b9_32 x :=
  supported_iff check_d42be48565b9_32 x
example : tests check_d42be48565b9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19385eb33238_46 : Rule := ⟨"19385eb33238_46", .criminal, "构成犯罪的"⟩
theorem rule_19385eb33238_46 (x : Evidence) :
    review check_19385eb33238_46 x = .criminal ↔ supported check_19385eb33238_46 x :=
  supported_iff check_19385eb33238_46 x
example : tests check_19385eb33238_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19385eb33238_47 : Rule := ⟨"19385eb33238_47", .criminal, "构成犯罪的"⟩
theorem rule_19385eb33238_47 (x : Evidence) :
    review check_19385eb33238_47 x = .criminal ↔ supported check_19385eb33238_47 x :=
  supported_iff check_19385eb33238_47 x
example : tests check_19385eb33238_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bed2be018281_36 : Rule := ⟨"bed2be018281_36", .criminal, "构成犯罪的"⟩
theorem rule_bed2be018281_36 (x : Evidence) :
    review check_bed2be018281_36 x = .criminal ↔ supported check_bed2be018281_36 x :=
  supported_iff check_bed2be018281_36 x
example : tests check_bed2be018281_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bed2be018281_37 : Rule := ⟨"bed2be018281_37", .criminal, "构成犯罪的"⟩
theorem rule_bed2be018281_37 (x : Evidence) :
    review check_bed2be018281_37 x = .criminal ↔ supported check_bed2be018281_37 x :=
  supported_iff check_bed2be018281_37 x
example : tests check_bed2be018281_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49e360636412_60 : Rule := ⟨"49e360636412_60", .criminal, "构成犯罪的"⟩
theorem rule_49e360636412_60 (x : Evidence) :
    review check_49e360636412_60 x = .criminal ↔ supported check_49e360636412_60 x :=
  supported_iff check_49e360636412_60 x
example : tests check_49e360636412_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第四十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab302f4a14e9_41 : Rule := ⟨"ab302f4a14e9_41", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_ab302f4a14e9_41 (x : Evidence) :
    review check_ab302f4a14e9_41 x = .criminal ↔ supported check_ab302f4a14e9_41 x :=
  supported_iff check_ab302f4a14e9_41 x
example : tests check_ab302f4a14e9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba6f621dd53e_53 : Rule := ⟨"ba6f621dd53e_53", .criminal, "构成犯罪的"⟩
theorem rule_ba6f621dd53e_53 (x : Evidence) :
    review check_ba6f621dd53e_53 x = .criminal ↔ supported check_ba6f621dd53e_53 x :=
  supported_iff check_ba6f621dd53e_53 x
example : tests check_ba6f621dd53e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba6f621dd53e_55 : Rule := ⟨"ba6f621dd53e_55", .criminal, "构成犯罪的"⟩
theorem rule_ba6f621dd53e_55 (x : Evidence) :
    review check_ba6f621dd53e_55 x = .criminal ↔ supported check_ba6f621dd53e_55 x :=
  supported_iff check_ba6f621dd53e_55 x
example : tests check_ba6f621dd53e_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ef929c25537b_35 : Rule := ⟨"ef929c25537b_35", .judicial, "构成犯罪的"⟩
theorem rule_ef929c25537b_35 (x : Evidence) :
    review check_ef929c25537b_35 x = .judicial ↔ supported check_ef929c25537b_35 x :=
  supported_iff check_ef929c25537b_35 x
example : tests check_ef929c25537b_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ef929c25537b_39 : Rule := ⟨"ef929c25537b_39", .judicial, "构成犯罪的"⟩
theorem rule_ef929c25537b_39 (x : Evidence) :
    review check_ef929c25537b_39 x = .judicial ↔ supported check_ef929c25537b_39 x :=
  supported_iff check_ef929c25537b_39 x
example : tests check_ef929c25537b_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91b31d7a41ce_42 : Rule := ⟨"91b31d7a41ce_42", .criminal, "构成犯罪的"⟩
theorem rule_91b31d7a41ce_42 (x : Evidence) :
    review check_91b31d7a41ce_42 x = .criminal ↔ supported check_91b31d7a41ce_42 x :=
  supported_iff check_91b31d7a41ce_42 x
example : tests check_91b31d7a41ce_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第七十二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_18a634f3a76b_72 : Rule := ⟨"18a634f3a76b_72", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_18a634f3a76b_72 (x : Evidence) :
    review check_18a634f3a76b_72 x = .follow ↔ supported check_18a634f3a76b_72 x :=
  supported_iff check_18a634f3a76b_72 x
example : tests check_18a634f3a76b_72 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_948b9a0cbd3d_25 : Rule := ⟨"948b9a0cbd3d_25", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_948b9a0cbd3d_25 (x : Evidence) :
    review check_948b9a0cbd3d_25 x = .follow ↔ supported check_948b9a0cbd3d_25 x :=
  supported_iff check_948b9a0cbd3d_25 x
example : tests check_948b9a0cbd3d_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_090c60e210c8_63 : Rule := ⟨"090c60e210c8_63", .criminal, "构成犯罪的"⟩
theorem rule_090c60e210c8_63 (x : Evidence) :
    review check_090c60e210c8_63 x = .criminal ↔ supported check_090c60e210c8_63 x :=
  supported_iff check_090c60e210c8_63 x
example : tests check_090c60e210c8_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a85a2dc4d327_34 : Rule := ⟨"a85a2dc4d327_34", .criminal, "构成犯罪的"⟩
theorem rule_a85a2dc4d327_34 (x : Evidence) :
    review check_a85a2dc4d327_34 x = .criminal ↔ supported check_a85a2dc4d327_34 x :=
  supported_iff check_a85a2dc4d327_34 x
example : tests check_a85a2dc4d327_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_b768892dad70_30 : Rule := ⟨"b768892dad70_30", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_b768892dad70_30 (x : Evidence) :
    review check_b768892dad70_30 x = .follow ↔ supported check_b768892dad70_30 x :=
  supported_iff check_b768892dad70_30 x
example : tests check_b768892dad70_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b768892dad70_42 : Rule := ⟨"b768892dad70_42", .criminal, "构成犯罪的"⟩
theorem rule_b768892dad70_42 (x : Evidence) :
    review check_b768892dad70_42 x = .criminal ↔ supported check_b768892dad70_42 x :=
  supported_iff check_b768892dad70_42 x
example : tests check_b768892dad70_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b04da6b8ebff_46 : Rule := ⟨"b04da6b8ebff_46", .criminal, "构成犯罪的"⟩
theorem rule_b04da6b8ebff_46 (x : Evidence) :
    review check_b04da6b8ebff_46 x = .criminal ↔ supported check_b04da6b8ebff_46 x :=
  supported_iff check_b04da6b8ebff_46 x
example : tests check_b04da6b8ebff_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b04da6b8ebff_50 : Rule := ⟨"b04da6b8ebff_50", .criminal, "构成犯罪的"⟩
theorem rule_b04da6b8ebff_50 (x : Evidence) :
    review check_b04da6b8ebff_50 x = .criminal ↔ supported check_b04da6b8ebff_50 x :=
  supported_iff check_b04da6b8ebff_50 x
example : tests check_b04da6b8ebff_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e9cd50e8c94a_2 : Rule := ⟨"e9cd50e8c94a_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e9cd50e8c94a_2 (x : Evidence) :
    review check_e9cd50e8c94a_2 x = .follow ↔ supported check_e9cd50e8c94a_2 x :=
  supported_iff check_e9cd50e8c94a_2 x
example : tests check_e9cd50e8c94a_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e9cd50e8c94a_58 : Rule := ⟨"e9cd50e8c94a_58", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e9cd50e8c94a_58 (x : Evidence) :
    review check_e9cd50e8c94a_58 x = .follow ↔ supported check_e9cd50e8c94a_58 x :=
  supported_iff check_e9cd50e8c94a_58 x
example : tests check_e9cd50e8c94a_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9cd50e8c94a_61 : Rule := ⟨"e9cd50e8c94a_61", .criminal, "构成犯罪的"⟩
theorem rule_e9cd50e8c94a_61 (x : Evidence) :
    review check_e9cd50e8c94a_61 x = .criminal ↔ supported check_e9cd50e8c94a_61 x :=
  supported_iff check_e9cd50e8c94a_61 x
example : tests check_e9cd50e8c94a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9cd50e8c94a_65 : Rule := ⟨"e9cd50e8c94a_65", .criminal, "构成犯罪的"⟩
theorem rule_e9cd50e8c94a_65 (x : Evidence) :
    review check_e9cd50e8c94a_65 x = .criminal ↔ supported check_e9cd50e8c94a_65 x :=
  supported_iff check_e9cd50e8c94a_65 x
example : tests check_e9cd50e8c94a_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9cd50e8c94a_69 : Rule := ⟨"e9cd50e8c94a_69", .criminal, "构成犯罪的"⟩
theorem rule_e9cd50e8c94a_69 (x : Evidence) :
    review check_e9cd50e8c94a_69 x = .criminal ↔ supported check_e9cd50e8c94a_69 x :=
  supported_iff check_e9cd50e8c94a_69 x
example : tests check_e9cd50e8c94a_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十八条（节选）　违反本条例的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_25a3e998ed82_58 : Rule := ⟨"25a3e998ed82_58", .administrative, "违反本条例的行为，法律、行政法规有处罚规定的"⟩
theorem rule_25a3e998ed82_58 (x : Evidence) :
    review check_25a3e998ed82_58 x = .follow ↔ supported check_25a3e998ed82_58 x :=
  supported_iff check_25a3e998ed82_58 x
example : tests check_25a3e998ed82_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25a3e998ed82_64 : Rule := ⟨"25a3e998ed82_64", .criminal, "构成犯罪的"⟩
theorem rule_25a3e998ed82_64 (x : Evidence) :
    review check_25a3e998ed82_64 x = .criminal ↔ supported check_25a3e998ed82_64 x :=
  supported_iff check_25a3e998ed82_64 x
example : tests check_25a3e998ed82_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9211ee88d043_36 : Rule := ⟨"9211ee88d043_36", .criminal, "构成犯罪的"⟩
theorem rule_9211ee88d043_36 (x : Evidence) :
    review check_9211ee88d043_36 x = .criminal ↔ supported check_9211ee88d043_36 x :=
  supported_iff check_9211ee88d043_36 x
example : tests check_9211ee88d043_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98bb4f2a7df6_123 : Rule := ⟨"98bb4f2a7df6_123", .criminal, "构成犯罪的"⟩
theorem rule_98bb4f2a7df6_123 (x : Evidence) :
    review check_98bb4f2a7df6_123 x = .criminal ↔ supported check_98bb4f2a7df6_123 x :=
  supported_iff check_98bb4f2a7df6_123 x
example : tests check_98bb4f2a7df6_123 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_470db5baf8b0_23 : Rule := ⟨"470db5baf8b0_23", .criminal, "构成犯罪的"⟩
theorem rule_470db5baf8b0_23 (x : Evidence) :
    review check_470db5baf8b0_23 x = .criminal ↔ supported check_470db5baf8b0_23 x :=
  supported_iff check_470db5baf8b0_23 x
example : tests check_470db5baf8b0_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e8d0998cc9fc_74 : Rule := ⟨"e8d0998cc9fc_74", .criminal, "构成犯罪的"⟩
theorem rule_e8d0998cc9fc_74 (x : Evidence) :
    review check_e8d0998cc9fc_74 x = .criminal ↔ supported check_e8d0998cc9fc_74 x :=
  supported_iff check_e8d0998cc9fc_74 x
example : tests check_e8d0998cc9fc_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十五条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_14d6367da2ce_55 : Rule := ⟨"14d6367da2ce_55", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_14d6367da2ce_55 (x : Evidence) :
    review check_14d6367da2ce_55 x = .judicial ↔ supported check_14d6367da2ce_55 x :=
  supported_iff check_14d6367da2ce_55 x
example : tests check_14d6367da2ce_55 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60f8bc77ca1d_22 : Rule := ⟨"60f8bc77ca1d_22", .criminal, "构成犯罪的"⟩
theorem rule_60f8bc77ca1d_22 (x : Evidence) :
    review check_60f8bc77ca1d_22 x = .criminal ↔ supported check_60f8bc77ca1d_22 x :=
  supported_iff check_60f8bc77ca1d_22 x
example : tests check_60f8bc77ca1d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十五条（节选）　违反本条例的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d544f69c1a05_35 : Rule := ⟨"d544f69c1a05_35", .administrative, "违反本条例的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d544f69c1a05_35 (x : Evidence) :
    review check_d544f69c1a05_35 x = .follow ↔ supported check_d544f69c1a05_35 x :=
  supported_iff check_d544f69c1a05_35 x
example : tests check_d544f69c1a05_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48e77c1b2f4f_47 : Rule := ⟨"48e77c1b2f4f_47", .criminal, "构成犯罪的"⟩
theorem rule_48e77c1b2f4f_47 (x : Evidence) :
    review check_48e77c1b2f4f_47 x = .criminal ↔ supported check_48e77c1b2f4f_47 x :=
  supported_iff check_48e77c1b2f4f_47 x
example : tests check_48e77c1b2f4f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72d025b3457e_52 : Rule := ⟨"72d025b3457e_52", .criminal, "构成犯罪的"⟩
theorem rule_72d025b3457e_52 (x : Evidence) :
    review check_72d025b3457e_52 x = .criminal ↔ supported check_72d025b3457e_52 x :=
  supported_iff check_72d025b3457e_52 x
example : tests check_72d025b3457e_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72d025b3457e_53 : Rule := ⟨"72d025b3457e_53", .criminal, "构成犯罪的"⟩
theorem rule_72d025b3457e_53 (x : Evidence) :
    review check_72d025b3457e_53 x = .criminal ↔ supported check_72d025b3457e_53 x :=
  supported_iff check_72d025b3457e_53 x
example : tests check_72d025b3457e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72d025b3457e_54 : Rule := ⟨"72d025b3457e_54", .criminal, "构成犯罪的"⟩
theorem rule_72d025b3457e_54 (x : Evidence) :
    review check_72d025b3457e_54 x = .criminal ↔ supported check_72d025b3457e_54 x :=
  supported_iff check_72d025b3457e_54 x
example : tests check_72d025b3457e_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b0296096f321_26 : Rule := ⟨"b0296096f321_26", .regulations, "法律、法规另有规定的"⟩
theorem rule_b0296096f321_26 (x : Evidence) :
    review check_b0296096f321_26 x = .follow ↔ supported check_b0296096f321_26 x :=
  supported_iff check_b0296096f321_26 x
example : tests check_b0296096f321_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d0bac280339_35 : Rule := ⟨"7d0bac280339_35", .criminal, "构成犯罪的"⟩
theorem rule_7d0bac280339_35 (x : Evidence) :
    review check_7d0bac280339_35 x = .criminal ↔ supported check_7d0bac280339_35 x :=
  supported_iff check_7d0bac280339_35 x
example : tests check_7d0bac280339_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f4c0d6af6ef0_47 : Rule := ⟨"f4c0d6af6ef0_47", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f4c0d6af6ef0_47 (x : Evidence) :
    review check_f4c0d6af6ef0_47 x = .follow ↔ supported check_f4c0d6af6ef0_47 x :=
  supported_iff check_f4c0d6af6ef0_47 x
example : tests check_f4c0d6af6ef0_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4c0d6af6ef0_54 : Rule := ⟨"f4c0d6af6ef0_54", .criminal, "构成犯罪的"⟩
theorem rule_f4c0d6af6ef0_54 (x : Evidence) :
    review check_f4c0d6af6ef0_54 x = .criminal ↔ supported check_f4c0d6af6ef0_54 x :=
  supported_iff check_f4c0d6af6ef0_54 x
example : tests check_f4c0d6af6ef0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d20e77ef9e0b_58 : Rule := ⟨"d20e77ef9e0b_58", .criminal, "构成犯罪的"⟩
theorem rule_d20e77ef9e0b_58 (x : Evidence) :
    review check_d20e77ef9e0b_58 x = .criminal ↔ supported check_d20e77ef9e0b_58 x :=
  supported_iff check_d20e77ef9e0b_58 x
example : tests check_d20e77ef9e0b_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d20e77ef9e0b_59 : Rule := ⟨"d20e77ef9e0b_59", .criminal, "构成犯罪的"⟩
theorem rule_d20e77ef9e0b_59 (x : Evidence) :
    review check_d20e77ef9e0b_59 x = .criminal ↔ supported check_d20e77ef9e0b_59 x :=
  supported_iff check_d20e77ef9e0b_59 x
example : tests check_d20e77ef9e0b_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aed8d7f8c4bc_40 : Rule := ⟨"aed8d7f8c4bc_40", .criminal, "构成犯罪的"⟩
theorem rule_aed8d7f8c4bc_40 (x : Evidence) :
    review check_aed8d7f8c4bc_40 x = .criminal ↔ supported check_aed8d7f8c4bc_40 x :=
  supported_iff check_aed8d7f8c4bc_40 x
example : tests check_aed8d7f8c4bc_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85509be71e2d_44 : Rule := ⟨"85509be71e2d_44", .criminal, "构成犯罪的"⟩
theorem rule_85509be71e2d_44 (x : Evidence) :
    review check_85509be71e2d_44 x = .criminal ↔ supported check_85509be71e2d_44 x :=
  supported_iff check_85509be71e2d_44 x
example : tests check_85509be71e2d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ec210b2fe84_43 : Rule := ⟨"2ec210b2fe84_43", .criminal, "构成犯罪的"⟩
theorem rule_2ec210b2fe84_43 (x : Evidence) :
    review check_2ec210b2fe84_43 x = .criminal ↔ supported check_2ec210b2fe84_43 x :=
  supported_iff check_2ec210b2fe84_43 x
example : tests check_2ec210b2fe84_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ec210b2fe84_57 : Rule := ⟨"2ec210b2fe84_57", .criminal, "构成犯罪的"⟩
theorem rule_2ec210b2fe84_57 (x : Evidence) :
    review check_2ec210b2fe84_57 x = .criminal ↔ supported check_2ec210b2fe84_57 x :=
  supported_iff check_2ec210b2fe84_57 x
example : tests check_2ec210b2fe84_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf93147cfd79_33 : Rule := ⟨"bf93147cfd79_33", .criminal, "构成犯罪的"⟩
theorem rule_bf93147cfd79_33 (x : Evidence) :
    review check_bf93147cfd79_33 x = .criminal ↔ supported check_bf93147cfd79_33 x :=
  supported_iff check_bf93147cfd79_33 x
example : tests check_bf93147cfd79_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_2aea0b61f66b_29 : Rule := ⟨"2aea0b61f66b_29", .judicial, "构成犯罪的"⟩
theorem rule_2aea0b61f66b_29 (x : Evidence) :
    review check_2aea0b61f66b_29 x = .judicial ↔ supported check_2aea0b61f66b_29 x :=
  supported_iff check_2aea0b61f66b_29 x
example : tests check_2aea0b61f66b_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2aea0b61f66b_30 : Rule := ⟨"2aea0b61f66b_30", .criminal, "构成犯罪的"⟩
theorem rule_2aea0b61f66b_30 (x : Evidence) :
    review check_2aea0b61f66b_30 x = .criminal ↔ supported check_2aea0b61f66b_30 x :=
  supported_iff check_2aea0b61f66b_30 x
example : tests check_2aea0b61f66b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7724ec948d2_29 : Rule := ⟨"b7724ec948d2_29", .criminal, "构成犯罪的"⟩
theorem rule_b7724ec948d2_29 (x : Evidence) :
    review check_b7724ec948d2_29 x = .criminal ↔ supported check_b7724ec948d2_29 x :=
  supported_iff check_b7724ec948d2_29 x
example : tests check_b7724ec948d2_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_002ece5ef011_33 : Rule := ⟨"002ece5ef011_33", .criminal, "构成犯罪的"⟩
theorem rule_002ece5ef011_33 (x : Evidence) :
    review check_002ece5ef011_33 x = .criminal ↔ supported check_002ece5ef011_33 x :=
  supported_iff check_002ece5ef011_33 x
example : tests check_002ece5ef011_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9868d94c22d_38 : Rule := ⟨"f9868d94c22d_38", .criminal, "构成犯罪的"⟩
theorem rule_f9868d94c22d_38 (x : Evidence) :
    review check_f9868d94c22d_38 x = .criminal ↔ supported check_f9868d94c22d_38 x :=
  supported_iff check_f9868d94c22d_38 x
example : tests check_f9868d94c22d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efd5e265efff_56 : Rule := ⟨"efd5e265efff_56", .criminal, "构成犯罪的"⟩
theorem rule_efd5e265efff_56 (x : Evidence) :
    review check_efd5e265efff_56 x = .criminal ↔ supported check_efd5e265efff_56 x :=
  supported_iff check_efd5e265efff_56 x
example : tests check_efd5e265efff_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2d817a16367d_58 : Rule := ⟨"2d817a16367d_58", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2d817a16367d_58 (x : Evidence) :
    review check_2d817a16367d_58 x = .follow ↔ supported check_2d817a16367d_58 x :=
  supported_iff check_2d817a16367d_58 x
example : tests check_2d817a16367d_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47e0ed5558c2_25 : Rule := ⟨"47e0ed5558c2_25", .criminal, "构成犯罪的"⟩
theorem rule_47e0ed5558c2_25 (x : Evidence) :
    review check_47e0ed5558c2_25 x = .criminal ↔ supported check_47e0ed5558c2_25 x :=
  supported_iff check_47e0ed5558c2_25 x
example : tests check_47e0ed5558c2_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_97747815740f_33 : Rule := ⟨"97747815740f_33", .judicial, "构成犯罪的"⟩
theorem rule_97747815740f_33 (x : Evidence) :
    review check_97747815740f_33 x = .judicial ↔ supported check_97747815740f_33 x :=
  supported_iff check_97747815740f_33 x
example : tests check_97747815740f_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_18f635aab24a_61 : Rule := ⟨"18f635aab24a_61", .criminal, "构成犯罪的"⟩
theorem rule_18f635aab24a_61 (x : Evidence) :
    review check_18f635aab24a_61 x = .criminal ↔ supported check_18f635aab24a_61 x :=
  supported_iff check_18f635aab24a_61 x
example : tests check_18f635aab24a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8459f33416d3_24 : Rule := ⟨"8459f33416d3_24", .criminal, "构成犯罪的"⟩
theorem rule_8459f33416d3_24 (x : Evidence) :
    review check_8459f33416d3_24 x = .criminal ↔ supported check_8459f33416d3_24 x :=
  supported_iff check_8459f33416d3_24 x
example : tests check_8459f33416d3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8459f33416d3_25 : Rule := ⟨"8459f33416d3_25", .criminal, "构成犯罪的"⟩
theorem rule_8459f33416d3_25 (x : Evidence) :
    review check_8459f33416d3_25 x = .criminal ↔ supported check_8459f33416d3_25 x :=
  supported_iff check_8459f33416d3_25 x
example : tests check_8459f33416d3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ca79ad0afe8_54 : Rule := ⟨"3ca79ad0afe8_54", .criminal, "构成犯罪的"⟩
theorem rule_3ca79ad0afe8_54 (x : Evidence) :
    review check_3ca79ad0afe8_54 x = .criminal ↔ supported check_3ca79ad0afe8_54 x :=
  supported_iff check_3ca79ad0afe8_54 x
example : tests check_3ca79ad0afe8_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_c29aecaf7aab_36 : Rule := ⟨"c29aecaf7aab_36", .judicial, "构成犯罪的"⟩
theorem rule_c29aecaf7aab_36 (x : Evidence) :
    review check_c29aecaf7aab_36 x = .judicial ↔ supported check_c29aecaf7aab_36 x :=
  supported_iff check_c29aecaf7aab_36 x
example : tests check_c29aecaf7aab_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37f9f0266aea_39 : Rule := ⟨"37f9f0266aea_39", .criminal, "构成犯罪的"⟩
theorem rule_37f9f0266aea_39 (x : Evidence) :
    review check_37f9f0266aea_39 x = .criminal ↔ supported check_37f9f0266aea_39 x :=
  supported_iff check_37f9f0266aea_39 x
example : tests check_37f9f0266aea_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第四十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_37f9f0266aea_40 : Rule := ⟨"37f9f0266aea_40", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_37f9f0266aea_40 (x : Evidence) :
    review check_37f9f0266aea_40 x = .follow ↔ supported check_37f9f0266aea_40 x :=
  supported_iff check_37f9f0266aea_40 x
example : tests check_37f9f0266aea_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b7611b55c640_47 : Rule := ⟨"b7611b55c640_47", .judicial, "构成犯罪的"⟩
theorem rule_b7611b55c640_47 (x : Evidence) :
    review check_b7611b55c640_47 x = .judicial ↔ supported check_b7611b55c640_47 x :=
  supported_iff check_b7611b55c640_47 x
example : tests check_b7611b55c640_47 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39b7b0810824_56 : Rule := ⟨"39b7b0810824_56", .criminal, "构成犯罪的"⟩
theorem rule_39b7b0810824_56 (x : Evidence) :
    review check_39b7b0810824_56 x = .criminal ↔ supported check_39b7b0810824_56 x :=
  supported_iff check_39b7b0810824_56 x
example : tests check_39b7b0810824_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
