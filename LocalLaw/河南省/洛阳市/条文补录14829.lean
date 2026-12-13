import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cbb41a6faf5_25 : Rule := ⟨"7cbb41a6faf5_25", .criminal, "构成犯罪的"⟩
theorem rule_7cbb41a6faf5_25 (x : Evidence) :
    review check_7cbb41a6faf5_25 x = .criminal ↔ supported check_7cbb41a6faf5_25 x :=
  supported_iff check_7cbb41a6faf5_25 x
example : tests check_7cbb41a6faf5_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a6081d19124_33 : Rule := ⟨"5a6081d19124_33", .criminal, "构成犯罪的"⟩
theorem rule_5a6081d19124_33 (x : Evidence) :
    review check_5a6081d19124_33 x = .criminal ↔ supported check_5a6081d19124_33 x :=
  supported_iff check_5a6081d19124_33 x
example : tests check_5a6081d19124_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
