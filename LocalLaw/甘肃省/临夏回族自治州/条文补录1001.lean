import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_964f80f2700f_51 : Rule := ⟨"964f80f2700f_51", .criminal, "构成犯罪的"⟩
theorem rule_964f80f2700f_51 (x : Evidence) :
    review check_964f80f2700f_51 x = .criminal ↔ supported check_964f80f2700f_51 x :=
  supported_iff check_964f80f2700f_51 x
example : tests check_964f80f2700f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_964f80f2700f_52 : Rule := ⟨"964f80f2700f_52", .criminal, "构成犯罪的"⟩
theorem rule_964f80f2700f_52 (x : Evidence) :
    review check_964f80f2700f_52 x = .criminal ↔ supported check_964f80f2700f_52 x :=
  supported_iff check_964f80f2700f_52 x
example : tests check_964f80f2700f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
