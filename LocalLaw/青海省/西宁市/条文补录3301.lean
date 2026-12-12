import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第六条（节选）　法律对设区的市制定地方性法规事项另有规定的，从其规定。
另有规定转致核对
-/
def check_7e740532c39c_6 : Rule := ⟨"", "法律对设区的市制定地方性法规事项", "另有规定", .alternative⟩
theorem rule_7e740532c39c_6 (e : Evidence) :
    review check_7e740532c39c_6 e = .refer ↔ directs check_7e740532c39c_6 e :=
  refer_iff check_7e740532c39c_6 e
example : tests check_7e740532c39c_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十九条（节选）　违反本条例的其他规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_57a001b8b52d_19 : Rule := ⟨"违反本条例的其他规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_57a001b8b52d_19 (e : Evidence) :
    review check_57a001b8b52d_19 e = .refer ↔ directs check_57a001b8b52d_19 e :=
  refer_iff check_57a001b8b52d_19 e
example : tests check_57a001b8b52d_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第二条（节选）　军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，法律、法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_b4919a16664c_2 : Rule := ⟨"军用、警用、导盲等特种犬只，动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，", "法律、法规和国家", "另有规定", .alternative⟩
theorem rule_b4919a16664c_2 (e : Evidence) :
    review check_b4919a16664c_2 e = .refer ↔ directs check_b4919a16664c_2 e :=
  refer_iff check_b4919a16664c_2 e
example : tests check_b4919a16664c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_b4919a16664c_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_b4919a16664c_35 (e : Evidence) :
    review check_b4919a16664c_35 e = .refer ↔ directs check_b4919a16664c_35 e :=
  refer_iff check_b4919a16664c_35 e
example : tests check_b4919a16664c_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8dfa612722eb_23 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_8dfa612722eb_23 (e : Evidence) :
    review check_8dfa612722eb_23 e = .refer ↔ directs check_8dfa612722eb_23 e :=
  refer_iff check_8dfa612722eb_23 e
example : tests check_8dfa612722eb_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_313ea1f1c963_33 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_313ea1f1c963_33 (e : Evidence) :
    review check_313ea1f1c963_33 e = .refer ↔ directs check_313ea1f1c963_33 e :=
  refer_iff check_313ea1f1c963_33 e
example : tests check_313ea1f1c963_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c2cb99ba4d3c_19 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c2cb99ba4d3c_19 (e : Evidence) :
    review check_c2cb99ba4d3c_19 e = .refer ↔ directs check_c2cb99ba4d3c_19 e :=
  refer_iff check_c2cb99ba4d3c_19 e
example : tests check_c2cb99ba4d3c_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a9b90ffd6e59_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_a9b90ffd6e59_36 (e : Evidence) :
    review check_a9b90ffd6e59_36 e = .refer ↔ directs check_a9b90ffd6e59_36 e :=
  refer_iff check_a9b90ffd6e59_36 e
example : tests check_a9b90ffd6e59_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_fc1a75d9e9cf_28 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_fc1a75d9e9cf_28 (e : Evidence) :
    review check_fc1a75d9e9cf_28 e = .refer ↔ directs check_fc1a75d9e9cf_28 e :=
  refer_iff check_fc1a75d9e9cf_28 e
example : tests check_fc1a75d9e9cf_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_9fb75a0608cc_30 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_9fb75a0608cc_30 (e : Evidence) :
    review check_9fb75a0608cc_30 e = .refer ↔ directs check_9fb75a0608cc_30 e :=
  refer_iff check_9fb75a0608cc_30 e
example : tests check_9fb75a0608cc_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_28e72d5853b2_54 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_28e72d5853b2_54 (e : Evidence) :
    review check_28e72d5853b2_54 e = .refer ↔ directs check_28e72d5853b2_54 e :=
  refer_iff check_28e72d5853b2_54 e
example : tests check_28e72d5853b2_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_19e1887cc19d_19 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_19e1887cc19d_19 (e : Evidence) :
    review check_19e1887cc19d_19 e = .refer ↔ directs check_19e1887cc19d_19 e :=
  refer_iff check_19e1887cc19d_19 e
