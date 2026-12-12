import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_58291c31fa99_36 : Rule := ⟨"58291c31fa99_36", .judicial, "构成犯罪的"⟩
theorem rule_58291c31fa99_36 (x : Evidence) :
    review check_58291c31fa99_36 x = .judicial ↔ supported check_58291c31fa99_36 x :=
  supported_iff check_58291c31fa99_36 x
example : tests check_58291c31fa99_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58291c31fa99_38 : Rule := ⟨"58291c31fa99_38", .criminal, "构成犯罪的"⟩
theorem rule_58291c31fa99_38 (x : Evidence) :
    review check_58291c31fa99_38 x = .criminal ↔ supported check_58291c31fa99_38 x :=
  supported_iff check_58291c31fa99_38 x
example : tests check_58291c31fa99_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_294fc514050a_28 : Rule := ⟨"294fc514050a_28", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_294fc514050a_28 (x : Evidence) :
    review check_294fc514050a_28 x = .follow ↔ supported check_294fc514050a_28 x :=
  supported_iff check_294fc514050a_28 x
example : tests check_294fc514050a_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_294fc514050a_29 : Rule := ⟨"294fc514050a_29", .criminal, "构成犯罪的"⟩
theorem rule_294fc514050a_29 (x : Evidence) :
    review check_294fc514050a_29 x = .criminal ↔ supported check_294fc514050a_29 x :=
  supported_iff check_294fc514050a_29 x
example : tests check_294fc514050a_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c17c298c4dee_32 : Rule := ⟨"c17c298c4dee_32", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c17c298c4dee_32 (x : Evidence) :
    review check_c17c298c4dee_32 x = .follow ↔ supported check_c17c298c4dee_32 x :=
  supported_iff check_c17c298c4dee_32 x
example : tests check_c17c298c4dee_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e047652abb26_36 : Rule := ⟨"e047652abb26_36", .criminal, "构成犯罪的"⟩
theorem rule_e047652abb26_36 (x : Evidence) :
    review check_e047652abb26_36 x = .criminal ↔ supported check_e047652abb26_36 x :=
  supported_iff check_e047652abb26_36 x
example : tests check_e047652abb26_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e93dbdc540a_39 : Rule := ⟨"1e93dbdc540a_39", .criminal, "构成犯罪的"⟩
theorem rule_1e93dbdc540a_39 (x : Evidence) :
    review check_1e93dbdc540a_39 x = .criminal ↔ supported check_1e93dbdc540a_39 x :=
  supported_iff check_1e93dbdc540a_39 x
example : tests check_1e93dbdc540a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfac67d6177d_20 : Rule := ⟨"bfac67d6177d_20", .criminal, "构成犯罪的"⟩
theorem rule_bfac67d6177d_20 (x : Evidence) :
    review check_bfac67d6177d_20 x = .criminal ↔ supported check_bfac67d6177d_20 x :=
  supported_iff check_bfac67d6177d_20 x
example : tests check_bfac67d6177d_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfac67d6177d_21 : Rule := ⟨"bfac67d6177d_21", .criminal, "构成犯罪的"⟩
theorem rule_bfac67d6177d_21 (x : Evidence) :
    review check_bfac67d6177d_21 x = .criminal ↔ supported check_bfac67d6177d_21 x :=
  supported_iff check_bfac67d6177d_21 x
example : tests check_bfac67d6177d_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_470d261d03ac_28 : Rule := ⟨"470d261d03ac_28", .criminal, "构成犯罪的"⟩
theorem rule_470d261d03ac_28 (x : Evidence) :
    review check_470d261d03ac_28 x = .criminal ↔ supported check_470d261d03ac_28 x :=
  supported_iff check_470d261d03ac_28 x
example : tests check_470d261d03ac_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二十九条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_470d261d03ac_29 : Rule := ⟨"470d261d03ac_29", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_470d261d03ac_29 (x : Evidence) :
    review check_470d261d03ac_29 x = .follow ↔ supported check_470d261d03ac_29 x :=
  supported_iff check_470d261d03ac_29 x
example : tests check_470d261d03ac_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78dccac06942_27 : Rule := ⟨"78dccac06942_27", .criminal, "构成犯罪的"⟩
theorem rule_78dccac06942_27 (x : Evidence) :
    review check_78dccac06942_27 x = .criminal ↔ supported check_78dccac06942_27 x :=
  supported_iff check_78dccac06942_27 x
example : tests check_78dccac06942_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e57a31b82af3_33 : Rule := ⟨"e57a31b82af3_33", .criminal, "构成犯罪的"⟩
theorem rule_e57a31b82af3_33 (x : Evidence) :
    review check_e57a31b82af3_33 x = .criminal ↔ supported check_e57a31b82af3_33 x :=
  supported_iff check_e57a31b82af3_33 x
example : tests check_e57a31b82af3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_749cf656eb43_39 : Rule := ⟨"749cf656eb43_39", .criminal, "构成犯罪的"⟩
theorem rule_749cf656eb43_39 (x : Evidence) :
    review check_749cf656eb43_39 x = .criminal ↔ supported check_749cf656eb43_39 x :=
  supported_iff check_749cf656eb43_39 x
example : tests check_749cf656eb43_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_749cf656eb43_43 : Rule := ⟨"749cf656eb43_43", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_749cf656eb43_43 (x : Evidence) :
    review check_749cf656eb43_43 x = .follow ↔ supported check_749cf656eb43_43 x :=
  supported_iff check_749cf656eb43_43 x
example : tests check_749cf656eb43_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec45eede29ec_29 : Rule := ⟨"ec45eede29ec_29", .criminal, "构成犯罪的"⟩
theorem rule_ec45eede29ec_29 (x : Evidence) :
    review check_ec45eede29ec_29 x = .criminal ↔ supported check_ec45eede29ec_29 x :=
  supported_iff check_ec45eede29ec_29 x
example : tests check_ec45eede29ec_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec45eede29ec_30 : Rule := ⟨"ec45eede29ec_30", .criminal, "构成犯罪的"⟩
theorem rule_ec45eede29ec_30 (x : Evidence) :
    review check_ec45eede29ec_30 x = .criminal ↔ supported check_ec45eede29ec_30 x :=
  supported_iff check_ec45eede29ec_30 x
example : tests check_ec45eede29ec_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
