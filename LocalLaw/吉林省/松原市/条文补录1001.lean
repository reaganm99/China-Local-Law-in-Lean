import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_940757cafb8c_54 : Rule := ⟨"940757cafb8c_54", .criminal, "构成犯罪的"⟩
theorem rule_940757cafb8c_54 (x : Evidence) :
    review check_940757cafb8c_54 x = .criminal ↔ supported check_940757cafb8c_54 x :=
  supported_iff check_940757cafb8c_54 x
example : tests check_940757cafb8c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf90b48eede3_34 : Rule := ⟨"cf90b48eede3_34", .criminal, "构成犯罪的"⟩
theorem rule_cf90b48eede3_34 (x : Evidence) :
    review check_cf90b48eede3_34 x = .criminal ↔ supported check_cf90b48eede3_34 x :=
  supported_iff check_cf90b48eede3_34 x
example : tests check_cf90b48eede3_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a3af22f897c6_43 : Rule := ⟨"a3af22f897c6_43", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_a3af22f897c6_43 (x : Evidence) :
    review check_a3af22f897c6_43 x = .follow ↔ supported check_a3af22f897c6_43 x :=
  supported_iff check_a3af22f897c6_43 x
example : tests check_a3af22f897c6_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3af22f897c6_44 : Rule := ⟨"a3af22f897c6_44", .criminal, "构成犯罪的"⟩
theorem rule_a3af22f897c6_44 (x : Evidence) :
    review check_a3af22f897c6_44 x = .criminal ↔ supported check_a3af22f897c6_44 x :=
  supported_iff check_a3af22f897c6_44 x
example : tests check_a3af22f897c6_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3af22f897c6_45 : Rule := ⟨"a3af22f897c6_45", .criminal, "构成犯罪的"⟩
theorem rule_a3af22f897c6_45 (x : Evidence) :
    review check_a3af22f897c6_45 x = .criminal ↔ supported check_a3af22f897c6_45 x :=
  supported_iff check_a3af22f897c6_45 x
example : tests check_a3af22f897c6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cefe34b2d1a_13 : Rule := ⟨"9cefe34b2d1a_13", .criminal, "构成犯罪的"⟩
theorem rule_9cefe34b2d1a_13 (x : Evidence) :
    review check_9cefe34b2d1a_13 x = .criminal ↔ supported check_9cefe34b2d1a_13 x :=
  supported_iff check_9cefe34b2d1a_13 x
example : tests check_9cefe34b2d1a_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cefe34b2d1a_14 : Rule := ⟨"9cefe34b2d1a_14", .criminal, "构成犯罪的"⟩
theorem rule_9cefe34b2d1a_14 (x : Evidence) :
    review check_9cefe34b2d1a_14 x = .criminal ↔ supported check_9cefe34b2d1a_14 x :=
  supported_iff check_9cefe34b2d1a_14 x
example : tests check_9cefe34b2d1a_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
