import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十三条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》和其他法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_8cf4d2f42fa4_53 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国城乡规划法》和其他法律、法规", "有处罚规定", .penalty⟩
theorem rule_8cf4d2f42fa4_53 (e : Evidence) :
    review check_8cf4d2f42fa4_53 e = .refer ↔ directs check_8cf4d2f42fa4_53 e :=
  refer_iff check_8cf4d2f42fa4_53 e
example : tests check_8cf4d2f42fa4_53 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二条（节选）　国家法律、行政法规对求职、招聘和开展人力资源服务另有规定的，从其规定。
另有规定转致核对
-/
def check_0d5e7ec4a0ea_2 : Rule := ⟨"", "国家法律、行政法规对求职、招聘和开展人力资源服务", "另有规定", .alternative⟩
theorem rule_0d5e7ec4a0ea_2 (e : Evidence) :
    review check_0d5e7ec4a0ea_2 e = .refer ↔ directs check_0d5e7ec4a0ea_2 e :=
  refer_iff check_0d5e7ec4a0ea_2 e
example : tests check_0d5e7ec4a0ea_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_1a4f310e09fc_59 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_1a4f310e09fc_59 (e : Evidence) :
    review check_1a4f310e09fc_59 e = .refer ↔ directs check_1a4f310e09fc_59 e :=
  refer_iff check_1a4f310e09fc_59 e
example : tests check_1a4f310e09fc_59 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_99a20e2e8c05_52 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_99a20e2e8c05_52 (e : Evidence) :
    review check_99a20e2e8c05_52 e = .refer ↔ directs check_99a20e2e8c05_52 e :=
  refer_iff check_99a20e2e8c05_52 e
example : tests check_99a20e2e8c05_52 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》和其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_711a5c838513_31 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》和其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_711a5c838513_31 (e : Evidence) :
    review check_711a5c838513_31 e = .refer ↔ directs check_711a5c838513_31 e :=
  refer_iff check_711a5c838513_31 e
example : tests check_711a5c838513_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十七条（节选）　违反本条例规定的行为，其他法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_17f1625481ff_37 : Rule := ⟨"违反本条例规定的行为，", "其他法律法规", "有处罚规定", .penalty⟩
theorem rule_17f1625481ff_37 (e : Evidence) :
    review check_17f1625481ff_37 e = .refer ↔ directs check_17f1625481ff_37 e :=
  refer_iff check_17f1625481ff_37 e
example : tests check_17f1625481ff_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国国防教育法》等相关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_828322b7f24b_28 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国国防教育法》等相关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_828322b7f24b_28 (e : Evidence) :
    review check_828322b7f24b_28 e = .refer ↔ directs check_828322b7f24b_28 e :=
  refer_iff check_828322b7f24b_28 e
example : tests check_828322b7f24b_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十八条（节选）　法律、法规对矿泉水、地热水管理另有规定的，从其规定。
另有规定转致核对
-/
def check_5cbe3c1717c0_58 : Rule := ⟨"", "法律、法规对矿泉水、地热水管理", "另有规定", .alternative⟩
theorem rule_5cbe3c1717c0_58 (e : Evidence) :
    review check_5cbe3c1717c0_58 e = .refer ↔ directs check_5cbe3c1717c0_58 e :=
  refer_iff check_5cbe3c1717c0_58 e
example : tests check_5cbe3c1717c0_58 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十六条（节选）　对违反地方病防治管理的行为，国家法律、行政法规有处罚规定的，从其规定；
处罚转致核对
-/
def check_b07df037f05a_26 : Rule := ⟨"对违反地方病防治管理的行为，", "国家法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_b07df037f05a_26 (e : Evidence) :
    review check_b07df037f05a_26 e = .refer ↔ directs check_b07df037f05a_26 e :=
  refer_iff check_b07df037f05a_26 e
