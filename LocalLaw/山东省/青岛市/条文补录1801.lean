import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十条（节选）　市、区（市）人民政府应当根据传统产业优化提升、新兴产业培育壮大、未来产业布局建设和新质生产力发展等需要，加强重点领域和急需紧缺技能人才培养。
根据实际情况办理
-/
def check_e801fdbc44eb_10 : Rule := ⟨"市、区（市）人民政府", .circumstance, "根据传统产业优化提升、新兴产业培育壮大、未来产业布局建设和新质生产力发展等需要", "加强重点领域和急需紧缺技能人才培养"⟩
theorem rule_e801fdbc44eb_10 (e : Evidence) :
    review check_e801fdbc44eb_10 e = .missing ↔ gap check_e801fdbc44eb_10 e :=
  gap_iff check_e801fdbc44eb_10 e
example : tests check_e801fdbc44eb_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十八条（节选）　老旧住宅小区、中小学校、医院等停车供需矛盾突出的区域，区（市）人民政府应当按照一点一策的要求，制定片区停车综合改善方案。
依明示要求办理
-/
def check_709e18a77cb9_18 : Rule := ⟨"老旧住宅小区、中小学校、医院等停车供需矛盾突出的区域，区（市）人民政府", .instruction, "按照一点一策的要求", "制定片区停车综合改善方案"⟩
theorem rule_709e18a77cb9_18 (e : Evidence) :
    review check_709e18a77cb9_18 e = .missing ↔ gap check_709e18a77cb9_18 e :=
  gap_iff check_709e18a77cb9_18 e
example : tests check_709e18a77cb9_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十四条（节选）　停车场的建设，应当按照国家标准和设计规范，设置标志、标线等交通管理设施和交通安全设施、无障碍设施，
依明示要求办理
-/
def check_709e18a77cb9_24 : Rule := ⟨"停车场的建设，", .instruction, "按照国家标准和设计规范", "设置标志、标线等交通管理设施和交通安全设施、无障碍设施"⟩
theorem rule_709e18a77cb9_24 (e : Evidence) :
    review check_709e18a77cb9_24 e = .missing ↔ gap check_709e18a77cb9_24 e :=
  gap_iff check_709e18a77cb9_24 e
example : tests check_709e18a77cb9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第十条（节选）　市、区（市）人民政府应当按照统筹协调、城乡兼顾、合理布局、方便群众的原则，加强全民健身场地设施的规划、建设，
依明示要求办理
-/
def check_ee8c890a4a03_10 : Rule := ⟨"市、区（市）人民政府", .instruction, "按照统筹协调、城乡兼顾、合理布局、方便群众的原则", "加强全民健身场地设施的规划、建设"⟩
theorem rule_ee8c890a4a03_10 (e : Evidence) :
    review check_ee8c890a4a03_10 e = .missing ↔ gap check_ee8c890a4a03_10 e :=
  gap_iff check_ee8c890a4a03_10 e
example : tests check_ee8c890a4a03_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第十二条（节选）　市、区（市）人民政府应当按照公共体育场地设施专项规划，建设体育场（馆）、全民健身中心、体育公园、体育活动中心、社区运动场地、健身广场等公共体育场地设施。
依明示要求办理
-/
def check_ee8c890a4a03_12 : Rule := ⟨"市、区（市）人民政府", .instruction, "按照公共体育场地设施专项规划", "建设体育场（馆）、全民健身中心、体育公园、体育活动中心、社区运动场地、健身广场等公共体育场地设施"⟩
theorem rule_ee8c890a4a03_12 (e : Evidence) :
    review check_ee8c890a4a03_12 e = .missing ↔ gap check_ee8c890a4a03_12 e :=
  gap_iff check_ee8c890a4a03_12 e
