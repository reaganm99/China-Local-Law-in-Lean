import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_4ca2e7861668_6 : Rule := ⟨"4ca2e7861668_6", .regulations, "法律、法规另有规定的"⟩
theorem rule_4ca2e7861668_6 (x : Evidence) :
    review check_4ca2e7861668_6 x = .follow ↔ supported check_4ca2e7861668_6 x :=
  supported_iff check_4ca2e7861668_6 x
example : tests check_4ca2e7861668_6 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ca2e7861668_20 : Rule := ⟨"4ca2e7861668_20", .criminal, "构成犯罪的"⟩
theorem rule_4ca2e7861668_20 (x : Evidence) :
    review check_4ca2e7861668_20 x = .criminal ↔ supported check_4ca2e7861668_20 x :=
  supported_iff check_4ca2e7861668_20 x
example : tests check_4ca2e7861668_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05dff3cf953a_19 : Rule := ⟨"05dff3cf953a_19", .criminal, "构成犯罪的"⟩
theorem rule_05dff3cf953a_19 (x : Evidence) :
    review check_05dff3cf953a_19 x = .criminal ↔ supported check_05dff3cf953a_19 x :=
  supported_iff check_05dff3cf953a_19 x
example : tests check_05dff3cf953a_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
