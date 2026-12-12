import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第九条（节选）　行政机关以及具有公共管理和服务职能的事业单位（以下统称公共管理和服务机构）应当加强系统与平台的建设与维护，
加强工作力度核对
-/
def check_83e7f351f0e9_9 : Rule := ⟨"行政机关以及具有公共管理和服务职能的事业单位（以下统称公共管理和服务机构）", .strengthen, "加强", "系统与平台的建设与维护"⟩
theorem rule_83e7f351f0e9_9 (e : Evidence) :
    review check_83e7f351f0e9_9 e = .met ↔ fulfilled check_83e7f351f0e9_9 e :=
  met_iff check_83e7f351f0e9_9 e
example : tests check_83e7f351f0e9_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第四条（节选）　在保持西湖区、余杭区、临安区行政区划、社会管理、财政收支、利益格局不变的基础上，市人民政府应当统筹推进大走廊内体制架构、重大规划、创新资源、产业发展、审批服务、资源要素、公共服务、基础设施等融合发展，
统筹推进职责核对
-/
def check_22c08332ab1d_4 : Rule := ⟨"在保持西湖区、余杭区、临安区行政区划、社会管理、财政收支、利益格局不变的基础上，市人民政府", .combined, "统筹推进", "大走廊内体制架构、重大规划、创新资源、产业发展、审批服务、资源要素、公共服务、基础设施等融合发展"⟩
theorem rule_22c08332ab1d_4 (e : Evidence) :
    review check_22c08332ab1d_4 e = .met ↔ fulfilled check_22c08332ab1d_4 e :=
  met_iff check_22c08332ab1d_4 e
example : tests check_22c08332ab1d_4 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第六条（节选）　大走廊管委会应当会同有关部门定期发布大走廊创新发展情况报告，
会同职责核对
-/
def check_22c08332ab1d_6 : Rule := ⟨"大走廊管委会", .coordination, "会同有关部门", "定期发布大走廊创新发展情况报告"⟩
theorem rule_22c08332ab1d_6 (e : Evidence) :
    review check_22c08332ab1d_6 e = .met ↔ fulfilled check_22c08332ab1d_6 e :=
  met_iff check_22c08332ab1d_6 e
example : tests check_22c08332ab1d_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第三十一条（节选）　大走廊管委会应当推动构建覆盖企业全生命周期的服务体系，
推动职责核对
-/
def check_22c08332ab1d_31 : Rule := ⟨"大走廊管委会", .promotion, "推动", "构建覆盖企业全生命周期的服务体系"⟩
theorem rule_22c08332ab1d_31 (e : Evidence) :
    review check_22c08332ab1d_31 e = .met ↔ fulfilled check_22c08332ab1d_31 e :=
  met_iff check_22c08332ab1d_31 e
example : tests check_22c08332ab1d_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十三条（节选）　对达到一定规模的危险性较大的分部分项工程，施工单位应当加强安全生产管理，
加强工作力度核对
-/
def check_80fadcb6927e_13 : Rule := ⟨"对达到一定规模的危险性较大的分部分项工程，施工单位", .strengthen, "加强", "安全生产管理"⟩
theorem rule_80fadcb6927e_13 (e : Evidence) :
    review check_80fadcb6927e_13 e = .met ↔ fulfilled check_80fadcb6927e_13 e :=
  met_iff check_80fadcb6927e_13 e
example : tests check_80fadcb6927e_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十一条（节选）　从业单位应当加强交通建设工程资料的整理和保管，
加强工作力度核对
-/
def check_80fadcb6927e_21 : Rule := ⟨"从业单位", .strengthen, "加强", "交通建设工程资料的整理和保管"⟩
theorem rule_80fadcb6927e_21 (e : Evidence) :
    review check_80fadcb6927e_21 e = .met ↔ fulfilled check_80fadcb6927e_21 e :=
  met_iff check_80fadcb6927e_21 e
example : tests check_80fadcb6927e_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第七条（节选）　各级人民政府应当支持人民调解工作，
支持职责核对
-/
def check_dffff1f9936f_7 : Rule := ⟨"各级人民政府", .assistance, "支持", "人民调解工作"⟩
theorem rule_dffff1f9936f_7 (e : Evidence) :
    review check_dffff1f9936f_7 e = .met ↔ fulfilled check_dffff1f9936f_7 e :=
  met_iff check_dffff1f9936f_7 e