example : tests check_ee8c890a4a03_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三十一条（节选）　举办大型全民健身活动，应当按照国家有关大型群众性活动安全管理规定，做好安全工作。
依明示要求办理
-/
def check_ee8c890a4a03_31 : Rule := ⟨"举办大型全民健身活动，", .instruction, "按照国家有关大型群众性活动安全管理规定", "做好安全工作"⟩
theorem rule_ee8c890a4a03_31 (e : Evidence) :
    review check_ee8c890a4a03_31 e = .missing ↔ gap check_ee8c890a4a03_31 e :=
  gap_iff check_ee8c890a4a03_31 e
example : tests check_ee8c890a4a03_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二十二条（节选）　市、区（市）人民政府应当按照养老服务发展专项规划，建设公办养老机构，
依明示要求办理
-/
def check_ad080f2d3d6f_22 : Rule := ⟨"市、区（市）人民政府", .instruction, "按照养老服务发展专项规划", "建设公办养老机构"⟩
theorem rule_ad080f2d3d6f_22 (e : Evidence) :
    review check_ad080f2d3d6f_22 e = .missing ↔ gap check_ad080f2d3d6f_22 e :=
  gap_iff check_ad080f2d3d6f_22 e
example : tests check_ad080f2d3d6f_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十二条（节选）　市、区（市）保护主管部门应当根据普查、调查成果和社会推荐情况，进行历史资料挖掘和保护价值评估，
根据实际情况办理
-/
def check_be1e75f810e4_12 : Rule := ⟨"市、区（市）保护主管部门", .circumstance, "根据普查、调查成果和社会推荐情况", "进行历史资料挖掘和保护价值评估"⟩
theorem rule_be1e75f810e4_12 (e : Evidence) :
    review check_be1e75f810e4_12 e = .missing ↔ gap check_be1e75f810e4_12 e :=
  gap_iff check_be1e75f810e4_12 e
example : tests check_be1e75f810e4_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十七条（节选）　市、区（市）保护主管部门应当根据历史建筑和传统风貌建筑的现状和保护要求，组织编制年度保护利用计划，
依明示要求办理
-/
def check_be1e75f810e4_37 : Rule := ⟨"市、区（市）保护主管部门", .instruction, "根据历史建筑和传统风貌建筑的现状和保护要求", "组织编制年度保护利用计划"⟩
theorem rule_be1e75f810e4_37 (e : Evidence) :
    review check_be1e75f810e4_37 e = .missing ↔ gap check_be1e75f810e4_37 e :=
  gap_iff check_be1e75f810e4_37 e
example : tests check_be1e75f810e4_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十一条（节选）　市、县级市人民政府应当根据城乡统筹发展的要求，组织编制城乡一体化建设规划，
依明示要求办理
-/
def check_01de1bcc0d36_21 : Rule := ⟨"市、县级市人民政府", .instruction, "根据城乡统筹发展的要求", "组织编制城乡一体化建设规划"⟩
theorem rule_01de1bcc0d36_21 (e : Evidence) :
    review check_01de1bcc0d36_21 e = .missing ↔ gap check_01de1bcc0d36_21 e :=
  gap_iff check_01de1bcc0d36_21 e
example : tests check_01de1bcc0d36_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十条（节选）　市城乡规划主管部门应当根据保护规划，组织编制各类特色风貌以及历史文化名城保护详细规划，
依明示要求办理
-/
def check_01de1bcc0d36_50 : Rule := ⟨"市城乡规划主管部门", .instruction, "根据保护规划", "组织编制各类特色风貌以及历史文化名城保护详细规划"⟩
theorem rule_01de1bcc0d36_50 (e : Evidence) :
    review check_01de1bcc0d36_50 e = .missing ↔ gap check_01de1bcc0d36_50 e :=
  gap_iff check_01de1bcc0d36_50 e
