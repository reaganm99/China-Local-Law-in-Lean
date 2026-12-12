import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd39b590c43e_35 : Rule := ⟨"fd39b590c43e_35", .criminal, "构成犯罪的"⟩
theorem rule_fd39b590c43e_35 (x : Evidence) :
    review check_fd39b590c43e_35 x = .criminal ↔ supported check_fd39b590c43e_35 x :=
  supported_iff check_fd39b590c43e_35 x
example : tests check_fd39b590c43e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd39b590c43e_36 : Rule := ⟨"fd39b590c43e_36", .criminal, "构成犯罪的"⟩
theorem rule_fd39b590c43e_36 (x : Evidence) :
    review check_fd39b590c43e_36 x = .criminal ↔ supported check_fd39b590c43e_36 x :=
  supported_iff check_fd39b590c43e_36 x
example : tests check_fd39b590c43e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a219ed69cdee_38 : Rule := ⟨"a219ed69cdee_38", .criminal, "构成犯罪的"⟩
theorem rule_a219ed69cdee_38 (x : Evidence) :
    review check_a219ed69cdee_38 x = .criminal ↔ supported check_a219ed69cdee_38 x :=
  supported_iff check_a219ed69cdee_38 x
example : tests check_a219ed69cdee_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2fc287c1390_37 : Rule := ⟨"f2fc287c1390_37", .criminal, "构成犯罪的"⟩
theorem rule_f2fc287c1390_37 (x : Evidence) :
    review check_f2fc287c1390_37 x = .criminal ↔ supported check_f2fc287c1390_37 x :=
  supported_iff check_f2fc287c1390_37 x
example : tests check_f2fc287c1390_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b895a1a5951d_44 : Rule := ⟨"b895a1a5951d_44", .criminal, "构成犯罪的"⟩
theorem rule_b895a1a5951d_44 (x : Evidence) :
    review check_b895a1a5951d_44 x = .criminal ↔ supported check_b895a1a5951d_44 x :=
  supported_iff check_b895a1a5951d_44 x
example : tests check_b895a1a5951d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ca18dd5896_42 : Rule := ⟨"25ca18dd5896_42", .criminal, "构成犯罪的"⟩
theorem rule_25ca18dd5896_42 (x : Evidence) :
    review check_25ca18dd5896_42 x = .criminal ↔ supported check_25ca18dd5896_42 x :=
  supported_iff check_25ca18dd5896_42 x
example : tests check_25ca18dd5896_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a93356ec1a65_14 : Rule := ⟨"a93356ec1a65_14", .criminal, "构成犯罪的"⟩
theorem rule_a93356ec1a65_14 (x : Evidence) :
    review check_a93356ec1a65_14 x = .criminal ↔ supported check_a93356ec1a65_14 x :=
  supported_iff check_a93356ec1a65_14 x
example : tests check_a93356ec1a65_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dd4e4997210_42 : Rule := ⟨"4dd4e4997210_42", .criminal, "构成犯罪的"⟩
theorem rule_4dd4e4997210_42 (x : Evidence) :
    review check_4dd4e4997210_42 x = .criminal ↔ supported check_4dd4e4997210_42 x :=
  supported_iff check_4dd4e4997210_42 x
example : tests check_4dd4e4997210_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13f2540452ed_41 : Rule := ⟨"13f2540452ed_41", .criminal, "构成犯罪的"⟩
theorem rule_13f2540452ed_41 (x : Evidence) :
    review check_13f2540452ed_41 x = .criminal ↔ supported check_13f2540452ed_41 x :=
  supported_iff check_13f2540452ed_41 x
example : tests check_13f2540452ed_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ffb29b320ede_31 : Rule := ⟨"ffb29b320ede_31", .criminal, "构成犯罪的"⟩
theorem rule_ffb29b320ede_31 (x : Evidence) :
    review check_ffb29b320ede_31 x = .criminal ↔ supported check_ffb29b320ede_31 x :=
  supported_iff check_ffb29b320ede_31 x
