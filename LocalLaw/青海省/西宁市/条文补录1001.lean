import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4919a16664c_43 : Rule := ⟨"b4919a16664c_43", .criminal, "构成犯罪的"⟩
theorem rule_b4919a16664c_43 (x : Evidence) :
    review check_b4919a16664c_43 x = .criminal ↔ supported check_b4919a16664c_43 x :=
  supported_iff check_b4919a16664c_43 x
example : tests check_b4919a16664c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8dfa612722eb_26 : Rule := ⟨"8dfa612722eb_26", .criminal, "构成犯罪的"⟩
theorem rule_8dfa612722eb_26 (x : Evidence) :
    review check_8dfa612722eb_26 x = .criminal ↔ supported check_8dfa612722eb_26 x :=
  supported_iff check_8dfa612722eb_26 x
example : tests check_8dfa612722eb_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_313ea1f1c963_36 : Rule := ⟨"313ea1f1c963_36", .criminal, "构成犯罪的"⟩
theorem rule_313ea1f1c963_36 (x : Evidence) :
    review check_313ea1f1c963_36 x = .criminal ↔ supported check_313ea1f1c963_36 x :=
  supported_iff check_313ea1f1c963_36 x
example : tests check_313ea1f1c963_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_162beafa22b5_42 : Rule := ⟨"162beafa22b5_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_162beafa22b5_42 (x : Evidence) :
    review check_162beafa22b5_42 x = .follow ↔ supported check_162beafa22b5_42 x :=
  supported_iff check_162beafa22b5_42 x
example : tests check_162beafa22b5_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_162beafa22b5_48 : Rule := ⟨"162beafa22b5_48", .criminal, "构成犯罪的"⟩
theorem rule_162beafa22b5_48 (x : Evidence) :
    review check_162beafa22b5_48 x = .criminal ↔ supported check_162beafa22b5_48 x :=
  supported_iff check_162beafa22b5_48 x
example : tests check_162beafa22b5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9b90ffd6e59_42 : Rule := ⟨"a9b90ffd6e59_42", .criminal, "构成犯罪的"⟩
theorem rule_a9b90ffd6e59_42 (x : Evidence) :
    review check_a9b90ffd6e59_42 x = .criminal ↔ supported check_a9b90ffd6e59_42 x :=
  supported_iff check_a9b90ffd6e59_42 x
example : tests check_a9b90ffd6e59_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1afd785b7837_38 : Rule := ⟨"1afd785b7837_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1afd785b7837_38 (x : Evidence) :
    review check_1afd785b7837_38 x = .follow ↔ supported check_1afd785b7837_38 x :=
  supported_iff check_1afd785b7837_38 x
example : tests check_1afd785b7837_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1afd785b7837_39 : Rule := ⟨"1afd785b7837_39", .criminal, "构成犯罪的"⟩
theorem rule_1afd785b7837_39 (x : Evidence) :
    review check_1afd785b7837_39 x = .criminal ↔ supported check_1afd785b7837_39 x :=
  supported_iff check_1afd785b7837_39 x
example : tests check_1afd785b7837_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1afd785b7837_48 : Rule := ⟨"1afd785b7837_48", .criminal, "构成犯罪的"⟩
theorem rule_1afd785b7837_48 (x : Evidence) :
    review check_1afd785b7837_48 x = .criminal ↔ supported check_1afd785b7837_48 x :=
  supported_iff check_1afd785b7837_48 x
example : tests check_1afd785b7837_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1afd785b7837_49 : Rule := ⟨"1afd785b7837_49", .criminal, "构成犯罪的"⟩
theorem rule_1afd785b7837_49 (x : Evidence) :
    review check_1afd785b7837_49 x = .criminal ↔ supported check_1afd785b7837_49 x :=
  supported_iff check_1afd785b7837_49 x
example : tests check_1afd785b7837_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fb75a0608cc_31 : Rule := ⟨"9fb75a0608cc_31", .criminal, "构成犯罪的"⟩
theorem rule_9fb75a0608cc_31 (x : Evidence) :
    review check_9fb75a0608cc_31 x = .criminal ↔ supported check_9fb75a0608cc_31 x :=
  supported_iff check_9fb75a0608cc_31 x
example : tests check_9fb75a0608cc_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19e1887cc19d_22 : Rule := ⟨"19e1887cc19d_22", .criminal, "构成犯罪的"⟩
theorem rule_19e1887cc19d_22 (x : Evidence) :
    review check_19e1887cc19d_22 x = .criminal ↔ supported check_19e1887cc19d_22 x :=
  supported_iff check_19e1887cc19d_22 x
example : tests check_19e1887cc19d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第四十二条（节选）　违反本条例的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_c1b654bc03ab_42 : Rule := ⟨"c1b654bc03ab_42", .regulations, "违反本条例的行为，法律、法规已有规定的"⟩
theorem rule_c1b654bc03ab_42 (x : Evidence) :
    review check_c1b654bc03ab_42 x = .follow ↔ supported check_c1b654bc03ab_42 x :=
  supported_iff check_c1b654bc03ab_42 x
example : tests check_c1b654bc03ab_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1b654bc03ab_56 : Rule := ⟨"c1b654bc03ab_56", .criminal, "构成犯罪的"⟩
theorem rule_c1b654bc03ab_56 (x : Evidence) :
    review check_c1b654bc03ab_56 x = .criminal ↔ supported check_c1b654bc03ab_56 x :=
  supported_iff check_c1b654bc03ab_56 x
example : tests check_c1b654bc03ab_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_972e51a6eb71_50 : Rule := ⟨"972e51a6eb71_50", .criminal, "构成犯罪的"⟩
theorem rule_972e51a6eb71_50 (x : Evidence) :
    review check_972e51a6eb71_50 x = .criminal ↔ supported check_972e51a6eb71_50 x :=
  supported_iff check_972e51a6eb71_50 x
