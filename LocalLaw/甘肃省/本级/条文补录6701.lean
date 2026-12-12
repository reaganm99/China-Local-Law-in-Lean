import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第三十二条（节选）　发布涉及专利的广告，广告主应当提供专利权有效的证明材料，
同一记录办理事项核对
-/
def check_a8fc664d59d5_32 : Rule :=
  ⟨"发布涉及专利的广告，广告主应当", false, .actSupply, "专利权有效的证明材料"⟩
theorem rule_a8fc664d59d5_32 (e : Evidence) :
    review check_a8fc664d59d5_32 e = .matched ↔ backed check_a8fc664d59d5_32 e :=
  matched_iff check_a8fc664d59d5_32 e
example : tests check_a8fc664d59d5_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三条（节选）　本省实行国家统一的九年义务教育制度，适龄儿童、少年应当接受义务教育。
同一记录办理事项核对
-/
def check_94d3dd12bdde_3 : Rule :=
  ⟨"本省实行国家统一的九年义务教育制度，适龄儿童、少年应当", false, .actUndergo, "义务教育"⟩
theorem rule_94d3dd12bdde_3 (e : Evidence) :
    review check_94d3dd12bdde_3 e = .matched ↔ backed check_94d3dd12bdde_3 e :=
  matched_iff check_94d3dd12bdde_3 e
example : tests check_94d3dd12bdde_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十六条（节选）　学生应当遵守学生行为规范，
同一记录办理事项核对
-/
def check_94d3dd12bdde_16 : Rule :=
  ⟨"学生应当", false, .actObserve, "学生行为规范"⟩
theorem rule_94d3dd12bdde_16 (e : Evidence) :
    review check_94d3dd12bdde_16 e = .matched ↔ backed check_94d3dd12bdde_16 e :=
  matched_iff check_94d3dd12bdde_16 e
example : tests check_94d3dd12bdde_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十二条（节选）　听证会应当设立旁听席。
同一记录办理事项核对
-/
def check_a407cbedce81_12 : Rule :=
  ⟨"听证会应当", false, .actCreate, "旁听席"⟩
theorem rule_a407cbedce81_12 (e : Evidence) :
    review check_a407cbedce81_12 e = .matched ↔ backed check_a407cbedce81_12 e :=
  matched_iff check_a407cbedce81_12 e
example : tests check_a407cbedce81_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十条（节选）　电力用户产权范围内的电力设施发生故障，产权人委托供电企业检修的，供电企业应当提供检修服务，
同一记录办理事项核对
-/
def check_ceb74e470c72_30 : Rule :=
  ⟨"电力用户产权范围内的电力设施发生故障，产权人委托供电企业检修的，供电企业应当", false, .actSupply, "检修服务"⟩
theorem rule_ceb74e470c72_30 (e : Evidence) :
    review check_ceb74e470c72_30 e = .matched ↔ backed check_ceb74e470c72_30 e :=
  matched_iff check_ceb74e470c72_30 e
example : tests check_ceb74e470c72_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十条（节选）　县级以上人民政府及有关部门用于企业发展的资金，应当安排一定比例支持中小企业发展。
同一记录办理事项核对
-/
def check_8feb23118829_10 : Rule :=
  ⟨"县级以上人民政府及有关部门用于企业发展的资金，应当", false, .actArrange, "一定比例支持中小企业发展"⟩
theorem rule_8feb23118829_10 (e : Evidence) :
    review check_8feb23118829_10 e = .matched ↔ backed check_8feb23118829_10 e :=
  matched_iff check_8feb23118829_10 e
example : tests check_8feb23118829_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第三十一条（节选）　公共体育场地设施管理单位应当建立健全安全管理制度和服务规范，
同一记录办理事项核对
-/
def check_646e60b1800d_31 : Rule :=
  ⟨"公共体育场地设施管理单位应当", false, .actBuildAndImprove, "安全管理制度和服务规范"⟩
theorem rule_646e60b1800d_31 (e : Evidence) :
    review check_646e60b1800d_31 e = .matched ↔ backed check_646e60b1800d_31 e :=
  matched_iff check_646e60b1800d_31 e
example : tests check_646e60b1800d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十四条（节选）　农产品生产企业、农民专业合作经济组织应当建立健全农产品质量安全相关制度规范，
同一记录办理事项核对
-/
def check_f553e5b81196_24 : Rule :=
  ⟨"农产品生产企业、农民专业合作经济组织应当", false, .actBuildAndImprove, "农产品质量安全相关制度规范"⟩
