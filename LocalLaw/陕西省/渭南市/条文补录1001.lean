import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bd8705c5241_37 : Rule := ⟨"6bd8705c5241_37", .criminal, "构成犯罪的"⟩
theorem rule_6bd8705c5241_37 (x : Evidence) :
    review check_6bd8705c5241_37 x = .criminal ↔ supported check_6bd8705c5241_37 x :=
  supported_iff check_6bd8705c5241_37 x
example : tests check_6bd8705c5241_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十九条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c77e3f17aa62_29 : Rule := ⟨"c77e3f17aa62_29", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c77e3f17aa62_29 (x : Evidence) :
    review check_c77e3f17aa62_29 x = .follow ↔ supported check_c77e3f17aa62_29 x :=
  supported_iff check_c77e3f17aa62_29 x
example : tests check_c77e3f17aa62_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_0373655375c3_63 : Rule := ⟨"0373655375c3_63", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0373655375c3_63 (x : Evidence) :
    review check_0373655375c3_63 x = .follow ↔ supported check_0373655375c3_63 x :=
  supported_iff check_0373655375c3_63 x
example : tests check_0373655375c3_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8fd2ca845e3_42 : Rule := ⟨"b8fd2ca845e3_42", .criminal, "构成犯罪的"⟩
theorem rule_b8fd2ca845e3_42 (x : Evidence) :
    review check_b8fd2ca845e3_42 x = .criminal ↔ supported check_b8fd2ca845e3_42 x :=
  supported_iff check_b8fd2ca845e3_42 x
example : tests check_b8fd2ca845e3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e637a517c4f_28 : Rule := ⟨"8e637a517c4f_28", .criminal, "构成犯罪的"⟩
theorem rule_8e637a517c4f_28 (x : Evidence) :
    review check_8e637a517c4f_28 x = .criminal ↔ supported check_8e637a517c4f_28 x :=
  supported_iff check_8e637a517c4f_28 x
example : tests check_8e637a517c4f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce0b0a05f96d_27 : Rule := ⟨"ce0b0a05f96d_27", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_ce0b0a05f96d_27 (x : Evidence) :
    review check_ce0b0a05f96d_27 x = .follow ↔ supported check_ce0b0a05f96d_27 x :=
  supported_iff check_ce0b0a05f96d_27 x
example : tests check_ce0b0a05f96d_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce0b0a05f96d_28 : Rule := ⟨"ce0b0a05f96d_28", .criminal, "构成犯罪的"⟩
theorem rule_ce0b0a05f96d_28 (x : Evidence) :
    review check_ce0b0a05f96d_28 x = .criminal ↔ supported check_ce0b0a05f96d_28 x :=
  supported_iff check_ce0b0a05f96d_28 x
example : tests check_ce0b0a05f96d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_baec4ad0fda2_42 : Rule := ⟨"baec4ad0fda2_42", .criminal, "构成犯罪的"⟩
theorem rule_baec4ad0fda2_42 (x : Evidence) :
    review check_baec4ad0fda2_42 x = .criminal ↔ supported check_baec4ad0fda2_42 x :=
  supported_iff check_baec4ad0fda2_42 x
example : tests check_baec4ad0fda2_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00025105e10a_21 : Rule := ⟨"00025105e10a_21", .criminal, "构成犯罪的"⟩
theorem rule_00025105e10a_21 (x : Evidence) :
    review check_00025105e10a_21 x = .criminal ↔ supported check_00025105e10a_21 x :=
  supported_iff check_00025105e10a_21 x
example : tests check_00025105e10a_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00025105e10a_24 : Rule := ⟨"00025105e10a_24", .criminal, "构成犯罪的"⟩
theorem rule_00025105e10a_24 (x : Evidence) :
    review check_00025105e10a_24 x = .criminal ↔ supported check_00025105e10a_24 x :=
  supported_iff check_00025105e10a_24 x
example : tests check_00025105e10a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f964e7431002_20 : Rule := ⟨"f964e7431002_20", .criminal, "构成犯罪的"⟩
theorem rule_f964e7431002_20 (x : Evidence) :
    review check_f964e7431002_20 x = .criminal ↔ supported check_f964e7431002_20 x :=
  supported_iff check_f964e7431002_20 x
example : tests check_f964e7431002_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8836b28851b8_32 : Rule := ⟨"8836b28851b8_32", .criminal, "构成犯罪的"⟩
theorem rule_8836b28851b8_32 (x : Evidence) :
    review check_8836b28851b8_32 x = .criminal ↔ supported check_8836b28851b8_32 x :=
  supported_iff check_8836b28851b8_32 x
example : tests check_8836b28851b8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8836b28851b8_34 : Rule := ⟨"8836b28851b8_34", .criminal, "构成犯罪的"⟩
theorem rule_8836b28851b8_34 (x : Evidence) :
    review check_8836b28851b8_34 x = .criminal ↔ supported check_8836b28851b8_34 x :=
  supported_iff check_8836b28851b8_34 x
example : tests check_8836b28851b8_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8710586137b1_50 : Rule := ⟨"8710586137b1_50", .criminal, "构成犯罪的"⟩
theorem rule_8710586137b1_50 (x : Evidence) :
    review check_8710586137b1_50 x = .criminal ↔ supported check_8710586137b1_50 x :=
  supported_iff check_8710586137b1_50 x
example : tests check_8710586137b1_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a51a1a7c7a97_19 : Rule := ⟨"a51a1a7c7a97_19", .criminal, "构成犯罪的"⟩
theorem rule_a51a1a7c7a97_19 (x : Evidence) :
    review check_a51a1a7c7a97_19 x = .criminal ↔ supported check_a51a1a7c7a97_19 x :=
  supported_iff check_a51a1a7c7a97_19 x
example : tests check_a51a1a7c7a97_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96824477e22c_25 : Rule := ⟨"96824477e22c_25", .criminal, "构成犯罪的"⟩
theorem rule_96824477e22c_25 (x : Evidence) :
    review check_96824477e22c_25 x = .criminal ↔ supported check_96824477e22c_25 x :=
  supported_iff check_96824477e22c_25 x
example : tests check_96824477e22c_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
