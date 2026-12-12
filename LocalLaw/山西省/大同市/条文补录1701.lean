import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第十五条（节选）　云州区人民政府应当加强石板河河道和杜庄水库的管理，
加强工作
-/
def check_441f4910760c_15 : Rule := ⟨"云州区人民政府", .strengthen, "石板河河道和杜庄水库的管理"⟩
theorem rule_441f4910760c_15 (e : Evidence) :
    review check_441f4910760c_15 e = .missing ↔ gap check_441f4910760c_15 e :=
  gap_iff check_441f4910760c_15 e
example : tests check_441f4910760c_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第五十一条（节选）　乡、镇人民代表大会应当加强制度建设，
加强工作
-/
def check_5b8472ceeae1_51 : Rule := ⟨"乡、镇人民代表大会", .strengthen, "制度建设"⟩
theorem rule_5b8472ceeae1_51 (e : Evidence) :
    review check_5b8472ceeae1_51 e = .missing ↔ gap check_5b8472ceeae1_51 e :=
  gap_iff check_5b8472ceeae1_51 e
example : tests check_5b8472ceeae1_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二十八条（节选）　市人民政府应当加强对预算外资金的管理，
加强工作
-/
def check_d204bd00ac2f_28 : Rule := ⟨"市人民政府", .strengthen, "对预算外资金的管理"⟩
theorem rule_d204bd00ac2f_28 (e : Evidence) :
    review check_d204bd00ac2f_28 e = .missing ↔ gap check_d204bd00ac2f_28 e :=
  gap_iff check_d204bd00ac2f_28 e
example : tests check_d204bd00ac2f_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十一条（节选）　市、县（区）人民政府交通运输主管部门应当组织农村公路养护人员进行养护作业前的安全教育。
组织活动
-/
def check_fdc9dd0261d6_31 : Rule := ⟨"市、县（区）人民政府交通运输主管部门", .organize, "农村公路养护人员进行养护作业前的安全教育"⟩
theorem rule_fdc9dd0261d6_31 (e : Evidence) :
    review check_fdc9dd0261d6_31 e = .missing ↔ gap check_fdc9dd0261d6_31 e :=
  gap_iff check_fdc9dd0261d6_31 e
example : tests check_fdc9dd0261d6_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第三条（节选）　市、县（区）人民政府应当加强对农村自建房屋质量监督管理工作的领导，
加强工作
-/
def check_ffef50bce652_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对农村自建房屋质量监督管理工作的领导"⟩
theorem rule_ffef50bce652_3 (e : Evidence) :
    review check_ffef50bce652_3 e = .missing ↔ gap check_ffef50bce652_3 e :=
  gap_iff check_ffef50bce652_3 e
example : tests check_ffef50bce652_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十七条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当组织编制、更新体现乡村建筑风格和风貌特色的农村住房设计通用图册，
组织活动
-/
def check_ffef50bce652_17 : Rule := ⟨"市、县（区）人民政府住房和城乡建设主管部门", .organize, "编制、更新体现乡村建筑风格和风貌特色的农村住房设计通用图册"⟩
theorem rule_ffef50bce652_17 (e : Evidence) :
    review check_ffef50bce652_17 e = .missing ↔ gap check_ffef50bce652_17 e :=
  gap_iff check_ffef50bce652_17 e
example : tests check_ffef50bce652_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十八条（节选）　市、县（区）人民政府应当加强对共享交通工具的准入和经营服务管理。
加强工作
-/
def check_c4f271ab3711_18 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对共享交通工具的准入和经营服务管理"⟩
theorem rule_c4f271ab3711_18 (e : Evidence) :
    review check_c4f271ab3711_18 e = .missing ↔ gap check_c4f271ab3711_18 e :=
  gap_iff check_c4f271ab3711_18 e
example : tests check_c4f271ab3711_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第四条（节选）　市、县（区）人民政府应当加强对排水与污水处理工作的领导，
加强工作
-/
def check_81893798a640_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对排水与污水处理工作的领导"⟩
theorem rule_81893798a640_4 (e : Evidence) :
    review check_81893798a640_4 e = .missing ↔ gap check_81893798a640_4 e :=
  gap_iff check_81893798a640_4 e
example : tests check_81893798a640_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第七条（节选）　市、流域内县人民政府应当加强大清河流域生态环境保护和绿色发展的宣传教育，
加强工作
-/
def check_347b81e41c5a_7 : Rule := ⟨"市、流域内县人民政府", .strengthen, "大清河流域生态环境保护和绿色发展的宣传教育"⟩
theorem rule_347b81e41c5a_7 (e : Evidence) :
    review check_347b81e41c5a_7 e = .missing ↔ gap check_347b81e41c5a_7 e :=
  gap_iff check_347b81e41c5a_7 e