example : tests check_01de1bcc0d36_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十二条（节选）　闲置土地和半年内未开工建设的建设项目用地，土地使用权人和建设单位应当按照城市园林绿化行政主管部门的要求，进行简易绿化。
依明示要求办理
-/
def check_12abdb80a507_22 : Rule := ⟨"闲置土地和半年内未开工建设的建设项目用地，土地使用权人和建设单位", .instruction, "按照城市园林绿化行政主管部门的要求", "进行简易绿化"⟩
theorem rule_12abdb80a507_22 (e : Evidence) :
    review check_12abdb80a507_22 e = .missing ↔ gap check_12abdb80a507_22 e :=
  gap_iff check_12abdb80a507_22 e
example : tests check_12abdb80a507_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十三条（节选）　市、县级市城乡规划主管部门应当根据城市风貌保护要求，组织编制城市设计导则，
依明示要求办理
-/
def check_f8e0212388ad_13 : Rule := ⟨"市、县级市城乡规划主管部门", .instruction, "根据城市风貌保护要求", "组织编制城市设计导则"⟩
theorem rule_f8e0212388ad_13 (e : Evidence) :
    review check_f8e0212388ad_13 e = .missing ↔ gap check_f8e0212388ad_13 e :=
  gap_iff check_f8e0212388ad_13 e
example : tests check_f8e0212388ad_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十三条（节选）　国家机关、企事业单位、社会组织应当结合自身实际，积极支持、参与文明行为促进工作，
结合特定情况办理
-/
def check_4d9f38e8a458_23 : Rule := ⟨"国家机关、企事业单位、社会组织", .consider, "结合自身实际", "积极支持、参与文明行为促进工作"⟩
theorem rule_4d9f38e8a458_23 (e : Evidence) :
    review check_4d9f38e8a458_23 e = .missing ↔ gap check_4d9f38e8a458_23 e :=
  gap_iff check_4d9f38e8a458_23 e
example : tests check_4d9f38e8a458_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十五条（节选）　市、区（市）人民政府及其有关部门应当根据国土空间规划和实际需要，推进自驾车旅居车营地、露营基地和城市绿道、骑行专线、登山步道、慢行系统、交通驿站等旅游休闲设施建设。
根据实际情况办理
-/
def check_bf7935d78eee_15 : Rule := ⟨"市、区（市）人民政府及其有关部门", .circumstance, "根据国土空间规划和实际需要", "推进自驾车旅居车营地、露营基地和城市绿道、骑行专线、登山步道、慢行系统、交通驿站等旅游休闲设施建设"⟩
theorem rule_bf7935d78eee_15 (e : Evidence) :
    review check_bf7935d78eee_15 e = .missing ↔ gap check_bf7935d78eee_15 e :=
  gap_iff check_bf7935d78eee_15 e
example : tests check_bf7935d78eee_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十条（节选）　市、区（市）人民政府以及有关部门应当根据气象灾害防御规划，组织制定气象灾害应急预案，
依明示要求办理
-/
def check_b8060134f688_10 : Rule := ⟨"市、区（市）人民政府以及有关部门", .instruction, "根据气象灾害防御规划", "组织制定气象灾害应急预案"⟩
theorem rule_b8060134f688_10 (e : Evidence) :
    review check_b8060134f688_10 e = .missing ↔ gap check_b8060134f688_10 e :=
  gap_iff check_b8060134f688_10 e
example : tests check_b8060134f688_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十九条（节选）　河道主管机关应当根据河道防洪规划和整治规划，制定河道采砂规划和年度实施计划。
依明示要求办理
-/
def check_a4849ce809c9_39 : Rule := ⟨"河道主管机关", .instruction, "根据河道防洪规划和整治规划", "制定河道采砂规划和年度实施计划"⟩
theorem rule_a4849ce809c9_39 (e : Evidence) :
    review check_a4849ce809c9_39 e = .missing ↔ gap check_a4849ce809c9_39 e :=
  gap_iff check_a4849ce809c9_39 e
