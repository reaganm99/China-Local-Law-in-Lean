import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十四条（节选）　旗县级气象主管机构应当根据当地气候特点、地理条件等提出人工影响天气作业点设置方案，
首项明确行为的履行义务
-/
def check_7472505594c4_14 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级气象主管机构", "", "根据当地气候特点、地理条件等提出人工影响天气作业点设置方案", .duty⟩
theorem rule_7472505594c4_14 (e : Evidence) :
    review check_7472505594c4_14 e = outcome check_7472505594c4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7472505594c4_14.context = .yes ∧ e.party check_7472505594c4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7472505594c4_14.action = .yes ∧ qualification check_7472505594c4_14 e = .yes :=
  review_iff check_7472505594c4_14 e
example : tests check_7472505594c4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第七条（节选）　供销合作社应当坚持和加强党的全面领导，
首项明确行为的履行义务
-/
def check_a4a016223cd9_7 : Rule :=
  ⟨"供销合作社", "本分句依上下文确定的适用主体", "", "坚持和加强党的全面领导", .duty⟩
theorem rule_a4a016223cd9_7 (e : Evidence) :
    review check_a4a016223cd9_7 e = outcome check_a4a016223cd9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4a016223cd9_7.context = .yes ∧ e.party check_a4a016223cd9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4a016223cd9_7.action = .yes ∧ qualification check_a4a016223cd9_7 e = .yes :=
  review_iff check_a4a016223cd9_7 e
example : tests check_a4a016223cd9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第七条（节选）　机关、团体、企业事业单位以及其他组织应当在公安机关指导监督下，
首项明确行为的履行义务
-/
def check_6747831494dc_7 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位以及其他组织", "", "在公安机关指导监督下", .duty⟩
theorem rule_6747831494dc_7 (e : Evidence) :
    review check_6747831494dc_7 e = outcome check_6747831494dc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6747831494dc_7.context = .yes ∧ e.party check_6747831494dc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6747831494dc_7.action = .yes ∧ qualification check_6747831494dc_7 e = .yes :=
  review_iff check_6747831494dc_7 e
example : tests check_6747831494dc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三十三条（节选）　任何组织或者个人不得因辅警依法履行职责，
首项明确行为的禁止行为
-/
def check_44d81e1be872_33 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织或者个人", "", "因辅警依法履行职责", .ban⟩
theorem rule_44d81e1be872_33 (e : Evidence) :
    review check_44d81e1be872_33 e = outcome check_44d81e1be872_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_33.context = .yes ∧ e.party check_44d81e1be872_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_33.action = .yes ∧ qualification check_44d81e1be872_33 e = .yes :=
  review_iff check_44d81e1be872_33 e
example : tests check_44d81e1be872_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第十七条（节选）　公证机构参与公益性公证服务可以纳入政府采购，
首项明确行为的选择办理
-/
def check_72f411ea4910_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公证机构参与公益性公证服务", "", "纳入政府采购", .choice⟩
theorem rule_72f411ea4910_17 (e : Evidence) :
    review check_72f411ea4910_17 e = outcome check_72f411ea4910_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_72f411ea4910_17.context = .yes ∧ e.party check_72f411ea4910_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72f411ea4910_17.action = .yes ∧ qualification check_72f411ea4910_17 e = .yes :=
  review_iff check_72f411ea4910_17 e
example : tests check_72f411ea4910_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第七条（节选）　用人单位应当严格执行劳动安全卫生相关规定，
首项明确行为的履行义务
-/
def check_196bc935b676_7 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "严格", "执行劳动安全卫生相关规定", .duty⟩
theorem rule_196bc935b676_7 (e : Evidence) :
    review check_196bc935b676_7 e = outcome check_196bc935b676_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_196bc935b676_7.context = .yes ∧ e.party check_196bc935b676_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_196bc935b676_7.action = .yes ∧ qualification check_196bc935b676_7 e = .yes :=
  review_iff check_196bc935b676_7 e
example : tests check_196bc935b676_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第十六条（节选）　苏木乡镇、街道应当充分利用社会治安综合治理工作机制，
首项明确行为的履行义务
-/
def check_ac0b4c0a419e_16 : Rule :=
  ⟨"苏木乡镇、街道", "本分句依上下文确定的适用主体", "", "充分利用社会治安综合治理工作机制", .duty⟩
