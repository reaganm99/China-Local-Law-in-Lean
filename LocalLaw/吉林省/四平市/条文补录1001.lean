import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2289e226f3f_39 : Rule := ⟨"c2289e226f3f_39", .criminal, "构成犯罪的"⟩
theorem rule_c2289e226f3f_39 (x : Evidence) :
    review check_c2289e226f3f_39 x = .criminal ↔ supported check_c2289e226f3f_39 x :=
  supported_iff check_c2289e226f3f_39 x
example : tests check_c2289e226f3f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acbcc32b65b7_21 : Rule := ⟨"acbcc32b65b7_21", .criminal, "构成犯罪的"⟩
theorem rule_acbcc32b65b7_21 (x : Evidence) :
    review check_acbcc32b65b7_21 x = .criminal ↔ supported check_acbcc32b65b7_21 x :=
  supported_iff check_acbcc32b65b7_21 x
example : tests check_acbcc32b65b7_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acbcc32b65b7_22 : Rule := ⟨"acbcc32b65b7_22", .criminal, "构成犯罪的"⟩
theorem rule_acbcc32b65b7_22 (x : Evidence) :
    review check_acbcc32b65b7_22 x = .criminal ↔ supported check_acbcc32b65b7_22 x :=
  supported_iff check_acbcc32b65b7_22 x
example : tests check_acbcc32b65b7_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acbcc32b65b7_23 : Rule := ⟨"acbcc32b65b7_23", .criminal, "构成犯罪的"⟩
theorem rule_acbcc32b65b7_23 (x : Evidence) :
    review check_acbcc32b65b7_23 x = .criminal ↔ supported check_acbcc32b65b7_23 x :=
  supported_iff check_acbcc32b65b7_23 x
example : tests check_acbcc32b65b7_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
