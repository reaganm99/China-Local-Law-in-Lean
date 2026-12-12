import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十二条（节选）　代表建议承办单位应当健全办理工作制度，
健全或完善事项
-/
def check_03b132b1d4ce_12 : Rule := ⟨.improve, "代表建议承办单位", "办理工作制度"⟩
theorem rule_03b132b1d4ce_12 (e : Evidence) :
    review check_03b132b1d4ce_12 e = .missing ↔ gap check_03b132b1d4ce_12 e :=
  gap_iff check_03b132b1d4ce_12 e
example : tests check_03b132b1d4ce_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第五条（节选）　市、区（县）人民政府及有关部门应当建立健全公共文明行为表彰奖励制度，
建立与健全事项
-/
def check_e38a1a1b5c30_5 : Rule := ⟨.both, "市、区（县）人民政府及有关部门", "公共文明行为表彰奖励制度"⟩
theorem rule_e38a1a1b5c30_5 (e : Evidence) :
    review check_e38a1a1b5c30_5 e = .missing ↔ gap check_e38a1a1b5c30_5 e :=
  gap_iff check_e38a1a1b5c30_5 e
example : tests check_e38a1a1b5c30_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第六条（节选）　市人民政府应当建立跨年度预算平衡机制。
建立或设立事项
-/
def check_55f0e797b17b_6 : Rule := ⟨.establish, "市人民政府", "跨年度预算平衡机制"⟩
theorem rule_55f0e797b17b_6 (e : Evidence) :
    review check_55f0e797b17b_6 e = .missing ↔ gap check_55f0e797b17b_6 e :=
  gap_iff check_55f0e797b17b_6 e
example : tests check_55f0e797b17b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第五条（节选）　市、县（区）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_4c38efe96492_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_4c38efe96492_5 (e : Evidence) :
    review check_4c38efe96492_5 e = .missing ↔ gap check_4c38efe96492_5 e :=
  gap_iff check_4c38efe96492_5 e
example : tests check_4c38efe96492_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第二十二条（节选）　在供热期内，供热企业应当建立二十四小时电话服务制度。
建立或设立事项
-/
def check_b5316fb27c78_22 : Rule := ⟨.establish, "在供热期内，供热企业", "二十四小时电话服务制度"⟩
theorem rule_b5316fb27c78_22 (e : Evidence) :
    review check_b5316fb27c78_22 e = .missing ↔ gap check_b5316fb27c78_22 e :=
  gap_iff check_b5316fb27c78_22 e
example : tests check_b5316fb27c78_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第六条（节选）　市、区（县）人民政府应当建立城市管理行政综合执法保障机制。
建立或设立事项
-/
def check_bc659efdb77f_6 : Rule := ⟨.establish, "市、区（县）人民政府", "城市管理行政综合执法保障机制"⟩
theorem rule_bc659efdb77f_6 (e : Evidence) :
    review check_bc659efdb77f_6 e = .missing ↔ gap check_bc659efdb77f_6 e :=
  gap_iff check_bc659efdb77f_6 e
example : tests check_bc659efdb77f_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第八条（节选）　城市管理行政综合执法机关应当建立和完善日常巡查制度，
建立与健全事项
-/
def check_bc659efdb77f_8 : Rule := ⟨.both, "城市管理行政综合执法机关", "日常巡查制度"⟩
theorem rule_bc659efdb77f_8 (e : Evidence) :
    review check_bc659efdb77f_8 e = .missing ↔ gap check_bc659efdb77f_8 e :=
  gap_iff check_bc659efdb77f_8 e
example : tests check_bc659efdb77f_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第四条（节选）　市、区（县）人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_ac4ce39fa7fc_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区（县）人民政府", "城市绿化的建设和维护"⟩
theorem rule_ac4ce39fa7fc_4 (e : Evidence) :
    review check_ac4ce39fa7fc_4 e = .missing ↔ gap check_ac4ce39fa7fc_4 e :=
  gap_iff check_ac4ce39fa7fc_4 e
example : tests check_ac4ce39fa7fc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十条（节选）　实施既有建筑节能改造，应当制定节能改造方案，
制定文件
-/
def check_fcff33f0bec0_20 : Rule := ⟨.formulate, "实施既有建筑节能改造，", "节能改造方案"⟩
theorem rule_fcff33f0bec0_20 (e : Evidence) :
    review check_fcff33f0bec0_20 e = .missing ↔ gap check_fcff33f0bec0_20 e :=
  gap_iff check_fcff33f0bec0_20 e
