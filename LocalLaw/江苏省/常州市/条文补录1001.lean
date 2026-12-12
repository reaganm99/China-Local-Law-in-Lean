import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2b711e4313dd_31 : Rule := ⟨"2b711e4313dd_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2b711e4313dd_31 (x : Evidence) :
    review check_2b711e4313dd_31 x = .follow ↔ supported check_2b711e4313dd_31 x :=
  supported_iff check_2b711e4313dd_31 x
example : tests check_2b711e4313dd_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b711e4313dd_33 : Rule := ⟨"2b711e4313dd_33", .criminal, "构成犯罪的"⟩
theorem rule_2b711e4313dd_33 (x : Evidence) :
    review check_2b711e4313dd_33 x = .criminal ↔ supported check_2b711e4313dd_33 x :=
  supported_iff check_2b711e4313dd_33 x
example : tests check_2b711e4313dd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b1079f1390b_64 : Rule := ⟨"1b1079f1390b_64", .criminal, "构成犯罪的"⟩
theorem rule_1b1079f1390b_64 (x : Evidence) :
    review check_1b1079f1390b_64 x = .criminal ↔ supported check_1b1079f1390b_64 x :=
  supported_iff check_1b1079f1390b_64 x
example : tests check_1b1079f1390b_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8e68550ffb2_83 : Rule := ⟨"b8e68550ffb2_83", .criminal, "构成犯罪的"⟩
theorem rule_b8e68550ffb2_83 (x : Evidence) :
    review check_b8e68550ffb2_83 x = .criminal ↔ supported check_b8e68550ffb2_83 x :=
  supported_iff check_b8e68550ffb2_83 x
example : tests check_b8e68550ffb2_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d736eb92c986_46 : Rule := ⟨"d736eb92c986_46", .criminal, "构成犯罪的"⟩
theorem rule_d736eb92c986_46 (x : Evidence) :
    review check_d736eb92c986_46 x = .criminal ↔ supported check_d736eb92c986_46 x :=
  supported_iff check_d736eb92c986_46 x
example : tests check_d736eb92c986_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3c245e3de8e_46 : Rule := ⟨"d3c245e3de8e_46", .criminal, "构成犯罪的"⟩
theorem rule_d3c245e3de8e_46 (x : Evidence) :
    review check_d3c245e3de8e_46 x = .criminal ↔ supported check_d3c245e3de8e_46 x :=
  supported_iff check_d3c245e3de8e_46 x
example : tests check_d3c245e3de8e_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3c245e3de8e_47 : Rule := ⟨"d3c245e3de8e_47", .criminal, "构成犯罪的"⟩
theorem rule_d3c245e3de8e_47 (x : Evidence) :
    review check_d3c245e3de8e_47 x = .criminal ↔ supported check_d3c245e3de8e_47 x :=
  supported_iff check_d3c245e3de8e_47 x
example : tests check_d3c245e3de8e_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f610e5a9c0ba_53 : Rule := ⟨"f610e5a9c0ba_53", .criminal, "构成犯罪的"⟩
theorem rule_f610e5a9c0ba_53 (x : Evidence) :
    review check_f610e5a9c0ba_53 x = .criminal ↔ supported check_f610e5a9c0ba_53 x :=
  supported_iff check_f610e5a9c0ba_53 x
example : tests check_f610e5a9c0ba_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c36c09a03563_35 : Rule := ⟨"c36c09a03563_35", .criminal, "构成犯罪的"⟩
theorem rule_c36c09a03563_35 (x : Evidence) :
    review check_c36c09a03563_35 x = .criminal ↔ supported check_c36c09a03563_35 x :=
  supported_iff check_c36c09a03563_35 x
example : tests check_c36c09a03563_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第三十六条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c36c09a03563_36 : Rule := ⟨"c36c09a03563_36", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c36c09a03563_36 (x : Evidence) :
    review check_c36c09a03563_36 x = .follow ↔ supported check_c36c09a03563_36 x :=
  supported_iff check_c36c09a03563_36 x
example : tests check_c36c09a03563_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_35f278c2ae71_6 : Rule := ⟨"35f278c2ae71_6", .statutes, "法律另有规定的"⟩
theorem rule_35f278c2ae71_6 (x : Evidence) :
    review check_35f278c2ae71_6 x = .follow ↔ supported check_35f278c2ae71_6 x :=
  supported_iff check_35f278c2ae71_6 x
example : tests check_35f278c2ae71_6 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7164a3c0e01f_48 : Rule := ⟨"7164a3c0e01f_48", .criminal, "构成犯罪的"⟩
theorem rule_7164a3c0e01f_48 (x : Evidence) :
    review check_7164a3c0e01f_48 x = .criminal ↔ supported check_7164a3c0e01f_48 x :=
  supported_iff check_7164a3c0e01f_48 x
