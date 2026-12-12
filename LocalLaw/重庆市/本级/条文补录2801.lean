import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十五条（节选）　自贸试验区应当推进商事登记便利化改革，
推进职责核对
-/
def check_13bb0ee18277_15 : Rule := ⟨"自贸试验区", .promotion, "推进", "商事登记便利化改革"⟩
theorem rule_13bb0ee18277_15 (e : Evidence) :
    review check_13bb0ee18277_15 e = .met ↔ fulfilled check_13bb0ee18277_15 e :=
  met_iff check_13bb0ee18277_15 e
example : tests check_13bb0ee18277_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十九条（节选）　自贸试验区应当加强境外投资全程服务和事中事后监管，
加强工作力度核对
-/
def check_13bb0ee18277_19 : Rule := ⟨"自贸试验区", .strengthen, "加强", "境外投资全程服务和事中事后监管"⟩
theorem rule_13bb0ee18277_19 (e : Evidence) :
    review check_13bb0ee18277_19 e = .met ↔ fulfilled check_13bb0ee18277_19 e :=
  met_iff check_13bb0ee18277_19 e
example : tests check_13bb0ee18277_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十八条（节选）　自贸试验区应当加强区域合作，
加强工作力度核对
-/
def check_13bb0ee18277_38 : Rule := ⟨"自贸试验区", .strengthen, "加强", "区域合作"⟩
theorem rule_13bb0ee18277_38 (e : Evidence) :
    review check_13bb0ee18277_38 e = .met ↔ fulfilled check_13bb0ee18277_38 e :=
  met_iff check_13bb0ee18277_38 e
example : tests check_13bb0ee18277_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十七条（节选）　市场监管、经济信息等有关部门，应当支持拥有专利的单位和个人参与标准的制定工作，
支持职责核对
-/
def check_c490ba76abd3_17 : Rule := ⟨"市场监管、经济信息等有关部门，", .assistance, "支持", "拥有专利的单位和个人参与标准的制定工作"⟩
theorem rule_c490ba76abd3_17 (e : Evidence) :
    review check_c490ba76abd3_17 e = .met ↔ fulfilled check_c490ba76abd3_17 e :=
  met_iff check_c490ba76abd3_17 e
example : tests check_c490ba76abd3_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十条（节选）　行业协会、商会应当加强自律管理，
加强工作力度核对
-/
def check_01a011b1d5d0_10 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "自律管理"⟩
theorem rule_01a011b1d5d0_10 (e : Evidence) :
    review check_01a011b1d5d0_10 e = .met ↔ fulfilled check_01a011b1d5d0_10 e :=
  met_iff check_01a011b1d5d0_10 e
example : tests check_01a011b1d5d0_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十二条（节选）　市人民政府设立的产业投资基金应当支持中小企业发展，
支持职责核对
-/
def check_01a011b1d5d0_12 : Rule := ⟨"市人民政府设立的产业投资基金", .assistance, "支持", "中小企业发展"⟩
theorem rule_01a011b1d5d0_12 (e : Evidence) :
    review check_01a011b1d5d0_12 e = .met ↔ fulfilled check_01a011b1d5d0_12 e :=
  met_iff check_01a011b1d5d0_12 e
example : tests check_01a011b1d5d0_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十九条（节选）　各级人民政府应当推进文化惠民工程，
推进职责核对
-/
def check_50f12768379e_29 : Rule := ⟨"各级人民政府", .promotion, "推进", "文化惠民工程"⟩
theorem rule_50f12768379e_29 (e : Evidence) :
    review check_50f12768379e_29 e = .met ↔ fulfilled check_50f12768379e_29 e :=
  met_iff check_50f12768379e_29 e
example : tests check_50f12768379e_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第四条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、个体劳动者协会以及计划生育协会等社会团体、企业事业单位和公民应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_300e74380f35_4 : Rule := ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、个体劳动者协会以及计划生育协会等社会团体、企业事业单位和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_300e74380f35_4 (e : Evidence) :
    review check_300e74380f35_4 e = .met ↔ fulfilled check_300e74380f35_4 e :=
  met_iff check_300e74380f35_4 e
example : tests check_300e74380f35_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当推进妇幼保健体系建设，
推进职责核对
-/
def check_300e74380f35_26 : Rule := ⟨"市、区县（自治县）人民政府", .promotion, "推进", "妇幼保健体系建设"⟩
theorem rule_300e74380f35_26 (e : Evidence) :
    review check_300e74380f35_26 e = .met ↔ fulfilled check_300e74380f35_26 e :=
  met_iff check_300e74380f35_26 e
example : tests check_300e74380f35_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十六条（节选）　有关行政部门应当加强对电力设施保护区内建设项目的控制和管理，
加强工作力度核对
-/
def check_9b38fdc929af_16 : Rule := ⟨"有关行政部门", .strengthen, "加强", "对电力设施保护区内建设项目的控制和管理"⟩
theorem rule_9b38fdc929af_16 (e : Evidence) :
    review check_9b38fdc929af_16 e = .met ↔ fulfilled check_9b38fdc929af_16 e :=
  met_iff check_9b38fdc929af_16 e
example : tests check_9b38fdc929af_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十条（节选）　社有企业和基层供销合作社应当加强城乡社区现代流通网络建设，
加强工作力度核对
-/
def check_b6d4c568f101_10 : Rule := ⟨"社有企业和基层供销合作社", .strengthen, "加强", "城乡社区现代流通网络建设"⟩
theorem rule_b6d4c568f101_10 (e : Evidence) :
    review check_b6d4c568f101_10 e = .met ↔ fulfilled check_b6d4c568f101_10 e :=
  met_iff check_b6d4c568f101_10 e
example : tests check_b6d4c568f101_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第六条（节选）　职务科技成果权属单位及其完成人和参加人应当促进职务科技成果转化。
促进职责核对
-/
def check_a891e7501187_6 : Rule := ⟨"职务科技成果权属单位及其完成人和参加人", .promotion, "促进", "职务科技成果转化"⟩
theorem rule_a891e7501187_6 (e : Evidence) :
    review check_a891e7501187_6 e = .met ↔ fulfilled check_a891e7501187_6 e :=
  met_iff check_a891e7501187_6 e
example : tests check_a891e7501187_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十七条（节选）　国家机关处理信访事项应当听取信访人陈述事实和理由；
听取职责核对
-/
def check_1c2cf33144fc_47 : Rule := ⟨"国家机关处理信访事项", .procedure, "听取", "信访人陈述事实和理由"⟩
theorem rule_1c2cf33144fc_47 (e : Evidence) :
    review check_1c2cf33144fc_47 e = .met ↔ fulfilled check_1c2cf33144fc_47 e :=
  met_iff check_1c2cf33144fc_47 e