example : tests check_dffff1f9936f_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当推动健康领域与人工智能等技术的交叉融合，
推动职责核对
-/
def check_f7979d994ea1_48 : Rule := ⟨"市和区、县（市）人民政府", .promotion, "推动", "健康领域与人工智能等技术的交叉融合"⟩
theorem rule_f7979d994ea1_48 (e : Evidence) :
    review check_f7979d994ea1_48 e = .met ↔ fulfilled check_f7979d994ea1_48 e :=
  met_iff check_f7979d994ea1_48 e
example : tests check_f7979d994ea1_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十一条（节选）　广播、电视、报刊、互联网络等大众传播媒体应当加强对全民健身活动的宣传，
加强工作力度核对
-/
def check_30e8f663053d_21 : Rule := ⟨"广播、电视、报刊、互联网络等大众传播媒体", .strengthen, "加强", "对全民健身活动的宣传"⟩
theorem rule_30e8f663053d_21 (e : Evidence) :
    review check_30e8f663053d_21 e = .met ↔ fulfilled check_30e8f663053d_21 e :=
  met_iff check_30e8f663053d_21 e
example : tests check_30e8f663053d_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十五条（节选）　保护规划实施方案编制时应当征求市名城保护、规划和自然资源、建设等部门意见，
征求职责核对
-/
def check_f480ea87c881_25 : Rule := ⟨"保护规划实施方案编制时", .procedure, "征求", "市名城保护、规划和自然资源、建设等部门意见"⟩
theorem rule_f480ea87c881_25 (e : Evidence) :
    review check_f480ea87c881_25 e = .met ↔ fulfilled check_f480ea87c881_25 e :=
  met_iff check_f480ea87c881_25 e
example : tests check_f480ea87c881_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十四条（节选）　市和区、县（市）人民政府及其有关部门，应当加强特色文化资源的搜集、整理、研究、展示和传播，
加强工作力度核对
-/
def check_f480ea87c881_44 : Rule := ⟨"市和区、县（市）人民政府及其有关部门，", .strengthen, "加强", "特色文化资源的搜集、整理、研究、展示和传播"⟩
theorem rule_f480ea87c881_44 (e : Evidence) :
    review check_f480ea87c881_44 e = .met ↔ fulfilled check_f480ea87c881_44 e :=
  met_iff check_f480ea87c881_44 e
example : tests check_f480ea87c881_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十八条（节选）　土地行政主管部门应当加强对用地情况的监督检查，
加强工作力度核对
-/
def check_05bb26118c4f_38 : Rule := ⟨"土地行政主管部门", .strengthen, "加强", "对用地情况的监督检查"⟩
theorem rule_05bb26118c4f_38 (e : Evidence) :
    review check_05bb26118c4f_38 e = .met ↔ fulfilled check_05bb26118c4f_38 e :=
  met_iff check_05bb26118c4f_38 e
example : tests check_05bb26118c4f_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当推进政务数据资源跨层级、跨部门的归集、共享、开放和应用，
推进职责核对
-/
def check_b7fbb9fe4361_32 : Rule := ⟨"市和区、县（市）人民政府", .promotion, "推进", "政务数据资源跨层级、跨部门的归集、共享、开放和应用"⟩
theorem rule_b7fbb9fe4361_32 (e : Evidence) :
    review check_b7fbb9fe4361_32 e = .met ↔ fulfilled check_b7fbb9fe4361_32 e :=
  met_iff check_b7fbb9fe4361_32 e
example : tests check_b7fbb9fe4361_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十九条（节选）　市和区、县（市）人民政府应当加大对城市国际化促进工作的财政支持力度，
加强工作力度核对
-/
def check_b7fbb9fe4361_49 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "加大", "对城市国际化促进工作的财政支持力度"⟩
theorem rule_b7fbb9fe4361_49 (e : Evidence) :
    review check_b7fbb9fe4361_49 e = .met ↔ fulfilled check_b7fbb9fe4361_49 e :=
  met_iff check_b7fbb9fe4361_49 e