theorem rule_ac0b4c0a419e_16 (e : Evidence) :
    review check_ac0b4c0a419e_16 e = outcome check_ac0b4c0a419e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac0b4c0a419e_16.context = .yes ∧ e.party check_ac0b4c0a419e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac0b4c0a419e_16.action = .yes ∧ qualification check_ac0b4c0a419e_16 e = .yes :=
  review_iff check_ac0b4c0a419e_16 e
example : tests check_ac0b4c0a419e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十四条（节选）　保护区管理机构应当在进出保护区的主要路口设置检查哨卡，
首项明确行为的履行义务
-/
def check_67ce7b90eb86_24 : Rule :=
  ⟨"本条适用范围与共同条件", "保护区管理机构", "", "在进出保护区的主要路口设置检查哨卡", .duty⟩
theorem rule_67ce7b90eb86_24 (e : Evidence) :
    review check_67ce7b90eb86_24 e = outcome check_67ce7b90eb86_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_67ce7b90eb86_24.context = .yes ∧ e.party check_67ce7b90eb86_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67ce7b90eb86_24.action = .yes ∧ qualification check_67ce7b90eb86_24 e = .yes :=
  review_iff check_67ce7b90eb86_24 e
example : tests check_67ce7b90eb86_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十四条（节选）　参保人员医疗费用中应当由基本医疗保险统筹基金支付的部分，
首项明确行为的履行义务
-/
def check_0900a18a86fb_34 : Rule :=
  ⟨"参保人员医疗费用中", "本分句依上下文确定的适用主体", "", "由基本医疗保险统筹基金支付的部分", .duty⟩
theorem rule_0900a18a86fb_34 (e : Evidence) :
    review check_0900a18a86fb_34 e = outcome check_0900a18a86fb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_34.context = .yes ∧ e.party check_0900a18a86fb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_34.action = .yes ∧ qualification check_0900a18a86fb_34 e = .yes :=
  review_iff check_0900a18a86fb_34 e
example : tests check_0900a18a86fb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五十六条（节选）　治理沙化土地应当坚持生物措施与工程措施相结合，
首项明确行为的履行义务
-/
def check_d4b55fb3a4a9_56 : Rule :=
  ⟨"治理沙化土地", "本分句依上下文确定的适用主体", "", "坚持生物措施与工程措施相结合", .duty⟩
theorem rule_d4b55fb3a4a9_56 (e : Evidence) :
    review check_d4b55fb3a4a9_56 e = outcome check_d4b55fb3a4a9_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b55fb3a4a9_56.context = .yes ∧ e.party check_d4b55fb3a4a9_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b55fb3a4a9_56.action = .yes ∧ qualification check_d4b55fb3a4a9_56 e = .yes :=
  review_iff check_d4b55fb3a4a9_56 e
example : tests check_d4b55fb3a4a9_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第九条（节选）　自治区应当建设现代奶牛种源基地，
首项明确行为的履行义务
-/
def check_2c16d4a8301a_9 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "", "建设现代奶牛种源基地", .duty⟩
theorem rule_2c16d4a8301a_9 (e : Evidence) :
    review check_2c16d4a8301a_9 e = outcome check_2c16d4a8301a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c16d4a8301a_9.context = .yes ∧ e.party check_2c16d4a8301a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c16d4a8301a_9.action = .yes ∧ qualification check_2c16d4a8301a_9 e = .yes :=
  review_iff check_2c16d4a8301a_9 e
example : tests check_2c16d4a8301a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十一条（节选）　各级医疗机构应当制定用血计划，
首项明确行为的履行义务
-/
def check_e00354ccbff2_11 : Rule :=
  ⟨"本条适用范围与共同条件", "各级医疗机构", "", "制定用血计划", .duty⟩
theorem rule_e00354ccbff2_11 (e : Evidence) :
    review check_e00354ccbff2_11 e = outcome check_e00354ccbff2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e00354ccbff2_11.context = .yes ∧ e.party check_e00354ccbff2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e00354ccbff2_11.action = .yes ∧ qualification check_e00354ccbff2_11 e = .yes :=
  review_iff check_e00354ccbff2_11 e