example : tests check_1c2cf33144fc_47 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十五条（节选）　市、区县（自治县）人民政府应当推进健身文化建设，
推进职责核对
-/
def check_324ff434fc20_35 : Rule := ⟨"市、区县（自治县）人民政府", .promotion, "推进", "健身文化建设"⟩
theorem rule_324ff434fc20_35 (e : Evidence) :
    review check_324ff434fc20_35 e = .met ↔ fulfilled check_324ff434fc20_35 e :=
  met_iff check_324ff434fc20_35 e
example : tests check_324ff434fc20_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十七条（节选）　财政、审计、交通运输主管部门和公路管理机构应当加强公路养护资金的监督管理。
加强工作力度核对
-/
def check_bd6e978d743a_17 : Rule := ⟨"财政、审计、交通运输主管部门和公路管理机构", .strengthen, "加强", "公路养护资金的监督管理"⟩
theorem rule_bd6e978d743a_17 (e : Evidence) :
    review check_bd6e978d743a_17 e = .met ↔ fulfilled check_bd6e978d743a_17 e :=
  met_iff check_bd6e978d743a_17 e
example : tests check_bd6e978d743a_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第九条（节选）　本市各级人民政府、有关部门和新闻媒体应当加强依法养犬、文明养犬的宣传，
加强工作力度核对
-/
def check_94ba3c592b64_9 : Rule := ⟨"本市各级人民政府、有关部门和新闻媒体", .strengthen, "加强", "依法养犬、文明养犬的宣传"⟩
theorem rule_94ba3c592b64_9 (e : Evidence) :
    review check_94ba3c592b64_9 e = .met ↔ fulfilled check_94ba3c592b64_9 e :=
  met_iff check_94ba3c592b64_9 e
example : tests check_94ba3c592b64_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第九条（节选）　在高标准农田建设和农村土地综合整治中，应当统筹开展农田宜机化改造，
统筹职责核对
-/
def check_546193f402a3_9 : Rule := ⟨"在高标准农田建设和农村土地综合整治中，", .coordination, "统筹", "开展农田宜机化改造"⟩
theorem rule_546193f402a3_9 (e : Evidence) :
    review check_546193f402a3_9 e = .met ↔ fulfilled check_546193f402a3_9 e :=
  met_iff check_546193f402a3_9 e
example : tests check_546193f402a3_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第六条（节选）　人力资源社会保障主管部门在劳动保障监察工作中应当听取工会组织的意见和建议。
听取职责核对
-/
def check_4a656ddb1a62_6 : Rule := ⟨"人力资源社会保障主管部门在劳动保障监察工作中", .procedure, "听取", "工会组织的意见和建议"⟩
theorem rule_4a656ddb1a62_6 (e : Evidence) :
    review check_4a656ddb1a62_6 e = .met ↔ fulfilled check_4a656ddb1a62_6 e :=
  met_iff check_4a656ddb1a62_6 e
example : tests check_4a656ddb1a62_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第五条（节选）　市人民政府台湾事务办事机构应当会同市发展改革、经济信息、财政、规划自然资源、商务、金融监管等部门和有关区县（自治县）人民政府制定渝台两地产业合作发展规划，
会同职责核对
-/
def check_da46986c004a_5 : Rule := ⟨"市人民政府台湾事务办事机构", .coordination, "会同", "市发展改革、经济信息、财政、规划自然资源、商务、金融监管等部门和有关区县（自治县）人民政府制定渝台两地产业合作发展规划"⟩
theorem rule_da46986c004a_5 (e : Evidence) :
    review check_da46986c004a_5 e = .met ↔ fulfilled check_da46986c004a_5 e :=
  met_iff check_da46986c004a_5 e
example : tests check_da46986c004a_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十二条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_db50c4654fe3_32 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_db50c4654fe3_32 (e : Evidence) :
    review check_db50c4654fe3_32 e = .met ↔ fulfilled check_db50c4654fe3_32 e :=
  met_iff check_db50c4654fe3_32 e
example : tests check_db50c4654fe3_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十六条（节选）　市社会科学界联合会应当会同有关部门优化符合哲学社会科学研究特点的科研经费管理机制，
会同职责核对
-/
def check_c7dc6621b01a_26 : Rule := ⟨"市社会科学界联合会", .coordination, "会同有关部门", "优化符合哲学社会科学研究特点的科研经费管理机制"⟩
theorem rule_c7dc6621b01a_26 (e : Evidence) :
    review check_c7dc6621b01a_26 e = .met ↔ fulfilled check_c7dc6621b01a_26 e :=
  met_iff check_c7dc6621b01a_26 e
example : tests check_c7dc6621b01a_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十九条（节选）　考区应当加强考点和考场的规范化建设，
加强工作力度核对
-/
def check_dcc49163d979_19 : Rule := ⟨"考区", .strengthen, "加强", "考点和考场的规范化建设"⟩
theorem rule_dcc49163d979_19 (e : Evidence) :
    review check_dcc49163d979_19 e = .met ↔ fulfilled check_dcc49163d979_19 e :=
  met_iff check_dcc49163d979_19 e
example : tests check_dcc49163d979_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十四条（节选）　各考点应当加强考试过程的监督与管理，
加强工作力度核对
-/
def check_dcc49163d979_24 : Rule := ⟨"各考点", .strengthen, "加强", "考试过程的监督与管理"⟩
theorem rule_dcc49163d979_24 (e : Evidence) :
    review check_dcc49163d979_24 e = .met ↔ fulfilled check_dcc49163d979_24 e :=
  met_iff check_dcc49163d979_24 e
example : tests check_dcc49163d979_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当加强地名标志的设置、维护和管理。
加强工作力度核对
-/
def check_57ba35863e8a_23 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "加强", "地名标志的设置、维护和管理"⟩
theorem rule_57ba35863e8a_23 (e : Evidence) :
    review check_57ba35863e8a_23 e = .met ↔ fulfilled check_57ba35863e8a_23 e :=
  met_iff check_57ba35863e8a_23 e
example : tests check_57ba35863e8a_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十一条（节选）　由市人民政府提出的法规案，起草单位应当邀请市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构参与法规草案起草的调研论证活动。
邀请职责核对
-/
def check_6e1533977beb_21 : Rule := ⟨"由市人民政府提出的法规案，起草单位", .procedure, "邀请", "市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构参与法规草案起草的调研论证活动"⟩
theorem rule_6e1533977beb_21 (e : Evidence) :
    review check_6e1533977beb_21 e = .met ↔ fulfilled check_6e1533977beb_21 e :=
  met_iff check_6e1533977beb_21 e
example : tests check_6e1533977beb_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6e1533977beb_30 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6e1533977beb_30 (e : Evidence) :
    review check_6e1533977beb_30 e = .met ↔ fulfilled check_6e1533977beb_30 e :=
  met_iff check_6e1533977beb_30 e