example : tests check_b7fbb9fe4361_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第二十九条（节选）　建设工程建设、勘察、设计、施工、监理等单位进行新建、扩建、改建等有关活动，应当加强对城市地下管线的保护，
加强工作力度核对
-/
def check_1173fc86e5ae_29 : Rule := ⟨"建设工程建设、勘察、设计、施工、监理等单位进行新建、扩建、改建等有关活动，", .strengthen, "加强", "对城市地下管线的保护"⟩
theorem rule_1173fc86e5ae_29 (e : Evidence) :
    review check_1173fc86e5ae_29 e = .met ↔ fulfilled check_1173fc86e5ae_29 e :=
  met_iff check_1173fc86e5ae_29 e
example : tests check_1173fc86e5ae_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十一条（节选）　建设工程施工前，建设单位应当组织管线产权单位就城市地下管线现状及安全保护要求向施工单位作出详细说明，
组织职责核对
-/
def check_1173fc86e5ae_31 : Rule := ⟨"建设工程施工前，建设单位", .coordination, "组织", "管线产权单位就城市地下管线现状及安全保护要求向施工单位作出详细说明"⟩
theorem rule_1173fc86e5ae_31 (e : Evidence) :
    review check_1173fc86e5ae_31 e = .met ↔ fulfilled check_1173fc86e5ae_31 e :=
  met_iff check_1173fc86e5ae_31 e
example : tests check_1173fc86e5ae_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十一条（节选）　教育行政部门应当会同相关部门和学前教育机构对在园儿童作出妥善安排。
会同职责核对
-/
def check_6414920be96c_11 : Rule := ⟨"教育行政部门", .coordination, "会同", "相关部门和学前教育机构对在园儿童作出妥善安排"⟩
theorem rule_6414920be96c_11 (e : Evidence) :
    review check_6414920be96c_11 e = .met ↔ fulfilled check_6414920be96c_11 e :=
  met_iff check_6414920be96c_11 e
example : tests check_6414920be96c_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十二条（节选）　市和区、县（市）人民政府应当加大对农村学前教育的投入，
加强工作力度核对
-/
def check_6414920be96c_12 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "加大", "对农村学前教育的投入"⟩
theorem rule_6414920be96c_12 (e : Evidence) :
    review check_6414920be96c_12 e = .met ↔ fulfilled check_6414920be96c_12 e :=
  met_iff check_6414920be96c_12 e
example : tests check_6414920be96c_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第十条（节选）　市、区、县（市）人民政府应当加大对安全生产工作的投入，
加强工作力度核对
-/
def check_818fff0eb814_10 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "加大", "对安全生产工作的投入"⟩
theorem rule_818fff0eb814_10 (e : Evidence) :
    review check_818fff0eb814_10 e = .met ↔ fulfilled check_818fff0eb814_10 e :=
  met_iff check_818fff0eb814_10 e
example : tests check_818fff0eb814_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三条（节选）　居民委员会应当协助不设区的市、市辖区人民政府及其派出机关开展工作，
协助职责核对
-/
def check_ce621314ae84_3 : Rule := ⟨"居民委员会", .assistance, "协助", "不设区的市、市辖区人民政府及其派出机关开展工作"⟩
theorem rule_ce621314ae84_3 (e : Evidence) :
    review check_ce621314ae84_3 e = .met ↔ fulfilled check_ce621314ae84_3 e :=
  met_iff check_ce621314ae84_3 e
example : tests check_ce621314ae84_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十六条（节选）　依照法律被剥夺政治权利的人编入居民小组，居民委员会和居民小组应当加强对他们的监督和教育。
加强工作力度核对
-/
def check_ce621314ae84_26 : Rule := ⟨"依照法律被剥夺政治权利的人编入居民小组，居民委员会和居民小组", .strengthen, "加强", "对他们的监督和教育"⟩
theorem rule_ce621314ae84_26 (e : Evidence) :
    review check_ce621314ae84_26 e = .met ↔ fulfilled check_ce621314ae84_26 e :=
  met_iff check_ce621314ae84_26 e
