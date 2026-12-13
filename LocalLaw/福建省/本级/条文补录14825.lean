import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4e5b9f52cc8_40 : Rule := ⟨"a4e5b9f52cc8_40", .criminal, "构成犯罪的"⟩
theorem rule_a4e5b9f52cc8_40 (x : Evidence) :
    review check_a4e5b9f52cc8_40 x = .criminal ↔ supported check_a4e5b9f52cc8_40 x :=
  supported_iff check_a4e5b9f52cc8_40 x
example : tests check_a4e5b9f52cc8_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16e65e9f344c_39 : Rule := ⟨"16e65e9f344c_39", .criminal, "构成犯罪的"⟩
theorem rule_16e65e9f344c_39 (x : Evidence) :
    review check_16e65e9f344c_39 x = .criminal ↔ supported check_16e65e9f344c_39 x :=
  supported_iff check_16e65e9f344c_39 x
example : tests check_16e65e9f344c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