example : tests check_6e1533977beb_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十四条（节选）　市人民代表大会常务委员会分组审议法规案时，提案人和有关机关、组织应当派人听取意见，
派员职责核对
-/
def check_6e1533977beb_44 : Rule := ⟨"市人民代表大会常务委员会分组审议法规案时，提案人和有关机关、组织", .delegation, "派人", "听取意见"⟩
theorem rule_6e1533977beb_44 (e : Evidence) :
    review check_6e1533977beb_44 e = .met ↔ fulfilled check_6e1533977beb_44 e :=
  met_iff check_6e1533977beb_44 e
example : tests check_6e1533977beb_44 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十五条（节选）　市人民代表大会常务委员会会议审议法规案，应当邀请市人民代表大会代表列席会议、发表意见。
邀请职责核对
-/
def check_6e1533977beb_45 : Rule := ⟨"市人民代表大会常务委员会会议审议法规案，", .procedure, "邀请", "市人民代表大会代表列席会议、发表意见"⟩
theorem rule_6e1533977beb_45 (e : Evidence) :
    review check_6e1533977beb_45 e = .met ↔ fulfilled check_6e1533977beb_45 e :=
  met_iff check_6e1533977beb_45 e
example : tests check_6e1533977beb_45 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十三条（节选）　市、区县（自治县）应急主管部门应当组织本级人民政府相关部门建立地质灾害应急救援保障体系。
组织职责核对
-/
def check_f7dc296989df_33 : Rule := ⟨"市、区县（自治县）应急主管部门", .coordination, "组织", "本级人民政府相关部门建立地质灾害应急救援保障体系"⟩
theorem rule_f7dc296989df_33 (e : Evidence) :
    review check_f7dc296989df_33 e = .met ↔ fulfilled check_f7dc296989df_33 e :=
  met_iff check_f7dc296989df_33 e
example : tests check_f7dc296989df_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十三条（节选）　实施城乡规划应当统筹兼顾城乡居民的生产、生活需要，
统筹职责核对
-/
def check_be7bfb6ca5d0_33 : Rule := ⟨"实施城乡规划", .coordination, "统筹", "兼顾城乡居民的生产、生活需要"⟩
theorem rule_be7bfb6ca5d0_33 (e : Evidence) :
    review check_be7bfb6ca5d0_33 e = .met ↔ fulfilled check_be7bfb6ca5d0_33 e :=
  met_iff check_be7bfb6ca5d0_33 e
example : tests check_be7bfb6ca5d0_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四条（节选）　市、区县（自治县）人民政府应当统筹加强本行政区域内城市管线工作，
统筹职责核对
-/
def check_7b5d1b11c9b6_4 : Rule := ⟨"市、区县（自治县）人民政府", .coordination, "统筹", "加强本行政区域内城市管线工作"⟩
theorem rule_7b5d1b11c9b6_4 (e : Evidence) :
    review check_7b5d1b11c9b6_4 e = .met ↔ fulfilled check_7b5d1b11c9b6_4 e :=
  met_iff check_7b5d1b11c9b6_4 e
example : tests check_7b5d1b11c9b6_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当加大行政执法投入，
加强工作力度核对
-/
def check_e4b13ef22c8d_22 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "加大", "行政执法投入"⟩
theorem rule_e4b13ef22c8d_22 (e : Evidence) :
    review check_e4b13ef22c8d_22 e = .met ↔ fulfilled check_e4b13ef22c8d_22 e :=
  met_iff check_e4b13ef22c8d_22 e
example : tests check_e4b13ef22c8d_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十七条（节选）　事故发生单位以及有关协助事故调查单位应当配合事故调查工作，
配合职责核对
-/
def check_a76a38920ba6_57 : Rule := ⟨"事故发生单位以及有关协助事故调查单位", .assistance, "配合", "事故调查工作"⟩
theorem rule_a76a38920ba6_57 (e : Evidence) :
    review check_a76a38920ba6_57 e = .met ↔ fulfilled check_a76a38920ba6_57 e :=
  met_iff check_a76a38920ba6_57 e
example : tests check_a76a38920ba6_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十五条（节选）　乡、民族乡、镇的人民代表大会代表应当参加上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训。
参加职责核对
-/
def check_a75e051f3c19_55 : Rule := ⟨"乡、民族乡、镇的人民代表大会代表", .procedure, "参加", "上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训"⟩
theorem rule_a75e051f3c19_55 (e : Evidence) :
    review check_a75e051f3c19_55 e = .met ↔ fulfilled check_a75e051f3c19_55 e :=
  met_iff check_a75e051f3c19_55 e
example : tests check_a75e051f3c19_55 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第六条（节选）　市、区县（自治县）人民政府及其文化主管等部门，市、区县（自治县）新闻出版、电影管理机构应当组织开展广泛的公共文化服务宣传。
组织开展职责核对
-/
def check_e5e70d0fa486_6 : Rule := ⟨"市、区县（自治县）人民政府及其文化主管等部门，市、区县（自治县）新闻出版、电影管理机构", .combined, "组织开展", "广泛的公共文化服务宣传"⟩
theorem rule_e5e70d0fa486_6 (e : Evidence) :
    review check_e5e70d0fa486_6 e = .met ↔ fulfilled check_e5e70d0fa486_6 e :=
  met_iff check_e5e70d0fa486_6 e
example : tests check_e5e70d0fa486_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第十条（节选）　市人民政府及其有关行政主管部门应当支持民族自治地方的新农村建设，
支持职责核对
-/
def check_637354c87c7d_10 : Rule := ⟨"市人民政府及其有关行政主管部门", .assistance, "支持", "民族自治地方的新农村建设"⟩
theorem rule_637354c87c7d_10 (e : Evidence) :
    review check_637354c87c7d_10 e = .met ↔ fulfilled check_637354c87c7d_10 e :=
  met_iff check_637354c87c7d_10 e
example : tests check_637354c87c7d_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第三十二条（节选）　市人力资源和社会保障、民政等行政主管部门应当指导和帮助民族自治地方健全各项社会保障制度，
指导帮助职责核对
-/
def check_637354c87c7d_32 : Rule := ⟨"市人力资源和社会保障、民政等行政主管部门", .combined, "指导和帮助", "民族自治地方健全各项社会保障制度"⟩
theorem rule_637354c87c7d_32 (e : Evidence) :
    review check_637354c87c7d_32 e = .met ↔ fulfilled check_637354c87c7d_32 e :=
  met_iff check_637354c87c7d_32 e
example : tests check_637354c87c7d_32 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第三十五条（节选）　市级有关行政主管部门和民族自治地方应当加大对少数民族干部和少数民族专业人才的培养。
加强工作力度核对
-/
def check_637354c87c7d_35 : Rule := ⟨"市级有关行政主管部门和民族自治地方", .strengthen, "加大", "对少数民族干部和少数民族专业人才的培养"⟩
theorem rule_637354c87c7d_35 (e : Evidence) :
    review check_637354c87c7d_35 e = .met ↔ fulfilled check_637354c87c7d_35 e :=
  met_iff check_637354c87c7d_35 e
