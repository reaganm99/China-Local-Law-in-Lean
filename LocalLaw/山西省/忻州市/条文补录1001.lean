import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0862ef7bf1b2_33 : Rule := ⟨"0862ef7bf1b2_33", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_0862ef7bf1b2_33 (x : Evidence) :
    review check_0862ef7bf1b2_33 x = .follow ↔ supported check_0862ef7bf1b2_33 x :=
  supported_iff check_0862ef7bf1b2_33 x
example : tests check_0862ef7bf1b2_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0862ef7bf1b2_37 : Rule := ⟨"0862ef7bf1b2_37", .criminal, "构成犯罪的"⟩
theorem rule_0862ef7bf1b2_37 (x : Evidence) :
    review check_0862ef7bf1b2_37 x = .criminal ↔ supported check_0862ef7bf1b2_37 x :=
  supported_iff check_0862ef7bf1b2_37 x
example : tests check_0862ef7bf1b2_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_726f3aaf580b_24 : Rule := ⟨"726f3aaf580b_24", .criminal, "构成犯罪的"⟩
theorem rule_726f3aaf580b_24 (x : Evidence) :
    review check_726f3aaf580b_24 x = .criminal ↔ supported check_726f3aaf580b_24 x :=
  supported_iff check_726f3aaf580b_24 x
example : tests check_726f3aaf580b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_77e73790b1e4_31 : Rule := ⟨"77e73790b1e4_31", .criminal, "构成犯罪的"⟩
theorem rule_77e73790b1e4_31 (x : Evidence) :
    review check_77e73790b1e4_31 x = .criminal ↔ supported check_77e73790b1e4_31 x :=
  supported_iff check_77e73790b1e4_31 x
example : tests check_77e73790b1e4_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd9d1d476297_30 : Rule := ⟨"dd9d1d476297_30", .criminal, "构成犯罪的"⟩
theorem rule_dd9d1d476297_30 (x : Evidence) :
    review check_dd9d1d476297_30 x = .criminal ↔ supported check_dd9d1d476297_30 x :=
  supported_iff check_dd9d1d476297_30 x
example : tests check_dd9d1d476297_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbe16b5affee_29 : Rule := ⟨"bbe16b5affee_29", .criminal, "构成犯罪的"⟩
theorem rule_bbe16b5affee_29 (x : Evidence) :
    review check_bbe16b5affee_29 x = .criminal ↔ supported check_bbe16b5affee_29 x :=
  supported_iff check_bbe16b5affee_29 x
example : tests check_bbe16b5affee_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67704c2485db_43 : Rule := ⟨"67704c2485db_43", .criminal, "构成犯罪的"⟩
theorem rule_67704c2485db_43 (x : Evidence) :
    review check_67704c2485db_43 x = .criminal ↔ supported check_67704c2485db_43 x :=
  supported_iff check_67704c2485db_43 x
example : tests check_67704c2485db_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9ee8a9e03da_23 : Rule := ⟨"f9ee8a9e03da_23", .criminal, "构成犯罪的"⟩
theorem rule_f9ee8a9e03da_23 (x : Evidence) :
    review check_f9ee8a9e03da_23 x = .criminal ↔ supported check_f9ee8a9e03da_23 x :=
  supported_iff check_f9ee8a9e03da_23 x
example : tests check_f9ee8a9e03da_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十六条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_e15bc0ea569d_26 : Rule := ⟨"e15bc0ea569d_26", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_e15bc0ea569d_26 (x : Evidence) :
    review check_e15bc0ea569d_26 x = .follow ↔ supported check_e15bc0ea569d_26 x :=
  supported_iff check_e15bc0ea569d_26 x
example : tests check_e15bc0ea569d_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e15bc0ea569d_28 : Rule := ⟨"e15bc0ea569d_28", .criminal, "构成犯罪的"⟩
theorem rule_e15bc0ea569d_28 (x : Evidence) :
    review check_e15bc0ea569d_28 x = .criminal ↔ supported check_e15bc0ea569d_28 x :=
  supported_iff check_e15bc0ea569d_28 x
example : tests check_e15bc0ea569d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9a31a5a3abc_47 : Rule := ⟨"b9a31a5a3abc_47", .criminal, "构成犯罪的"⟩
theorem rule_b9a31a5a3abc_47 (x : Evidence) :
    review check_b9a31a5a3abc_47 x = .criminal ↔ supported check_b9a31a5a3abc_47 x :=
  supported_iff check_b9a31a5a3abc_47 x
example : tests check_b9a31a5a3abc_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84180c84804b_25 : Rule := ⟨"84180c84804b_25", .criminal, "构成犯罪的"⟩
theorem rule_84180c84804b_25 (x : Evidence) :
    review check_84180c84804b_25 x = .criminal ↔ supported check_84180c84804b_25 x :=
  supported_iff check_84180c84804b_25 x
example : tests check_84180c84804b_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7661bf7ace8c_28 : Rule := ⟨"7661bf7ace8c_28", .criminal, "构成犯罪的"⟩
theorem rule_7661bf7ace8c_28 (x : Evidence) :
    review check_7661bf7ace8c_28 x = .criminal ↔ supported check_7661bf7ace8c_28 x :=
  supported_iff check_7661bf7ace8c_28 x
example : tests check_7661bf7ace8c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2f38f12b7e2_32 : Rule := ⟨"b2f38f12b7e2_32", .criminal, "构成犯罪的"⟩
theorem rule_b2f38f12b7e2_32 (x : Evidence) :
    review check_b2f38f12b7e2_32 x = .criminal ↔ supported check_b2f38f12b7e2_32 x :=
  supported_iff check_b2f38f12b7e2_32 x
example : tests check_b2f38f12b7e2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c120e6d173dc_21 : Rule := ⟨"c120e6d173dc_21", .criminal, "构成犯罪的"⟩
theorem rule_c120e6d173dc_21 (x : Evidence) :
    review check_c120e6d173dc_21 x = .criminal ↔ supported check_c120e6d173dc_21 x :=
  supported_iff check_c120e6d173dc_21 x
example : tests check_c120e6d173dc_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