example : tests check_ce621314ae84_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十三条（节选）　机关、团体、部队、企业、事业单位，应当支持所在地居民委员会的工作，
支持职责核对
-/
def check_ce621314ae84_33 : Rule := ⟨"机关、团体、部队、企业、事业单位，", .assistance, "支持", "所在地居民委员会的工作"⟩
theorem rule_ce621314ae84_33 (e : Evidence) :
    review check_ce621314ae84_33 e = .met ↔ fulfilled check_ce621314ae84_33 e :=
  met_iff check_ce621314ae84_33 e
example : tests check_ce621314ae84_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强房屋使用安全管理工作的组织领导和综合协调，
加强工作力度核对
-/
def check_f55caa1537d5_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "加强", "房屋使用安全管理工作的组织领导和综合协调"⟩
theorem rule_f55caa1537d5_4 (e : Evidence) :
    review check_f55caa1537d5_4 e = .met ↔ fulfilled check_f55caa1537d5_4 e :=
  met_iff check_f55caa1537d5_4 e
example : tests check_f55caa1537d5_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十四条（节选）　旅游主管部门和其他有关部门应当推进本市工业、农业、商业、体育、科技、文化、教育和卫生等社会资源的开发，
推进职责核对
-/
def check_03816d55ea45_14 : Rule := ⟨"旅游主管部门和其他有关部门", .promotion, "推进", "本市工业、农业、商业、体育、科技、文化、教育和卫生等社会资源的开发"⟩
theorem rule_03816d55ea45_14 (e : Evidence) :
    review check_03816d55ea45_14 e = .met ↔ fulfilled check_03816d55ea45_14 e :=
  met_iff check_03816d55ea45_14 e
example : tests check_03816d55ea45_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十八条（节选）　本市在区域开发中应当统筹考虑城乡居民的休闲度假需求，
统筹职责核对
-/
def check_03816d55ea45_28 : Rule := ⟨"本市在区域开发中", .coordination, "统筹", "考虑城乡居民的休闲度假需求"⟩
theorem rule_03816d55ea45_28 (e : Evidence) :
    review check_03816d55ea45_28 e = .met ↔ fulfilled check_03816d55ea45_28 e :=
  met_iff check_03816d55ea45_28 e
example : tests check_03816d55ea45_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十三条（节选）　涉及旅游环境的基础设施、交通、餐饮、住宿、文化娱乐、商贸购物以及旅游发展规划确定的重点开发建设项目的规划编制，应当征求旅游主管部门的意见。
征求职责核对
-/
def check_03816d55ea45_33 : Rule := ⟨"涉及旅游环境的基础设施、交通、餐饮、住宿、文化娱乐、商贸购物以及旅游发展规划确定的重点开发建设项目的规划编制，", .procedure, "征求", "旅游主管部门的意见"⟩
theorem rule_03816d55ea45_33 (e : Evidence) :
    review check_03816d55ea45_33 e = .met ↔ fulfilled check_03816d55ea45_33 e :=
  met_iff check_03816d55ea45_33 e
example : tests check_03816d55ea45_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对机关运行资产管理工作的组织领导和协调，
加强工作力度核对
-/
def check_12d462e179fe_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "加强", "对机关运行资产管理工作的组织领导和协调"⟩
theorem rule_12d462e179fe_4 (e : Evidence) :
    review check_12d462e179fe_4 e = .met ↔ fulfilled check_12d462e179fe_4 e :=
  met_iff check_12d462e179fe_4 e
example : tests check_12d462e179fe_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第八条（节选）　对因资料缺失、权属不清等情形无法进行权属登记的不动产，机关事务主管部门应当协调有关部门进行权属备案，
协调职责核对
-/
def check_12d462e179fe_8 : Rule := ⟨"对因资料缺失、权属不清等情形无法进行权属登记的不动产，机关事务主管部门", .coordination, "协调", "有关部门进行权属备案"⟩
theorem rule_12d462e179fe_8 (e : Evidence) :
    review check_12d462e179fe_8 e = .met ↔ fulfilled check_12d462e179fe_8 e :=
  met_iff check_12d462e179fe_8 e