theorem rule_f553e5b81196_24 (e : Evidence) :
    review check_f553e5b81196_24 e = .matched ↔ backed check_f553e5b81196_24 e :=
  matched_iff check_f553e5b81196_24 e
example : tests check_f553e5b81196_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十四条（节选）　省人民政府和其他有权提出法规案的提案人，可以组织起草法规草案。
同一记录可选事项核对
-/
def check_32091514bb1a_24 : Rule :=
  ⟨"省人民政府和其他有权提出法规案的提案人，可以", true, .actOrganize, "起草法规草案"⟩
theorem rule_32091514bb1a_24 (e : Evidence) :
    review check_32091514bb1a_24 e = .matched ↔ backed check_32091514bb1a_24 e :=
  matched_iff check_32091514bb1a_24 e
example : tests check_32091514bb1a_24 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十九条（节选）　起草单位也可以邀请有关的省人大代表参与法规草案起草工作。
同一记录可选事项核对
-/
def check_32091514bb1a_29 : Rule :=
  ⟨"起草单位也可以", true, .actInvite, "有关的省人大代表参与法规草案起草工作"⟩
theorem rule_32091514bb1a_29 (e : Evidence) :
    review check_32091514bb1a_29 e = .matched ↔ backed check_32091514bb1a_29 e :=
  matched_iff check_32091514bb1a_29 e
example : tests check_32091514bb1a_29 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第七条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_572ccde5d809_7 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_572ccde5d809_7 (e : Evidence) :
    review check_572ccde5d809_7 e = .matched ↔ backed check_572ccde5d809_7 e :=
  matched_iff check_572ccde5d809_7 e
example : tests check_572ccde5d809_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第八条（节选）　乡（镇）人民政府和街道办事处，以及开发区、工业园区、风景区等应当明确负责安全生产监督管理的有关工作机构及其职责，
同一记录办理事项核对
-/
def check_2c9bd9d35166_8 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处，以及开发区、工业园区、风景区等应当", false, .actSpecify, "负责安全生产监督管理的有关工作机构及其职责"⟩
theorem rule_2c9bd9d35166_8 (e : Evidence) :
    review check_2c9bd9d35166_8 e = .matched ↔ backed check_2c9bd9d35166_8 e :=
  matched_iff check_2c9bd9d35166_8 e
example : tests check_2c9bd9d35166_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十五条（节选）　生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
同一记录办理事项核对
-/
def check_2c9bd9d35166_45 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当", false, .actHear, "工会的意见"⟩
theorem rule_2c9bd9d35166_45 (e : Evidence) :
    review check_2c9bd9d35166_45 e = .matched ↔ backed check_2c9bd9d35166_45 e :=
  matched_iff check_2c9bd9d35166_45 e
example : tests check_2c9bd9d35166_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十二条（节选）　本省行政区域内举行重要会议、重大活动的，根据安全管理需要并经县级以上人民政府批准，本级人民政府负有安全生产监督管理职责的部门应当组织制定安全保障应急预案，
同一记录办理事项核对
-/
def check_2c9bd9d35166_52 : Rule :=
  ⟨"本省行政区域内举行重要会议、重大活动的，根据安全管理需要并经县级以上人民政府批准，本级人民政府负有安全生产监督管理职责的部门应当", false, .actOrganize, "制定安全保障应急预案"⟩
theorem rule_2c9bd9d35166_52 (e : Evidence) :
    review check_2c9bd9d35166_52 e = .matched ↔ backed check_2c9bd9d35166_52 e :=
  matched_iff check_2c9bd9d35166_52 e
example : tests check_2c9bd9d35166_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第六条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_261e897a005c_6 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_261e897a005c_6 (e : Evidence) :
    review check_261e897a005c_6 e = .matched ↔ backed check_261e897a005c_6 e :=
  matched_iff check_261e897a005c_6 e
example : tests check_261e897a005c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三十八条（节选）　常务委员会举行会议审查本级决算草案，审议国民经济和社会发展计划、预算的执行情况报告和审计工作报告，审查年度国民经济和社会发展计划、预算调整方案，审查国民经济和社会发展五年规划纲要调整方案时，可以邀请上级人民代表大会和本级人民代表大会部分代表列席会议，
同一记录可选事项核对
-/
def check_e774851a4655_38 : Rule :=
  ⟨"常务委员会举行会议审查本级决算草案，审议国民经济和社会发展计划、预算的执行情况报告和审计工作报告，审查年度国民经济和社会发展计划、预算调整方案，审查国民经济和社会发展五年规划纲要调整方案时，可以", true, .actInvite, "上级人民代表大会和本级人民代表大会部分代表列席会议"⟩