example : tests check_19e1887cc19d_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_972e51a6eb71_45 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_972e51a6eb71_45 (e : Evidence) :
    review check_972e51a6eb71_45 e = .refer ↔ directs check_972e51a6eb71_45 e :=
  refer_iff check_972e51a6eb71_45 e
example : tests check_972e51a6eb71_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第三条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c66e1fa99fdb_3 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_c66e1fa99fdb_3 (e : Evidence) :
    review check_c66e1fa99fdb_3 e = .refer ↔ directs check_c66e1fa99fdb_3 e :=
  refer_iff check_c66e1fa99fdb_3 e
example : tests check_c66e1fa99fdb_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第二十二条（节选）　法律、法规对控制吸烟工作另有规定的，从其规定。
另有规定转致核对
-/
def check_6468c4915423_22 : Rule := ⟨"", "法律、法规对控制吸烟工作", "另有规定", .alternative⟩
theorem rule_6468c4915423_22 (e : Evidence) :
    review check_6468c4915423_22 e = .refer ↔ directs check_6468c4915423_22 e :=
  refer_iff check_6468c4915423_22 e
example : tests check_6468c4915423_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_282bce5024c0_41 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_282bce5024c0_41 (e : Evidence) :
    review check_282bce5024c0_41 e = .refer ↔ directs check_282bce5024c0_41 e :=
  refer_iff check_282bce5024c0_41 e
example : tests check_282bce5024c0_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_2940e00c9d87_33 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_2940e00c9d87_33 (e : Evidence) :
    review check_2940e00c9d87_33 e = .refer ↔ directs check_2940e00c9d87_33 e :=
  refer_iff check_2940e00c9d87_33 e
example : tests check_2940e00c9d87_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第二十三条（节选）　违反本条例的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_87d5b40165a1_23 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_87d5b40165a1_23 (e : Evidence) :
    review check_87d5b40165a1_23 e = .refer ↔ directs check_87d5b40165a1_23 e :=
  refer_iff check_87d5b40165a1_23 e
example : tests check_87d5b40165a1_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第二十条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_628a85878e3b_20 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_628a85878e3b_20 (e : Evidence) :
    review check_628a85878e3b_20 e = .refer ↔ directs check_628a85878e3b_20 e :=
  refer_iff check_628a85878e3b_20 e
example : tests check_628a85878e3b_20 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6ace1ba4279a_29 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_6ace1ba4279a_29 (e : Evidence) :
    review check_6ace1ba4279a_29 e = .refer ↔ directs check_6ace1ba4279a_29 e :=
  refer_iff check_6ace1ba4279a_29 e
example : tests check_6ace1ba4279a_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0e50ab69a8e7_64 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0e50ab69a8e7_64 (e : Evidence) :
    review check_0e50ab69a8e7_64 e = .refer ↔ directs check_0e50ab69a8e7_64 e :=
  refer_iff check_0e50ab69a8e7_64 e
example : tests check_0e50ab69a8e7_64 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_666ea80f18bf_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_666ea80f18bf_45 (e : Evidence) :
    review check_666ea80f18bf_45 e = .refer ↔ directs check_666ea80f18bf_45 e :=
  refer_iff check_666ea80f18bf_45 e
example : tests check_666ea80f18bf_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_31c67b253720_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_31c67b253720_49 (e : Evidence) :
    review check_31c67b253720_49 e = .refer ↔ directs check_31c67b253720_49 e :=
  refer_iff check_31c67b253720_49 e
example : tests check_31c67b253720_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_fa6a11f072a8_43 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_fa6a11f072a8_43 (e : Evidence) :
    review check_fa6a11f072a8_43 e = .refer ↔ directs check_fa6a11f072a8_43 e :=
  refer_iff check_fa6a11f072a8_43 e
example : tests check_fa6a11f072a8_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_10aa276102e6_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_10aa276102e6_23 (e : Evidence) :
    review check_10aa276102e6_23 e = .refer ↔ directs check_10aa276102e6_23 e :=
  refer_iff check_10aa276102e6_23 e
example : tests check_10aa276102e6_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c9ecac3a64b9_21 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c9ecac3a64b9_21 (e : Evidence) :
    review check_c9ecac3a64b9_21 e = .refer ↔ directs check_c9ecac3a64b9_21 e :=
  refer_iff check_c9ecac3a64b9_21 e
example : tests check_c9ecac3a64b9_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
