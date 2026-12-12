import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c428dda46f2_37 : Rule := ⟨"2c428dda46f2_37", .criminal, "构成犯罪的"⟩
theorem rule_2c428dda46f2_37 (x : Evidence) :
    review check_2c428dda46f2_37 x = .criminal ↔ supported check_2c428dda46f2_37 x :=
  supported_iff check_2c428dda46f2_37 x
example : tests check_2c428dda46f2_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31e098dac39d_26 : Rule := ⟨"31e098dac39d_26", .criminal, "构成犯罪的"⟩
theorem rule_31e098dac39d_26 (x : Evidence) :
    review check_31e098dac39d_26 x = .criminal ↔ supported check_31e098dac39d_26 x :=
  supported_iff check_31e098dac39d_26 x
example : tests check_31e098dac39d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
