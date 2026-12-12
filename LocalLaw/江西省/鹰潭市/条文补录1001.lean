import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af2cd6381c2d_13 : Rule := ⟨"af2cd6381c2d_13", .criminal, "构成犯罪的"⟩
theorem rule_af2cd6381c2d_13 (x : Evidence) :
    review check_af2cd6381c2d_13 x = .criminal ↔ supported check_af2cd6381c2d_13 x :=
  supported_iff check_af2cd6381c2d_13 x
example : tests check_af2cd6381c2d_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_344396f4155e_21 : Rule := ⟨"344396f4155e_21", .criminal, "构成犯罪的"⟩
theorem rule_344396f4155e_21 (x : Evidence) :
    review check_344396f4155e_21 x = .criminal ↔ supported check_344396f4155e_21 x :=
  supported_iff check_344396f4155e_21 x
example : tests check_344396f4155e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc6261e59dc5_47 : Rule := ⟨"bc6261e59dc5_47", .criminal, "构成犯罪的"⟩
theorem rule_bc6261e59dc5_47 (x : Evidence) :
    review check_bc6261e59dc5_47 x = .criminal ↔ supported check_bc6261e59dc5_47 x :=
  supported_iff check_bc6261e59dc5_47 x
example : tests check_bc6261e59dc5_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0f5bd8db979_23 : Rule := ⟨"d0f5bd8db979_23", .criminal, "构成犯罪的"⟩
theorem rule_d0f5bd8db979_23 (x : Evidence) :
    review check_d0f5bd8db979_23 x = .criminal ↔ supported check_d0f5bd8db979_23 x :=
  supported_iff check_d0f5bd8db979_23 x
example : tests check_d0f5bd8db979_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da7cffb11d15_19 : Rule := ⟨"da7cffb11d15_19", .criminal, "构成犯罪的"⟩
theorem rule_da7cffb11d15_19 (x : Evidence) :
    review check_da7cffb11d15_19 x = .criminal ↔ supported check_da7cffb11d15_19 x :=
  supported_iff check_da7cffb11d15_19 x
example : tests check_da7cffb11d15_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_da7cffb11d15_20 : Rule := ⟨"da7cffb11d15_20", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_da7cffb11d15_20 (x : Evidence) :
    review check_da7cffb11d15_20 x = .follow ↔ supported check_da7cffb11d15_20 x :=
  supported_iff check_da7cffb11d15_20 x
example : tests check_da7cffb11d15_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9c1d544fdb0_20 : Rule := ⟨"b9c1d544fdb0_20", .criminal, "构成犯罪的"⟩
theorem rule_b9c1d544fdb0_20 (x : Evidence) :
    review check_b9c1d544fdb0_20 x = .criminal ↔ supported check_b9c1d544fdb0_20 x :=
  supported_iff check_b9c1d544fdb0_20 x
example : tests check_b9c1d544fdb0_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
