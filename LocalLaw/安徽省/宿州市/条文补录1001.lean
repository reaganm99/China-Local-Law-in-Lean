import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ad63e44c3c02_35 : Rule := ⟨"ad63e44c3c02_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ad63e44c3c02_35 (x : Evidence) :
    review check_ad63e44c3c02_35 x = .follow ↔ supported check_ad63e44c3c02_35 x :=
  supported_iff check_ad63e44c3c02_35 x
example : tests check_ad63e44c3c02_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a359bb679691_29 : Rule := ⟨"a359bb679691_29", .criminal, "构成犯罪的"⟩
theorem rule_a359bb679691_29 (x : Evidence) :
    review check_a359bb679691_29 x = .criminal ↔ supported check_a359bb679691_29 x :=
  supported_iff check_a359bb679691_29 x
example : tests check_a359bb679691_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f22c159645e_36 : Rule := ⟨"1f22c159645e_36", .criminal, "构成犯罪的"⟩
theorem rule_1f22c159645e_36 (x : Evidence) :
    review check_1f22c159645e_36 x = .criminal ↔ supported check_1f22c159645e_36 x :=
  supported_iff check_1f22c159645e_36 x
example : tests check_1f22c159645e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14f988fc7124_40 : Rule := ⟨"14f988fc7124_40", .criminal, "构成犯罪的"⟩
theorem rule_14f988fc7124_40 (x : Evidence) :
    review check_14f988fc7124_40 x = .criminal ↔ supported check_14f988fc7124_40 x :=
  supported_iff check_14f988fc7124_40 x
example : tests check_14f988fc7124_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_144c768c5c3d_43 : Rule := ⟨"144c768c5c3d_43", .criminal, "构成犯罪的"⟩
theorem rule_144c768c5c3d_43 (x : Evidence) :
    review check_144c768c5c3d_43 x = .criminal ↔ supported check_144c768c5c3d_43 x :=
  supported_iff check_144c768c5c3d_43 x
example : tests check_144c768c5c3d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_194f2de6a466_43 : Rule := ⟨"194f2de6a466_43", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_194f2de6a466_43 (x : Evidence) :
    review check_194f2de6a466_43 x = .follow ↔ supported check_194f2de6a466_43 x :=
  supported_iff check_194f2de6a466_43 x
example : tests check_194f2de6a466_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_194f2de6a466_44 : Rule := ⟨"194f2de6a466_44", .criminal, "构成犯罪的"⟩
theorem rule_194f2de6a466_44 (x : Evidence) :
    review check_194f2de6a466_44 x = .criminal ↔ supported check_194f2de6a466_44 x :=
  supported_iff check_194f2de6a466_44 x
example : tests check_194f2de6a466_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