example : tests check_12d462e179fe_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十九条（节选）　培训机构及其管理人员、教练员、学员和其他相关人员应当配合执法人员的监督检查工作，
配合职责核对
-/
def check_fd259e612740_29 : Rule := ⟨"培训机构及其管理人员、教练员、学员和其他相关人员", .assistance, "配合", "执法人员的监督检查工作"⟩
theorem rule_fd259e612740_29 (e : Evidence) :
    review check_fd259e612740_29 e = .met ↔ fulfilled check_fd259e612740_29 e :=
  met_iff check_fd259e612740_29 e
example : tests check_fd259e612740_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十七条（节选）　市、区、县（市）建设行政主管部门应当组织开展民用建筑能源审计，
组织开展职责核对
-/
def check_847d4b1e5572_37 : Rule := ⟨"市、区、县（市）建设行政主管部门", .combined, "组织开展", "民用建筑能源审计"⟩
theorem rule_847d4b1e5572_37 (e : Evidence) :
    review check_847d4b1e5572_37 e = .met ↔ fulfilled check_847d4b1e5572_37 e :=
  met_iff check_847d4b1e5572_37 e
example : tests check_847d4b1e5572_37 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当推动河湖保护治理工作与产业发展、人居环境改善、居民增收有机结合，
推动职责核对
-/
def check_71edcb100373_32 : Rule := ⟨"市和区、县（市）人民政府", .promotion, "推动", "河湖保护治理工作与产业发展、人居环境改善、居民增收有机结合"⟩
theorem rule_71edcb100373_32 (e : Evidence) :
    review check_71edcb100373_32 e = .met ↔ fulfilled check_71edcb100373_32 e :=
  met_iff check_71edcb100373_32 e
example : tests check_71edcb100373_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十六条（节选）　机动车应当加强维修和保养，
加强工作力度核对
-/
def check_3c3f403e91cb_16 : Rule := ⟨"机动车", .strengthen, "加强", "维修和保养"⟩
theorem rule_3c3f403e91cb_16 (e : Evidence) :
    review check_3c3f403e91cb_16 e = .met ↔ fulfilled check_3c3f403e91cb_16 e :=
  met_iff check_3c3f403e91cb_16 e
example : tests check_3c3f403e91cb_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十二条（节选）　市和区、县（市）人民政府应当推进郊野公园、城市公园、社区（村镇）公园、游园（口袋公园）四级城乡公园体系建设，
推进职责核对
-/
def check_f0b4232fc984_52 : Rule := ⟨"市和区、县（市）人民政府", .promotion, "推进", "郊野公园、城市公园、社区（村镇）公园、游园（口袋公园）四级城乡公园体系建设"⟩
theorem rule_f0b4232fc984_52 (e : Evidence) :
    review check_f0b4232fc984_52 e = .met ↔ fulfilled check_f0b4232fc984_52 e :=
  met_iff check_f0b4232fc984_52 e
example : tests check_f0b4232fc984_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第六条（节选）　县级以上人民政府及其所属部门应当加强饮用水源保护的宣传教育，
加强工作力度核对
-/
def check_12a0eb08ee46_6 : Rule := ⟨"县级以上人民政府及其所属部门", .strengthen, "加强", "饮用水源保护的宣传教育"⟩
theorem rule_12a0eb08ee46_6 (e : Evidence) :
    review check_12a0eb08ee46_6 e = .met ↔ fulfilled check_12a0eb08ee46_6 e :=
  met_iff check_12a0eb08ee46_6 e
example : tests check_12a0eb08ee46_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十六条（节选）　国家机关、人民团体、企业事业单位和其他组织应当加强单位内部矛盾纠纷预防和多元化解机制建设，
加强工作力度核对
-/
def check_903ecd00d8eb_16 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他组织", .strengthen, "加强", "单位内部矛盾纠纷预防和多元化解机制建设"⟩
theorem rule_903ecd00d8eb_16 (e : Evidence) :
    review check_903ecd00d8eb_16 e = .met ↔ fulfilled check_903ecd00d8eb_16 e :=
  met_iff check_903ecd00d8eb_16 e
example : tests check_903ecd00d8eb_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第十条（节选）　社会科学界联合会应当协助政府推动社会科学知识普及工作，
协助职责核对
-/
def check_beb278225c00_10 : Rule := ⟨"社会科学界联合会", .assistance, "协助", "政府推动社会科学知识普及工作"⟩
theorem rule_beb278225c00_10 (e : Evidence) :
    review check_beb278225c00_10 e = .met ↔ fulfilled check_beb278225c00_10 e :=
  met_iff check_beb278225c00_10 e
