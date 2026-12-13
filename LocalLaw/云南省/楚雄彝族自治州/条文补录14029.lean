import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_faceed255dce_19 : Rule := ⟨"faceed255dce_19", .criminal, "构成犯罪的"⟩
theorem rule_faceed255dce_19 (x : Evidence) :
    review check_faceed255dce_19 x = .criminal ↔ supported check_faceed255dce_19 x :=
  supported_iff check_faceed255dce_19 x
example : tests check_faceed255dce_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_bbf0491bf909_30 : Rule := ⟨"bbf0491bf909_30", .criminal, "构成犯罪的"⟩
theorem rule_bbf0491bf909_30 (x : Evidence) :
    review check_bbf0491bf909_30 x = .criminal ↔ supported check_bbf0491bf909_30 x :=
  supported_iff check_bbf0491bf909_30 x
example : tests check_bbf0491bf909_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5982e5ac7c04_33 : Rule := ⟨"5982e5ac7c04_33", .criminal, "构成犯罪的"⟩
theorem rule_5982e5ac7c04_33 (x : Evidence) :
    review check_5982e5ac7c04_33 x = .criminal ↔ supported check_5982e5ac7c04_33 x :=
  supported_iff check_5982e5ac7c04_33 x
example : tests check_5982e5ac7c04_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
