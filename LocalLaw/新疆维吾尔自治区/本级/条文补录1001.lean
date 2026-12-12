import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4959a571f2ad_59 : Rule := ⟨"4959a571f2ad_59", .criminal, "构成犯罪的"⟩
theorem rule_4959a571f2ad_59 (x : Evidence) :
    review check_4959a571f2ad_59 x = .criminal ↔ supported check_4959a571f2ad_59 x :=
  supported_iff check_4959a571f2ad_59 x
example : tests check_4959a571f2ad_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a983a44f3999_66 : Rule := ⟨"a983a44f3999_66", .criminal, "构成犯罪的"⟩
theorem rule_a983a44f3999_66 (x : Evidence) :
    review check_a983a44f3999_66 x = .criminal ↔ supported check_a983a44f3999_66 x :=
  supported_iff check_a983a44f3999_66 x
example : tests check_a983a44f3999_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3afcb192b6e7_29 : Rule := ⟨"3afcb192b6e7_29", .criminal, "构成犯罪的"⟩
theorem rule_3afcb192b6e7_29 (x : Evidence) :
    review check_3afcb192b6e7_29 x = .criminal ↔ supported check_3afcb192b6e7_29 x :=
  supported_iff check_3afcb192b6e7_29 x
example : tests check_3afcb192b6e7_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