example : tests check_fcff33f0bec0_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第七条（节选）　行政机关应当建立健全政务信息公开管理制度。
建立与健全事项
-/
def check_55bb1cc815a9_7 : Rule := ⟨.both, "行政机关", "政务信息公开管理制度"⟩
theorem rule_55bb1cc815a9_7 (e : Evidence) :
    review check_55bb1cc815a9_7 e = .missing ↔ gap check_55bb1cc815a9_7 e :=
  gap_iff check_55bb1cc815a9_7 e
example : tests check_55bb1cc815a9_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十七条（节选）　行政机关、司法机关应当建立健全举报、投诉处理机制。
建立与健全事项
-/
def check_55bb1cc815a9_57 : Rule := ⟨.both, "行政机关、司法机关", "举报、投诉处理机制"⟩
theorem rule_55bb1cc815a9_57 (e : Evidence) :
    review check_55bb1cc815a9_57 e = .missing ↔ gap check_55bb1cc815a9_57 e :=
  gap_iff check_55bb1cc815a9_57 e
example : tests check_55bb1cc815a9_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第七条（节选）　市环境保护、经济和信息化、发展改革等相关行政主管部门应当将机动车排放检验、维修机构和机动车所有人纳入征信系统，
纳入或列入事项
-/
def check_bb0aee8de5a2_7 : Rule := ⟨.includeIn "征信系统", "市环境保护、经济和信息化、发展改革等相关行政主管部门", "机动车排放检验、维修机构和机动车所有人"⟩
theorem rule_bb0aee8de5a2_7 (e : Evidence) :
    review check_bb0aee8de5a2_7 e = .missing ↔ gap check_bb0aee8de5a2_7 e :=
  gap_iff check_bb0aee8de5a2_7 e
example : tests check_bb0aee8de5a2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十九条（节选）　国家综合性消防救援队、专职消防队应当制定本辖区消防安全重点单位、重大危险源灭火救援预案，
制定文件
-/
def check_1750f1c76530_29 : Rule := ⟨.formulate, "国家综合性消防救援队、专职消防队", "本辖区消防安全重点单位、重大危险源灭火救援预案"⟩
theorem rule_1750f1c76530_29 (e : Evidence) :
    review check_1750f1c76530_29 e = .missing ↔ gap check_1750f1c76530_29 e :=
  gap_iff check_1750f1c76530_29 e
example : tests check_1750f1c76530_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十五条（节选）　市房产行政管理部门应当编制全市旧住宅区综合改造和管理的中长期规划和年度计划，
编制文件
-/
def check_5a700e25ed78_55 : Rule := ⟨.compile, "市房产行政管理部门", "全市旧住宅区综合改造和管理的中长期规划和年度计划"⟩
theorem rule_5a700e25ed78_55 (e : Evidence) :
    review check_5a700e25ed78_55 e = .missing ↔ gap check_5a700e25ed78_55 e :=
  gap_iff check_5a700e25ed78_55 e
example : tests check_5a700e25ed78_55 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第九条（节选）　市、区（县）人民政府应当建立健全社会动员机制，
建立与健全事项
-/
def check_69ddfbab9c65_9 : Rule := ⟨.both, "市、区（县）人民政府", "社会动员机制"⟩
theorem rule_69ddfbab9c65_9 (e : Evidence) :
    review check_69ddfbab9c65_9 e = .missing ↔ gap check_69ddfbab9c65_9 e :=
  gap_iff check_69ddfbab9c65_9 e
example : tests check_69ddfbab9c65_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十二条（节选）　公共交通工具、公共场所以及其他人员密集场所的经营管理单位应当制定本单位的具体应急预案。
制定文件
-/
def check_69ddfbab9c65_12 : Rule := ⟨.formulate, "公共交通工具、公共场所以及其他人员密集场所的经营管理单位", "本单位的具体应急预案"⟩
theorem rule_69ddfbab9c65_12 (e : Evidence) :
    review check_69ddfbab9c65_12 e = .missing ↔ gap check_69ddfbab9c65_12 e :=
  gap_iff check_69ddfbab9c65_12 e
example : tests check_69ddfbab9c65_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十四条（节选）　市、区（县）人民政府应当制定突发公共卫生事件应急处置场所平战转换制度和具体实施办法，
制定文件
-/
def check_69ddfbab9c65_14 : Rule := ⟨.formulate, "市、区（县）人民政府", "突发公共卫生事件应急处置场所平战转换制度和具体实施办法"⟩
theorem rule_69ddfbab9c65_14 (e : Evidence) :
    review check_69ddfbab9c65_14 e = .missing ↔ gap check_69ddfbab9c65_14 e :=
  gap_iff check_69ddfbab9c65_14 e
