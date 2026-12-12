import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7e42252e9a9_25 : Rule := ⟨"b7e42252e9a9_25", .criminal, "构成犯罪的"⟩
theorem rule_b7e42252e9a9_25 (x : Evidence) :
    review check_b7e42252e9a9_25 x = .criminal ↔ supported check_b7e42252e9a9_25 x :=
  supported_iff check_b7e42252e9a9_25 x
example : tests check_b7e42252e9a9_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f7c55b5111f_26 : Rule := ⟨"2f7c55b5111f_26", .criminal, "构成犯罪的"⟩
theorem rule_2f7c55b5111f_26 (x : Evidence) :
    review check_2f7c55b5111f_26 x = .criminal ↔ supported check_2f7c55b5111f_26 x :=
  supported_iff check_2f7c55b5111f_26 x
example : tests check_2f7c55b5111f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f7c55b5111f_31 : Rule := ⟨"2f7c55b5111f_31", .criminal, "构成犯罪的"⟩
theorem rule_2f7c55b5111f_31 (x : Evidence) :
    review check_2f7c55b5111f_31 x = .criminal ↔ supported check_2f7c55b5111f_31 x :=
  supported_iff check_2f7c55b5111f_31 x
example : tests check_2f7c55b5111f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1df3539796b1_28 : Rule := ⟨"1df3539796b1_28", .criminal, "构成犯罪的"⟩
theorem rule_1df3539796b1_28 (x : Evidence) :
    review check_1df3539796b1_28 x = .criminal ↔ supported check_1df3539796b1_28 x :=
  supported_iff check_1df3539796b1_28 x
example : tests check_1df3539796b1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdbdb847ecdf_34 : Rule := ⟨"bdbdb847ecdf_34", .criminal, "构成犯罪的"⟩
theorem rule_bdbdb847ecdf_34 (x : Evidence) :
    review check_bdbdb847ecdf_34 x = .criminal ↔ supported check_bdbdb847ecdf_34 x :=
  supported_iff check_bdbdb847ecdf_34 x
example : tests check_bdbdb847ecdf_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a6c76bd6ca1_33 : Rule := ⟨"5a6c76bd6ca1_33", .criminal, "构成犯罪的"⟩
theorem rule_5a6c76bd6ca1_33 (x : Evidence) :
    review check_5a6c76bd6ca1_33 x = .criminal ↔ supported check_5a6c76bd6ca1_33 x :=
  supported_iff check_5a6c76bd6ca1_33 x
example : tests check_5a6c76bd6ca1_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a6c76bd6ca1_34 : Rule := ⟨"5a6c76bd6ca1_34", .criminal, "构成犯罪的"⟩
theorem rule_5a6c76bd6ca1_34 (x : Evidence) :
    review check_5a6c76bd6ca1_34 x = .criminal ↔ supported check_5a6c76bd6ca1_34 x :=
  supported_iff check_5a6c76bd6ca1_34 x
example : tests check_5a6c76bd6ca1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36941edfa4e5_58 : Rule := ⟨"36941edfa4e5_58", .criminal, "构成犯罪的"⟩
theorem rule_36941edfa4e5_58 (x : Evidence) :
    review check_36941edfa4e5_58 x = .criminal ↔ supported check_36941edfa4e5_58 x :=
  supported_iff check_36941edfa4e5_58 x
example : tests check_36941edfa4e5_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_36941edfa4e5_66 : Rule := ⟨"36941edfa4e5_66", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_36941edfa4e5_66 (x : Evidence) :
    review check_36941edfa4e5_66 x = .follow ↔ supported check_36941edfa4e5_66 x :=
  supported_iff check_36941edfa4e5_66 x
example : tests check_36941edfa4e5_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f8457095d3f_67 : Rule := ⟨"6f8457095d3f_67", .criminal, "构成犯罪的"⟩
theorem rule_6f8457095d3f_67 (x : Evidence) :
    review check_6f8457095d3f_67 x = .criminal ↔ supported check_6f8457095d3f_67 x :=
  supported_iff check_6f8457095d3f_67 x
example : tests check_6f8457095d3f_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f91168fe104d_28 : Rule := ⟨"f91168fe104d_28", .criminal, "构成犯罪的"⟩
theorem rule_f91168fe104d_28 (x : Evidence) :
    review check_f91168fe104d_28 x = .criminal ↔ supported check_f91168fe104d_28 x :=
  supported_iff check_f91168fe104d_28 x
example : tests check_f91168fe104d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_409d5a319aa2_52 : Rule := ⟨"409d5a319aa2_52", .criminal, "构成犯罪的"⟩
theorem rule_409d5a319aa2_52 (x : Evidence) :
    review check_409d5a319aa2_52 x = .criminal ↔ supported check_409d5a319aa2_52 x :=
  supported_iff check_409d5a319aa2_52 x
example : tests check_409d5a319aa2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_409d5a319aa2_54 : Rule := ⟨"409d5a319aa2_54", .criminal, "构成犯罪的"⟩
theorem rule_409d5a319aa2_54 (x : Evidence) :
    review check_409d5a319aa2_54 x = .criminal ↔ supported check_409d5a319aa2_54 x :=
  supported_iff check_409d5a319aa2_54 x
example : tests check_409d5a319aa2_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_0c81645cd16c_3 : Rule := ⟨"0c81645cd16c_3", .statutes, "法律另有规定的"⟩
theorem rule_0c81645cd16c_3 (x : Evidence) :
    review check_0c81645cd16c_3 x = .follow ↔ supported check_0c81645cd16c_3 x :=
  supported_iff check_0c81645cd16c_3 x
example : tests check_0c81645cd16c_3 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
