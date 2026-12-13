import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d34c929c5ad_42 : Rule := ⟨"0d34c929c5ad_42", .criminal, "构成犯罪的"⟩
theorem rule_0d34c929c5ad_42 (x : Evidence) :
    review check_0d34c929c5ad_42 x = .criminal ↔ supported check_0d34c929c5ad_42 x :=
  supported_iff check_0d34c929c5ad_42 x
example : tests check_0d34c929c5ad_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ff6ed31e8b0_30 : Rule := ⟨"7ff6ed31e8b0_30", .criminal, "构成犯罪的"⟩
theorem rule_7ff6ed31e8b0_30 (x : Evidence) :
    review check_7ff6ed31e8b0_30 x = .criminal ↔ supported check_7ff6ed31e8b0_30 x :=
  supported_iff check_7ff6ed31e8b0_30 x
example : tests check_7ff6ed31e8b0_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_276f5d20afaa_54 : Rule := ⟨"276f5d20afaa_54", .criminal, "构成犯罪的"⟩
theorem rule_276f5d20afaa_54 (x : Evidence) :
    review check_276f5d20afaa_54 x = .criminal ↔ supported check_276f5d20afaa_54 x :=
  supported_iff check_276f5d20afaa_54 x
example : tests check_276f5d20afaa_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
