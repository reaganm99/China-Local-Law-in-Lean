import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c75d590da3b6_18 : Rule := ⟨"c75d590da3b6_18", .criminal, "构成犯罪的"⟩
theorem rule_c75d590da3b6_18 (x : Evidence) :
    review check_c75d590da3b6_18 x = .criminal ↔ supported check_c75d590da3b6_18 x :=
  supported_iff check_c75d590da3b6_18 x
example : tests check_c75d590da3b6_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52b1ad72c27d_30 : Rule := ⟨"52b1ad72c27d_30", .criminal, "构成犯罪的"⟩
theorem rule_52b1ad72c27d_30 (x : Evidence) :
    review check_52b1ad72c27d_30 x = .criminal ↔ supported check_52b1ad72c27d_30 x :=
  supported_iff check_52b1ad72c27d_30 x
example : tests check_52b1ad72c27d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
