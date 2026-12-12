import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f953ef1d4022_29 : Rule := ⟨"f953ef1d4022_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f953ef1d4022_29 (x : Evidence) :
    review check_f953ef1d4022_29 x = .follow ↔ supported check_f953ef1d4022_29 x :=
  supported_iff check_f953ef1d4022_29 x
example : tests check_f953ef1d4022_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第七十二条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3d2ad24e5d8b_72 : Rule := ⟨"3d2ad24e5d8b_72", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_3d2ad24e5d8b_72 (x : Evidence) :
    review check_3d2ad24e5d8b_72 x = .follow ↔ supported check_3d2ad24e5d8b_72 x :=
  supported_iff check_3d2ad24e5d8b_72 x
example : tests check_3d2ad24e5d8b_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第八十七条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d2ad24e5d8b_87 : Rule := ⟨"3d2ad24e5d8b_87", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_3d2ad24e5d8b_87 (x : Evidence) :
    review check_3d2ad24e5d8b_87 x = .criminal ↔ supported check_3d2ad24e5d8b_87 x :=
  supported_iff check_3d2ad24e5d8b_87 x
example : tests check_3d2ad24e5d8b_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十五条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d8d4949f1a9a_65 : Rule := ⟨"d8d4949f1a9a_65", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d8d4949f1a9a_65 (x : Evidence) :
    review check_d8d4949f1a9a_65 x = .follow ↔ supported check_d8d4949f1a9a_65 x :=
  supported_iff check_d8d4949f1a9a_65 x
example : tests check_d8d4949f1a9a_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8d4949f1a9a_66 : Rule := ⟨"d8d4949f1a9a_66", .criminal, "构成犯罪的"⟩
theorem rule_d8d4949f1a9a_66 (x : Evidence) :
    review check_d8d4949f1a9a_66 x = .criminal ↔ supported check_d8d4949f1a9a_66 x :=
  supported_iff check_d8d4949f1a9a_66 x
example : tests check_d8d4949f1a9a_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8d4949f1a9a_69 : Rule := ⟨"d8d4949f1a9a_69", .criminal, "构成犯罪的"⟩
theorem rule_d8d4949f1a9a_69 (x : Evidence) :
    review check_d8d4949f1a9a_69 x = .criminal ↔ supported check_d8d4949f1a9a_69 x :=
  supported_iff check_d8d4949f1a9a_69 x
example : tests check_d8d4949f1a9a_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_81ffe1dcd294_35 : Rule := ⟨"81ffe1dcd294_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_81ffe1dcd294_35 (x : Evidence) :
    review check_81ffe1dcd294_35 x = .follow ↔ supported check_81ffe1dcd294_35 x :=
  supported_iff check_81ffe1dcd294_35 x
example : tests check_81ffe1dcd294_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_17b6ffb4d880_66 : Rule := ⟨"17b6ffb4d880_66", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_17b6ffb4d880_66 (x : Evidence) :
    review check_17b6ffb4d880_66 x = .follow ↔ supported check_17b6ffb4d880_66 x :=
  supported_iff check_17b6ffb4d880_66 x
example : tests check_17b6ffb4d880_66 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
