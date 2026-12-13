import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bed2e30dbb4_20 : Rule := ⟨"4bed2e30dbb4_20", .criminal, "构成犯罪的"⟩
theorem rule_4bed2e30dbb4_20 (x : Evidence) :
    review check_4bed2e30dbb4_20 x = .criminal ↔ supported check_4bed2e30dbb4_20 x :=
  supported_iff check_4bed2e30dbb4_20 x
example : tests check_4bed2e30dbb4_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e806c429d3f_24 : Rule := ⟨"9e806c429d3f_24", .criminal, "构成犯罪的"⟩
theorem rule_9e806c429d3f_24 (x : Evidence) :
    review check_9e806c429d3f_24 x = .criminal ↔ supported check_9e806c429d3f_24 x :=
  supported_iff check_9e806c429d3f_24 x
example : tests check_9e806c429d3f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