example : tests check_b07df037f05a_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_7c3dff007c0a_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_7c3dff007c0a_2 (e : Evidence) :
    review check_7c3dff007c0a_2 e = .refer ↔ directs check_7c3dff007c0a_2 e :=
  refer_iff check_7c3dff007c0a_2 e
example : tests check_7c3dff007c0a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第九条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_7c3dff007c0a_9 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_7c3dff007c0a_9 (e : Evidence) :
    review check_7c3dff007c0a_9 e = .refer ↔ directs check_7c3dff007c0a_9 e :=
  refer_iff check_7c3dff007c0a_9 e
example : tests check_7c3dff007c0a_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十九条（节选）　法律、法规对尾矿库管理另有规定的，从其规定。
另有规定转致核对
-/
def check_370b732889c7_49 : Rule := ⟨"", "法律、法规对尾矿库管理", "另有规定", .alternative⟩
theorem rule_370b732889c7_49 (e : Evidence) :
    review check_370b732889c7_49 e = .refer ↔ directs check_370b732889c7_49 e :=
  refer_iff check_370b732889c7_49 e
example : tests check_370b732889c7_49 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_36bb073df22f_46 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_36bb073df22f_46 (e : Evidence) :
    review check_36bb073df22f_46 e = .refer ↔ directs check_36bb073df22f_46 e :=
  refer_iff check_36bb073df22f_46 e
example : tests check_36bb073df22f_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十一条（节选）　违反本条例的行为，其他法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_2e08932e9c88_61 : Rule := ⟨"违反本条例的行为，", "其他法律、法规", "有处罚规定", .penalty⟩
theorem rule_2e08932e9c88_61 (e : Evidence) :
    review check_2e08932e9c88_61 e = .refer ↔ directs check_2e08932e9c88_61 e :=
  refer_iff check_2e08932e9c88_61 e
example : tests check_2e08932e9c88_61 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二条（节选）　供电、供水、燃气、热力、园林绿化、市容环卫、通信、国防、消防、防洪、广播电视、轨道交通、公路、道路交通安全等其他公共设施的管理，法律法规有特别规定的，从其规定。
已有规定转致核对
-/
def check_791e915abcf8_2 : Rule := ⟨"供电、供水、燃气、热力、园林绿化、市容环卫、通信、国防、消防、防洪、广播电视、轨道交通、公路、道路交通安全等其他公共设施的管理，", "法律法规", "有特别规定", .existing⟩
theorem rule_791e915abcf8_2 (e : Evidence) :
    review check_791e915abcf8_2 e = .refer ↔ directs check_791e915abcf8_2 e :=
  refer_iff check_791e915abcf8_2 e
example : tests check_791e915abcf8_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_791e915abcf8_44 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_791e915abcf8_44 (e : Evidence) :
    review check_791e915abcf8_44 e = .refer ↔ directs check_791e915abcf8_44 e :=
  refer_iff check_791e915abcf8_44 e
example : tests check_791e915abcf8_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_472d861e4bd9_44 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_472d861e4bd9_44 (e : Evidence) :
    review check_472d861e4bd9_44 e = .refer ↔ directs check_472d861e4bd9_44 e :=
  refer_iff check_472d861e4bd9_44 e
example : tests check_472d861e4bd9_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十二条（节选）　违反本条例其他规定，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_71781dd3b785_42 : Rule := ⟨"违反本条例其他规定，", "法律法规", "另有规定", .alternative⟩
theorem rule_71781dd3b785_42 (e : Evidence) :
    review check_71781dd3b785_42 e = .refer ↔ directs check_71781dd3b785_42 e :=
  refer_iff check_71781dd3b785_42 e
example : tests check_71781dd3b785_42 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第五十四条（节选）　违反本条例规定的其他违法行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_06f6b2a2872b_54 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_06f6b2a2872b_54 (e : Evidence) :
    review check_06f6b2a2872b_54 e = .refer ↔ directs check_06f6b2a2872b_54 e :=
  refer_iff check_06f6b2a2872b_54 e