example : tests check_beb278225c00_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十九条（节选）　市和区、县（市）人民政府应当鼓励和支持企业增加对研究开发、技术创新和推广应用的投入。
鼓励支持职责核对
-/
def check_36a13ff6c870_19 : Rule := ⟨"市和区、县（市）人民政府", .combined, "鼓励和支持", "企业增加对研究开发、技术创新和推广应用的投入"⟩
theorem rule_36a13ff6c870_19 (e : Evidence) :
    review check_36a13ff6c870_19 e = .met ↔ fulfilled check_36a13ff6c870_19 e :=
  met_iff check_36a13ff6c870_19 e
example : tests check_36a13ff6c870_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十八条（节选）　市和区、县（市）人民政府及其有关部门应当鼓励和支持农业技术研究开发机构、有关高等院校、从事农业技术研究的科学技术人员与农业技术推广机构开展各种形式的科技经济合作，
鼓励支持职责核对
-/
def check_36a13ff6c870_28 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .combined, "鼓励和支持", "农业技术研究开发机构、有关高等院校、从事农业技术研究的科学技术人员与农业技术推广机构开展各种形式的科技经济合作"⟩
theorem rule_36a13ff6c870_28 (e : Evidence) :
    review check_36a13ff6c870_28 e = .met ↔ fulfilled check_36a13ff6c870_28 e :=
  met_iff check_36a13ff6c870_28 e
example : tests check_36a13ff6c870_28 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当支持发展科技服务业，
支持职责核对
-/
def check_36a13ff6c870_29 : Rule := ⟨"市和区、县（市）人民政府", .assistance, "支持", "发展科技服务业"⟩
theorem rule_36a13ff6c870_29 (e : Evidence) :
    review check_36a13ff6c870_29 e = .met ↔ fulfilled check_36a13ff6c870_29 e :=
  met_iff check_36a13ff6c870_29 e
example : tests check_36a13ff6c870_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当支持科学技术基础研究和应用基础研究。
支持职责核对
-/
def check_36a13ff6c870_31 : Rule := ⟨"市和区、县（市）人民政府", .assistance, "支持", "科学技术基础研究和应用基础研究"⟩
theorem rule_36a13ff6c870_31 (e : Evidence) :
    review check_36a13ff6c870_31 e = .met ↔ fulfilled check_36a13ff6c870_31 e :=
  met_iff check_36a13ff6c870_31 e
example : tests check_36a13ff6c870_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_5a09125f22fb_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_5a09125f22fb_15 (e : Evidence) :
    review check_5a09125f22fb_15 e = .met ↔ fulfilled check_5a09125f22fb_15 e :=
  met_iff check_5a09125f22fb_15 e
example : tests check_5a09125f22fb_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5a09125f22fb_17 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5a09125f22fb_17 (e : Evidence) :
    review check_5a09125f22fb_17 e = .met ↔ fulfilled check_5a09125f22fb_17 e :=
  met_iff check_5a09125f22fb_17 e
example : tests check_5a09125f22fb_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5a09125f22fb_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5a09125f22fb_35 (e : Evidence) :
    review check_5a09125f22fb_35 e = .met ↔ fulfilled check_5a09125f22fb_35 e :=
  met_iff check_5a09125f22fb_35 e
example : tests check_5a09125f22fb_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十六条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_5a09125f22fb_36 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_5a09125f22fb_36 (e : Evidence) :
    review check_5a09125f22fb_36 e = .met ↔ fulfilled check_5a09125f22fb_36 e :=
  met_iff check_5a09125f22fb_36 e
example : tests check_5a09125f22fb_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第十九条（节选）　千岛湖配水工程管理范围超出工程用地范围的，市水行政主管部门在划定管理范围时应当征求所在地区、县（市）人民政府的意见。
征求职责核对
-/
def check_85b8c9d86de7_19 : Rule := ⟨"千岛湖配水工程管理范围超出工程用地范围的，市水行政主管部门在划定管理范围时", .procedure, "征求", "所在地区、县（市）人民政府的意见"⟩
theorem rule_85b8c9d86de7_19 (e : Evidence) :
    review check_85b8c9d86de7_19 e = .met ↔ fulfilled check_85b8c9d86de7_19 e :=
  met_iff check_85b8c9d86de7_19 e
