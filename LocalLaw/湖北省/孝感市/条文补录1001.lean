import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da7643d3e17b_50 : Rule := ⟨"da7643d3e17b_50", .criminal, "构成犯罪的"⟩
theorem rule_da7643d3e17b_50 (x : Evidence) :
    review check_da7643d3e17b_50 x = .criminal ↔ supported check_da7643d3e17b_50 x :=
  supported_iff check_da7643d3e17b_50 x
example : tests check_da7643d3e17b_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eda5b6702c72_36 : Rule := ⟨"eda5b6702c72_36", .criminal, "构成犯罪的"⟩
theorem rule_eda5b6702c72_36 (x : Evidence) :
    review check_eda5b6702c72_36 x = .criminal ↔ supported check_eda5b6702c72_36 x :=
  supported_iff check_eda5b6702c72_36 x
example : tests check_eda5b6702c72_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_755d4a1cd18f_33 : Rule := ⟨"755d4a1cd18f_33", .criminal, "构成犯罪的"⟩
theorem rule_755d4a1cd18f_33 (x : Evidence) :
    review check_755d4a1cd18f_33 x = .criminal ↔ supported check_755d4a1cd18f_33 x :=
  supported_iff check_755d4a1cd18f_33 x
example : tests check_755d4a1cd18f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1e8de67a4b4a_55 : Rule := ⟨"1e8de67a4b4a_55", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_1e8de67a4b4a_55 (x : Evidence) :
    review check_1e8de67a4b4a_55 x = .follow ↔ supported check_1e8de67a4b4a_55 x :=
  supported_iff check_1e8de67a4b4a_55 x
example : tests check_1e8de67a4b4a_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e8de67a4b4a_56 : Rule := ⟨"1e8de67a4b4a_56", .criminal, "构成犯罪的"⟩
theorem rule_1e8de67a4b4a_56 (x : Evidence) :
    review check_1e8de67a4b4a_56 x = .criminal ↔ supported check_1e8de67a4b4a_56 x :=
  supported_iff check_1e8de67a4b4a_56 x
example : tests check_1e8de67a4b4a_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a0586dae762_32 : Rule := ⟨"9a0586dae762_32", .criminal, "构成犯罪的"⟩
theorem rule_9a0586dae762_32 (x : Evidence) :
    review check_9a0586dae762_32 x = .criminal ↔ supported check_9a0586dae762_32 x :=
  supported_iff check_9a0586dae762_32 x
example : tests check_9a0586dae762_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8876d6ab3c17_51 : Rule := ⟨"8876d6ab3c17_51", .criminal, "构成犯罪的"⟩
theorem rule_8876d6ab3c17_51 (x : Evidence) :
    review check_8876d6ab3c17_51 x = .criminal ↔ supported check_8876d6ab3c17_51 x :=
  supported_iff check_8876d6ab3c17_51 x
example : tests check_8876d6ab3c17_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8042fac423a_38 : Rule := ⟨"f8042fac423a_38", .criminal, "构成犯罪的"⟩
theorem rule_f8042fac423a_38 (x : Evidence) :
    review check_f8042fac423a_38 x = .criminal ↔ supported check_f8042fac423a_38 x :=
  supported_iff check_f8042fac423a_38 x
example : tests check_f8042fac423a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20238084f8b0_29 : Rule := ⟨"20238084f8b0_29", .criminal, "构成犯罪的"⟩
theorem rule_20238084f8b0_29 (x : Evidence) :
    review check_20238084f8b0_29 x = .criminal ↔ supported check_20238084f8b0_29 x :=
  supported_iff check_20238084f8b0_29 x
example : tests check_20238084f8b0_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f565945dc484_34 : Rule := ⟨"f565945dc484_34", .criminal, "构成犯罪的"⟩
theorem rule_f565945dc484_34 (x : Evidence) :
    review check_f565945dc484_34 x = .criminal ↔ supported check_f565945dc484_34 x :=
  supported_iff check_f565945dc484_34 x
example : tests check_f565945dc484_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7637e0731276_31 : Rule := ⟨"7637e0731276_31", .criminal, "构成犯罪的"⟩
theorem rule_7637e0731276_31 (x : Evidence) :
    review check_7637e0731276_31 x = .criminal ↔ supported check_7637e0731276_31 x :=
  supported_iff check_7637e0731276_31 x
example : tests check_7637e0731276_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a7881f19f3e_31 : Rule := ⟨"7a7881f19f3e_31", .criminal, "构成犯罪的"⟩
theorem rule_7a7881f19f3e_31 (x : Evidence) :
    review check_7a7881f19f3e_31 x = .criminal ↔ supported check_7a7881f19f3e_31 x :=
  supported_iff check_7a7881f19f3e_31 x
example : tests check_7a7881f19f3e_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
