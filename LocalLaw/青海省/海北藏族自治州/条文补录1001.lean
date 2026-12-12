import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f7d6001e15f_46 : Rule := ⟨"5f7d6001e15f_46", .criminal, "构成犯罪的"⟩
theorem rule_5f7d6001e15f_46 (x : Evidence) :
    review check_5f7d6001e15f_46 x = .criminal ↔ supported check_5f7d6001e15f_46 x :=
  supported_iff check_5f7d6001e15f_46 x
example : tests check_5f7d6001e15f_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70dc30a3bc9b_45 : Rule := ⟨"70dc30a3bc9b_45", .criminal, "构成犯罪的"⟩
theorem rule_70dc30a3bc9b_45 (x : Evidence) :
    review check_70dc30a3bc9b_45 x = .criminal ↔ supported check_70dc30a3bc9b_45 x :=
  supported_iff check_70dc30a3bc9b_45 x
example : tests check_70dc30a3bc9b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
