import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59faf37ad97a_81 : Rule := ⟨"59faf37ad97a_81", .criminal, "构成犯罪的"⟩
theorem rule_59faf37ad97a_81 (x : Evidence) :
    review check_59faf37ad97a_81 x = .criminal ↔ supported check_59faf37ad97a_81 x :=
  supported_iff check_59faf37ad97a_81 x
example : tests check_59faf37ad97a_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十三条（节选）　违反本条例规定的其他行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_59faf37ad97a_83 : Rule := ⟨"59faf37ad97a_83", .regulations, "违反本条例规定的其他行为，法律、法规另有处罚规定的"⟩
theorem rule_59faf37ad97a_83 (x : Evidence) :
    review check_59faf37ad97a_83 x = .follow ↔ supported check_59faf37ad97a_83 x :=
  supported_iff check_59faf37ad97a_83 x
example : tests check_59faf37ad97a_83 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5f1390bb0a3_29 : Rule := ⟨"b5f1390bb0a3_29", .criminal, "构成犯罪的"⟩
theorem rule_b5f1390bb0a3_29 (x : Evidence) :
    review check_b5f1390bb0a3_29 x = .criminal ↔ supported check_b5f1390bb0a3_29 x :=
  supported_iff check_b5f1390bb0a3_29 x
example : tests check_b5f1390bb0a3_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d7f81370d13_58 : Rule := ⟨"5d7f81370d13_58", .criminal, "构成犯罪的"⟩
theorem rule_5d7f81370d13_58 (x : Evidence) :
    review check_5d7f81370d13_58 x = .criminal ↔ supported check_5d7f81370d13_58 x :=
  supported_iff check_5d7f81370d13_58 x
example : tests check_5d7f81370d13_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
