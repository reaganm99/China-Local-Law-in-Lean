import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42a641fe546f_44 : Rule := ⟨"42a641fe546f_44", .criminal, "构成犯罪的"⟩
theorem rule_42a641fe546f_44 (x : Evidence) :
    review check_42a641fe546f_44 x = .criminal ↔ supported check_42a641fe546f_44 x :=
  supported_iff check_42a641fe546f_44 x
example : tests check_42a641fe546f_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1606ed57b61b_17 : Rule := ⟨"1606ed57b61b_17", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1606ed57b61b_17 (x : Evidence) :
    review check_1606ed57b61b_17 x = .follow ↔ supported check_1606ed57b61b_17 x :=
  supported_iff check_1606ed57b61b_17 x
example : tests check_1606ed57b61b_17 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bee37c14c0c_36 : Rule := ⟨"7bee37c14c0c_36", .criminal, "构成犯罪的"⟩
theorem rule_7bee37c14c0c_36 (x : Evidence) :
    review check_7bee37c14c0c_36 x = .criminal ↔ supported check_7bee37c14c0c_36 x :=
  supported_iff check_7bee37c14c0c_36 x
example : tests check_7bee37c14c0c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bee37c14c0c_37 : Rule := ⟨"7bee37c14c0c_37", .criminal, "构成犯罪的"⟩
theorem rule_7bee37c14c0c_37 (x : Evidence) :
    review check_7bee37c14c0c_37 x = .criminal ↔ supported check_7bee37c14c0c_37 x :=
  supported_iff check_7bee37c14c0c_37 x
example : tests check_7bee37c14c0c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff0f08617738_41 : Rule := ⟨"ff0f08617738_41", .criminal, "构成犯罪的"⟩
theorem rule_ff0f08617738_41 (x : Evidence) :
    review check_ff0f08617738_41 x = .criminal ↔ supported check_ff0f08617738_41 x :=
  supported_iff check_ff0f08617738_41 x
example : tests check_ff0f08617738_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff0f08617738_43 : Rule := ⟨"ff0f08617738_43", .criminal, "构成犯罪的"⟩
theorem rule_ff0f08617738_43 (x : Evidence) :
    review check_ff0f08617738_43 x = .criminal ↔ supported check_ff0f08617738_43 x :=
  supported_iff check_ff0f08617738_43 x
example : tests check_ff0f08617738_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_325032f06bc0_40 : Rule := ⟨"325032f06bc0_40", .criminal, "构成犯罪的"⟩
theorem rule_325032f06bc0_40 (x : Evidence) :
    review check_325032f06bc0_40 x = .criminal ↔ supported check_325032f06bc0_40 x :=
  supported_iff check_325032f06bc0_40 x
example : tests check_325032f06bc0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb38f7e91d65_45 : Rule := ⟨"eb38f7e91d65_45", .criminal, "构成犯罪的"⟩
theorem rule_eb38f7e91d65_45 (x : Evidence) :
    review check_eb38f7e91d65_45 x = .criminal ↔ supported check_eb38f7e91d65_45 x :=
  supported_iff check_eb38f7e91d65_45 x
example : tests check_eb38f7e91d65_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f545c813c3d9_42 : Rule := ⟨"f545c813c3d9_42", .criminal, "构成犯罪的"⟩
theorem rule_f545c813c3d9_42 (x : Evidence) :
    review check_f545c813c3d9_42 x = .criminal ↔ supported check_f545c813c3d9_42 x :=
  supported_iff check_f545c813c3d9_42 x
example : tests check_f545c813c3d9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f545c813c3d9_43 : Rule := ⟨"f545c813c3d9_43", .criminal, "构成犯罪的"⟩
theorem rule_f545c813c3d9_43 (x : Evidence) :
    review check_f545c813c3d9_43 x = .criminal ↔ supported check_f545c813c3d9_43 x :=
  supported_iff check_f545c813c3d9_43 x
example : tests check_f545c813c3d9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bb08f1a1c01_40 : Rule := ⟨"7bb08f1a1c01_40", .criminal, "构成犯罪的"⟩
theorem rule_7bb08f1a1c01_40 (x : Evidence) :
    review check_7bb08f1a1c01_40 x = .criminal ↔ supported check_7bb08f1a1c01_40 x :=
  supported_iff check_7bb08f1a1c01_40 x
example : tests check_7bb08f1a1c01_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bb08f1a1c01_41 : Rule := ⟨"7bb08f1a1c01_41", .criminal, "构成犯罪的"⟩
theorem rule_7bb08f1a1c01_41 (x : Evidence) :
    review check_7bb08f1a1c01_41 x = .criminal ↔ supported check_7bb08f1a1c01_41 x :=
  supported_iff check_7bb08f1a1c01_41 x
example : tests check_7bb08f1a1c01_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f20e1015ece9_61 : Rule := ⟨"f20e1015ece9_61", .criminal, "构成犯罪的"⟩
theorem rule_f20e1015ece9_61 (x : Evidence) :
    review check_f20e1015ece9_61 x = .criminal ↔ supported check_f20e1015ece9_61 x :=
  supported_iff check_f20e1015ece9_61 x
example : tests check_f20e1015ece9_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a2b557dc59b_60 : Rule := ⟨"3a2b557dc59b_60", .criminal, "构成犯罪的"⟩
theorem rule_3a2b557dc59b_60 (x : Evidence) :
    review check_3a2b557dc59b_60 x = .criminal ↔ supported check_3a2b557dc59b_60 x :=
  supported_iff check_3a2b557dc59b_60 x
example : tests check_3a2b557dc59b_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba9d2c273243_62 : Rule := ⟨"ba9d2c273243_62", .criminal, "构成犯罪的"⟩
theorem rule_ba9d2c273243_62 (x : Evidence) :
    review check_ba9d2c273243_62 x = .criminal ↔ supported check_ba9d2c273243_62 x :=
  supported_iff check_ba9d2c273243_62 x
example : tests check_ba9d2c273243_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba9d2c273243_63 : Rule := ⟨"ba9d2c273243_63", .criminal, "构成犯罪的"⟩
theorem rule_ba9d2c273243_63 (x : Evidence) :
    review check_ba9d2c273243_63 x = .criminal ↔ supported check_ba9d2c273243_63 x :=
  supported_iff check_ba9d2c273243_63 x
example : tests check_ba9d2c273243_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