example : tests check_06f6b2a2872b_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四十三条（节选）　违反本办法规定的行为，《中华人民共和国妇女权益保障法》等相关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_14f4b20b85f3_43 : Rule := ⟨"违反本办法规定的行为，", "《中华人民共和国妇女权益保障法》等相关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_14f4b20b85f3_43 (e : Evidence) :
    review check_14f4b20b85f3_43 e = .refer ↔ directs check_14f4b20b85f3_43 e :=
  refer_iff check_14f4b20b85f3_43 e
example : tests check_14f4b20b85f3_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第二十三条（节选）　违反本办法规定的行为，其他法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_00cac4a9806e_23 : Rule := ⟨"违反本办法规定的行为，", "其他法律法规", "有处罚规定", .penalty⟩
theorem rule_00cac4a9806e_23 (e : Evidence) :
    review check_00cac4a9806e_23 e = .refer ↔ directs check_00cac4a9806e_23 e :=
  refer_iff check_00cac4a9806e_23 e
example : tests check_00cac4a9806e_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第五十一条（节选）　违反本办法的规定，《中华人民共和国水法》及其他法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_c8ac1cd755d4_51 : Rule := ⟨"违反本办法的规定，", "《中华人民共和国水法》及其他法律法规", "已有处罚规定", .penalty⟩
theorem rule_c8ac1cd755d4_51 (e : Evidence) :
    review check_c8ac1cd755d4_51 e = .refer ↔ directs check_c8ac1cd755d4_51 e :=
  refer_iff check_c8ac1cd755d4_51 e
example : tests check_c8ac1cd755d4_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十九条（节选）　违反本办法有关规定，法律、其他法规已规定行政处罚的，从其规定。
处罚转致核对
-/
def check_94e5dbdee1f6_29 : Rule := ⟨"违反本办法有关规定，", "法律、其他法规", "已规定行政处罚", .penalty⟩
theorem rule_94e5dbdee1f6_29 (e : Evidence) :
    review check_94e5dbdee1f6_29 e = .refer ↔ directs check_94e5dbdee1f6_29 e :=
  refer_iff check_94e5dbdee1f6_29 e
example : tests check_94e5dbdee1f6_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三十五条（节选）　违反本办法规定的其他行为，《中华人民共和国献血法》和其他法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_ab29e1352fde_35 : Rule := ⟨"违反本办法规定的其他行为，", "《中华人民共和国献血法》和其他法律、法规", "已有规定", .existing⟩
theorem rule_ab29e1352fde_35 (e : Evidence) :
    review check_ab29e1352fde_35 e = .refer ↔ directs check_ab29e1352fde_35 e :=
  refer_iff check_ab29e1352fde_35 e
example : tests check_ab29e1352fde_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三条（节选）　法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_8aee92e0b832_3 : Rule := ⟨"", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_8aee92e0b832_3 (e : Evidence) :
    review check_8aee92e0b832_3 e = .refer ↔ directs check_8aee92e0b832_3 e :=
  refer_iff check_8aee92e0b832_3 e
example : tests check_8aee92e0b832_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三条（节选）　国家对建设工程管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7e62a9b07b49_3 : Rule := ⟨"", "国家对建设工程管理", "另有规定", .alternative⟩
theorem rule_7e62a9b07b49_3 (e : Evidence) :
    review check_7e62a9b07b49_3 e = .refer ↔ directs check_7e62a9b07b49_3 e :=
  refer_iff check_7e62a9b07b49_3 e
example : tests check_7e62a9b07b49_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十五条（节选）　违反本条例规定的行为，《中华人民共和国律师法》等法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_90dd1051502b_55 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国律师法》等法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_90dd1051502b_55 (e : Evidence) :
    review check_90dd1051502b_55 e = .refer ↔ directs check_90dd1051502b_55 e :=
  refer_iff check_90dd1051502b_55 e