example : tests check_e00354ccbff2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十三条（节选）　旗县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共产主义青年团、妇女联合会应当指导、支持和协调普通高等学校、技师学院、高级技工学校建立兵员预征预储工作机制，
首项明确行为的履行义务
-/
def check_d6f02c8458f9_13 : Rule :=
  ⟨"旗县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共产主义青年团、妇女联合会", "本分句依上下文确定的适用主体", "", "指导、支持和协调普通高等学校、技师学院、高级技工学校建立兵员预征预储工作机制", .duty⟩
theorem rule_d6f02c8458f9_13 (e : Evidence) :
    review check_d6f02c8458f9_13 e = outcome check_d6f02c8458f9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_13.context = .yes ∧ e.party check_d6f02c8458f9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_13.action = .yes ∧ qualification check_d6f02c8458f9_13 e = .yes :=
  review_iff check_d6f02c8458f9_13 e
example : tests check_d6f02c8458f9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十条（节选）　幼儿园应当把保护儿童生命安全和身心健康放在首位，
首项明确行为的履行义务
-/
def check_b3f9693070ff_20 : Rule :=
  ⟨"幼儿园", "本分句依上下文确定的适用主体", "", "把保护儿童生命安全和身心健康放在首位", .duty⟩
theorem rule_b3f9693070ff_20 (e : Evidence) :
    review check_b3f9693070ff_20 e = outcome check_b3f9693070ff_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3f9693070ff_20.context = .yes ∧ e.party check_b3f9693070ff_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3f9693070ff_20.action = .yes ∧ qualification check_b3f9693070ff_20 e = .yes :=
  review_iff check_b3f9693070ff_20 e
example : tests check_b3f9693070ff_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十二条（节选）　旗县级以上人民政府及农牧、发展改革、商务、工业和信息化、自然资源、数据管理等有关部门应当推动大数据、物联网、遥感监测、地理信息等技术在农牧业生产管理中的应用，
首项明确行为的履行义务
-/
def check_dcd531c30732_42 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府及农牧、发展改革、商务、工业和信息化、自然资源、数据管理等有关部门", "", "推动大数据、物联网、遥感监测、地理信息等技术在农牧业生产管理中的应用", .duty⟩
theorem rule_dcd531c30732_42 (e : Evidence) :
    review check_dcd531c30732_42 e = outcome check_dcd531c30732_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcd531c30732_42.context = .yes ∧ e.party check_dcd531c30732_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcd531c30732_42.action = .yes ∧ qualification check_dcd531c30732_42 e = .yes :=
  review_iff check_dcd531c30732_42 e
example : tests check_dcd531c30732_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十九条（节选）　景区经营者应当制定突发事件应急预案，
首项明确行为的履行义务
-/
def check_0a3696357db0_59 : Rule :=
  ⟨"本条适用范围与共同条件", "景区经营者", "", "制定突发事件应急预案", .duty⟩
theorem rule_0a3696357db0_59 (e : Evidence) :
    review check_0a3696357db0_59 e = outcome check_0a3696357db0_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3696357db0_59.context = .yes ∧ e.party check_0a3696357db0_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3696357db0_59.action = .yes ∧ qualification check_0a3696357db0_59 e = .yes :=
  review_iff check_0a3696357db0_59 e
example : tests check_0a3696357db0_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第十五条（节选）　在森林草原防火区的林场、农场、牧场、铁路以及其他企业事业单位、部队、嘎查村等，应当建立相应的森林草原防火组织，
首项明确行为的履行义务
-/
def check_462d6246078b_15 : Rule :=
  ⟨"在森林草原防火区的林场、农场、牧场、铁路以及其他企业事业单位、部队、嘎查村等，", "本分句依上下文确定的适用主体", "", "建立相应的森林草原防火组织", .duty⟩
theorem rule_462d6246078b_15 (e : Evidence) :
    review check_462d6246078b_15 e = outcome check_462d6246078b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_462d6246078b_15.context = .yes ∧ e.party check_462d6246078b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_462d6246078b_15.action = .yes ∧ qualification check_462d6246078b_15 e = .yes :=
  review_iff check_462d6246078b_15 e