example : tests check_972e51a6eb71_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d9a8cfb5862_22 : Rule := ⟨"1d9a8cfb5862_22", .criminal, "构成犯罪的"⟩
theorem rule_1d9a8cfb5862_22 (x : Evidence) :
    review check_1d9a8cfb5862_22 x = .criminal ↔ supported check_1d9a8cfb5862_22 x :=
  supported_iff check_1d9a8cfb5862_22 x
example : tests check_1d9a8cfb5862_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97d706d20909_37 : Rule := ⟨"97d706d20909_37", .criminal, "构成犯罪的"⟩
theorem rule_97d706d20909_37 (x : Evidence) :
    review check_97d706d20909_37 x = .criminal ↔ supported check_97d706d20909_37 x :=
  supported_iff check_97d706d20909_37 x
example : tests check_97d706d20909_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1445905ad4fa_47 : Rule := ⟨"1445905ad4fa_47", .criminal, "构成犯罪的"⟩
theorem rule_1445905ad4fa_47 (x : Evidence) :
    review check_1445905ad4fa_47 x = .criminal ↔ supported check_1445905ad4fa_47 x :=
  supported_iff check_1445905ad4fa_47 x
example : tests check_1445905ad4fa_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6468c4915423_20 : Rule := ⟨"6468c4915423_20", .criminal, "构成犯罪的"⟩
theorem rule_6468c4915423_20 (x : Evidence) :
    review check_6468c4915423_20 x = .criminal ↔ supported check_6468c4915423_20 x :=
  supported_iff check_6468c4915423_20 x
example : tests check_6468c4915423_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6468c4915423_21 : Rule := ⟨"6468c4915423_21", .criminal, "构成犯罪的"⟩
theorem rule_6468c4915423_21 (x : Evidence) :
    review check_6468c4915423_21 x = .criminal ↔ supported check_6468c4915423_21 x :=
  supported_iff check_6468c4915423_21 x
example : tests check_6468c4915423_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_282bce5024c0_44 : Rule := ⟨"282bce5024c0_44", .criminal, "构成犯罪的"⟩
theorem rule_282bce5024c0_44 (x : Evidence) :
    review check_282bce5024c0_44 x = .criminal ↔ supported check_282bce5024c0_44 x :=
  supported_iff check_282bce5024c0_44 x
example : tests check_282bce5024c0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2940e00c9d87_31 : Rule := ⟨"2940e00c9d87_31", .criminal, "构成犯罪的"⟩
theorem rule_2940e00c9d87_31 (x : Evidence) :
    review check_2940e00c9d87_31 x = .criminal ↔ supported check_2940e00c9d87_31 x :=
  supported_iff check_2940e00c9d87_31 x
example : tests check_2940e00c9d87_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2940e00c9d87_32 : Rule := ⟨"2940e00c9d87_32", .criminal, "构成犯罪的"⟩
theorem rule_2940e00c9d87_32 (x : Evidence) :
    review check_2940e00c9d87_32 x = .criminal ↔ supported check_2940e00c9d87_32 x :=
  supported_iff check_2940e00c9d87_32 x
example : tests check_2940e00c9d87_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_61f8618d7f65_23 : Rule := ⟨"61f8618d7f65_23", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_61f8618d7f65_23 (x : Evidence) :
    review check_61f8618d7f65_23 x = .follow ↔ supported check_61f8618d7f65_23 x :=
  supported_iff check_61f8618d7f65_23 x
example : tests check_61f8618d7f65_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_907ec1880fad_33 : Rule := ⟨"907ec1880fad_33", .criminal, "构成犯罪的"⟩
theorem rule_907ec1880fad_33 (x : Evidence) :
    review check_907ec1880fad_33 x = .criminal ↔ supported check_907ec1880fad_33 x :=
  supported_iff check_907ec1880fad_33 x
example : tests check_907ec1880fad_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_907ec1880fad_34 : Rule := ⟨"907ec1880fad_34", .criminal, "构成犯罪的"⟩
theorem rule_907ec1880fad_34 (x : Evidence) :
    review check_907ec1880fad_34 x = .criminal ↔ supported check_907ec1880fad_34 x :=
  supported_iff check_907ec1880fad_34 x
example : tests check_907ec1880fad_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_666ea80f18bf_47 : Rule := ⟨"666ea80f18bf_47", .criminal, "构成犯罪的"⟩
theorem rule_666ea80f18bf_47 (x : Evidence) :
    review check_666ea80f18bf_47 x = .criminal ↔ supported check_666ea80f18bf_47 x :=
  supported_iff check_666ea80f18bf_47 x
example : tests check_666ea80f18bf_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9ecac3a64b9_20 : Rule := ⟨"c9ecac3a64b9_20", .criminal, "构成犯罪的"⟩
theorem rule_c9ecac3a64b9_20 (x : Evidence) :
    review check_c9ecac3a64b9_20 x = .criminal ↔ supported check_c9ecac3a64b9_20 x :=
  supported_iff check_c9ecac3a64b9_20 x
example : tests check_c9ecac3a64b9_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4c7f8dc6bba_40 : Rule := ⟨"d4c7f8dc6bba_40", .criminal, "构成犯罪的"⟩
theorem rule_d4c7f8dc6bba_40 (x : Evidence) :
    review check_d4c7f8dc6bba_40 x = .criminal ↔ supported check_d4c7f8dc6bba_40 x :=
  supported_iff check_d4c7f8dc6bba_40 x
example : tests check_d4c7f8dc6bba_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
