import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b18b82cdcd80_57 : Rule := ⟨"b18b82cdcd80_57", .criminal, "构成犯罪的"⟩
theorem rule_b18b82cdcd80_57 (x : Evidence) :
    review check_b18b82cdcd80_57 x = .criminal ↔ supported check_b18b82cdcd80_57 x :=
  supported_iff check_b18b82cdcd80_57 x
example : tests check_b18b82cdcd80_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第六十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_c919c7221288_60 : Rule := ⟨"c919c7221288_60", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c919c7221288_60 (x : Evidence) :
    review check_c919c7221288_60 x = .follow ↔ supported check_c919c7221288_60 x :=
  supported_iff check_c919c7221288_60 x
example : tests check_c919c7221288_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c919c7221288_65 : Rule := ⟨"c919c7221288_65", .criminal, "构成犯罪的"⟩
theorem rule_c919c7221288_65 (x : Evidence) :
    review check_c919c7221288_65 x = .criminal ↔ supported check_c919c7221288_65 x :=
  supported_iff check_c919c7221288_65 x
example : tests check_c919c7221288_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_213cdfb1590b_41 : Rule := ⟨"213cdfb1590b_41", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_213cdfb1590b_41 (x : Evidence) :
    review check_213cdfb1590b_41 x = .follow ↔ supported check_213cdfb1590b_41 x :=
  supported_iff check_213cdfb1590b_41 x
example : tests check_213cdfb1590b_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7ba8c41acfe3_49 : Rule := ⟨"7ba8c41acfe3_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7ba8c41acfe3_49 (x : Evidence) :
    review check_7ba8c41acfe3_49 x = .follow ↔ supported check_7ba8c41acfe3_49 x :=
  supported_iff check_7ba8c41acfe3_49 x
example : tests check_7ba8c41acfe3_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ba8c41acfe3_51 : Rule := ⟨"7ba8c41acfe3_51", .criminal, "构成犯罪的"⟩
theorem rule_7ba8c41acfe3_51 (x : Evidence) :
    review check_7ba8c41acfe3_51 x = .criminal ↔ supported check_7ba8c41acfe3_51 x :=
  supported_iff check_7ba8c41acfe3_51 x
example : tests check_7ba8c41acfe3_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ba8c41acfe3_52 : Rule := ⟨"7ba8c41acfe3_52", .criminal, "构成犯罪的"⟩
theorem rule_7ba8c41acfe3_52 (x : Evidence) :
    review check_7ba8c41acfe3_52 x = .criminal ↔ supported check_7ba8c41acfe3_52 x :=
  supported_iff check_7ba8c41acfe3_52 x
example : tests check_7ba8c41acfe3_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ffefa8f52340_36 : Rule := ⟨"ffefa8f52340_36", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ffefa8f52340_36 (x : Evidence) :
    review check_ffefa8f52340_36 x = .follow ↔ supported check_ffefa8f52340_36 x :=
  supported_iff check_ffefa8f52340_36 x
example : tests check_ffefa8f52340_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_906544868dc1_53 : Rule := ⟨"906544868dc1_53", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_906544868dc1_53 (x : Evidence) :
    review check_906544868dc1_53 x = .follow ↔ supported check_906544868dc1_53 x :=
  supported_iff check_906544868dc1_53 x
example : tests check_906544868dc1_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_3da8cfe813da_29 : Rule := ⟨"3da8cfe813da_29", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3da8cfe813da_29 (x : Evidence) :
    review check_3da8cfe813da_29 x = .follow ↔ supported check_3da8cfe813da_29 x :=
  supported_iff check_3da8cfe813da_29 x
example : tests check_3da8cfe813da_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1dec30e61c4c_12 : Rule := ⟨"1dec30e61c4c_12", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1dec30e61c4c_12 (x : Evidence) :
    review check_1dec30e61c4c_12 x = .follow ↔ supported check_1dec30e61c4c_12 x :=
  supported_iff check_1dec30e61c4c_12 x
example : tests check_1dec30e61c4c_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dec30e61c4c_16 : Rule := ⟨"1dec30e61c4c_16", .criminal, "构成犯罪的"⟩
theorem rule_1dec30e61c4c_16 (x : Evidence) :
    review check_1dec30e61c4c_16 x = .criminal ↔ supported check_1dec30e61c4c_16 x :=
  supported_iff check_1dec30e61c4c_16 x
example : tests check_1dec30e61c4c_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第二十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_2141999e58a5_21 : Rule := ⟨"2141999e58a5_21", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2141999e58a5_21 (x : Evidence) :
    review check_2141999e58a5_21 x = .follow ↔ supported check_2141999e58a5_21 x :=
  supported_iff check_2141999e58a5_21 x