example : tests check_637354c87c7d_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当鼓励和支持山区、丘陵区以及容易发生水土流失的其他区域的农业生产者采取免耕、等高耕作、轮耕轮作、间作套种等保土耕作方法和其他有利于水土保持的措施。
鼓励支持职责核对
-/
def check_8216a44c56b8_16 : Rule := ⟨"市、区县（自治县）人民政府", .combined, "鼓励和支持", "山区、丘陵区以及容易发生水土流失的其他区域的农业生产者采取免耕、等高耕作、轮耕轮作、间作套种等保土耕作方法和其他有利于水土保持的措施"⟩
theorem rule_8216a44c56b8_16 (e : Evidence) :
    review check_8216a44c56b8_16 e = .met ↔ fulfilled check_8216a44c56b8_16 e :=
  met_iff check_8216a44c56b8_16 e
example : tests check_8216a44c56b8_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十一条（节选）　市、区县（自治县）红十字会应当推动各级各类学校面向青少年开展与红十字有关的应急救护培训、生命健康教育、志愿服务、人道救助和文化交流等活动。
推动职责核对
-/
def check_19c49ad7ff09_11 : Rule := ⟨"市、区县（自治县）红十字会", .promotion, "推动", "各级各类学校面向青少年开展与红十字有关的应急救护培训、生命健康教育、志愿服务、人道救助和文化交流等活动"⟩
theorem rule_19c49ad7ff09_11 (e : Evidence) :
    review check_19c49ad7ff09_11 e = .met ↔ fulfilled check_19c49ad7ff09_11 e :=
  met_iff check_19c49ad7ff09_11 e
example : tests check_19c49ad7ff09_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十五条（节选）　发展改革部门应当会同教育、人力资源社会保障、经济信息、税务等部门落实产教融合型企业认证评价制度。
会同职责核对
-/
def check_7886f47ea6fe_15 : Rule := ⟨"发展改革部门", .coordination, "会同", "教育、人力资源社会保障、经济信息、税务等部门落实产教融合型企业认证评价制度"⟩
theorem rule_7886f47ea6fe_15 (e : Evidence) :
    review check_7886f47ea6fe_15 e = .met ↔ fulfilled check_7886f47ea6fe_15 e :=
  met_iff check_7886f47ea6fe_15 e
example : tests check_7886f47ea6fe_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十条（节选）　有关主管机关、单位应当督促被审计单位整改审计查出的问题，
督促职责核对
-/
def check_81c1be8200d1_40 : Rule := ⟨"有关主管机关、单位", .procedure, "督促", "被审计单位整改审计查出的问题"⟩
theorem rule_81c1be8200d1_40 (e : Evidence) :
    review check_81c1be8200d1_40 e = .met ↔ fulfilled check_81c1be8200d1_40 e :=
  met_iff check_81c1be8200d1_40 e
example : tests check_81c1be8200d1_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十四条（节选）　中小学、幼儿园及师范院校应当协助当地家庭教育指导机构开展家庭教育指导工作。
协助职责核对
-/
def check_c88e19429304_24 : Rule := ⟨"中小学、幼儿园及师范院校", .assistance, "协助", "当地家庭教育指导机构开展家庭教育指导工作"⟩
theorem rule_c88e19429304_24 (e : Evidence) :
    review check_c88e19429304_24 e = .met ↔ fulfilled check_c88e19429304_24 e :=
  met_iff check_c88e19429304_24 e
example : tests check_c88e19429304_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当统筹安排民政、移民、土地、扶贫、残疾等有关专项促进就业资金，
统筹职责核对
-/
def check_e3ea40d64a96_11 : Rule := ⟨"市、区县（自治县）人民政府", .coordination, "统筹", "安排民政、移民、土地、扶贫、残疾等有关专项促进就业资金"⟩
theorem rule_e3ea40d64a96_11 (e : Evidence) :
    review check_e3ea40d64a96_11 e = .met ↔ fulfilled check_e3ea40d64a96_11 e :=
  met_iff check_e3ea40d64a96_11 e
example : tests check_e3ea40d64a96_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十八条（节选）　市、区县（自治县）人民政府应当加大对公共实训基地的建设投入，
加强工作力度核对
-/
def check_e3ea40d64a96_38 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "加大", "对公共实训基地的建设投入"⟩
theorem rule_e3ea40d64a96_38 (e : Evidence) :
    review check_e3ea40d64a96_38 e = .met ↔ fulfilled check_e3ea40d64a96_38 e :=
  met_iff check_e3ea40d64a96_38 e
example : tests check_e3ea40d64a96_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十六条（节选）　川剧戏曲武功等特殊岗位从业人员不适宜继续从事原岗位的，有关主管部门以及川剧艺术表演团体应当加强转岗培训，
加强工作力度核对
-/
def check_4efb20da22f9_16 : Rule := ⟨"川剧戏曲武功等特殊岗位从业人员不适宜继续从事原岗位的，有关主管部门以及川剧艺术表演团体", .strengthen, "加强", "转岗培训"⟩
theorem rule_4efb20da22f9_16 (e : Evidence) :
    review check_4efb20da22f9_16 e = .met ↔ fulfilled check_4efb20da22f9_16 e :=
  met_iff check_4efb20da22f9_16 e
example : tests check_4efb20da22f9_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第六条（节选）　各级国家机关及其所属部门、企业事业单位应当支持工会依法行使职权。
支持职责核对
-/
def check_bbaa37f8d789_6 : Rule := ⟨"各级国家机关及其所属部门、企业事业单位", .assistance, "支持", "工会依法行使职权"⟩
theorem rule_bbaa37f8d789_6 (e : Evidence) :
    review check_bbaa37f8d789_6 e = .met ↔ fulfilled check_bbaa37f8d789_6 e :=
  met_iff check_bbaa37f8d789_6 e
example : tests check_bbaa37f8d789_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十五条（节选）　工会应当督促单位依照法律、法规和有关规定，
督促职责核对
-/
def check_bbaa37f8d789_25 : Rule := ⟨"工会", .procedure, "督促", "单位依照法律、法规和有关规定"⟩
theorem rule_bbaa37f8d789_25 (e : Evidence) :
    review check_bbaa37f8d789_25 e = .met ↔ fulfilled check_bbaa37f8d789_25 e :=
  met_iff check_bbaa37f8d789_25 e
example : tests check_bbaa37f8d789_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十四条（节选）　工会应当参加停工、怠工等重大事件的调查，
参加职责核对
-/
def check_bbaa37f8d789_34 : Rule := ⟨"工会", .procedure, "参加", "停工、怠工等重大事件的调查"⟩
theorem rule_bbaa37f8d789_34 (e : Evidence) :
    review check_bbaa37f8d789_34 e = .met ↔ fulfilled check_bbaa37f8d789_34 e :=
  met_iff check_bbaa37f8d789_34 e