example : tests check_7164a3c0e01f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_365cc74902ec_47 : Rule := ⟨"365cc74902ec_47", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_365cc74902ec_47 (x : Evidence) :
    review check_365cc74902ec_47 x = .follow ↔ supported check_365cc74902ec_47 x :=
  supported_iff check_365cc74902ec_47 x
example : tests check_365cc74902ec_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365cc74902ec_48 : Rule := ⟨"365cc74902ec_48", .criminal, "构成犯罪的"⟩
theorem rule_365cc74902ec_48 (x : Evidence) :
    review check_365cc74902ec_48 x = .criminal ↔ supported check_365cc74902ec_48 x :=
  supported_iff check_365cc74902ec_48 x
example : tests check_365cc74902ec_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365cc74902ec_51 : Rule := ⟨"365cc74902ec_51", .criminal, "构成犯罪的"⟩
theorem rule_365cc74902ec_51 (x : Evidence) :
    review check_365cc74902ec_51 x = .criminal ↔ supported check_365cc74902ec_51 x :=
  supported_iff check_365cc74902ec_51 x
example : tests check_365cc74902ec_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_262b98132db9_33 : Rule := ⟨"262b98132db9_33", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_262b98132db9_33 (x : Evidence) :
    review check_262b98132db9_33 x = .follow ↔ supported check_262b98132db9_33 x :=
  supported_iff check_262b98132db9_33 x
example : tests check_262b98132db9_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_262b98132db9_39 : Rule := ⟨"262b98132db9_39", .criminal, "构成犯罪的"⟩
theorem rule_262b98132db9_39 (x : Evidence) :
    review check_262b98132db9_39 x = .criminal ↔ supported check_262b98132db9_39 x :=
  supported_iff check_262b98132db9_39 x
example : tests check_262b98132db9_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_766cd8f4d8c7_47 : Rule := ⟨"766cd8f4d8c7_47", .criminal, "构成犯罪的"⟩
theorem rule_766cd8f4d8c7_47 (x : Evidence) :
    review check_766cd8f4d8c7_47 x = .criminal ↔ supported check_766cd8f4d8c7_47 x :=
  supported_iff check_766cd8f4d8c7_47 x
example : tests check_766cd8f4d8c7_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6849e1409f67_55 : Rule := ⟨"6849e1409f67_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6849e1409f67_55 (x : Evidence) :
    review check_6849e1409f67_55 x = .follow ↔ supported check_6849e1409f67_55 x :=
  supported_iff check_6849e1409f67_55 x
example : tests check_6849e1409f67_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6849e1409f67_58 : Rule := ⟨"6849e1409f67_58", .criminal, "构成犯罪的"⟩
theorem rule_6849e1409f67_58 (x : Evidence) :
    review check_6849e1409f67_58 x = .criminal ↔ supported check_6849e1409f67_58 x :=
  supported_iff check_6849e1409f67_58 x
example : tests check_6849e1409f67_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_245a87d91a38_46 : Rule := ⟨"245a87d91a38_46", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_245a87d91a38_46 (x : Evidence) :
    review check_245a87d91a38_46 x = .follow ↔ supported check_245a87d91a38_46 x :=
  supported_iff check_245a87d91a38_46 x
example : tests check_245a87d91a38_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_245a87d91a38_47 : Rule := ⟨"245a87d91a38_47", .criminal, "构成犯罪的"⟩
theorem rule_245a87d91a38_47 (x : Evidence) :
    review check_245a87d91a38_47 x = .criminal ↔ supported check_245a87d91a38_47 x :=
  supported_iff check_245a87d91a38_47 x
example : tests check_245a87d91a38_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7972025b1b45_36 : Rule := ⟨"7972025b1b45_36", .criminal, "构成犯罪的"⟩
theorem rule_7972025b1b45_36 (x : Evidence) :
    review check_7972025b1b45_36 x = .criminal ↔ supported check_7972025b1b45_36 x :=
  supported_iff check_7972025b1b45_36 x
example : tests check_7972025b1b45_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e3a47bcb1548_51 : Rule := ⟨"e3a47bcb1548_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e3a47bcb1548_51 (x : Evidence) :
    review check_e3a47bcb1548_51 x = .follow ↔ supported check_e3a47bcb1548_51 x :=
  supported_iff check_e3a47bcb1548_51 x