theorem rule_e774851a4655_38 (e : Evidence) :
    review check_e774851a4655_38 e = .matched ↔ backed check_e774851a4655_38 e :=
  matched_iff check_e774851a4655_38 e
example : tests check_e774851a4655_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第五条（节选）　各级人民政府应当配合国家土地督察工作，
同一记录办理事项核对
-/
def check_b31370d62281_5 : Rule :=
  ⟨"各级人民政府应当", false, .actAssist, "国家土地督察工作"⟩
theorem rule_b31370d62281_5 (e : Evidence) :
    review check_b31370d62281_5 e = .matched ↔ backed check_b31370d62281_5 e :=
  matched_iff check_b31370d62281_5 e
example : tests check_b31370d62281_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十七条（节选）　工会应当监督企业、事业单位、社会组织执行国家规定的工时制度和休息休假制度。
同一记录办理事项核对
-/
def check_78619d819541_27 : Rule :=
  ⟨"工会应当", false, .actOversee, "企业、事业单位、社会组织执行国家规定的工时制度和休息休假制度"⟩
theorem rule_78619d819541_27 (e : Evidence) :
    review check_78619d819541_27 e = .matched ↔ backed check_78619d819541_27 e :=
  matched_iff check_78619d819541_27 e
example : tests check_78619d819541_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十七条（节选）　在省内高等院校、中等专业学校招生时，当地需要又能安排就业的民族自治地方，可以采取从哪里来、到哪里去的定向招生和分配办法。
同一记录可选事项核对
-/
def check_7db03e26753f_27 : Rule :=
  ⟨"在省内高等院校、中等专业学校招生时，当地需要又能安排就业的民族自治地方，可以", true, .actTake, "从哪里来、到哪里去的定向招生和分配办法"⟩
theorem rule_7db03e26753f_27 (e : Evidence) :
    review check_7db03e26753f_27 e = .matched ↔ backed check_7db03e26753f_27 e :=
  matched_iff check_7db03e26753f_27 e
example : tests check_7db03e26753f_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第五条（节选）　各级人民政府及其有关部门应当落实公平竞争审查制度，
同一记录办理事项核对
-/
def check_81029a0064d7_5 : Rule :=
  ⟨"各级人民政府及其有关部门应当", false, .actImplement, "公平竞争审查制度"⟩
theorem rule_81029a0064d7_5 (e : Evidence) :
    review check_81029a0064d7_5 e = .matched ↔ backed check_81029a0064d7_5 e :=
  matched_iff check_81029a0064d7_5 e
example : tests check_81029a0064d7_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十九条（节选）　因抢救人员和国家财产、防止事故扩大而需移动现场部分物品时，必须作出标志，
同一记录办理事项核对
-/
def check_921601252106_19 : Rule :=
  ⟨"因抢救人员和国家财产、防止事故扩大而需移动现场部分物品时，必须", false, .actRender, "标志"⟩
theorem rule_921601252106_19 (e : Evidence) :
    review check_921601252106_19 e = .matched ↔ backed check_921601252106_19 e :=
  matched_iff check_921601252106_19 e
example : tests check_921601252106_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第十五条（节选）　县级以上人民政府应当建立突发事件应对工作专业人才库，
同一记录办理事项核对
-/
def check_3d2631f4608e_15 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "突发事件应对工作专业人才库"⟩
theorem rule_3d2631f4608e_15 (e : Evidence) :
    review check_3d2631f4608e_15 e = .matched ↔ backed check_3d2631f4608e_15 e :=
  matched_iff check_3d2631f4608e_15 e
example : tests check_3d2631f4608e_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第三条（节选）　防沙治沙工作应当遵循统一规划、因地制宜，
同一记录办理事项核对
-/
def check_1355fee6d584_3 : Rule :=
  ⟨"防沙治沙工作应当", false, .actFollow, "统一规划、因地制宜"⟩
theorem rule_1355fee6d584_3 (e : Evidence) :
    review check_1355fee6d584_3 e = .matched ↔ backed check_1355fee6d584_3 e :=
  matched_iff check_1355fee6d584_3 e