example : tests check_bbaa37f8d789_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第四条（节选）　各级人民政府及其市容环境卫生和广播电视、新闻出版、教育、文化、卫生、园林等部门，应当加强市容环境卫生宣传教育工作，
加强工作力度核对
-/
def check_2d3be3925d68_4 : Rule := ⟨"各级人民政府及其市容环境卫生和广播电视、新闻出版、教育、文化、卫生、园林等部门，", .strengthen, "加强", "市容环境卫生宣传教育工作"⟩
theorem rule_2d3be3925d68_4 (e : Evidence) :
    review check_2d3be3925d68_4 e = .met ↔ fulfilled check_2d3be3925d68_4 e :=
  met_iff check_2d3be3925d68_4 e
example : tests check_2d3be3925d68_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十一条（节选）　对城市桥涵设施应当加强日常巡检和安全普查，
加强工作力度核对
-/
def check_c13323a40263_31 : Rule := ⟨"对城市桥涵设施", .strengthen, "加强", "日常巡检和安全普查"⟩
theorem rule_c13323a40263_31 (e : Evidence) :
    review check_c13323a40263_31 e = .met ↔ fulfilled check_c13323a40263_31 e :=
  met_iff check_c13323a40263_31 e
example : tests check_c13323a40263_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十五条（节选）　平安建设统筹协调机构应当督促其成员单位落实安全稳定风险隐患闭环管控责任，
督促职责核对
-/
def check_0efdf1de99bd_15 : Rule := ⟨"平安建设统筹协调机构", .procedure, "督促", "其成员单位落实安全稳定风险隐患闭环管控责任"⟩
theorem rule_0efdf1de99bd_15 (e : Evidence) :
    review check_0efdf1de99bd_15 e = .met ↔ fulfilled check_0efdf1de99bd_15 e :=
  met_iff check_0efdf1de99bd_15 e
example : tests check_0efdf1de99bd_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十二条（节选）　市、区县（自治县）人民政府应当引导金融机构对既有建筑节能改造、可再生能源在建筑中的应用、绿色建筑以及更低能耗建筑工程等项目提供支持。
引导职责核对
-/
def check_16d9b2888cc0_32 : Rule := ⟨"市、区县（自治县）人民政府", .promotion, "引导", "金融机构对既有建筑节能改造、可再生能源在建筑中的应用、绿色建筑以及更低能耗建筑工程等项目提供支持"⟩
theorem rule_16d9b2888cc0_32 (e : Evidence) :
    review check_16d9b2888cc0_32 e = .met ↔ fulfilled check_16d9b2888cc0_32 e :=
  met_iff check_16d9b2888cc0_32 e
example : tests check_16d9b2888cc0_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十四条（节选）　市、区县（自治县）人民政府应当推动开发区数字化转型，
推动职责核对
-/
def check_319d75fe0530_34 : Rule := ⟨"市、区县（自治县）人民政府", .promotion, "推动", "开发区数字化转型"⟩
theorem rule_319d75fe0530_34 (e : Evidence) :
    review check_319d75fe0530_34 e = .met ↔ fulfilled check_319d75fe0530_34 e :=
  met_iff check_319d75fe0530_34 e
example : tests check_319d75fe0530_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十二条（节选）　财政、民政、税务部门应当加大慈善捐赠税费减免政策宣传，
加强工作力度核对
-/
def check_ebebb7db639a_22 : Rule := ⟨"财政、民政、税务部门", .strengthen, "加大", "慈善捐赠税费减免政策宣传"⟩
theorem rule_ebebb7db639a_22 (e : Evidence) :
    review check_ebebb7db639a_22 e = .met ↔ fulfilled check_ebebb7db639a_22 e :=
  met_iff check_ebebb7db639a_22 e
example : tests check_ebebb7db639a_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三十三条（节选）　对被督导单位主要负责人进行考核、奖惩应当征求教育督导机构的意见；
征求职责核对
-/
def check_c2f43f6bf354_33 : Rule := ⟨"对被督导单位主要负责人进行考核、奖惩", .procedure, "征求", "教育督导机构的意见"⟩
theorem rule_c2f43f6bf354_33 (e : Evidence) :
    review check_c2f43f6bf354_33 e = .met ↔ fulfilled check_c2f43f6bf354_33 e :=
  met_iff check_c2f43f6bf354_33 e
example : tests check_c2f43f6bf354_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第五条（节选）　各机关、团体、企事业单位、学校、乡（镇）和街道应当加强民族法律、法规、民族政策、民族知识和民族团结的宣传教育。
加强工作力度核对
-/
def check_e64bb3ae9cd4_5 : Rule := ⟨"各机关、团体、企事业单位、学校、乡（镇）和街道", .strengthen, "加强", "民族法律、法规、民族政策、民族知识和民族团结的宣传教育"⟩
theorem rule_e64bb3ae9cd4_5 (e : Evidence) :
    review check_e64bb3ae9cd4_5 e = .met ↔ fulfilled check_e64bb3ae9cd4_5 e :=
  met_iff check_e64bb3ae9cd4_5 e
example : tests check_e64bb3ae9cd4_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第八条（节选）　市、区县（自治县）人民政府及有关部门应当统筹推动信息网络基础设施、算力基础设施、新技术基础设施、融合基础设施、数据基础设施等建设，
统筹职责核对
-/
def check_99ba332f51f2_8 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .coordination, "统筹", "推动信息网络基础设施、算力基础设施、新技术基础设施、融合基础设施、数据基础设施等建设"⟩
theorem rule_99ba332f51f2_8 (e : Evidence) :
    review check_99ba332f51f2_8 e = .met ↔ fulfilled check_99ba332f51f2_8 e :=
  met_iff check_99ba332f51f2_8 e
example : tests check_99ba332f51f2_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十七条（节选）　商务、口岸物流等部门应当推动数字贸易发展，
推动职责核对
-/
def check_99ba332f51f2_27 : Rule := ⟨"商务、口岸物流等部门", .promotion, "推动", "数字贸易发展"⟩
theorem rule_99ba332f51f2_27 (e : Evidence) :
    review check_99ba332f51f2_27 e = .met ↔ fulfilled check_99ba332f51f2_27 e :=
  met_iff check_99ba332f51f2_27 e
example : tests check_99ba332f51f2_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十一条（节选）　教育主管部门应当推进文明校园建设，
推进职责核对
-/
def check_5d1e7e210deb_41 : Rule := ⟨"教育主管部门", .promotion, "推进", "文明校园建设"⟩
theorem rule_5d1e7e210deb_41 (e : Evidence) :
    review check_5d1e7e210deb_41 e = .met ↔ fulfilled check_5d1e7e210deb_41 e :=
  met_iff check_5d1e7e210deb_41 e
example : tests check_5d1e7e210deb_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十四条（节选）　有关部门在审批、核准时应当征求旅游主管部门的意见。
征求职责核对
-/
def check_f9de6045d20c_24 : Rule := ⟨"有关部门在审批、核准时", .procedure, "征求", "旅游主管部门的意见"⟩
theorem rule_f9de6045d20c_24 (e : Evidence) :
    review check_f9de6045d20c_24 e = .met ↔ fulfilled check_f9de6045d20c_24 e :=
  met_iff check_f9de6045d20c_24 e