example : tests check_69ddfbab9c65_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十五条（节选）　市、区（县）人民政府应当建立健全市、区（县）疾病预防控制机构、乡镇人民政府（街道办事处）、社区（村）突发公共卫生事件应急协调联动机制，
建立与健全事项
-/
def check_69ddfbab9c65_15 : Rule := ⟨.both, "市、区（县）人民政府", "市、区（县）疾病预防控制机构、乡镇人民政府（街道办事处）、社区（村）突发公共卫生事件应急协调联动机制"⟩
theorem rule_69ddfbab9c65_15 (e : Evidence) :
    review check_69ddfbab9c65_15 e = .missing ↔ gap check_69ddfbab9c65_15 e :=
  gap_iff check_69ddfbab9c65_15 e
example : tests check_69ddfbab9c65_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第四十一条（节选）　市、区（县）卫生健康部门应当建立突发公共卫生事件应急心理援助机制，
建立或设立事项
-/
def check_69ddfbab9c65_41 : Rule := ⟨.establish, "市、区（县）卫生健康部门", "突发公共卫生事件应急心理援助机制"⟩
theorem rule_69ddfbab9c65_41 (e : Evidence) :
    review check_69ddfbab9c65_41 e = .missing ↔ gap check_69ddfbab9c65_41 e :=
  gap_iff check_69ddfbab9c65_41 e
example : tests check_69ddfbab9c65_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第四条（节选）　市、区（县）人民政府应当将节约用水工作纳入国民经济和社会发展中长期规划和年度计划，
纳入或列入事项
-/
def check_6ecc7719b904_4 : Rule := ⟨.includeIn "国民经济和社会发展中长期规划和年度计划", "市、区（县）人民政府", "节约用水工作"⟩
theorem rule_6ecc7719b904_4 (e : Evidence) :
    review check_6ecc7719b904_4 e = .missing ↔ gap check_6ecc7719b904_4 e :=
  gap_iff check_6ecc7719b904_4 e
example : tests check_6ecc7719b904_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十七条（节选）　新建、改建、扩建建设项目，建设单位应当编制节水方案，
编制文件
-/
def check_6ecc7719b904_17 : Rule := ⟨.compile, "新建、改建、扩建建设项目，建设单位", "节水方案"⟩
theorem rule_6ecc7719b904_17 (e : Evidence) :
    review check_6ecc7719b904_17 e = .missing ↔ gap check_6ecc7719b904_17 e :=
  gap_iff check_6ecc7719b904_17 e
example : tests check_6ecc7719b904_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十八条（节选）　市、区（县）人民政府应当建立农业水权转让制度，
建立或设立事项
-/
def check_6ecc7719b904_28 : Rule := ⟨.establish, "市、区（县）人民政府", "农业水权转让制度"⟩
theorem rule_6ecc7719b904_28 (e : Evidence) :
    review check_6ecc7719b904_28 e = .missing ↔ gap check_6ecc7719b904_28 e :=
  gap_iff check_6ecc7719b904_28 e
example : tests check_6ecc7719b904_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第九条（节选）　教育行政部门、学校应当将道路交通安全教育纳入法制教育的内容。
纳入或列入事项
-/
def check_3be8499e9693_9 : Rule := ⟨.includeIn "法制教育的内容", "教育行政部门、学校", "道路交通安全教育"⟩
theorem rule_3be8499e9693_9 (e : Evidence) :
    review check_3be8499e9693_9 e = .missing ↔ gap check_3be8499e9693_9 e :=
  gap_iff check_3be8499e9693_9 e
example : tests check_3be8499e9693_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第五条（节选）　市人民政府应当将邮政、快递服务设施建设纳入土地利用总体规划、城乡规划、综合交通运输体系规划，
纳入或列入事项
-/
def check_eb4dafc7cff9_5 : Rule := ⟨.includeIn "土地利用总体规划、城乡规划、综合交通运输体系规划", "市人民政府", "邮政、快递服务设施建设"⟩
theorem rule_eb4dafc7cff9_5 (e : Evidence) :
    review check_eb4dafc7cff9_5 e = .missing ↔ gap check_eb4dafc7cff9_5 e :=
  gap_iff check_eb4dafc7cff9_5 e
example : tests check_eb4dafc7cff9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二十二条（节选）　防雷装置所有者应当建立健全防雷减灾安全责任制度，
建立与健全事项
-/
def check_4dbf274a3075_22 : Rule := ⟨.both, "防雷装置所有者", "防雷减灾安全责任制度"⟩
theorem rule_4dbf274a3075_22 (e : Evidence) :
    review check_4dbf274a3075_22 e = .missing ↔ gap check_4dbf274a3075_22 e :=
  gap_iff check_4dbf274a3075_22 e
