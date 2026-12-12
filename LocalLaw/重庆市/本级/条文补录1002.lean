import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_423c1931157d_67 : Rule := ⟨"423c1931157d_67", .criminal, "构成犯罪的"⟩
theorem rule_423c1931157d_67 (x : Evidence) :
    review check_423c1931157d_67 x = .criminal ↔ supported check_423c1931157d_67 x :=
  supported_iff check_423c1931157d_67 x
example : tests check_423c1931157d_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2c7177e9fd0_51 : Rule := ⟨"a2c7177e9fd0_51", .criminal, "构成犯罪的"⟩
theorem rule_a2c7177e9fd0_51 (x : Evidence) :
    review check_a2c7177e9fd0_51 x = .criminal ↔ supported check_a2c7177e9fd0_51 x :=
  supported_iff check_a2c7177e9fd0_51 x
example : tests check_a2c7177e9fd0_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_460a103c8bc2_24 : Rule := ⟨"460a103c8bc2_24", .criminal, "构成犯罪的"⟩
theorem rule_460a103c8bc2_24 (x : Evidence) :
    review check_460a103c8bc2_24 x = .criminal ↔ supported check_460a103c8bc2_24 x :=
  supported_iff check_460a103c8bc2_24 x
example : tests check_460a103c8bc2_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_829fc067c267_65 : Rule := ⟨"829fc067c267_65", .criminal, "构成犯罪的"⟩
theorem rule_829fc067c267_65 (x : Evidence) :
    review check_829fc067c267_65 x = .criminal ↔ supported check_829fc067c267_65 x :=
  supported_iff check_829fc067c267_65 x
example : tests check_829fc067c267_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_829fc067c267_66 : Rule := ⟨"829fc067c267_66", .criminal, "构成犯罪的"⟩
theorem rule_829fc067c267_66 (x : Evidence) :
    review check_829fc067c267_66 x = .criminal ↔ supported check_829fc067c267_66 x :=
  supported_iff check_829fc067c267_66 x
example : tests check_829fc067c267_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8a6f7291199_59 : Rule := ⟨"a8a6f7291199_59", .criminal, "构成犯罪的"⟩
theorem rule_a8a6f7291199_59 (x : Evidence) :
    review check_a8a6f7291199_59 x = .criminal ↔ supported check_a8a6f7291199_59 x :=
  supported_iff check_a8a6f7291199_59 x
example : tests check_a8a6f7291199_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf2be12d91e4_49 : Rule := ⟨"bf2be12d91e4_49", .criminal, "构成犯罪的"⟩
theorem rule_bf2be12d91e4_49 (x : Evidence) :
    review check_bf2be12d91e4_49 x = .criminal ↔ supported check_bf2be12d91e4_49 x :=
  supported_iff check_bf2be12d91e4_49 x
example : tests check_bf2be12d91e4_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf2be12d91e4_50 : Rule := ⟨"bf2be12d91e4_50", .criminal, "构成犯罪的"⟩
theorem rule_bf2be12d91e4_50 (x : Evidence) :
    review check_bf2be12d91e4_50 x = .criminal ↔ supported check_bf2be12d91e4_50 x :=
  supported_iff check_bf2be12d91e4_50 x
example : tests check_bf2be12d91e4_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e23e4cd68bef_39 : Rule := ⟨"e23e4cd68bef_39", .criminal, "构成犯罪的"⟩
theorem rule_e23e4cd68bef_39 (x : Evidence) :
    review check_e23e4cd68bef_39 x = .criminal ↔ supported check_e23e4cd68bef_39 x :=
  supported_iff check_e23e4cd68bef_39 x
example : tests check_e23e4cd68bef_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc4b0a915e8e_36 : Rule := ⟨"bc4b0a915e8e_36", .criminal, "构成犯罪的"⟩
theorem rule_bc4b0a915e8e_36 (x : Evidence) :
    review check_bc4b0a915e8e_36 x = .criminal ↔ supported check_bc4b0a915e8e_36 x :=
  supported_iff check_bc4b0a915e8e_36 x