example : tests check_f9de6045d20c_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当推动智能网联汽车领域国内外交流与合作，
推动职责核对
-/
def check_9b47cd5a9146_15 : Rule := ⟨"市、区县（自治县）人民政府", .promotion, "推动", "智能网联汽车领域国内外交流与合作"⟩
theorem rule_9b47cd5a9146_15 (e : Evidence) :
    review check_9b47cd5a9146_15 e = .met ↔ fulfilled check_9b47cd5a9146_15 e :=
  met_iff check_9b47cd5a9146_15 e
example : tests check_9b47cd5a9146_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十条（节选）　市、区县（自治县）人民政府应当统筹安排财政资金，
统筹职责核对
-/
def check_9b47cd5a9146_40 : Rule := ⟨"市、区县（自治县）人民政府", .coordination, "统筹", "安排财政资金"⟩
theorem rule_9b47cd5a9146_40 (e : Evidence) :
    review check_9b47cd5a9146_40 e = .met ↔ fulfilled check_9b47cd5a9146_40 e :=
  met_iff check_9b47cd5a9146_40 e
example : tests check_9b47cd5a9146_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十一条（节选）　街道办事处、乡镇人民政府、社会团体、村民委员会、居民委员会和各有关单位应当配合司法行政主管部门共同做好违法犯罪未成年人的教育、矫正、挽救工作。
配合职责核对
-/
def check_3319b6f498f7_51 : Rule := ⟨"街道办事处、乡镇人民政府、社会团体、村民委员会、居民委员会和各有关单位", .assistance, "配合", "司法行政主管部门共同做好违法犯罪未成年人的教育、矫正、挽救工作"⟩
theorem rule_3319b6f498f7_51 (e : Evidence) :
    review check_3319b6f498f7_51 e = .met ↔ fulfilled check_3319b6f498f7_51 e :=
  met_iff check_3319b6f498f7_51 e
example : tests check_3319b6f498f7_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十九条（节选）　档案馆应当加强馆藏档案管理，
加强工作力度核对
-/
def check_c2fc4ef72123_19 : Rule := ⟨"档案馆", .strengthen, "加强", "馆藏档案管理"⟩
theorem rule_c2fc4ef72123_19 (e : Evidence) :
    review check_c2fc4ef72123_19 e = .met ↔ fulfilled check_c2fc4ef72123_19 e :=
  met_iff check_c2fc4ef72123_19 e
example : tests check_c2fc4ef72123_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第七条（节选）　各级人民政府和有关部门开展残疾人康复医疗、教育培训、劳动就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查，应当邀请残疾人组织参加。
邀请职责核对
-/
def check_f2bf49c1e2d0_7 : Rule := ⟨"各级人民政府和有关部门开展残疾人康复医疗、教育培训、劳动就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查，", .procedure, "邀请", "残疾人组织参加"⟩
theorem rule_f2bf49c1e2d0_7 (e : Evidence) :
    review check_f2bf49c1e2d0_7 e = .met ↔ fulfilled check_f2bf49c1e2d0_7 e :=
  met_iff check_f2bf49c1e2d0_7 e
example : tests check_f2bf49c1e2d0_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三条（节选）　市、区县（自治县）人民政府应当统筹水路运输工作，
统筹职责核对
-/
def check_fe14586dbbc0_3 : Rule := ⟨"市、区县（自治县）人民政府", .coordination, "统筹", "水路运输工作"⟩
theorem rule_fe14586dbbc0_3 (e : Evidence) :
    review check_fe14586dbbc0_3 e = .met ↔ fulfilled check_fe14586dbbc0_3 e :=
  met_iff check_fe14586dbbc0_3 e
example : tests check_fe14586dbbc0_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十五条（节选）　使用财政资金的测绘地理信息项目，有关部门在批准立项前，应当征求本级规划自然资源主管部门的意见；
征求职责核对
-/
def check_df27ece25c7e_35 : Rule := ⟨"使用财政资金的测绘地理信息项目，有关部门在批准立项前，", .procedure, "征求", "本级规划自然资源主管部门的意见"⟩
theorem rule_df27ece25c7e_35 (e : Evidence) :
    review check_df27ece25c7e_35 e = .met ↔ fulfilled check_df27ece25c7e_35 e :=
  met_iff check_df27ece25c7e_35 e
example : tests check_df27ece25c7e_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十六条（节选）　市、区县（自治县）人民政府应当支持企业自主创新和开发地理信息产品，
支持职责核对
-/
def check_df27ece25c7e_46 : Rule := ⟨"市、区县（自治县）人民政府", .assistance, "支持", "企业自主创新和开发地理信息产品"⟩
theorem rule_df27ece25c7e_46 (e : Evidence) :
    review check_df27ece25c7e_46 e = .met ↔ fulfilled check_df27ece25c7e_46 e :=
  met_iff check_df27ece25c7e_46 e
example : tests check_df27ece25c7e_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十三条（节选）　有关消防行业协会应当加强行业自律管理，
加强工作力度核对
-/
def check_e044c29a15fc_23 : Rule := ⟨"有关消防行业协会", .strengthen, "加强", "行业自律管理"⟩
theorem rule_e044c29a15fc_23 (e : Evidence) :
    review check_e044c29a15fc_23 e = .met ↔ fulfilled check_e044c29a15fc_23 e :=
  met_iff check_e044c29a15fc_23 e
example : tests check_e044c29a15fc_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二十五条（节选）　建设桥梁、水底隧道、水电站等可能影响港口水文条件变化的工程项目，负责审批该项目的部门在审批前应当征求港航管理机构的意见。
征求职责核对
-/
def check_cc0e1a55e400_25 : Rule := ⟨"建设桥梁、水底隧道、水电站等可能影响港口水文条件变化的工程项目，负责审批该项目的部门在审批前", .procedure, "征求", "港航管理机构的意见"⟩
theorem rule_cc0e1a55e400_25 (e : Evidence) :
    review check_cc0e1a55e400_25 e = .met ↔ fulfilled check_cc0e1a55e400_25 e :=
  met_iff check_cc0e1a55e400_25 e
example : tests check_cc0e1a55e400_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第八条（节选）　各级人民政府及其有关部门、新闻媒体应当组织开展湿地保护宣传教育，
组织开展职责核对
-/
def check_9640681e89ec_8 : Rule := ⟨"各级人民政府及其有关部门、新闻媒体", .combined, "组织开展", "湿地保护宣传教育"⟩
theorem rule_9640681e89ec_8 (e : Evidence) :
    review check_9640681e89ec_8 e = .met ↔ fulfilled check_9640681e89ec_8 e :=
  met_iff check_9640681e89ec_8 e