example : tests check_1355fee6d584_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十六条（节选）　省级承担平安建设协调职责的机构应当建立健全平安建设公众评价机制，
同一记录办理事项核对
-/
def check_977271dc10d2_66 : Rule :=
  ⟨"省级承担平安建设协调职责的机构应当", false, .actBuildAndImprove, "平安建设公众评价机制"⟩
theorem rule_977271dc10d2_66 (e : Evidence) :
    review check_977271dc10d2_66 e = .matched ↔ backed check_977271dc10d2_66 e :=
  matched_iff check_977271dc10d2_66 e
example : tests check_977271dc10d2_66 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十四条（节选）　广播电视传输覆盖网经营管理单位，应当配备专职维护人员，
同一记录办理事项核对
-/
def check_f2d1f22e0c42_24 : Rule :=
  ⟨"广播电视传输覆盖网经营管理单位，应当", false, .actEquip, "专职维护人员"⟩
theorem rule_f2d1f22e0c42_24 (e : Evidence) :
    review check_f2d1f22e0c42_24 e = .matched ↔ backed check_f2d1f22e0c42_24 e :=
  matched_iff check_f2d1f22e0c42_24 e
example : tests check_f2d1f22e0c42_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第五条（节选）　从事建筑活动应当遵守工程建设程序，
同一记录办理事项核对
-/
def check_29f5b95a65f5_5 : Rule :=
  ⟨"从事建筑活动应当", false, .actObserve, "工程建设程序"⟩
theorem rule_29f5b95a65f5_5 (e : Evidence) :
    review check_29f5b95a65f5_5 e = .matched ↔ backed check_29f5b95a65f5_5 e :=
  matched_iff check_29f5b95a65f5_5 e
example : tests check_29f5b95a65f5_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十条（节选）　建设单位应当设立工程质量和安全生产管理机构负责相关管理工作，
同一记录办理事项核对
-/
def check_40eb5e28222a_10 : Rule :=
  ⟨"建设单位应当", false, .actCreate, "工程质量和安全生产管理机构负责相关管理工作"⟩
theorem rule_40eb5e28222a_10 (e : Evidence) :
    review check_40eb5e28222a_10 e = .matched ↔ backed check_40eb5e28222a_10 e :=
  matched_iff check_40eb5e28222a_10 e
example : tests check_40eb5e28222a_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十九条（节选）　施工单位在使用施工起重机械和整体提升脚手架、模板等自升式架设设施前，应当组织有关单位进行验收，
同一记录办理事项核对
-/
def check_40eb5e28222a_29 : Rule :=
  ⟨"施工单位在使用施工起重机械和整体提升脚手架、模板等自升式架设设施前，应当", false, .actOrganize, "有关单位进行验收"⟩
theorem rule_40eb5e28222a_29 (e : Evidence) :
    review check_40eb5e28222a_29 e = .matched ↔ backed check_40eb5e28222a_29 e :=
  matched_iff check_40eb5e28222a_29 e
example : tests check_40eb5e28222a_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十一条（节选）　政府投资项目的项目单位应当编制建设工程项目建议书、可行性研究报告、初步设计文件，
同一记录办理事项核对
-/
def check_e2086a87a87f_11 : Rule :=
  ⟨"政府投资项目的项目单位应当", false, .actPrepare, "建设工程项目建议书、可行性研究报告、初步设计文件"⟩
theorem rule_e2086a87a87f_11 (e : Evidence) :
    review check_e2086a87a87f_11 e = .matched ↔ backed check_e2086a87a87f_11 e :=
  matched_iff check_e2086a87a87f_11 e
example : tests check_e2086a87a87f_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十二条（节选）　编制建设工程项目建议书和可行性研究报告时，应当编制投资估算书，
同一记录办理事项核对
-/
def check_e2086a87a87f_12 : Rule :=
  ⟨"编制建设工程项目建议书和可行性研究报告时，应当", false, .actPrepare, "投资估算书"⟩
theorem rule_e2086a87a87f_12 (e : Evidence) :
    review check_e2086a87a87f_12 e = .matched ↔ backed check_e2086a87a87f_12 e :=
  matched_iff check_e2086a87a87f_12 e
example : tests check_e2086a87a87f_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十七条（节选）　资源型企业应当安排恢复治理资金，
同一记录办理事项核对
-/
def check_4a43c0af6082_27 : Rule :=
  ⟨"资源型企业应当", false, .actArrange, "恢复治理资金"⟩