example : tests check_bc4b0a915e8e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c7cd60342733_34 : Rule := ⟨"c7cd60342733_34", .regulations, "法律、法规另有规定的"⟩
theorem rule_c7cd60342733_34 (x : Evidence) :
    review check_c7cd60342733_34 x = .follow ↔ supported check_c7cd60342733_34 x :=
  supported_iff check_c7cd60342733_34 x
example : tests check_c7cd60342733_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1cf67ed8b99_17 : Rule := ⟨"a1cf67ed8b99_17", .criminal, "构成犯罪的"⟩
theorem rule_a1cf67ed8b99_17 (x : Evidence) :
    review check_a1cf67ed8b99_17 x = .criminal ↔ supported check_a1cf67ed8b99_17 x :=
  supported_iff check_a1cf67ed8b99_17 x
example : tests check_a1cf67ed8b99_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96d0ed89e8f3_36 : Rule := ⟨"96d0ed89e8f3_36", .criminal, "构成犯罪的"⟩
theorem rule_96d0ed89e8f3_36 (x : Evidence) :
    review check_96d0ed89e8f3_36 x = .criminal ↔ supported check_96d0ed89e8f3_36 x :=
  supported_iff check_96d0ed89e8f3_36 x
example : tests check_96d0ed89e8f3_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96d0ed89e8f3_38 : Rule := ⟨"96d0ed89e8f3_38", .criminal, "构成犯罪的"⟩
theorem rule_96d0ed89e8f3_38 (x : Evidence) :
    review check_96d0ed89e8f3_38 x = .criminal ↔ supported check_96d0ed89e8f3_38 x :=
  supported_iff check_96d0ed89e8f3_38 x
example : tests check_96d0ed89e8f3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96d0ed89e8f3_40 : Rule := ⟨"96d0ed89e8f3_40", .criminal, "构成犯罪的"⟩
theorem rule_96d0ed89e8f3_40 (x : Evidence) :
    review check_96d0ed89e8f3_40 x = .criminal ↔ supported check_96d0ed89e8f3_40 x :=
  supported_iff check_96d0ed89e8f3_40 x
example : tests check_96d0ed89e8f3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8424cf1e4166_22 : Rule := ⟨"8424cf1e4166_22", .criminal, "构成犯罪的"⟩
theorem rule_8424cf1e4166_22 (x : Evidence) :
    review check_8424cf1e4166_22 x = .criminal ↔ supported check_8424cf1e4166_22 x :=
  supported_iff check_8424cf1e4166_22 x
example : tests check_8424cf1e4166_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_450c84cac489_37 : Rule := ⟨"450c84cac489_37", .criminal, "构成犯罪的"⟩
theorem rule_450c84cac489_37 (x : Evidence) :
    review check_450c84cac489_37 x = .criminal ↔ supported check_450c84cac489_37 x :=
  supported_iff check_450c84cac489_37 x
example : tests check_450c84cac489_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_450c84cac489_44 : Rule := ⟨"450c84cac489_44", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_450c84cac489_44 (x : Evidence) :
    review check_450c84cac489_44 x = .follow ↔ supported check_450c84cac489_44 x :=
  supported_iff check_450c84cac489_44 x
example : tests check_450c84cac489_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_450c84cac489_46 : Rule := ⟨"450c84cac489_46", .criminal, "构成犯罪的"⟩
theorem rule_450c84cac489_46 (x : Evidence) :
    review check_450c84cac489_46 x = .criminal ↔ supported check_450c84cac489_46 x :=
  supported_iff check_450c84cac489_46 x
example : tests check_450c84cac489_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68808a260b78_43 : Rule := ⟨"68808a260b78_43", .criminal, "构成犯罪的"⟩
theorem rule_68808a260b78_43 (x : Evidence) :
    review check_68808a260b78_43 x = .criminal ↔ supported check_68808a260b78_43 x :=
  supported_iff check_68808a260b78_43 x
example : tests check_68808a260b78_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68808a260b78_48 : Rule := ⟨"68808a260b78_48", .criminal, "构成犯罪的"⟩
theorem rule_68808a260b78_48 (x : Evidence) :
    review check_68808a260b78_48 x = .criminal ↔ supported check_68808a260b78_48 x :=
  supported_iff check_68808a260b78_48 x
