import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76a53ed93c63_54 : Rule := ⟨"76a53ed93c63_54", .criminal, "构成犯罪的"⟩
theorem rule_76a53ed93c63_54 (x : Evidence) :
    review check_76a53ed93c63_54 x = .criminal ↔ supported check_76a53ed93c63_54 x :=
  supported_iff check_76a53ed93c63_54 x
example : tests check_76a53ed93c63_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76a53ed93c63_56 : Rule := ⟨"76a53ed93c63_56", .criminal, "构成犯罪的"⟩
theorem rule_76a53ed93c63_56 (x : Evidence) :
    review check_76a53ed93c63_56 x = .criminal ↔ supported check_76a53ed93c63_56 x :=
  supported_iff check_76a53ed93c63_56 x
example : tests check_76a53ed93c63_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c603a37ff111_35 : Rule := ⟨"c603a37ff111_35", .criminal, "构成犯罪的"⟩
theorem rule_c603a37ff111_35 (x : Evidence) :
    review check_c603a37ff111_35 x = .criminal ↔ supported check_c603a37ff111_35 x :=
  supported_iff check_c603a37ff111_35 x
example : tests check_c603a37ff111_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c603a37ff111_36 : Rule := ⟨"c603a37ff111_36", .criminal, "构成犯罪的"⟩
theorem rule_c603a37ff111_36 (x : Evidence) :
    review check_c603a37ff111_36 x = .criminal ↔ supported check_c603a37ff111_36 x :=
  supported_iff check_c603a37ff111_36 x
example : tests check_c603a37ff111_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_031f7a523a6c_51 : Rule := ⟨"031f7a523a6c_51", .criminal, "构成犯罪的"⟩
theorem rule_031f7a523a6c_51 (x : Evidence) :
    review check_031f7a523a6c_51 x = .criminal ↔ supported check_031f7a523a6c_51 x :=
  supported_iff check_031f7a523a6c_51 x
example : tests check_031f7a523a6c_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
