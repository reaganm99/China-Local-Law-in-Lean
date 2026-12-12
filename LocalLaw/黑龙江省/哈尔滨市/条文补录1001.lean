import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2d3751c88c0_33 : Rule := ⟨"b2d3751c88c0_33", .criminal, "构成犯罪的"⟩
theorem rule_b2d3751c88c0_33 (x : Evidence) :
    review check_b2d3751c88c0_33 x = .criminal ↔ supported check_b2d3751c88c0_33 x :=
  supported_iff check_b2d3751c88c0_33 x
example : tests check_b2d3751c88c0_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2d3751c88c0_34 : Rule := ⟨"b2d3751c88c0_34", .criminal, "构成犯罪的"⟩
theorem rule_b2d3751c88c0_34 (x : Evidence) :
    review check_b2d3751c88c0_34 x = .criminal ↔ supported check_b2d3751c88c0_34 x :=
  supported_iff check_b2d3751c88c0_34 x
example : tests check_b2d3751c88c0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09fb2516b39b_26 : Rule := ⟨"09fb2516b39b_26", .criminal, "构成犯罪的"⟩
theorem rule_09fb2516b39b_26 (x : Evidence) :
    review check_09fb2516b39b_26 x = .criminal ↔ supported check_09fb2516b39b_26 x :=
  supported_iff check_09fb2516b39b_26 x
example : tests check_09fb2516b39b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三十四条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_8b7cb6ae18ec_34 : Rule := ⟨"8b7cb6ae18ec_34", .criminal, "构成犯罪的"⟩
theorem rule_8b7cb6ae18ec_34 (x : Evidence) :
    review check_8b7cb6ae18ec_34 x = .criminal ↔ supported check_8b7cb6ae18ec_34 x :=
  supported_iff check_8b7cb6ae18ec_34 x
example : tests check_8b7cb6ae18ec_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5c720787244a_37 : Rule := ⟨"5c720787244a_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5c720787244a_37 (x : Evidence) :
    review check_5c720787244a_37 x = .follow ↔ supported check_5c720787244a_37 x :=
  supported_iff check_5c720787244a_37 x
example : tests check_5c720787244a_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_0f638236db51_32 : Rule := ⟨"0f638236db51_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_0f638236db51_32 (x : Evidence) :
    review check_0f638236db51_32 x = .follow ↔ supported check_0f638236db51_32 x :=
  supported_iff check_0f638236db51_32 x
example : tests check_0f638236db51_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1011717703fe_43 : Rule := ⟨"1011717703fe_43", .criminal, "构成犯罪的"⟩
theorem rule_1011717703fe_43 (x : Evidence) :
    review check_1011717703fe_43 x = .criminal ↔ supported check_1011717703fe_43 x :=
  supported_iff check_1011717703fe_43 x
example : tests check_1011717703fe_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