example : tests check_347b81e41c5a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十四条（节选）　市、流域内县人民政府应当加强大清河流域内的水源涵养林、人工湿地、沿河植被缓冲带和隔离带等生态修复与保护工程建设。
加强工作
-/
def check_347b81e41c5a_14 : Rule := ⟨"市、流域内县人民政府", .strengthen, "大清河流域内的水源涵养林、人工湿地、沿河植被缓冲带和隔离带等生态修复与保护工程建设"⟩
theorem rule_347b81e41c5a_14 (e : Evidence) :
    review check_347b81e41c5a_14 e = .missing ↔ gap check_347b81e41c5a_14 e :=
  gap_iff check_347b81e41c5a_14 e
example : tests check_347b81e41c5a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第十一条（节选）　学校应当加强对现有的校舍及附属建筑物、构筑物的管理和维护，
加强工作
-/
def check_ad8cd816021b_11 : Rule := ⟨"学校", .strengthen, "对现有的校舍及附属建筑物、构筑物的管理和维护"⟩
theorem rule_ad8cd816021b_11 (e : Evidence) :
    review check_ad8cd816021b_11 e = .missing ↔ gap check_ad8cd816021b_11 e :=
  gap_iff check_ad8cd816021b_11 e
example : tests check_ad8cd816021b_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第六条（节选）　市、县（区）人民政府应当组织规划和自然资源、市政设施、公安等部门根据国土空间总体规划编制市政设施发展专项规划。
组织活动
-/
def check_945a181b61ed_6 : Rule := ⟨"市、县（区）人民政府", .organize, "规划和自然资源、市政设施、公安等部门根据国土空间总体规划编制市政设施发展专项规划"⟩
theorem rule_945a181b61ed_6 (e : Evidence) :
    review check_945a181b61ed_6 e = .missing ↔ gap check_945a181b61ed_6 e :=
  gap_iff check_945a181b61ed_6 e
example : tests check_945a181b61ed_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当组织开展农林生态清洁型小流域建设，
组织开展活动
-/
def check_d55b51104188_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", .organizeConduct, "农林生态清洁型小流域建设"⟩
theorem rule_d55b51104188_24 (e : Evidence) :
    review check_d55b51104188_24 e = .missing ↔ gap check_d55b51104188_24 e :=
  gap_iff check_d55b51104188_24 e
example : tests check_d55b51104188_24 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四条（节选）　市、县（区）人民政府应当加强对旅游工作的领导，
加强工作
-/
def check_6749ea80942f_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对旅游工作的领导"⟩
theorem rule_6749ea80942f_4 (e : Evidence) :
    review check_6749ea80942f_4 e = .missing ↔ gap check_6749ea80942f_4 e :=
  gap_iff check_6749ea80942f_4 e
example : tests check_6749ea80942f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第七条（节选）　市、县（区）人民政府应当组织发展改革、规划和自然资源、工业和信息化、住房城乡建设、公安等部门，
组织活动
-/
def check_e5835f755be7_7 : Rule := ⟨"市、县（区）人民政府", .organize, "发展改革、规划和自然资源、工业和信息化、住房城乡建设、公安等部门"⟩
theorem rule_e5835f755be7_7 (e : Evidence) :
    review check_e5835f755be7_7 e = .missing ↔ gap check_e5835f755be7_7 e :=
  gap_iff check_e5835f755be7_7 e
example : tests check_e5835f755be7_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第五条（节选）　市、县（区）人民政府应当加强对村务公开工作的领导。
加强工作
-/
def check_6b9f14cb7402_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对村务公开工作的领导"⟩
theorem rule_6b9f14cb7402_5 (e : Evidence) :
    review check_6b9f14cb7402_5 e = .missing ↔ gap check_6b9f14cb7402_5 e :=
  gap_iff check_6b9f14cb7402_5 e
example : tests check_6b9f14cb7402_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第三条（节选）　市、县（区）人民政府应当加强档案工作，
加强工作
-/
def check_ce4ce292a7cb_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "档案工作"⟩
theorem rule_ce4ce292a7cb_3 (e : Evidence) :
    review check_ce4ce292a7cb_3 e = .missing ↔ gap check_ce4ce292a7cb_3 e :=
  gap_iff check_ce4ce292a7cb_3 e
example : tests check_ce4ce292a7cb_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织气象、公安、规划和自然资源、生态环境等部门，
组织活动
-/
def check_1559e72d6e75_23 : Rule := ⟨"市、县（区）人民政府", .organize, "气象、公安、规划和自然资源、生态环境等部门"⟩
theorem rule_1559e72d6e75_23 (e : Evidence) :
    review check_1559e72d6e75_23 e = .missing ↔ gap check_1559e72d6e75_23 e :=
  gap_iff check_1559e72d6e75_23 e
