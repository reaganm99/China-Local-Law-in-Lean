import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十三条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2e9d104412a2_33 : Rule := ⟨"2e9d104412a2_33", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2e9d104412a2_33 (x : Evidence) :
    review check_2e9d104412a2_33 x = .follow ↔ supported check_2e9d104412a2_33 x :=
  supported_iff check_2e9d104412a2_33 x
example : tests check_2e9d104412a2_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1074fba9df06_33 : Rule := ⟨"1074fba9df06_33", .criminal, "构成犯罪的"⟩
theorem rule_1074fba9df06_33 (x : Evidence) :
    review check_1074fba9df06_33 x = .criminal ↔ supported check_1074fba9df06_33 x :=
  supported_iff check_1074fba9df06_33 x
example : tests check_1074fba9df06_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1074fba9df06_34 : Rule := ⟨"1074fba9df06_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_1074fba9df06_34 (x : Evidence) :
    review check_1074fba9df06_34 x = .follow ↔ supported check_1074fba9df06_34 x :=
  supported_iff check_1074fba9df06_34 x
example : tests check_1074fba9df06_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d031c4f9c2b2_33 : Rule := ⟨"d031c4f9c2b2_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d031c4f9c2b2_33 (x : Evidence) :
    review check_d031c4f9c2b2_33 x = .follow ↔ supported check_d031c4f9c2b2_33 x :=
  supported_iff check_d031c4f9c2b2_33 x
example : tests check_d031c4f9c2b2_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d031c4f9c2b2_34 : Rule := ⟨"d031c4f9c2b2_34", .criminal, "构成犯罪的"⟩
theorem rule_d031c4f9c2b2_34 (x : Evidence) :
    review check_d031c4f9c2b2_34 x = .criminal ↔ supported check_d031c4f9c2b2_34 x :=
  supported_iff check_d031c4f9c2b2_34 x
example : tests check_d031c4f9c2b2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_31768060d934_18 : Rule := ⟨"31768060d934_18", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_31768060d934_18 (x : Evidence) :
    review check_31768060d934_18 x = .follow ↔ supported check_31768060d934_18 x :=
  supported_iff check_31768060d934_18 x
example : tests check_31768060d934_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_065526bfbc6a_45 : Rule := ⟨"065526bfbc6a_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_065526bfbc6a_45 (x : Evidence) :
    review check_065526bfbc6a_45 x = .follow ↔ supported check_065526bfbc6a_45 x :=
  supported_iff check_065526bfbc6a_45 x
example : tests check_065526bfbc6a_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_065526bfbc6a_48 : Rule := ⟨"065526bfbc6a_48", .criminal, "构成犯罪的"⟩
theorem rule_065526bfbc6a_48 (x : Evidence) :
    review check_065526bfbc6a_48 x = .criminal ↔ supported check_065526bfbc6a_48 x :=
  supported_iff check_065526bfbc6a_48 x
example : tests check_065526bfbc6a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a33f5a33cc2b_33 : Rule := ⟨"a33f5a33cc2b_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a33f5a33cc2b_33 (x : Evidence) :
    review check_a33f5a33cc2b_33 x = .follow ↔ supported check_a33f5a33cc2b_33 x :=
  supported_iff check_a33f5a33cc2b_33 x
example : tests check_a33f5a33cc2b_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a33f5a33cc2b_35 : Rule := ⟨"a33f5a33cc2b_35", .criminal, "构成犯罪的"⟩
theorem rule_a33f5a33cc2b_35 (x : Evidence) :
    review check_a33f5a33cc2b_35 x = .criminal ↔ supported check_a33f5a33cc2b_35 x :=
  supported_iff check_a33f5a33cc2b_35 x
example : tests check_a33f5a33cc2b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6e0584873b33_44 : Rule := ⟨"6e0584873b33_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_6e0584873b33_44 (x : Evidence) :
    review check_6e0584873b33_44 x = .follow ↔ supported check_6e0584873b33_44 x :=
  supported_iff check_6e0584873b33_44 x
example : tests check_6e0584873b33_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e0584873b33_61 : Rule := ⟨"6e0584873b33_61", .criminal, "构成犯罪的"⟩
theorem rule_6e0584873b33_61 (x : Evidence) :
    review check_6e0584873b33_61 x = .criminal ↔ supported check_6e0584873b33_61 x :=
  supported_iff check_6e0584873b33_61 x
example : tests check_6e0584873b33_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a3abd587f2f_13 : Rule := ⟨"3a3abd587f2f_13", .criminal, "构成犯罪的"⟩
theorem rule_3a3abd587f2f_13 (x : Evidence) :
    review check_3a3abd587f2f_13 x = .criminal ↔ supported check_3a3abd587f2f_13 x :=
  supported_iff check_3a3abd587f2f_13 x
example : tests check_3a3abd587f2f_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5feb71f4ca71_29 : Rule := ⟨"5feb71f4ca71_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5feb71f4ca71_29 (x : Evidence) :
    review check_5feb71f4ca71_29 x = .follow ↔ supported check_5feb71f4ca71_29 x :=
  supported_iff check_5feb71f4ca71_29 x
example : tests check_5feb71f4ca71_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第三十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5feb71f4ca71_33 : Rule := ⟨"5feb71f4ca71_33", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_5feb71f4ca71_33 (x : Evidence) :
    review check_5feb71f4ca71_33 x = .criminal ↔ supported check_5feb71f4ca71_33 x :=
  supported_iff check_5feb71f4ca71_33 x
example : tests check_5feb71f4ca71_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bfc63f50cca_46 : Rule := ⟨"6bfc63f50cca_46", .criminal, "构成犯罪的"⟩
theorem rule_6bfc63f50cca_46 (x : Evidence) :
    review check_6bfc63f50cca_46 x = .criminal ↔ supported check_6bfc63f50cca_46 x :=
  supported_iff check_6bfc63f50cca_46 x
example : tests check_6bfc63f50cca_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a125f218c58_40 : Rule := ⟨"7a125f218c58_40", .criminal, "构成犯罪的"⟩
theorem rule_7a125f218c58_40 (x : Evidence) :
    review check_7a125f218c58_40 x = .criminal ↔ supported check_7a125f218c58_40 x :=
  supported_iff check_7a125f218c58_40 x
example : tests check_7a125f218c58_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a125f218c58_43 : Rule := ⟨"7a125f218c58_43", .criminal, "构成犯罪的"⟩
theorem rule_7a125f218c58_43 (x : Evidence) :
    review check_7a125f218c58_43 x = .criminal ↔ supported check_7a125f218c58_43 x :=
  supported_iff check_7a125f218c58_43 x
example : tests check_7a125f218c58_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a070b3695fb3_31 : Rule := ⟨"a070b3695fb3_31", .criminal, "构成犯罪的"⟩
theorem rule_a070b3695fb3_31 (x : Evidence) :
    review check_a070b3695fb3_31 x = .criminal ↔ supported check_a070b3695fb3_31 x :=
  supported_iff check_a070b3695fb3_31 x
example : tests check_a070b3695fb3_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a070b3695fb3_32 : Rule := ⟨"a070b3695fb3_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a070b3695fb3_32 (x : Evidence) :
    review check_a070b3695fb3_32 x = .follow ↔ supported check_a070b3695fb3_32 x :=
  supported_iff check_a070b3695fb3_32 x
example : tests check_a070b3695fb3_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
