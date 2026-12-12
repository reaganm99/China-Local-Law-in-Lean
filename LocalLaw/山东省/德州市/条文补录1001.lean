import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44f21b9e8bee_39 : Rule := ⟨"44f21b9e8bee_39", .criminal, "构成犯罪的"⟩
theorem rule_44f21b9e8bee_39 (x : Evidence) :
    review check_44f21b9e8bee_39 x = .criminal ↔ supported check_44f21b9e8bee_39 x :=
  supported_iff check_44f21b9e8bee_39 x
example : tests check_44f21b9e8bee_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定；
法律法规转致
-/
def check_8d0b85326c95_38 : Rule := ⟨"8d0b85326c95_38", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_8d0b85326c95_38 (x : Evidence) :
    review check_8d0b85326c95_38 x = .follow ↔ supported check_8d0b85326c95_38 x :=
  supported_iff check_8d0b85326c95_38 x
example : tests check_8d0b85326c95_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea2533851d58_69 : Rule := ⟨"ea2533851d58_69", .criminal, "构成犯罪的"⟩
theorem rule_ea2533851d58_69 (x : Evidence) :
    review check_ea2533851d58_69 x = .criminal ↔ supported check_ea2533851d58_69 x :=
  supported_iff check_ea2533851d58_69 x
example : tests check_ea2533851d58_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7762918f51a3_19 : Rule := ⟨"7762918f51a3_19", .criminal, "构成犯罪的"⟩
theorem rule_7762918f51a3_19 (x : Evidence) :
    review check_7762918f51a3_19 x = .criminal ↔ supported check_7762918f51a3_19 x :=
  supported_iff check_7762918f51a3_19 x
example : tests check_7762918f51a3_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85f4f6db0340_43 : Rule := ⟨"85f4f6db0340_43", .criminal, "构成犯罪的"⟩
theorem rule_85f4f6db0340_43 (x : Evidence) :
    review check_85f4f6db0340_43 x = .criminal ↔ supported check_85f4f6db0340_43 x :=
  supported_iff check_85f4f6db0340_43 x
example : tests check_85f4f6db0340_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c277aa3a10cc_34 : Rule := ⟨"c277aa3a10cc_34", .criminal, "构成犯罪的"⟩
theorem rule_c277aa3a10cc_34 (x : Evidence) :
    review check_c277aa3a10cc_34 x = .criminal ↔ supported check_c277aa3a10cc_34 x :=
  supported_iff check_c277aa3a10cc_34 x
example : tests check_c277aa3a10cc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5203a01d21d4_25 : Rule := ⟨"5203a01d21d4_25", .criminal, "构成犯罪的"⟩
theorem rule_5203a01d21d4_25 (x : Evidence) :
    review check_5203a01d21d4_25 x = .criminal ↔ supported check_5203a01d21d4_25 x :=
  supported_iff check_5203a01d21d4_25 x
example : tests check_5203a01d21d4_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca88c5c4a100_39 : Rule := ⟨"ca88c5c4a100_39", .criminal, "构成犯罪的"⟩
theorem rule_ca88c5c4a100_39 (x : Evidence) :
    review check_ca88c5c4a100_39 x = .criminal ↔ supported check_ca88c5c4a100_39 x :=
  supported_iff check_ca88c5c4a100_39 x
example : tests check_ca88c5c4a100_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca88c5c4a100_40 : Rule := ⟨"ca88c5c4a100_40", .criminal, "构成犯罪的"⟩
theorem rule_ca88c5c4a100_40 (x : Evidence) :
    review check_ca88c5c4a100_40 x = .criminal ↔ supported check_ca88c5c4a100_40 x :=
  supported_iff check_ca88c5c4a100_40 x
example : tests check_ca88c5c4a100_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_493a620375db_40 : Rule := ⟨"493a620375db_40", .criminal, "构成犯罪的"⟩
theorem rule_493a620375db_40 (x : Evidence) :
    review check_493a620375db_40 x = .criminal ↔ supported check_493a620375db_40 x :=
  supported_iff check_493a620375db_40 x
example : tests check_493a620375db_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12ed4f91317e_22 : Rule := ⟨"12ed4f91317e_22", .criminal, "构成犯罪的"⟩
theorem rule_12ed4f91317e_22 (x : Evidence) :
    review check_12ed4f91317e_22 x = .criminal ↔ supported check_12ed4f91317e_22 x :=
  supported_iff check_12ed4f91317e_22 x
example : tests check_12ed4f91317e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5258097beab7_25 : Rule := ⟨"5258097beab7_25", .criminal, "构成犯罪的"⟩
theorem rule_5258097beab7_25 (x : Evidence) :
    review check_5258097beab7_25 x = .criminal ↔ supported check_5258097beab7_25 x :=
  supported_iff check_5258097beab7_25 x
example : tests check_5258097beab7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