example : tests check_2141999e58a5_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四十五条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37e02e8eeca7_45 : Rule := ⟨"37e02e8eeca7_45", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_37e02e8eeca7_45 (x : Evidence) :
    review check_37e02e8eeca7_45 x = .criminal ↔ supported check_37e02e8eeca7_45 x :=
  supported_iff check_37e02e8eeca7_45 x
example : tests check_37e02e8eeca7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d81e3b84bb66_53 : Rule := ⟨"d81e3b84bb66_53", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d81e3b84bb66_53 (x : Evidence) :
    review check_d81e3b84bb66_53 x = .follow ↔ supported check_d81e3b84bb66_53 x :=
  supported_iff check_d81e3b84bb66_53 x
example : tests check_d81e3b84bb66_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b345bf64c37_41 : Rule := ⟨"8b345bf64c37_41", .criminal, "构成犯罪的"⟩
theorem rule_8b345bf64c37_41 (x : Evidence) :
    review check_8b345bf64c37_41 x = .criminal ↔ supported check_8b345bf64c37_41 x :=
  supported_iff check_8b345bf64c37_41 x
example : tests check_8b345bf64c37_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8b345bf64c37_42 : Rule := ⟨"8b345bf64c37_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8b345bf64c37_42 (x : Evidence) :
    review check_8b345bf64c37_42 x = .follow ↔ supported check_8b345bf64c37_42 x :=
  supported_iff check_8b345bf64c37_42 x
example : tests check_8b345bf64c37_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91529792f64c_38 : Rule := ⟨"91529792f64c_38", .criminal, "构成犯罪的"⟩
theorem rule_91529792f64c_38 (x : Evidence) :
    review check_91529792f64c_38 x = .criminal ↔ supported check_91529792f64c_38 x :=
  supported_iff check_91529792f64c_38 x
example : tests check_91529792f64c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第三十九条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91529792f64c_39 : Rule := ⟨"91529792f64c_39", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_91529792f64c_39 (x : Evidence) :
    review check_91529792f64c_39 x = .criminal ↔ supported check_91529792f64c_39 x :=
  supported_iff check_91529792f64c_39 x
example : tests check_91529792f64c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4aaa91f4290a_31 : Rule := ⟨"4aaa91f4290a_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4aaa91f4290a_31 (x : Evidence) :
    review check_4aaa91f4290a_31 x = .follow ↔ supported check_4aaa91f4290a_31 x :=
  supported_iff check_4aaa91f4290a_31 x
example : tests check_4aaa91f4290a_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_75d69d44958f_31 : Rule := ⟨"75d69d44958f_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_75d69d44958f_31 (x : Evidence) :
    review check_75d69d44958f_31 x = .follow ↔ supported check_75d69d44958f_31 x :=
  supported_iff check_75d69d44958f_31 x
example : tests check_75d69d44958f_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_60f694c8ea35_41 : Rule := ⟨"60f694c8ea35_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_60f694c8ea35_41 (x : Evidence) :
    review check_60f694c8ea35_41 x = .follow ↔ supported check_60f694c8ea35_41 x :=
  supported_iff check_60f694c8ea35_41 x
example : tests check_60f694c8ea35_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第三十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1fbe2c8d7213_32 : Rule := ⟨"1fbe2c8d7213_32", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1fbe2c8d7213_32 (x : Evidence) :
    review check_1fbe2c8d7213_32 x = .follow ↔ supported check_1fbe2c8d7213_32 x :=
  supported_iff check_1fbe2c8d7213_32 x
example : tests check_1fbe2c8d7213_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fbe2c8d7213_38 : Rule := ⟨"1fbe2c8d7213_38", .criminal, "构成犯罪的"⟩
theorem rule_1fbe2c8d7213_38 (x : Evidence) :
    review check_1fbe2c8d7213_38 x = .criminal ↔ supported check_1fbe2c8d7213_38 x :=
  supported_iff check_1fbe2c8d7213_38 x
example : tests check_1fbe2c8d7213_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_737f61e9ffd7_42 : Rule := ⟨"737f61e9ffd7_42", .criminal, "构成犯罪的"⟩
theorem rule_737f61e9ffd7_42 (x : Evidence) :
    review check_737f61e9ffd7_42 x = .criminal ↔ supported check_737f61e9ffd7_42 x :=
  supported_iff check_737f61e9ffd7_42 x
example : tests check_737f61e9ffd7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_737f61e9ffd7_43 : Rule := ⟨"737f61e9ffd7_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_737f61e9ffd7_43 (x : Evidence) :
    review check_737f61e9ffd7_43 x = .follow ↔ supported check_737f61e9ffd7_43 x :=
  supported_iff check_737f61e9ffd7_43 x
example : tests check_737f61e9ffd7_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