example : tests check_1559e72d6e75_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第二十条（节选）　市、县（区）人民政府水行政主管部门应当加强水土保持监测工作，
加强工作
-/
def check_361576ddd06d_20 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .strengthen, "水土保持监测工作"⟩
theorem rule_361576ddd06d_20 (e : Evidence) :
    review check_361576ddd06d_20 e = .missing ↔ gap check_361576ddd06d_20 e :=
  gap_iff check_361576ddd06d_20 e
example : tests check_361576ddd06d_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第八条（节选）　市、县（区）人民政府应当加强水污染防治工作领导，
加强工作
-/
def check_e3b261dde8e6_8 : Rule := ⟨"市、县（区）人民政府", .strengthen, "水污染防治工作领导"⟩
theorem rule_e3b261dde8e6_8 (e : Evidence) :
    review check_e3b261dde8e6_8 e = .missing ↔ gap check_e3b261dde8e6_8 e :=
  gap_iff check_e3b261dde8e6_8 e
example : tests check_e3b261dde8e6_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第六条（节选）　市、县（区）人民政府应当加强节约用水、水资源保护的宣传，
加强工作
-/
def check_479b0ee48358_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "节约用水、水资源保护的宣传"⟩
theorem rule_479b0ee48358_6 (e : Evidence) :
    review check_479b0ee48358_6 e = .missing ↔ gap check_479b0ee48358_6 e :=
  gap_iff check_479b0ee48358_6 e
example : tests check_479b0ee48358_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第四条（节选）　市、县（区）人民政府应当加强对泉域水资源保护和管理工作的领导，
加强工作
-/
def check_0d75c8bb2881_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对泉域水资源保护和管理工作的领导"⟩
theorem rule_0d75c8bb2881_4 (e : Evidence) :
    review check_0d75c8bb2881_4 e = .missing ↔ gap check_0d75c8bb2881_4 e :=
  gap_iff check_0d75c8bb2881_4 e
example : tests check_0d75c8bb2881_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第九条（节选）　市、县（区）人民政府应当开展智慧消防建设，
开展活动
-/
def check_117594f21418_9 : Rule := ⟨"市、县（区）人民政府", .conduct, "智慧消防建设"⟩
theorem rule_117594f21418_9 (e : Evidence) :
    review check_117594f21418_9 e = .missing ↔ gap check_117594f21418_9 e :=
  gap_iff check_117594f21418_9 e
example : tests check_117594f21418_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第九条（节选）　市、县（区）人民政府林业草原主管部门应当开展对湿地的动态监测，
开展活动
-/
def check_cf50ac249548_9 : Rule := ⟨"市、县（区）人民政府林业草原主管部门", .conduct, "对湿地的动态监测"⟩
theorem rule_cf50ac249548_9 (e : Evidence) :
    review check_cf50ac249548_9 e = .missing ↔ gap check_cf50ac249548_9 e :=
  gap_iff check_cf50ac249548_9 e
example : tests check_cf50ac249548_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第四条（节选）　市、县（区）人民政府应当加强燃煤污染防治工作的领导，
加强工作
-/
def check_712ad7bfcee8_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "燃煤污染防治工作的领导"⟩
theorem rule_712ad7bfcee8_4 (e : Evidence) :
    review check_712ad7bfcee8_4 e = .missing ↔ gap check_712ad7bfcee8_4 e :=
  gap_iff check_712ad7bfcee8_4 e
example : tests check_712ad7bfcee8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第六条（节选）　市、县（区）人民政府应当加强环境保护宣传和普及工作，
加强工作
-/
def check_712ad7bfcee8_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "环境保护宣传和普及工作"⟩
theorem rule_712ad7bfcee8_6 (e : Evidence) :
    review check_712ad7bfcee8_6 e = .missing ↔ gap check_712ad7bfcee8_6 e :=
  gap_iff check_712ad7bfcee8_6 e
example : tests check_712ad7bfcee8_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第五条（节选）　市、县（区）人民政府应当加强对生活垃圾分类管理工作的领导，
加强工作
-/
def check_08e395906c66_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对生活垃圾分类管理工作的领导"⟩
theorem rule_08e395906c66_5 (e : Evidence) :
    review check_08e395906c66_5 e = .missing ↔ gap check_08e395906c66_5 e :=
  gap_iff check_08e395906c66_5 e
example : tests check_08e395906c66_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第六条（节选）　机关、团体、企业、学校等单位应当开展电梯使用安全法律法规和安全知识的宣传、普及工作，
开展活动
-/
def check_939d1fcd30ea_6 : Rule := ⟨"机关、团体、企业、学校等单位", .conduct, "电梯使用安全法律法规和安全知识的宣传、普及工作"⟩
theorem rule_939d1fcd30ea_6 (e : Evidence) :
    review check_939d1fcd30ea_6 e = .missing ↔ gap check_939d1fcd30ea_6 e :=
  gap_iff check_939d1fcd30ea_6 e
example : tests check_939d1fcd30ea_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