example : tests check_9640681e89ec_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三十五条（节选）　血站应当加强对工作人员的业务培训和日常管理，
加强工作力度核对
-/
def check_fb96d22bf72a_35 : Rule := ⟨"血站", .strengthen, "加强", "对工作人员的业务培训和日常管理"⟩
theorem rule_fb96d22bf72a_35 (e : Evidence) :
    review check_fb96d22bf72a_35 e = .met ↔ fulfilled check_fb96d22bf72a_35 e :=
  met_iff check_fb96d22bf72a_35 e
example : tests check_fb96d22bf72a_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十二条（节选）　生态环境、城市管理和住房城乡建设等部门应当督促建设单位和施工单位落实噪声污染防治措施，
督促职责核对
-/
def check_35b3ceb95a12_62 : Rule := ⟨"生态环境、城市管理和住房城乡建设等部门", .procedure, "督促", "建设单位和施工单位落实噪声污染防治措施"⟩
theorem rule_35b3ceb95a12_62 (e : Evidence) :
    review check_35b3ceb95a12_62 e = .met ↔ fulfilled check_35b3ceb95a12_62 e :=
  met_iff check_35b3ceb95a12_62 e
example : tests check_35b3ceb95a12_62 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十条（节选）　生态环境主管部门以及其他有关部门和单位，应当加强生态环境保护法律法规和生态文明知识的宣传，
加强工作力度核对
-/
def check_37dd5b3ab33a_10 : Rule := ⟨"生态环境主管部门以及其他有关部门和单位，", .strengthen, "加强", "生态环境保护法律法规和生态文明知识的宣传"⟩
theorem rule_37dd5b3ab33a_10 (e : Evidence) :
    review check_37dd5b3ab33a_10 e = .met ↔ fulfilled check_37dd5b3ab33a_10 e :=
  met_iff check_37dd5b3ab33a_10 e
example : tests check_37dd5b3ab33a_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十八条（节选）　大型文化体育活动的主办方、承办方应当加强知识产权保护，
加强工作力度核对
-/
def check_cadb0a146849_38 : Rule := ⟨"大型文化体育活动的主办方、承办方", .strengthen, "加强", "知识产权保护"⟩
theorem rule_cadb0a146849_38 (e : Evidence) :
    review check_cadb0a146849_38 e = .met ↔ fulfilled check_cadb0a146849_38 e :=
  met_iff check_cadb0a146849_38 e
example : tests check_cadb0a146849_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十二条（节选）　新闻媒介应当加强对非法增加企业负担行为的舆论监督。
加强工作力度核对
-/
def check_e2af3ded93f5_22 : Rule := ⟨"新闻媒介", .strengthen, "加强", "对非法增加企业负担行为的舆论监督"⟩
theorem rule_e2af3ded93f5_22 (e : Evidence) :
    review check_e2af3ded93f5_22 e = .met ↔ fulfilled check_e2af3ded93f5_22 e :=
  met_iff check_e2af3ded93f5_22 e
example : tests check_e2af3ded93f5_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十三条（节选）　统计调查对象应当支持统计工作人员定期参加统计专业培训和职业道德教育。
支持职责核对
-/
def check_842985b7e795_33 : Rule := ⟨"统计调查对象", .assistance, "支持", "统计工作人员定期参加统计专业培训和职业道德教育"⟩
theorem rule_842985b7e795_33 (e : Evidence) :
    review check_842985b7e795_33 e = .met ↔ fulfilled check_842985b7e795_33 e :=
  met_iff check_842985b7e795_33 e
example : tests check_842985b7e795_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四十九条（节选）　市、区县（自治县）人民政府及其有关部门应当支持老龄产业发展，
支持职责核对
-/
def check_829fc067c267_49 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", .assistance, "支持", "老龄产业发展"⟩
theorem rule_829fc067c267_49 (e : Evidence) :
    review check_829fc067c267_49 e = .met ↔ fulfilled check_829fc067c267_49 e :=
  met_iff check_829fc067c267_49 e
example : tests check_829fc067c267_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十八条（节选）　因船舶数量增加、长时间滞留等影响航道畅通和航行安全，需要上游水工程加大下泄流量的，交通主管部门应当会同经济信息、水利部门及时协调处理，
会同职责核对
-/
def check_01b1d183b832_18 : Rule := ⟨"因船舶数量增加、长时间滞留等影响航道畅通和航行安全，需要上游水工程加大下泄流量的，交通主管部门", .coordination, "会同", "经济信息、水利部门及时协调处理"⟩
theorem rule_01b1d183b832_18 (e : Evidence) :
    review check_01b1d183b832_18 e = .met ↔ fulfilled check_01b1d183b832_18 e :=
  met_iff check_01b1d183b832_18 e
example : tests check_01b1d183b832_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第六条（节选）　工会、共青团、妇联、残联、红十字会、计划生育协会等团体应当协助各级人民政府开展艾滋病防治的宣传教育、综合干预、关怀救助等工作。
协助职责核对
-/
def check_bf2be12d91e4_6 : Rule := ⟨"工会、共青团、妇联、残联、红十字会、计划生育协会等团体", .assistance, "协助", "各级人民政府开展艾滋病防治的宣传教育、综合干预、关怀救助等工作"⟩
theorem rule_bf2be12d91e4_6 (e : Evidence) :
    review check_bf2be12d91e4_6 e = .met ↔ fulfilled check_bf2be12d91e4_6 e :=
  met_iff check_bf2be12d91e4_6 e
example : tests check_bf2be12d91e4_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十二条（节选）　本市执行国家对节能技术、节能产品的税收优惠政策，税务机关和有关部门应当加强对相关税收优惠政策的宣传。
加强工作力度核对
-/
def check_e23e4cd68bef_32 : Rule := ⟨"本市执行国家对节能技术、节能产品的税收优惠政策，税务机关和有关部门", .strengthen, "加强", "对相关税收优惠政策的宣传"⟩
theorem rule_e23e4cd68bef_32 (e : Evidence) :
    review check_e23e4cd68bef_32 e = .met ↔ fulfilled check_e23e4cd68bef_32 e :=
  met_iff check_e23e4cd68bef_32 e
example : tests check_e23e4cd68bef_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第七条（节选）　广播、电视、报刊、网站等媒体应当加强见义勇为宣传，
加强工作力度核对
-/
def check_96d0ed89e8f3_7 : Rule := ⟨"广播、电视、报刊、网站等媒体", .strengthen, "加强", "见义勇为宣传"⟩
theorem rule_96d0ed89e8f3_7 (e : Evidence) :
    review check_96d0ed89e8f3_7 e = .met ↔ fulfilled check_96d0ed89e8f3_7 e :=
  met_iff check_96d0ed89e8f3_7 e
example : tests check_96d0ed89e8f3_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十七条（节选）　综合开发收益应当统筹用于轨道交通建设和运营维护，
统筹职责核对
-/
def check_ffbbccced29c_27 : Rule := ⟨"综合开发收益", .coordination, "统筹", "用于轨道交通建设和运营维护"⟩
theorem rule_ffbbccced29c_27 (e : Evidence) :
    review check_ffbbccced29c_27 e = .met ↔ fulfilled check_ffbbccced29c_27 e :=
  met_iff check_ffbbccced29c_27 e
