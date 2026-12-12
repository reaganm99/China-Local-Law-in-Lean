import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_aca150766727_65 : Rule := ⟨"aca150766727_65", .criminal, "构成犯罪的"⟩
theorem rule_aca150766727_65 (x : Evidence) :
    review check_aca150766727_65 x = .criminal ↔ supported check_aca150766727_65 x :=
  supported_iff check_aca150766727_65 x
example : tests check_aca150766727_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f81fb051c07_29 : Rule := ⟨"3f81fb051c07_29", .criminal, "构成犯罪的"⟩
theorem rule_3f81fb051c07_29 (x : Evidence) :
    review check_3f81fb051c07_29 x = .criminal ↔ supported check_3f81fb051c07_29 x :=
  supported_iff check_3f81fb051c07_29 x
example : tests check_3f81fb051c07_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f81fb051c07_30 : Rule := ⟨"3f81fb051c07_30", .criminal, "构成犯罪的"⟩
theorem rule_3f81fb051c07_30 (x : Evidence) :
    review check_3f81fb051c07_30 x = .criminal ↔ supported check_3f81fb051c07_30 x :=
  supported_iff check_3f81fb051c07_30 x
example : tests check_3f81fb051c07_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
