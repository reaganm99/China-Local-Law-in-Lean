import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_703164445cdc_33 : Rule := ⟨"703164445cdc_33", .criminal, "构成犯罪的"⟩
theorem rule_703164445cdc_33 (x : Evidence) :
    review check_703164445cdc_33 x = .criminal ↔ supported check_703164445cdc_33 x :=
  supported_iff check_703164445cdc_33 x
example : tests check_703164445cdc_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_703164445cdc_34 : Rule := ⟨"703164445cdc_34", .criminal, "构成犯罪的"⟩
theorem rule_703164445cdc_34 (x : Evidence) :
    review check_703164445cdc_34 x = .criminal ↔ supported check_703164445cdc_34 x :=
  supported_iff check_703164445cdc_34 x
example : tests check_703164445cdc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第四十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d944cdefc289_43 : Rule := ⟨"d944cdefc289_43", .regulations, "法律、法规另有规定的"⟩
theorem rule_d944cdefc289_43 (x : Evidence) :
    review check_d944cdefc289_43 x = .follow ↔ supported check_d944cdefc289_43 x :=
  supported_iff check_d944cdefc289_43 x
example : tests check_d944cdefc289_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
