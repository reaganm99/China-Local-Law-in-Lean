import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_503b1aa3c4d5_30 : Rule := ⟨"503b1aa3c4d5_30", .criminal, "构成犯罪的"⟩
theorem rule_503b1aa3c4d5_30 (x : Evidence) :
    review check_503b1aa3c4d5_30 x = .criminal ↔ supported check_503b1aa3c4d5_30 x :=
  supported_iff check_503b1aa3c4d5_30 x
example : tests check_503b1aa3c4d5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_557ac8777303_25 : Rule := ⟨"557ac8777303_25", .criminal, "构成犯罪的"⟩
theorem rule_557ac8777303_25 (x : Evidence) :
    review check_557ac8777303_25 x = .criminal ↔ supported check_557ac8777303_25 x :=
  supported_iff check_557ac8777303_25 x
example : tests check_557ac8777303_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ca042374963_27 : Rule := ⟨"0ca042374963_27", .criminal, "构成犯罪的"⟩
theorem rule_0ca042374963_27 (x : Evidence) :
    review check_0ca042374963_27 x = .criminal ↔ supported check_0ca042374963_27 x :=
  supported_iff check_0ca042374963_27 x
example : tests check_0ca042374963_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
