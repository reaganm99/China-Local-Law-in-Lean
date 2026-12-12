import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02bd70752234_31 : Rule := ⟨"02bd70752234_31", .criminal, "构成犯罪的"⟩
theorem rule_02bd70752234_31 (x : Evidence) :
    review check_02bd70752234_31 x = .criminal ↔ supported check_02bd70752234_31 x :=
  supported_iff check_02bd70752234_31 x
example : tests check_02bd70752234_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_02bd70752234_32 : Rule := ⟨"02bd70752234_32", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_02bd70752234_32 (x : Evidence) :
    review check_02bd70752234_32 x = .follow ↔ supported check_02bd70752234_32 x :=
  supported_iff check_02bd70752234_32 x
example : tests check_02bd70752234_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9327c69fa52_24 : Rule := ⟨"c9327c69fa52_24", .criminal, "构成犯罪的"⟩
theorem rule_c9327c69fa52_24 (x : Evidence) :
    review check_c9327c69fa52_24 x = .criminal ↔ supported check_c9327c69fa52_24 x :=
  supported_iff check_c9327c69fa52_24 x
example : tests check_c9327c69fa52_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第二十五条（节选）　违反本规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_c9327c69fa52_25 : Rule := ⟨"c9327c69fa52_25", .regulations, "违反本规定的其他行为，法律、法规已有规定的"⟩
theorem rule_c9327c69fa52_25 (x : Evidence) :
    review check_c9327c69fa52_25 x = .follow ↔ supported check_c9327c69fa52_25 x :=
  supported_iff check_c9327c69fa52_25 x
example : tests check_c9327c69fa52_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5ba6611f49a4_54 : Rule := ⟨"5ba6611f49a4_54", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_5ba6611f49a4_54 (x : Evidence) :
    review check_5ba6611f49a4_54 x = .follow ↔ supported check_5ba6611f49a4_54 x :=
  supported_iff check_5ba6611f49a4_54 x
example : tests check_5ba6611f49a4_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40391aadfa6d_23 : Rule := ⟨"40391aadfa6d_23", .criminal, "构成犯罪的"⟩
theorem rule_40391aadfa6d_23 (x : Evidence) :
    review check_40391aadfa6d_23 x = .criminal ↔ supported check_40391aadfa6d_23 x :=
  supported_iff check_40391aadfa6d_23 x
example : tests check_40391aadfa6d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_736701d5a470_50 : Rule := ⟨"736701d5a470_50", .criminal, "构成犯罪的"⟩
theorem rule_736701d5a470_50 (x : Evidence) :
    review check_736701d5a470_50 x = .criminal ↔ supported check_736701d5a470_50 x :=
  supported_iff check_736701d5a470_50 x
example : tests check_736701d5a470_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_736701d5a470_52 : Rule := ⟨"736701d5a470_52", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_736701d5a470_52 (x : Evidence) :
    review check_736701d5a470_52 x = .follow ↔ supported check_736701d5a470_52 x :=
  supported_iff check_736701d5a470_52 x
example : tests check_736701d5a470_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c3326efec32_50 : Rule := ⟨"8c3326efec32_50", .criminal, "构成犯罪的"⟩
theorem rule_8c3326efec32_50 (x : Evidence) :
    review check_8c3326efec32_50 x = .criminal ↔ supported check_8c3326efec32_50 x :=
  supported_iff check_8c3326efec32_50 x
example : tests check_8c3326efec32_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_8c3326efec32_51 : Rule := ⟨"8c3326efec32_51", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_8c3326efec32_51 (x : Evidence) :
    review check_8c3326efec32_51 x = .follow ↔ supported check_8c3326efec32_51 x :=
  supported_iff check_8c3326efec32_51 x
example : tests check_8c3326efec32_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c3326efec32_52 : Rule := ⟨"8c3326efec32_52", .criminal, "构成犯罪的"⟩
theorem rule_8c3326efec32_52 (x : Evidence) :
    review check_8c3326efec32_52 x = .criminal ↔ supported check_8c3326efec32_52 x :=
  supported_iff check_8c3326efec32_52 x
example : tests check_8c3326efec32_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09534db470f8_29 : Rule := ⟨"09534db470f8_29", .criminal, "构成犯罪的"⟩
theorem rule_09534db470f8_29 (x : Evidence) :
    review check_09534db470f8_29 x = .criminal ↔ supported check_09534db470f8_29 x :=
  supported_iff check_09534db470f8_29 x
example : tests check_09534db470f8_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_09534db470f8_30 : Rule := ⟨"09534db470f8_30", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_09534db470f8_30 (x : Evidence) :
    review check_09534db470f8_30 x = .follow ↔ supported check_09534db470f8_30 x :=
  supported_iff check_09534db470f8_30 x
example : tests check_09534db470f8_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09534db470f8_31 : Rule := ⟨"09534db470f8_31", .criminal, "构成犯罪的"⟩
theorem rule_09534db470f8_31 (x : Evidence) :
    review check_09534db470f8_31 x = .criminal ↔ supported check_09534db470f8_31 x :=
  supported_iff check_09534db470f8_31 x
example : tests check_09534db470f8_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae5fe15a34b6_67 : Rule := ⟨"ae5fe15a34b6_67", .criminal, "构成犯罪的"⟩
theorem rule_ae5fe15a34b6_67 (x : Evidence) :
    review check_ae5fe15a34b6_67 x = .criminal ↔ supported check_ae5fe15a34b6_67 x :=
  supported_iff check_ae5fe15a34b6_67 x
example : tests check_ae5fe15a34b6_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3614a2155ae_19 : Rule := ⟨"c3614a2155ae_19", .criminal, "构成犯罪的"⟩
theorem rule_c3614a2155ae_19 (x : Evidence) :
    review check_c3614a2155ae_19 x = .criminal ↔ supported check_c3614a2155ae_19 x :=
  supported_iff check_c3614a2155ae_19 x
example : tests check_c3614a2155ae_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3614a2155ae_21 : Rule := ⟨"c3614a2155ae_21", .criminal, "构成犯罪的"⟩
theorem rule_c3614a2155ae_21 (x : Evidence) :
    review check_c3614a2155ae_21 x = .criminal ↔ supported check_c3614a2155ae_21 x :=
  supported_iff check_c3614a2155ae_21 x
example : tests check_c3614a2155ae_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c3614a2155ae_23 : Rule := ⟨"c3614a2155ae_23", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c3614a2155ae_23 (x : Evidence) :
    review check_c3614a2155ae_23 x = .follow ↔ supported check_c3614a2155ae_23 x :=
  supported_iff check_c3614a2155ae_23 x
example : tests check_c3614a2155ae_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f014826b5d4c_22 : Rule := ⟨"f014826b5d4c_22", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_f014826b5d4c_22 (x : Evidence) :
    review check_f014826b5d4c_22 x = .follow ↔ supported check_f014826b5d4c_22 x :=
  supported_iff check_f014826b5d4c_22 x
example : tests check_f014826b5d4c_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