theorem rule_4a43c0af6082_27 (e : Evidence) :
    review check_4a43c0af6082_27 e = .matched ↔ backed check_4a43c0af6082_27 e :=
  matched_iff check_4a43c0af6082_27 e
example : tests check_4a43c0af6082_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十五条（节选）　个人信息相关数据的流通使用应当遵守法律法规的规定，
同一记录办理事项核对
-/
def check_178da1c14f8d_25 : Rule :=
  ⟨"个人信息相关数据的流通使用应当", false, .actObserve, "法律法规的规定"⟩
theorem rule_178da1c14f8d_25 (e : Evidence) :
    review check_178da1c14f8d_25 e = .matched ↔ backed check_178da1c14f8d_25 e :=
  matched_iff check_178da1c14f8d_25 e
example : tests check_178da1c14f8d_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十条（节选）　饲养犬只应当遵守相关法律法规，
同一记录办理事项核对
-/
def check_7b990d1ddba2_20 : Rule :=
  ⟨"饲养犬只应当", false, .actObserve, "相关法律法规"⟩
theorem rule_7b990d1ddba2_20 (e : Evidence) :
    review check_7b990d1ddba2_20 e = .matched ↔ backed check_7b990d1ddba2_20 e :=
  matched_iff check_7b990d1ddba2_20 e
example : tests check_7b990d1ddba2_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十三条（节选）　公民、法人和其他组织使用、管理不可移动文物，应当遵守不改变文物原状和最小干预的原则，
同一记录办理事项核对
-/
def check_a7cee6142817_13 : Rule :=
  ⟨"公民、法人和其他组织使用、管理不可移动文物，应当", false, .actObserve, "不改变文物原状和最小干预的原则"⟩
theorem rule_a7cee6142817_13 (e : Evidence) :
    review check_a7cee6142817_13 e = .matched ↔ backed check_a7cee6142817_13 e :=
  matched_iff check_a7cee6142817_13 e
example : tests check_a7cee6142817_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十二条（节选）　在旅游景区（点）内依法从事旅游商品销售等服务活动，应当接受旅游景区（点）管理机构的统一管理。
同一记录办理事项核对
-/
def check_00a1e21648f1_62 : Rule :=
  ⟨"在旅游景区（点）内依法从事旅游商品销售等服务活动，应当", false, .actUndergo, "旅游景区（点）管理机构的统一管理"⟩
theorem rule_00a1e21648f1_62 (e : Evidence) :
    review check_00a1e21648f1_62 e = .matched ↔ backed check_00a1e21648f1_62 e :=
  matched_iff check_00a1e21648f1_62 e
example : tests check_00a1e21648f1_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第八条（节选）　村民委员会换届选举前，县（市、区）人民政府农业农村部门、财政部门或者乡镇人民政府应当组织专业人员和村务监督委员会成员，
同一记录办理事项核对
-/
def check_6171613955d9_8 : Rule :=
  ⟨"村民委员会换届选举前，县（市、区）人民政府农业农村部门、财政部门或者乡镇人民政府应当", false, .actOrganize, "专业人员和村务监督委员会成员"⟩
theorem rule_6171613955d9_8 (e : Evidence) :
    review check_6171613955d9_8 e = .matched ↔ backed check_6171613955d9_8 e :=
  matched_iff check_6171613955d9_8 e
example : tests check_6171613955d9_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第五条（节选）　其他有关部门所属的气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_5b1655f14cd9_5 : Rule :=
  ⟨"其他有关部门所属的气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_5b1655f14cd9_5 (e : Evidence) :
    review check_5b1655f14cd9_5 e = .matched ↔ backed check_5b1655f14cd9_5 e :=
  matched_iff check_5b1655f14cd9_5 e
example : tests check_5b1655f14cd9_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十五条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_bf5fd5d5fa35_25 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_bf5fd5d5fa35_25 (e : Evidence) :
    review check_bf5fd5d5fa35_25 e = .matched ↔ backed check_bf5fd5d5fa35_25 e :=
  matched_iff check_bf5fd5d5fa35_25 e
example : tests check_bf5fd5d5fa35_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十八条（节选）　从事工程建设或者其他活动，占用河道管理范围内水利工程设施的，应当采取功能补救措施，
同一记录办理事项核对
-/
def check_e2029201b2bb_28 : Rule :=
  ⟨"从事工程建设或者其他活动，占用河道管理范围内水利工程设施的，应当", false, .actTake, "功能补救措施"⟩
