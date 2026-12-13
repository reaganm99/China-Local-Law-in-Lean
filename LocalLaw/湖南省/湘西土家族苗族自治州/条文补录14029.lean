import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3245bf218c37_33 : Rule := ⟨"3245bf218c37_33", .criminal, "构成犯罪的"⟩
theorem rule_3245bf218c37_33 (x : Evidence) :
    review check_3245bf218c37_33 x = .criminal ↔ supported check_3245bf218c37_33 x :=
  supported_iff check_3245bf218c37_33 x
example : tests check_3245bf218c37_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_175780ba3bc3_30 : Rule := ⟨"175780ba3bc3_30", .criminal, "构成犯罪的"⟩
theorem rule_175780ba3bc3_30 (x : Evidence) :
    review check_175780ba3bc3_30 x = .criminal ↔ supported check_175780ba3bc3_30 x :=
  supported_iff check_175780ba3bc3_30 x
example : tests check_175780ba3bc3_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