example : tests check_85b8c9d86de7_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第二十三条（节选）　民政部门在抗灾、救灾中，应当配合卫生行政部门开展受灾人群心理健康促进活动，
配合职责核对
-/
def check_75bf4d77c42c_23 : Rule := ⟨"民政部门在抗灾、救灾中，", .assistance, "配合", "卫生行政部门开展受灾人群心理健康促进活动"⟩
theorem rule_75bf4d77c42c_23 (e : Evidence) :
    review check_75bf4d77c42c_23 e = .met ↔ fulfilled check_75bf4d77c42c_23 e :=
  met_iff check_75bf4d77c42c_23 e
example : tests check_75bf4d77c42c_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十八条（节选）　市人民政府、余杭区人民政府和良渚古城遗址保护管理机构应当推进良渚文化大走廊建设，
推进职责核对
-/
def check_89cebb83f849_28 : Rule := ⟨"市人民政府、余杭区人民政府和良渚古城遗址保护管理机构", .promotion, "推进", "良渚文化大走廊建设"⟩
theorem rule_89cebb83f849_28 (e : Evidence) :
    review check_89cebb83f849_28 e = .met ↔ fulfilled check_89cebb83f849_28 e :=
  met_iff check_89cebb83f849_28 e
example : tests check_89cebb83f849_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十九条（节选）　人大街道工委应当加强对街道居民议事会成员的履职评价，
加强工作力度核对
-/
def check_5cd558f4c739_19 : Rule := ⟨"人大街道工委", .strengthen, "加强", "对街道居民议事会成员的履职评价"⟩
theorem rule_5cd558f4c739_19 (e : Evidence) :
    review check_5cd558f4c739_19 e = .met ↔ fulfilled check_5cd558f4c739_19 e :=
  met_iff check_5cd558f4c739_19 e
example : tests check_5cd558f4c739_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十六条（节选）　杭州跨境电商综试区应当推进跨境电子商务外汇支付业务试点，
推进职责核对
-/
def check_1397956036ca_26 : Rule := ⟨"杭州跨境电商综试区", .promotion, "推进", "跨境电子商务外汇支付业务试点"⟩
theorem rule_1397956036ca_26 (e : Evidence) :
    review check_1397956036ca_26 e = .met ↔ fulfilled check_1397956036ca_26 e :=
  met_iff check_1397956036ca_26 e
example : tests check_1397956036ca_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第七条（节选）　报刊、互联网、广播电视等媒体应当加强道路交通安全法律法规宣传，
加强工作力度核对
-/
def check_77762c64847f_7 : Rule := ⟨"报刊、互联网、广播电视等媒体", .strengthen, "加强", "道路交通安全法律法规宣传"⟩
theorem rule_77762c64847f_7 (e : Evidence) :
    review check_77762c64847f_7 e = .met ↔ fulfilled check_77762c64847f_7 e :=
  met_iff check_77762c64847f_7 e
example : tests check_77762c64847f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十条（节选）　城镇开发边界内的国土空间详细规划的编制、修改和调整，涉及钱塘新区范围内、钱塘区行政区域以外的其他区域的，应当征求萧山区等相关区、县（市）人民政府的意见；
征求职责核对
-/
def check_00a0a3d1088b_10 : Rule := ⟨"城镇开发边界内的国土空间详细规划的编制、修改和调整，涉及钱塘新区范围内、钱塘区行政区域以外的其他区域的，", .procedure, "征求", "萧山区等相关区、县（市）人民政府的意见"⟩
theorem rule_00a0a3d1088b_10 (e : Evidence) :
    review check_00a0a3d1088b_10 e = .met ↔ fulfilled check_00a0a3d1088b_10 e :=
  met_iff check_00a0a3d1088b_10 e