example : tests check_90dd1051502b_55 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五十四条（节选）　违反本条例规定的其他行为，《中华人民共和国水土保持法》和其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_882d21ad74e2_54 : Rule := ⟨"违反本条例规定的其他行为，", "《中华人民共和国水土保持法》和其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_882d21ad74e2_54 (e : Evidence) :
    review check_882d21ad74e2_54 e = .refer ↔ directs check_882d21ad74e2_54 e :=
  refer_iff check_882d21ad74e2_54 e
example : tests check_882d21ad74e2_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第五十一条（节选）　违反本条例的其他规定，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5a07a741cbbe_51 : Rule := ⟨"违反本条例的其他规定，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_5a07a741cbbe_51 (e : Evidence) :
    review check_5a07a741cbbe_51 e = .refer ↔ directs check_5a07a741cbbe_51 e :=
  refer_iff check_5a07a741cbbe_51 e
example : tests check_5a07a741cbbe_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十八条（节选）　法律、法规对物业服务用房另有规定的，从其规定。
另有规定转致核对
-/
def check_8fbd45f5ed53_18 : Rule := ⟨"", "法律、法规对物业服务用房", "另有规定", .alternative⟩
theorem rule_8fbd45f5ed53_18 (e : Evidence) :
    review check_8fbd45f5ed53_18 e = .refer ↔ directs check_8fbd45f5ed53_18 e :=
  refer_iff check_8fbd45f5ed53_18 e
example : tests check_8fbd45f5ed53_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十九条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_4f2315f8572f_39 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_4f2315f8572f_39 (e : Evidence) :
    review check_4f2315f8572f_39 e = .refer ↔ directs check_4f2315f8572f_39 e :=
  refer_iff check_4f2315f8572f_39 e
example : tests check_4f2315f8572f_39 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第四十一条（节选）　违反本条例规定的行为，其他法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_e3264b2340ff_41 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "有处罚规定", .penalty⟩
theorem rule_e3264b2340ff_41 (e : Evidence) :
    review check_e3264b2340ff_41 e = .refer ↔ directs check_e3264b2340ff_41 e :=
  refer_iff check_e3264b2340ff_41 e
example : tests check_e3264b2340ff_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第七条（节选）　法律、法规对采用高新技术成果有特别规定的，从其规定。
已有规定转致核对
-/
def check_10fc39ce3a38_7 : Rule := ⟨"", "法律、法规对采用高新技术成果", "有特别规定", .existing⟩
theorem rule_10fc39ce3a38_7 (e : Evidence) :
    review check_10fc39ce3a38_7 e = .refer ↔ directs check_10fc39ce3a38_7 e :=
  refer_iff check_10fc39ce3a38_7 e
example : tests check_10fc39ce3a38_7 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十九条（节选）　违反本条例规定的行为，其他法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_3a6329e2eed0_39 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "有处罚规定", .penalty⟩
theorem rule_3a6329e2eed0_39 (e : Evidence) :
    review check_3a6329e2eed0_39 e = .refer ↔ directs check_3a6329e2eed0_39 e :=
  refer_iff check_3a6329e2eed0_39 e
example : tests check_3a6329e2eed0_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第四十八条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_de5a51cdc7f9_48 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_de5a51cdc7f9_48 (e : Evidence) :
    review check_de5a51cdc7f9_48 e = .refer ↔ directs check_de5a51cdc7f9_48 e :=
  refer_iff check_de5a51cdc7f9_48 e
example : tests check_de5a51cdc7f9_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十四条（节选）　对传统医药、传统工艺美术等的保护，其他法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_cd97ca87bbe7_44 : Rule := ⟨"对传统医药、传统工艺美术等的保护，", "其他法律、法规", "另有规定", .alternative⟩
theorem rule_cd97ca87bbe7_44 (e : Evidence) :
    review check_cd97ca87bbe7_44 e = .refer ↔ directs check_cd97ca87bbe7_44 e :=
  refer_iff check_cd97ca87bbe7_44 e
example : tests check_cd97ca87bbe7_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