example : tests check_e3a47bcb1548_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3a47bcb1548_54 : Rule := ⟨"e3a47bcb1548_54", .criminal, "构成犯罪的"⟩
theorem rule_e3a47bcb1548_54 (x : Evidence) :
    review check_e3a47bcb1548_54 x = .criminal ↔ supported check_e3a47bcb1548_54 x :=
  supported_iff check_e3a47bcb1548_54 x
example : tests check_e3a47bcb1548_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_16696d088346_57 : Rule := ⟨"16696d088346_57", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_16696d088346_57 (x : Evidence) :
    review check_16696d088346_57 x = .follow ↔ supported check_16696d088346_57 x :=
  supported_iff check_16696d088346_57 x
example : tests check_16696d088346_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16696d088346_59 : Rule := ⟨"16696d088346_59", .criminal, "构成犯罪的"⟩
theorem rule_16696d088346_59 (x : Evidence) :
    review check_16696d088346_59 x = .criminal ↔ supported check_16696d088346_59 x :=
  supported_iff check_16696d088346_59 x
example : tests check_16696d088346_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9009cfd5370c_45 : Rule := ⟨"9009cfd5370c_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9009cfd5370c_45 (x : Evidence) :
    review check_9009cfd5370c_45 x = .follow ↔ supported check_9009cfd5370c_45 x :=
  supported_iff check_9009cfd5370c_45 x
example : tests check_9009cfd5370c_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_26eddc1a7457_31 : Rule := ⟨"26eddc1a7457_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_26eddc1a7457_31 (x : Evidence) :
    review check_26eddc1a7457_31 x = .follow ↔ supported check_26eddc1a7457_31 x :=
  supported_iff check_26eddc1a7457_31 x
example : tests check_26eddc1a7457_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26eddc1a7457_34 : Rule := ⟨"26eddc1a7457_34", .criminal, "构成犯罪的"⟩
theorem rule_26eddc1a7457_34 (x : Evidence) :
    review check_26eddc1a7457_34 x = .criminal ↔ supported check_26eddc1a7457_34 x :=
  supported_iff check_26eddc1a7457_34 x
example : tests check_26eddc1a7457_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_677d81819e91_53 : Rule := ⟨"677d81819e91_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_677d81819e91_53 (x : Evidence) :
    review check_677d81819e91_53 x = .follow ↔ supported check_677d81819e91_53 x :=
  supported_iff check_677d81819e91_53 x
example : tests check_677d81819e91_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_677d81819e91_56 : Rule := ⟨"677d81819e91_56", .criminal, "构成犯罪的"⟩
theorem rule_677d81819e91_56 (x : Evidence) :
    review check_677d81819e91_56 x = .criminal ↔ supported check_677d81819e91_56 x :=
  supported_iff check_677d81819e91_56 x
example : tests check_677d81819e91_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31a59af7b458_60 : Rule := ⟨"31a59af7b458_60", .criminal, "构成犯罪的"⟩
theorem rule_31a59af7b458_60 (x : Evidence) :
    review check_31a59af7b458_60 x = .criminal ↔ supported check_31a59af7b458_60 x :=
  supported_iff check_31a59af7b458_60 x
example : tests check_31a59af7b458_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea3d823dac28_20 : Rule := ⟨"ea3d823dac28_20", .criminal, "构成犯罪的"⟩
theorem rule_ea3d823dac28_20 (x : Evidence) :
    review check_ea3d823dac28_20 x = .criminal ↔ supported check_ea3d823dac28_20 x :=
  supported_iff check_ea3d823dac28_20 x
example : tests check_ea3d823dac28_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29712bb6cde3_56 : Rule := ⟨"29712bb6cde3_56", .criminal, "构成犯罪的"⟩
theorem rule_29712bb6cde3_56 (x : Evidence) :
    review check_29712bb6cde3_56 x = .criminal ↔ supported check_29712bb6cde3_56 x :=
  supported_iff check_29712bb6cde3_56 x
example : tests check_29712bb6cde3_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_924585373bff_55 : Rule := ⟨"924585373bff_55", .criminal, "构成犯罪的"⟩
theorem rule_924585373bff_55 (x : Evidence) :
    review check_924585373bff_55 x = .criminal ↔ supported check_924585373bff_55 x :=
  supported_iff check_924585373bff_55 x
example : tests check_924585373bff_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_924585373bff_65 : Rule := ⟨"924585373bff_65", .criminal, "构成犯罪的"⟩
theorem rule_924585373bff_65 (x : Evidence) :
    review check_924585373bff_65 x = .criminal ↔ supported check_924585373bff_65 x :=
  supported_iff check_924585373bff_65 x
example : tests check_924585373bff_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