example : tests check_a4849ce809c9_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第二十五条（节选）　园林和林业主管部门、浮山和太平山公园管理机构应当按照各自职责，建立健全防火责任制度，
依明示要求办理
-/
def check_a10912f5ae98_25 : Rule := ⟨"园林和林业主管部门、浮山和太平山公园管理机构", .instruction, "按照各自职责", "建立健全防火责任制度"⟩
theorem rule_a10912f5ae98_25 (e : Evidence) :
    review check_a10912f5ae98_25 e = .missing ↔ gap check_a10912f5ae98_25 e :=
  gap_iff check_a10912f5ae98_25 e
example : tests check_a10912f5ae98_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十二条（节选）　市和区（市）住房城乡建设、排水主管部门应当根据排水专项规划，组织建设城镇污水处理设施以及配套管网，
依明示要求办理
-/
def check_aaa49c3aa5b6_12 : Rule := ⟨"市和区（市）住房城乡建设、排水主管部门", .instruction, "根据排水专项规划", "组织建设城镇污水处理设施以及配套管网"⟩
theorem rule_aaa49c3aa5b6_12 (e : Evidence) :
    review check_aaa49c3aa5b6_12 e = .missing ↔ gap check_aaa49c3aa5b6_12 e :=
  gap_iff check_aaa49c3aa5b6_12 e
example : tests check_aaa49c3aa5b6_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十六条（节选）　海洋与渔业主管部门应当结合本地区海洋自然环境的状况和特点，加强对海洋生物多样性和典型性生态系统的保护，
结合特定情况办理
-/
def check_aaa49c3aa5b6_16 : Rule := ⟨"海洋与渔业主管部门", .consider, "结合本地区海洋自然环境的状况和特点", "加强对海洋生物多样性和典型性生态系统的保护"⟩
theorem rule_aaa49c3aa5b6_16 (e : Evidence) :
    review check_aaa49c3aa5b6_16 e = .missing ↔ gap check_aaa49c3aa5b6_16 e :=
  gap_iff check_aaa49c3aa5b6_16 e
example : tests check_aaa49c3aa5b6_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第六条（节选）　市、区（市）人民政府应当根据经济社会发展和国防建设需求，推动海洋经济相关产业发展、科技创新融合融通。
根据实际情况办理
-/
def check_911482436ee2_6 : Rule := ⟨"市、区（市）人民政府", .circumstance, "根据经济社会发展和国防建设需求", "推动海洋经济相关产业发展、科技创新融合融通"⟩
theorem rule_911482436ee2_6 (e : Evidence) :
    review check_911482436ee2_6 e = .missing ↔ gap check_911482436ee2_6 e :=
  gap_iff check_911482436ee2_6 e
example : tests check_911482436ee2_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第十一条（节选）　新建、改建、扩建燃气储存工程项目，应当按照国家有关规定，进行安全评价和安全设施设计审查。
依明示要求办理
-/
def check_802428894222_11 : Rule := ⟨"新建、改建、扩建燃气储存工程项目，", .instruction, "按照国家有关规定", "进行安全评价和安全设施设计审查"⟩
theorem rule_802428894222_11 (e : Evidence) :
    review check_802428894222_11 e = .missing ↔ gap check_802428894222_11 e :=
  gap_iff check_802428894222_11 e
example : tests check_802428894222_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十二条（节选）　物业、住房城乡建设、城市管理、公安、园林和林业、水务管理、生态环境、市场监管、综合执法等部门，应当按照法定职责，加强物业管理区域内物业服务、房屋使用安全、市容环卫、治安、消防、绿化、环保、物业收费等的监督管理，
依明示要求办理
-/
def check_8eaa158c8689_82 : Rule := ⟨"物业、住房城乡建设、城市管理、公安、园林和林业、水务管理、生态环境、市场监管、综合执法等部门，", .instruction, "按照法定职责", "加强物业管理区域内物业服务、房屋使用安全、市容环卫、治安、消防、绿化、环保、物业收费等的监督管理"⟩
theorem rule_8eaa158c8689_82 (e : Evidence) :
    review check_8eaa158c8689_82 e = .missing ↔ gap check_8eaa158c8689_82 e :=
  gap_iff check_8eaa158c8689_82 e