example : tests check_462d6246078b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十四条（节选）　按照消防技术标准设有消防控制室的单位或者场所，应当实行二十四小时值班制度，
首项明确行为的履行义务
-/
def check_f1006d1b24f5_44 : Rule :=
  ⟨"按照消防技术标准设有消防控制室的单位或者场所，", "本分句依上下文确定的适用主体", "", "实行二十四小时值班制度", .duty⟩
theorem rule_f1006d1b24f5_44 (e : Evidence) :
    review check_f1006d1b24f5_44 e = outcome check_f1006d1b24f5_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_44.context = .yes ∧ e.party check_f1006d1b24f5_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_44.action = .yes ∧ qualification check_f1006d1b24f5_44 e = .yes :=
  review_iff check_f1006d1b24f5_44 e
example : tests check_f1006d1b24f5_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十四条（节选）　海关应当依法对进出口岸的人员、物品、货物以及交通运输工具进行检查，
首项明确行为的履行义务
-/
def check_ebdd3694c9a4_24 : Rule :=
  ⟨"海关", "本分句依上下文确定的适用主体", "依法", "对进出口岸的人员、物品、货物以及交通运输工具进行检查", .duty⟩
theorem rule_ebdd3694c9a4_24 (e : Evidence) :
    review check_ebdd3694c9a4_24 e = outcome check_ebdd3694c9a4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_24.context = .yes ∧ e.party check_ebdd3694c9a4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_24.action = .yes ∧ qualification check_ebdd3694c9a4_24 e = .yes :=
  review_iff check_ebdd3694c9a4_24 e
example : tests check_ebdd3694c9a4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十七条（节选）　娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者应当与公安机关签订禁毒责任书，
首项明确行为的履行义务
-/
def check_ebdd3694c9a4_27 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者", "本分句依上下文确定的适用主体", "", "与公安机关签订禁毒责任书", .duty⟩
theorem rule_ebdd3694c9a4_27 (e : Evidence) :
    review check_ebdd3694c9a4_27 e = outcome check_ebdd3694c9a4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_27.context = .yes ∧ e.party check_ebdd3694c9a4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_27.action = .yes ∧ qualification check_ebdd3694c9a4_27 e = .yes :=
  review_iff check_ebdd3694c9a4_27 e
example : tests check_ebdd3694c9a4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第二十五条（节选）　旗县级以上人民政府卫生健康主管部门应当推进疾病预防控制体系建设，
首项明确行为的履行义务
-/
def check_18b607b76238_25 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府卫生健康主管部门", "", "推进疾病预防控制体系建设", .duty⟩
theorem rule_18b607b76238_25 (e : Evidence) :
    review check_18b607b76238_25 e = outcome check_18b607b76238_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_25.context = .yes ∧ e.party check_18b607b76238_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_25.action = .yes ∧ qualification check_18b607b76238_25 e = .yes :=
  review_iff check_18b607b76238_25 e
example : tests check_18b607b76238_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三十四条（节选）　公安机关应当加强旅馆、出租房屋、机动车改装、娱乐服务、寄递物流等重点行业治安管理工作，
首项明确行为的履行义务
-/
def check_18b607b76238_34 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强旅馆、出租房屋、机动车改装、娱乐服务、寄递物流等重点行业治安管理工作", .duty⟩
theorem rule_18b607b76238_34 (e : Evidence) :
    review check_18b607b76238_34 e = outcome check_18b607b76238_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_34.context = .yes ∧ e.party check_18b607b76238_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_34.action = .yes ∧ qualification check_18b607b76238_34 e = .yes :=
  review_iff check_18b607b76238_34 e
example : tests check_18b607b76238_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十五条（节选）　盟行政公署、设区的市以上人民政府交通运输主管部门和高速公路经营者应当加强养护巡查，
首项明确行为的履行义务
-/
def check_3e52f676acb8_25 : Rule :=
  ⟨"本条适用范围与共同条件", "盟行政公署、设区的市以上人民政府交通运输主管部门和高速公路经营者", "", "加强养护巡查", .duty⟩
theorem rule_3e52f676acb8_25 (e : Evidence) :
    review check_3e52f676acb8_25 e = outcome check_3e52f676acb8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e52f676acb8_25.context = .yes ∧ e.party check_3e52f676acb8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e52f676acb8_25.action = .yes ∧ qualification check_3e52f676acb8_25 e = .yes :=
  review_iff check_3e52f676acb8_25 e
example : tests check_3e52f676acb8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