example : tests check_ffb29b320ede_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d56495935c9_28 : Rule := ⟨"4d56495935c9_28", .criminal, "构成犯罪的"⟩
theorem rule_4d56495935c9_28 (x : Evidence) :
    review check_4d56495935c9_28 x = .criminal ↔ supported check_4d56495935c9_28 x :=
  supported_iff check_4d56495935c9_28 x
example : tests check_4d56495935c9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e65bc0b89c6_51 : Rule := ⟨"7e65bc0b89c6_51", .criminal, "构成犯罪的"⟩
theorem rule_7e65bc0b89c6_51 (x : Evidence) :
    review check_7e65bc0b89c6_51 x = .criminal ↔ supported check_7e65bc0b89c6_51 x :=
  supported_iff check_7e65bc0b89c6_51 x
example : tests check_7e65bc0b89c6_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae4d5ca44e71_16 : Rule := ⟨"ae4d5ca44e71_16", .criminal, "构成犯罪的"⟩
theorem rule_ae4d5ca44e71_16 (x : Evidence) :
    review check_ae4d5ca44e71_16 x = .criminal ↔ supported check_ae4d5ca44e71_16 x :=
  supported_iff check_ae4d5ca44e71_16 x
example : tests check_ae4d5ca44e71_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae4d5ca44e71_17 : Rule := ⟨"ae4d5ca44e71_17", .criminal, "构成犯罪的"⟩
theorem rule_ae4d5ca44e71_17 (x : Evidence) :
    review check_ae4d5ca44e71_17 x = .criminal ↔ supported check_ae4d5ca44e71_17 x :=
  supported_iff check_ae4d5ca44e71_17 x
example : tests check_ae4d5ca44e71_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_979647aa11db_75 : Rule := ⟨"979647aa11db_75", .criminal, "构成犯罪的"⟩
theorem rule_979647aa11db_75 (x : Evidence) :
    review check_979647aa11db_75 x = .criminal ↔ supported check_979647aa11db_75 x :=
  supported_iff check_979647aa11db_75 x
example : tests check_979647aa11db_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_0f345feee653_41 : Rule := ⟨"0f345feee653_41", .administrative, "违反本条例规定，法律、行政法规有行政处罚规定的"⟩
theorem rule_0f345feee653_41 (x : Evidence) :
    review check_0f345feee653_41 x = .follow ↔ supported check_0f345feee653_41 x :=
  supported_iff check_0f345feee653_41 x
example : tests check_0f345feee653_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0aed0c475d80_38 : Rule := ⟨"0aed0c475d80_38", .criminal, "构成犯罪的"⟩
theorem rule_0aed0c475d80_38 (x : Evidence) :
    review check_0aed0c475d80_38 x = .criminal ↔ supported check_0aed0c475d80_38 x :=
  supported_iff check_0aed0c475d80_38 x
example : tests check_0aed0c475d80_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b38080ff161_65 : Rule := ⟨"3b38080ff161_65", .criminal, "构成犯罪的"⟩
theorem rule_3b38080ff161_65 (x : Evidence) :
    review check_3b38080ff161_65 x = .criminal ↔ supported check_3b38080ff161_65 x :=
  supported_iff check_3b38080ff161_65 x
example : tests check_3b38080ff161_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_167b85096c28_30 : Rule := ⟨"167b85096c28_30", .criminal, "构成犯罪的"⟩
theorem rule_167b85096c28_30 (x : Evidence) :
    review check_167b85096c28_30 x = .criminal ↔ supported check_167b85096c28_30 x :=
  supported_iff check_167b85096c28_30 x
example : tests check_167b85096c28_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_167b85096c28_31 : Rule := ⟨"167b85096c28_31", .criminal, "构成犯罪的"⟩
theorem rule_167b85096c28_31 (x : Evidence) :
    review check_167b85096c28_31 x = .criminal ↔ supported check_167b85096c28_31 x :=
  supported_iff check_167b85096c28_31 x
example : tests check_167b85096c28_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