theorem rule_e2029201b2bb_28 (e : Evidence) :
    review check_e2029201b2bb_28 e = .matched ↔ backed check_e2029201b2bb_28 e :=
  matched_iff check_e2029201b2bb_28 e
example : tests check_e2029201b2bb_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_f0d85173c229_3 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_f0d85173c229_3 (e : Evidence) :
    review check_f0d85173c229_3 e = .matched ↔ backed check_f0d85173c229_3 e :=
  matched_iff check_f0d85173c229_3 e
example : tests check_f0d85173c229_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十六条（节选）　燃气用户应当遵守安全用气规则，
同一记录办理事项核对
-/
def check_35cd305b4b5f_36 : Rule :=
  ⟨"燃气用户应当", false, .actObserve, "安全用气规则"⟩
theorem rule_35cd305b4b5f_36 (e : Evidence) :
    review check_35cd305b4b5f_36 e = .matched ↔ backed check_35cd305b4b5f_36 e :=
  matched_iff check_35cd305b4b5f_36 e
example : tests check_35cd305b4b5f_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第三条（节选）　甘味农产品品牌培育管理工作应当遵循政府引导、市场主导，
同一记录办理事项核对
-/
def check_8507c6f5107d_3 : Rule :=
  ⟨"甘味农产品品牌培育管理工作应当", false, .actFollow, "政府引导、市场主导"⟩
theorem rule_8507c6f5107d_3 (e : Evidence) :
    review check_8507c6f5107d_3 e = .matched ↔ backed check_8507c6f5107d_3 e :=
  matched_iff check_8507c6f5107d_3 e
example : tests check_8507c6f5107d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第四十条（节选）　因外力因素致使树木倾倒、倾斜，危及电网设施安全的，电网设施所有人或者其委托的管理人可以采取先行修剪、砍伐等必要的应急排险措施，
同一记录可选事项核对
-/
def check_24a561237054_40 : Rule :=
  ⟨"因外力因素致使树木倾倒、倾斜，危及电网设施安全的，电网设施所有人或者其委托的管理人可以", true, .actTake, "先行修剪、砍伐等必要的应急排险措施"⟩
theorem rule_24a561237054_40 (e : Evidence) :
    review check_24a561237054_40 e = .matched ↔ backed check_24a561237054_40 e :=
  matched_iff check_24a561237054_40 e
example : tests check_24a561237054_40 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十五条（节选）　各级人民政府以及有关部门应当落实重大决策社会稳定风险评估机制，
同一记录办理事项核对
-/
def check_0a64da2d4846_15 : Rule :=
  ⟨"各级人民政府以及有关部门应当", false, .actImplement, "重大决策社会稳定风险评估机制"⟩
theorem rule_0a64da2d4846_15 (e : Evidence) :
    review check_0a64da2d4846_15 e = .matched ↔ backed check_0a64da2d4846_15 e :=
  matched_iff check_0a64da2d4846_15 e
example : tests check_0a64da2d4846_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第四十一条（节选）　大型文化、体育等活动的主办方和承办方，应当遵守特殊标志保护有关规定，
同一记录办理事项核对
-/
def check_564b468649c5_41 : Rule :=
  ⟨"大型文化、体育等活动的主办方和承办方，应当", false, .actObserve, "特殊标志保护有关规定"⟩
theorem rule_564b468649c5_41 (e : Evidence) :
    review check_564b468649c5_41 e = .matched ↔ backed check_564b468649c5_41 e :=
  matched_iff check_564b468649c5_41 e
example : tests check_564b468649c5_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十五条（节选）　最低生活保障家庭中法定劳动年龄内有劳动能力但未就业的成员，应当接受人力资源和社会保障等有关部门介绍的工作；
同一记录办理事项核对
-/
def check_341d47226214_45 : Rule :=
  ⟨"最低生活保障家庭中法定劳动年龄内有劳动能力但未就业的成员，应当", false, .actUndergo, "人力资源和社会保障等有关部门介绍的工作"⟩
theorem rule_341d47226214_45 (e : Evidence) :
    review check_341d47226214_45 e = .matched ↔ backed check_341d47226214_45 e :=
  matched_iff check_341d47226214_45 e
