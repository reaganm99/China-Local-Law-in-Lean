import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0fb7ef6d5ce_45 : Rule := ⟨"c0fb7ef6d5ce_45", .criminal, "构成犯罪的"⟩
theorem rule_c0fb7ef6d5ce_45 (x : Evidence) :
    review check_c0fb7ef6d5ce_45 x = .criminal ↔ supported check_c0fb7ef6d5ce_45 x :=
  supported_iff check_c0fb7ef6d5ce_45 x
example : tests check_c0fb7ef6d5ce_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0fb7ef6d5ce_46 : Rule := ⟨"c0fb7ef6d5ce_46", .criminal, "构成犯罪的"⟩
theorem rule_c0fb7ef6d5ce_46 (x : Evidence) :
    review check_c0fb7ef6d5ce_46 x = .criminal ↔ supported check_c0fb7ef6d5ce_46 x :=
  supported_iff check_c0fb7ef6d5ce_46 x
example : tests check_c0fb7ef6d5ce_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_573fad5025a7_37 : Rule := ⟨"573fad5025a7_37", .criminal, "构成犯罪的"⟩
theorem rule_573fad5025a7_37 (x : Evidence) :
    review check_573fad5025a7_37 x = .criminal ↔ supported check_573fad5025a7_37 x :=
  supported_iff check_573fad5025a7_37 x
example : tests check_573fad5025a7_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