example : tests check_68808a260b78_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68808a260b78_49 : Rule := ⟨"68808a260b78_49", .criminal, "构成犯罪的"⟩
theorem rule_68808a260b78_49 (x : Evidence) :
    review check_68808a260b78_49 x = .criminal ↔ supported check_68808a260b78_49 x :=
  supported_iff check_68808a260b78_49 x
example : tests check_68808a260b78_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_579a902cfc87_61 : Rule := ⟨"579a902cfc87_61", .criminal, "构成犯罪的"⟩
theorem rule_579a902cfc87_61 (x : Evidence) :
    review check_579a902cfc87_61 x = .criminal ↔ supported check_579a902cfc87_61 x :=
  supported_iff check_579a902cfc87_61 x
example : tests check_579a902cfc87_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_579a902cfc87_63 : Rule := ⟨"579a902cfc87_63", .criminal, "构成犯罪的"⟩
theorem rule_579a902cfc87_63 (x : Evidence) :
    review check_579a902cfc87_63 x = .criminal ↔ supported check_579a902cfc87_63 x :=
  supported_iff check_579a902cfc87_63 x
example : tests check_579a902cfc87_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a86ce9b2de09_54 : Rule := ⟨"a86ce9b2de09_54", .criminal, "构成犯罪的"⟩
theorem rule_a86ce9b2de09_54 (x : Evidence) :
    review check_a86ce9b2de09_54 x = .criminal ↔ supported check_a86ce9b2de09_54 x :=
  supported_iff check_a86ce9b2de09_54 x
example : tests check_a86ce9b2de09_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a86ce9b2de09_55 : Rule := ⟨"a86ce9b2de09_55", .criminal, "构成犯罪的"⟩
theorem rule_a86ce9b2de09_55 (x : Evidence) :
    review check_a86ce9b2de09_55 x = .criminal ↔ supported check_a86ce9b2de09_55 x :=
  supported_iff check_a86ce9b2de09_55 x
example : tests check_a86ce9b2de09_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57f5748c07d4_40 : Rule := ⟨"57f5748c07d4_40", .criminal, "构成犯罪的"⟩
theorem rule_57f5748c07d4_40 (x : Evidence) :
    review check_57f5748c07d4_40 x = .criminal ↔ supported check_57f5748c07d4_40 x :=
  supported_iff check_57f5748c07d4_40 x
example : tests check_57f5748c07d4_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb6d09f35f2d_54 : Rule := ⟨"eb6d09f35f2d_54", .criminal, "构成犯罪的"⟩
theorem rule_eb6d09f35f2d_54 (x : Evidence) :
    review check_eb6d09f35f2d_54 x = .criminal ↔ supported check_eb6d09f35f2d_54 x :=
  supported_iff check_eb6d09f35f2d_54 x
example : tests check_eb6d09f35f2d_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb6d09f35f2d_56 : Rule := ⟨"eb6d09f35f2d_56", .criminal, "构成犯罪的"⟩
theorem rule_eb6d09f35f2d_56 (x : Evidence) :
    review check_eb6d09f35f2d_56 x = .criminal ↔ supported check_eb6d09f35f2d_56 x :=
  supported_iff check_eb6d09f35f2d_56 x
example : tests check_eb6d09f35f2d_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_004e049e1fa0_39 : Rule := ⟨"004e049e1fa0_39", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_004e049e1fa0_39 (x : Evidence) :
    review check_004e049e1fa0_39 x = .criminal ↔ supported check_004e049e1fa0_39 x :=
  supported_iff check_004e049e1fa0_39 x
example : tests check_004e049e1fa0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第四十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cba3fcc5f6a4_41 : Rule := ⟨"cba3fcc5f6a4_41", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_cba3fcc5f6a4_41 (x : Evidence) :
    review check_cba3fcc5f6a4_41 x = .criminal ↔ supported check_cba3fcc5f6a4_41 x :=
  supported_iff check_cba3fcc5f6a4_41 x
example : tests check_cba3fcc5f6a4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_979be1d2888f_60 : Rule := ⟨"979be1d2888f_60", .criminal, "构成犯罪的"⟩
theorem rule_979be1d2888f_60 (x : Evidence) :
    review check_979be1d2888f_60 x = .criminal ↔ supported check_979be1d2888f_60 x :=
  supported_iff check_979be1d2888f_60 x
example : tests check_979be1d2888f_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