example : tests check_341d47226214_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十四条（节选）　社会救助管理部门及其工作人员、社会救助经办机构以及经办人员履行职责，应当接受社会监督。
同一记录办理事项核对
-/
def check_341d47226214_64 : Rule :=
  ⟨"社会救助管理部门及其工作人员、社会救助经办机构以及经办人员履行职责，应当", false, .actUndergo, "社会监督"⟩
theorem rule_341d47226214_64 (e : Evidence) :
    review check_341d47226214_64 e = .matched ↔ backed check_341d47226214_64 e :=
  matched_iff check_341d47226214_64 e
example : tests check_341d47226214_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三条（节选）　科普是公益事业，是全社会的共同责任，应当遵循政府主导、全民参与的原则，
同一记录办理事项核对
-/
def check_2745e50a0608_3 : Rule :=
  ⟨"科普是公益事业，是全社会的共同责任，应当", false, .actFollow, "政府主导、全民参与的原则"⟩
theorem rule_2745e50a0608_3 (e : Evidence) :
    review check_2745e50a0608_3 e = .matched ↔ backed check_2745e50a0608_3 e :=
  matched_iff check_2745e50a0608_3 e
example : tests check_2745e50a0608_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十六条（节选）　县级以上人民政府依法征收的城市教育费附加，每年应当安排不低于30%的比例用于发展职业教育。
同一记录办理事项核对
-/
def check_19d7ba6ff740_26 : Rule :=
  ⟨"县级以上人民政府依法征收的城市教育费附加，每年应当", false, .actArrange, "不低于30%的比例用于发展职业教育"⟩
theorem rule_19d7ba6ff740_26 (e : Evidence) :
    review check_19d7ba6ff740_26 e = .matched ↔ backed check_19d7ba6ff740_26 e :=
  matched_iff check_19d7ba6ff740_26 e
example : tests check_19d7ba6ff740_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十一条（节选）　职工代表大会闭会期间遇有重大事项，经企业、事业单位、社会组织负责人、工会或者三分之一以上职工代表提议，应当召开职工代表大会临时会议。
同一记录办理事项核对
-/
def check_90463e8bf2b2_31 : Rule :=
  ⟨"职工代表大会闭会期间遇有重大事项，经企业、事业单位、社会组织负责人、工会或者三分之一以上职工代表提议，应当", false, .actConvene, "职工代表大会临时会议"⟩
theorem rule_90463e8bf2b2_31 (e : Evidence) :
    review check_90463e8bf2b2_31 e = .matched ↔ backed check_90463e8bf2b2_31 e :=
  matched_iff check_90463e8bf2b2_31 e
example : tests check_90463e8bf2b2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第四条（节选）　各级行政执法机关及其行政执法人员，应当接受人民代表大会及其常务委员会的监督，
同一记录办理事项核对
-/
def check_36cd3de60d74_4 : Rule :=
  ⟨"各级行政执法机关及其行政执法人员，应当", false, .actUndergo, "人民代表大会及其常务委员会的监督"⟩
theorem rule_36cd3de60d74_4 (e : Evidence) :
    review check_36cd3de60d74_4 e = .matched ↔ backed check_36cd3de60d74_4 e :=
  matched_iff check_36cd3de60d74_4 e
example : tests check_36cd3de60d74_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第七条（节选）　县级以上人民代表大会及其常委会应当建立健全预算审查监督制度,强化预算审查监督职能。
同一记录办理事项核对
-/
def check_82d8b8c1f167_7 : Rule :=
  ⟨"县级以上人民代表大会及其常委会应当", false, .actBuildAndImprove, "预算审查监督制度,强化预算审查监督职能"⟩
theorem rule_82d8b8c1f167_7 (e : Evidence) :
    review check_82d8b8c1f167_7 e = .matched ↔ backed check_82d8b8c1f167_7 e :=
  matched_iff check_82d8b8c1f167_7 e
example : tests check_82d8b8c1f167_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第七条（节选）　保护区内有权属的单位应当遵守法律、法规和本条例的规定，
同一记录办理事项核对
-/
def check_1e1f4e18ed9e_7 : Rule :=
  ⟨"保护区内有权属的单位应当", false, .actObserve, "法律、法规和本条例的规定"⟩
theorem rule_1e1f4e18ed9e_7 (e : Evidence) :
    review check_1e1f4e18ed9e_7 e = .matched ↔ backed check_1e1f4e18ed9e_7 e :=
  matched_iff check_1e1f4e18ed9e_7 e
example : tests check_1e1f4e18ed9e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