example : tests check_8eaa158c8689_82 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十一条（节选）　应急预案编制单位应当根据需要和情势变化，适时修订应急预案。
根据实际情况办理
-/
def check_4cd48f082797_11 : Rule := ⟨"应急预案编制单位", .circumstance, "根据需要和情势变化", "适时修订应急预案"⟩
theorem rule_4cd48f082797_11 (e : Evidence) :
    review check_4cd48f082797_11 e = .missing ↔ gap check_4cd48f082797_11 e :=
  gap_iff check_4cd48f082797_11 e
example : tests check_4cd48f082797_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十一条（节选）　市、区(市)人民政府及其有关部门应当按照各自职责，统筹应急物资储备库的规划建设，
依明示要求办理
-/
def check_4cd48f082797_21 : Rule := ⟨"市、区(市)人民政府及其有关部门", .instruction, "按照各自职责", "统筹应急物资储备库的规划建设"⟩
theorem rule_4cd48f082797_21 (e : Evidence) :
    review check_4cd48f082797_21 e = .missing ↔ gap check_4cd48f082797_21 e :=
  gap_iff check_4cd48f082797_21 e
example : tests check_4cd48f082797_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十三条（节选）　市、区(市)人民政府应当按照有线与无线、固定与机动、公用与专用相结合的要求，建设突发事件应急通信系统。
依明示要求办理
-/
def check_4cd48f082797_23 : Rule := ⟨"市、区(市)人民政府", .instruction, "按照有线与无线、固定与机动、公用与专用相结合的要求", "建设突发事件应急通信系统"⟩
theorem rule_4cd48f082797_23 (e : Evidence) :
    review check_4cd48f082797_23 e = .missing ↔ gap check_4cd48f082797_23 e :=
  gap_iff check_4cd48f082797_23 e
example : tests check_4cd48f082797_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十二条（节选）　市、区（市）人民政府应当根据本地区遭受损失的情况，制定救助、补偿、抚慰、抚恤、安置等善后工作计划并组织实施，
根据实际情况办理
-/
def check_4cd48f082797_42 : Rule := ⟨"市、区（市）人民政府", .circumstance, "根据本地区遭受损失的情况", "制定救助、补偿、抚慰、抚恤、安置等善后工作计划并组织实施"⟩
theorem rule_4cd48f082797_42 (e : Evidence) :
    review check_4cd48f082797_42 e = .missing ↔ gap check_4cd48f082797_42 e :=
  gap_iff check_4cd48f082797_42 e
example : tests check_4cd48f082797_42 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十九条（节选）　市、有关区（市）农业主管部门、人力资源社会保障部门应当按照各自职责，制定职业农民、转移就业农村劳动者技能培训计划，
依明示要求办理
-/
def check_7b4a8b7eb0a5_39 : Rule := ⟨"市、有关区（市）农业主管部门、人力资源社会保障部门", .instruction, "按照各自职责", "制定职业农民、转移就业农村劳动者技能培训计划"⟩
theorem rule_7b4a8b7eb0a5_39 (e : Evidence) :
    review check_7b4a8b7eb0a5_39 e = .missing ↔ gap check_7b4a8b7eb0a5_39 e :=
  gap_iff check_7b4a8b7eb0a5_39 e
example : tests check_7b4a8b7eb0a5_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十一条（节选）　教育、人力资源社会保障部门应当根据产业发展需求，定期发布专业建设发展意见，
根据实际情况办理
-/
def check_7b4a8b7eb0a5_51 : Rule := ⟨"教育、人力资源社会保障部门", .circumstance, "根据产业发展需求", "定期发布专业建设发展意见"⟩
theorem rule_7b4a8b7eb0a5_51 (e : Evidence) :
    review check_7b4a8b7eb0a5_51 e = .missing ↔ gap check_7b4a8b7eb0a5_51 e :=
  gap_iff check_7b4a8b7eb0a5_51 e
example : tests check_7b4a8b7eb0a5_51 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