example : tests check_ffbbccced29c_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十五条（节选）　市住房城乡建设主管部门应当加强安全保护区数据管理。
加强工作力度核对
-/
def check_ffbbccced29c_55 : Rule := ⟨"市住房城乡建设主管部门", .strengthen, "加强", "安全保护区数据管理"⟩
theorem rule_ffbbccced29c_55 (e : Evidence) :
    review check_ffbbccced29c_55 e = .met ↔ fulfilled check_ffbbccced29c_55 e :=
  met_iff check_ffbbccced29c_55 e
example : tests check_ffbbccced29c_55 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六条（节选）　道路交通安全管理工作应当加强科学研究，
加强工作力度核对
-/
def check_01e10a361e8c_6 : Rule := ⟨"道路交通安全管理工作", .strengthen, "加强", "科学研究"⟩
theorem rule_01e10a361e8c_6 (e : Evidence) :
    review check_01e10a361e8c_6 e = .met ↔ fulfilled check_01e10a361e8c_6 e :=
  met_iff check_01e10a361e8c_6 e
example : tests check_01e10a361e8c_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十三条（节选）　市、区县（自治县）交通主管部门对所属道路运输机构、交通运输综合行政执法机构，上级道路运输机构、交通运输综合行政执法机构对下级道路运输机构、交通运输综合行政执法机构实施的道路运输管理有关工作，应当加强监督和指导。
加强工作力度核对
-/
def check_054a00526d21_63 : Rule := ⟨"市、区县（自治县）交通主管部门对所属道路运输机构、交通运输综合行政执法机构，上级道路运输机构、交通运输综合行政执法机构对下级道路运输机构、交通运输综合行政执法机构实施的道路运输管理有关工作，", .strengthen, "加强", "监督和指导"⟩
theorem rule_054a00526d21_63 (e : Evidence) :
    review check_054a00526d21_63 e = .met ↔ fulfilled check_054a00526d21_63 e :=
  met_iff check_054a00526d21_63 e
example : tests check_054a00526d21_63 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第九条（节选）　市、区县（自治县）人民政府及有关部门、铁路安全监管部门、铁路建设单位、铁路运输企业等应当加强铁路安全有关法律法规和安全生产知识的宣传教育，
加强工作力度核对
-/
def check_a86ce9b2de09_9 : Rule := ⟨"市、区县（自治县）人民政府及有关部门、铁路安全监管部门、铁路建设单位、铁路运输企业等", .strengthen, "加强", "铁路安全有关法律法规和安全生产知识的宣传教育"⟩
theorem rule_a86ce9b2de09_9 (e : Evidence) :
    review check_a86ce9b2de09_9 e = .met ↔ fulfilled check_a86ce9b2de09_9 e :=
  met_iff check_a86ce9b2de09_9 e
example : tests check_a86ce9b2de09_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四十二条（节选）　铁路沿线区县（自治县）、乡镇人民政府、街道办事处应当会同铁路运输企业建立铁路安全环境治理双段长责任制，
会同职责核对
-/
def check_a86ce9b2de09_42 : Rule := ⟨"铁路沿线区县（自治县）、乡镇人民政府、街道办事处", .coordination, "会同", "铁路运输企业建立铁路安全环境治理双段长责任制"⟩
theorem rule_a86ce9b2de09_42 (e : Evidence) :
    review check_a86ce9b2de09_42 e = .met ↔ fulfilled check_a86ce9b2de09_42 e :=
  met_iff check_a86ce9b2de09_42 e
example : tests check_a86ce9b2de09_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四十七条（节选）　铁路安全管理应当强化相邻省市协同联动，
加强工作力度核对
-/
def check_a86ce9b2de09_47 : Rule := ⟨"铁路安全管理", .strengthen, "强化", "相邻省市协同联动"⟩
theorem rule_a86ce9b2de09_47 (e : Evidence) :
    review check_a86ce9b2de09_47 e = .met ↔ fulfilled check_a86ce9b2de09_47 e :=
  met_iff check_a86ce9b2de09_47 e
example : tests check_a86ce9b2de09_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十一条（节选）　港澳事务、台湾事务、侨务、教育、科技、人力社保等部门应当支持港澳台青年、归国留学青年以技术、成果、项目、资金等到本市投资创业，
支持职责核对
-/
def check_ea51b41c1ea1_21 : Rule := ⟨"港澳事务、台湾事务、侨务、教育、科技、人力社保等部门", .assistance, "支持", "港澳台青年、归国留学青年以技术、成果、项目、资金等到本市投资创业"⟩
theorem rule_ea51b41c1ea1_21 (e : Evidence) :
    review check_ea51b41c1ea1_21 e = .met ↔ fulfilled check_ea51b41c1ea1_21 e :=
  met_iff check_ea51b41c1ea1_21 e
example : tests check_ea51b41c1ea1_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十七条（节选）　对非物质文化遗产代表性项目涉及的建筑物、场所等，文化主管部门应当会同城乡规划主管部门划出保护范围，
会同职责核对
-/
def check_004e049e1fa0_17 : Rule := ⟨"对非物质文化遗产代表性项目涉及的建筑物、场所等，文化主管部门", .coordination, "会同", "城乡规划主管部门划出保护范围"⟩
theorem rule_004e049e1fa0_17 (e : Evidence) :
    review check_004e049e1fa0_17 e = .met ↔ fulfilled check_004e049e1fa0_17 e :=
  met_iff check_004e049e1fa0_17 e
example : tests check_004e049e1fa0_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十五条（节选）　在风景名胜区内采集野生植物，可能对生态和景观造成影响的，有关部门在依法批准前应当征求风景名胜区管理机构意见。
征求职责核对
-/
def check_582f013a7e63_25 : Rule := ⟨"在风景名胜区内采集野生植物，可能对生态和景观造成影响的，有关部门在依法批准前", .procedure, "征求", "风景名胜区管理机构意见"⟩
theorem rule_582f013a7e63_25 (e : Evidence) :
    review check_582f013a7e63_25 e = .met ↔ fulfilled check_582f013a7e63_25 e :=
  met_iff check_582f013a7e63_25 e
example : tests check_582f013a7e63_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第十条（节选）　发展改革、交通运输、商务、口岸物流等部门应当统筹食材生产地、集散地、销售地市场建设，
统筹职责核对
-/
def check_e17ec1af8ed5_10 : Rule := ⟨"发展改革、交通运输、商务、口岸物流等部门", .coordination, "统筹", "食材生产地、集散地、销售地市场建设"⟩
theorem rule_e17ec1af8ed5_10 (e : Evidence) :
    review check_e17ec1af8ed5_10 e = .met ↔ fulfilled check_e17ec1af8ed5_10 e :=
  met_iff check_e17ec1af8ed5_10 e
example : tests check_e17ec1af8ed5_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
