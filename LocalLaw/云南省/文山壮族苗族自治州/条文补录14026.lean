import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c051385cd0d4_45 : Rule := ⟨"c051385cd0d4_45", .criminal, "构成犯罪的"⟩
theorem rule_c051385cd0d4_45 (x : Evidence) :
    review check_c051385cd0d4_45 x = .criminal ↔ supported check_c051385cd0d4_45 x :=
  supported_iff check_c051385cd0d4_45 x
example : tests check_c051385cd0d4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_118e54c98881_31 : Rule := ⟨"118e54c98881_31", .criminal, "构成犯罪的"⟩
theorem rule_118e54c98881_31 (x : Evidence) :
    review check_118e54c98881_31 x = .criminal ↔ supported check_118e54c98881_31 x :=
  supported_iff check_118e54c98881_31 x
example : tests check_118e54c98881_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f296c1890c0_29 : Rule := ⟨"9f296c1890c0_29", .criminal, "构成犯罪的"⟩
theorem rule_9f296c1890c0_29 (x : Evidence) :
    review check_9f296c1890c0_29 x = .criminal ↔ supported check_9f296c1890c0_29 x :=
  supported_iff check_9f296c1890c0_29 x
example : tests check_9f296c1890c0_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