example : tests check_4dbf274a3075_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第六条（节选）　开发区管委会应当健全依法决策机制，
健全或完善事项
-/
def check_e5b16929f94c_6 : Rule := ⟨.improve, "开发区管委会", "依法决策机制"⟩
theorem rule_e5b16929f94c_6 (e : Evidence) :
    review check_e5b16929f94c_6 e = .missing ↔ gap check_e5b16929f94c_6 e :=
  gap_iff check_e5b16929f94c_6 e
example : tests check_e5b16929f94c_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第七条（节选）　开发区管委会应当建立联席会议制度，
建立或设立事项
-/
def check_e5b16929f94c_7 : Rule := ⟨.establish, "开发区管委会", "联席会议制度"⟩
theorem rule_e5b16929f94c_7 (e : Evidence) :
    review check_e5b16929f94c_7 e = .missing ↔ gap check_e5b16929f94c_7 e :=
  gap_iff check_e5b16929f94c_7 e
example : tests check_e5b16929f94c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十二条（节选）　开发区管委会应当建立严格的生态环境保护制度，
建立或设立事项
-/
def check_e5b16929f94c_12 : Rule := ⟨.establish, "开发区管委会", "严格的生态环境保护制度"⟩
theorem rule_e5b16929f94c_12 (e : Evidence) :
    review check_e5b16929f94c_12 e = .missing ↔ gap check_e5b16929f94c_12 e :=
  gap_iff check_e5b16929f94c_12 e
example : tests check_e5b16929f94c_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十四条（节选）　开发区管委会应当建立上市后备企业资源库，
建立或设立事项
-/
def check_e5b16929f94c_14 : Rule := ⟨.establish, "开发区管委会", "上市后备企业资源库"⟩
theorem rule_e5b16929f94c_14 (e : Evidence) :
    review check_e5b16929f94c_14 e = .missing ↔ gap check_e5b16929f94c_14 e :=
  gap_iff check_e5b16929f94c_14 e
example : tests check_e5b16929f94c_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十五条（节选）　开发区管委会应当建立健全投诉受理机制，
建立与健全事项
-/
def check_e5b16929f94c_15 : Rule := ⟨.both, "开发区管委会", "投诉受理机制"⟩
theorem rule_e5b16929f94c_15 (e : Evidence) :
    review check_e5b16929f94c_15 e = .missing ↔ gap check_e5b16929f94c_15 e :=
  gap_iff check_e5b16929f94c_15 e
example : tests check_e5b16929f94c_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十九条（节选）　开发区管委会应当制定人才发展中长期规划，
制定文件
-/
def check_e5b16929f94c_19 : Rule := ⟨.formulate, "开发区管委会", "人才发展中长期规划"⟩
theorem rule_e5b16929f94c_19 (e : Evidence) :
    review check_e5b16929f94c_19 e = .missing ↔ gap check_e5b16929f94c_19 e :=
  gap_iff check_e5b16929f94c_19 e
example : tests check_e5b16929f94c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十三条（节选）　开发区管委会应当建立政务服务平台，
建立或设立事项
-/
def check_e5b16929f94c_23 : Rule := ⟨.establish, "开发区管委会", "政务服务平台"⟩
theorem rule_e5b16929f94c_23 (e : Evidence) :
    review check_e5b16929f94c_23 e = .missing ↔ gap check_e5b16929f94c_23 e :=
  gap_iff check_e5b16929f94c_23 e
example : tests check_e5b16929f94c_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第二十条（节选）　经开区管委会应当建立健全投诉工作机制，
建立与健全事项
-/
def check_ffcc97c95ed1_20 : Rule := ⟨.both, "经开区管委会", "投诉工作机制"⟩
theorem rule_ffcc97c95ed1_20 (e : Evidence) :
    review check_ffcc97c95ed1_20 e = .missing ↔ gap check_ffcc97c95ed1_20 e :=
  gap_iff check_ffcc97c95ed1_20 e
example : tests check_ffcc97c95ed1_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第二十二条（节选）　高新区管委会应当建立健全投诉工作机制，
建立与健全事项
-/
def check_b3838dfe8653_22 : Rule := ⟨.both, "高新区管委会", "投诉工作机制"⟩
theorem rule_b3838dfe8653_22 (e : Evidence) :
    review check_b3838dfe8653_22 e = .missing ↔ gap check_b3838dfe8653_22 e :=
  gap_iff check_b3838dfe8653_22 e
example : tests check_b3838dfe8653_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