example : tests check_00a0a3d1088b_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十六条（节选）　钱塘新区应当加强产业功能平台建设，
加强工作力度核对
-/
def check_00a0a3d1088b_16 : Rule := ⟨"钱塘新区", .strengthen, "加强", "产业功能平台建设"⟩
theorem rule_00a0a3d1088b_16 (e : Evidence) :
    review check_00a0a3d1088b_16 e = .met ↔ fulfilled check_00a0a3d1088b_16 e :=
  met_iff check_00a0a3d1088b_16 e
example : tests check_00a0a3d1088b_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十条（节选）　钱塘新区管委会应当组织编制和实施产业社区规划，
组织职责核对
-/
def check_00a0a3d1088b_20 : Rule := ⟨"钱塘新区管委会", .coordination, "组织", "编制和实施产业社区规划"⟩
theorem rule_00a0a3d1088b_20 (e : Evidence) :
    review check_00a0a3d1088b_20 e = .met ↔ fulfilled check_00a0a3d1088b_20 e :=
  met_iff check_00a0a3d1088b_20 e
example : tests check_00a0a3d1088b_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十七条（节选）　钱塘新区应当加强教育、医疗、养老、文化、体育、公共交通、法律等公共服务能力建设，
加强工作力度核对
-/
def check_00a0a3d1088b_27 : Rule := ⟨"钱塘新区", .strengthen, "加强", "教育、医疗、养老、文化、体育、公共交通、法律等公共服务能力建设"⟩
theorem rule_00a0a3d1088b_27 (e : Evidence) :
    review check_00a0a3d1088b_27 e = .met ↔ fulfilled check_00a0a3d1088b_27 e :=
  met_iff check_00a0a3d1088b_27 e
example : tests check_00a0a3d1088b_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第六条（节选）　高新区应当统筹科技创新与产业发展布局，
统筹职责核对
-/
def check_d85438399aa2_6 : Rule := ⟨"高新区", .coordination, "统筹", "科技创新与产业发展布局"⟩
theorem rule_d85438399aa2_6 (e : Evidence) :
    review check_d85438399aa2_6 e = .met ↔ fulfilled check_d85438399aa2_6 e :=
  met_iff check_d85438399aa2_6 e
example : tests check_d85438399aa2_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十九条（节选）　高新区应当推进传统产业改造升级、新兴产业发展壮大、未来产业前瞻布局，
推进职责核对
-/
def check_d85438399aa2_19 : Rule := ⟨"高新区", .promotion, "推进", "传统产业改造升级、新兴产业发展壮大、未来产业前瞻布局"⟩
theorem rule_d85438399aa2_19 (e : Evidence) :
    review check_d85438399aa2_19 e = .met ↔ fulfilled check_d85438399aa2_19 e :=
  met_iff check_d85438399aa2_19 e
example : tests check_d85438399aa2_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十三条（节选）　高新区应当推动人工智能与科学技术、产业发展、消费提质、民生福祉、治理能力等经济社会领域的深度融合，
推动职责核对
-/
def check_d85438399aa2_23 : Rule := ⟨"高新区", .promotion, "推动", "人工智能与科学技术、产业发展、消费提质、民生福祉、治理能力等经济社会领域的深度融合"⟩
theorem rule_d85438399aa2_23 (e : Evidence) :
    review check_d85438399aa2_23 e = .met ↔ fulfilled check_d85438399aa2_23 e :=
  met_iff check_d85438399aa2_23 e
example : tests check_d85438399aa2_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第三十二条（节选）　天目山保护区和毗邻的乡镇行政区域内的村民委员会，应当协助临安区人民政府和保护区管理机构做好涉及天目山保护区的宣传、教育、调查、劝阻等工作。
协助职责核对
-/
def check_8ae7a8bb0dd5_32 : Rule := ⟨"天目山保护区和毗邻的乡镇行政区域内的村民委员会，", .assistance, "协助", "临安区人民政府和保护区管理机构做好涉及天目山保护区的宣传、教育、调查、劝阻等工作"⟩
theorem rule_8ae7a8bb0dd5_32 (e : Evidence) :
    review check_8ae7a8bb0dd5_32 e = .met ↔ fulfilled check_8ae7a8bb0dd5_32 e :=
  met_iff check_8ae7a8bb0dd5_32 e
example : tests check_8ae7a8bb0dd5_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
