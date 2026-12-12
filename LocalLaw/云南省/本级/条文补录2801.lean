import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十六条（节选）　片区所在地州（市）人民政府对片区建设和发展负有主体责任，应当加强对片区的组织领导，
加强工作力度核对
-/
def check_91637a509686_16 : Rule := ⟨"片区所在地州（市）人民政府对片区建设和发展负有主体责任，", .strengthen, "加强", "对片区的组织领导"⟩
theorem rule_91637a509686_16 (e : Evidence) :
    review check_91637a509686_16 e = .met ↔ fulfilled check_91637a509686_16 e :=
  met_iff check_91637a509686_16 e
example : tests check_91637a509686_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十七条（节选）　自贸试验区应当加强对外投资合作备案核准监管，
加强工作力度核对
-/
def check_91637a509686_27 : Rule := ⟨"自贸试验区", .strengthen, "加强", "对外投资合作备案核准监管"⟩
theorem rule_91637a509686_27 (e : Evidence) :
    review check_91637a509686_27 e = .met ↔ fulfilled check_91637a509686_27 e :=
  met_iff check_91637a509686_27 e
example : tests check_91637a509686_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十二条（节选）　自贸试验区应当加强政务服务标准化、规范化、便利化建设，
加强工作力度核对
-/
def check_91637a509686_52 : Rule := ⟨"自贸试验区", .strengthen, "加强", "政务服务标准化、规范化、便利化建设"⟩
theorem rule_91637a509686_52 (e : Evidence) :
    review check_91637a509686_52 e = .met ↔ fulfilled check_91637a509686_52 e :=
  met_iff check_91637a509686_52 e
example : tests check_91637a509686_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十五条（节选）　自贸试验区应当推进税费服务体系建设，
推进职责核对
-/
def check_91637a509686_55 : Rule := ⟨"自贸试验区", .promotion, "推进", "税费服务体系建设"⟩
theorem rule_91637a509686_55 (e : Evidence) :
    review check_91637a509686_55 e = .met ↔ fulfilled check_91637a509686_55 e :=
  met_iff check_91637a509686_55 e
example : tests check_91637a509686_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十八条（节选）　自贸试验区应当推进涉外法律服务平台建设，
推进职责核对
-/
def check_91637a509686_58 : Rule := ⟨"自贸试验区", .promotion, "推进", "涉外法律服务平台建设"⟩
theorem rule_91637a509686_58 (e : Evidence) :
    review check_91637a509686_58 e = .met ↔ fulfilled check_91637a509686_58 e :=
  met_iff check_91637a509686_58 e
example : tests check_91637a509686_58 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四十三条（节选）　县级以上人民政府应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_c42008274b45_43 : Rule := ⟨"县级以上人民政府", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_c42008274b45_43 (e : Evidence) :
    review check_c42008274b45_43 e = .met ↔ fulfilled check_c42008274b45_43 e :=
  met_iff check_c42008274b45_43 e
example : tests check_c42008274b45_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十条（节选）　人事行政部门应当指导行业组织、中介机构和有关单位对人才需求进行预测和规划。
指导职责核对
-/
def check_f96a3e24ac96_10 : Rule := ⟨"人事行政部门", .assistance, "指导", "行业组织、中介机构和有关单位对人才需求进行预测和规划"⟩
theorem rule_f96a3e24ac96_10 (e : Evidence) :
    review check_f96a3e24ac96_10 e = .met ↔ fulfilled check_f96a3e24ac96_10 e :=
  met_iff check_f96a3e24ac96_10 e
example : tests check_f96a3e24ac96_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_97c3cc85b930_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_97c3cc85b930_23 (e : Evidence) :
    review check_97c3cc85b930_23 e = .met ↔ fulfilled check_97c3cc85b930_23 e :=
  met_iff check_97c3cc85b930_23 e
example : tests check_97c3cc85b930_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十六条（节选）　提案人、有关委员会应当派人听取审议意见。
派员职责核对
-/
def check_97c3cc85b930_36 : Rule := ⟨"提案人、有关委员会", .delegation, "派人", "听取审议意见"⟩
theorem rule_97c3cc85b930_36 (e : Evidence) :
    review check_97c3cc85b930_36 e = .met ↔ fulfilled check_97c3cc85b930_36 e :=
  met_iff check_97c3cc85b930_36 e
example : tests check_97c3cc85b930_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第七十一条（节选）　有关委员会、常务委员会有关工作机构应当加强地方立法宣传工作，
加强工作力度核对
-/
def check_97c3cc85b930_71 : Rule := ⟨"有关委员会、常务委员会有关工作机构", .strengthen, "加强", "地方立法宣传工作"⟩
theorem rule_97c3cc85b930_71 (e : Evidence) :
    review check_97c3cc85b930_71 e = .met ↔ fulfilled check_97c3cc85b930_71 e :=
  met_iff check_97c3cc85b930_71 e
example : tests check_97c3cc85b930_71 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十一条（节选）　省人民代表大会会议举行前，常务委员会应当组织代表进行专题调研、集中视察，
组织职责核对
-/
def check_b8a7c30951b7_11 : Rule := ⟨"省人民代表大会会议举行前，常务委员会", .coordination, "组织", "代表进行专题调研、集中视察"⟩
theorem rule_b8a7c30951b7_11 (e : Evidence) :
    review check_b8a7c30951b7_11 e = .met ↔ fulfilled check_b8a7c30951b7_11 e :=
  met_iff check_b8a7c30951b7_11 e
example : tests check_b8a7c30951b7_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十七条（节选）　企业工会应当组织职工开展合理化建议和技术革新、技术攻关等劳动竞赛活动；
组织职责核对
-/
def check_7f8c9d6542a0_27 : Rule := ⟨"企业工会", .coordination, "组织", "职工开展合理化建议和技术革新、技术攻关等劳动竞赛活动"⟩
theorem rule_7f8c9d6542a0_27 (e : Evidence) :
    review check_7f8c9d6542a0_27 e = .met ↔ fulfilled check_7f8c9d6542a0_27 e :=
  met_iff check_7f8c9d6542a0_27 e
example : tests check_7f8c9d6542a0_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第三条（节选）　用人单位及其从业人员应当参加基本养老保险。
参加职责核对
-/
def check_b22d08aeb300_3 : Rule := ⟨"用人单位及其从业人员", .procedure, "参加", "基本养老保险"⟩
theorem rule_b22d08aeb300_3 (e : Evidence) :
    review check_b22d08aeb300_3 e = .met ↔ fulfilled check_b22d08aeb300_3 e :=
  met_iff check_b22d08aeb300_3 e
example : tests check_b22d08aeb300_3 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十五条（节选）　农业农村、科技、林草等部门应当支持单位和个人创办农业新技术成果试验示范基地，
支持职责核对
-/
def check_063ba18f75c9_15 : Rule := ⟨"农业农村、科技、林草等部门", .assistance, "支持", "单位和个人创办农业新技术成果试验示范基地"⟩
theorem rule_063ba18f75c9_15 (e : Evidence) :
    review check_063ba18f75c9_15 e = .met ↔ fulfilled check_063ba18f75c9_15 e :=
  met_iff check_063ba18f75c9_15 e
example : tests check_063ba18f75c9_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十条（节选）　工会、共青团、妇联、残联、老年人体育协会、农民体育协会等社会团体，应当组织开展多种形式的体育健身活动。
组织开展职责核对
-/
def check_f94b97ff836f_10 : Rule := ⟨"工会、共青团、妇联、残联、老年人体育协会、农民体育协会等社会团体，", .combined, "组织开展", "多种形式的体育健身活动"⟩
theorem rule_f94b97ff836f_10 (e : Evidence) :
    review check_f94b97ff836f_10 e = .met ↔ fulfilled check_f94b97ff836f_10 e :=
  met_iff check_f94b97ff836f_10 e
example : tests check_f94b97ff836f_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十一条（节选）　广播、电视、报刊、网络等公共媒体应当加强对公共图书馆事业发展与服务的宣传，
加强工作力度核对
-/
def check_3da02191aee0_11 : Rule := ⟨"广播、电视、报刊、网络等公共媒体", .strengthen, "加强", "对公共图书馆事业发展与服务的宣传"⟩
theorem rule_3da02191aee0_11 (e : Evidence) :
    review check_3da02191aee0_11 e = .met ↔ fulfilled check_3da02191aee0_11 e :=
  met_iff check_3da02191aee0_11 e
example : tests check_3da02191aee0_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第六条（节选）　负责公路养护的单位、公路经营企业应当加强对公路的养护，
加强工作力度核对
-/
def check_cf49fd4f3a54_6 : Rule := ⟨"负责公路养护的单位、公路经营企业", .strengthen, "加强", "对公路的养护"⟩
theorem rule_cf49fd4f3a54_6 (e : Evidence) :
    review check_cf49fd4f3a54_6 e = .met ↔ fulfilled check_cf49fd4f3a54_6 e :=
  met_iff check_cf49fd4f3a54_6 e
example : tests check_cf49fd4f3a54_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第八条（节选）　县级以上农业行政主管部门，应当加强农业环境保护监测工作，
加强工作力度核对
-/
def check_5daa6db1bd0f_8 : Rule := ⟨"县级以上农业行政主管部门，", .strengthen, "加强", "农业环境保护监测工作"⟩
theorem rule_5daa6db1bd0f_8 (e : Evidence) :
    review check_5daa6db1bd0f_8 e = .met ↔ fulfilled check_5daa6db1bd0f_8 e :=
  met_iff check_5daa6db1bd0f_8 e
example : tests check_5daa6db1bd0f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第六十一条（节选）　检察机关、负有生态环境保护监督管理职责的部门及其他机关、社会组织、企业事业单位应当支持符合法定条件的社会组织对污染环境、破坏生态，
支持职责核对
-/
def check_289c28b8adbc_61 : Rule := ⟨"检察机关、负有生态环境保护监督管理职责的部门及其他机关、社会组织、企业事业单位", .assistance, "支持", "符合法定条件的社会组织对污染环境、破坏生态"⟩
theorem rule_289c28b8adbc_61 (e : Evidence) :
    review check_289c28b8adbc_61 e = .met ↔ fulfilled check_289c28b8adbc_61 e :=
  met_iff check_289c28b8adbc_61 e
example : tests check_289c28b8adbc_61 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十条（节选）　街道办事处、有关派出机构召开关系人民群众切身利益、社区建设管理、基层治理等重要会议时，应当邀请人大街道工委负责人参加，
邀请职责核对
-/
def check_e59ace26e153_10 : Rule := ⟨"街道办事处、有关派出机构召开关系人民群众切身利益、社区建设管理、基层治理等重要会议时，", .procedure, "邀请", "人大街道工委负责人参加"⟩
theorem rule_e59ace26e153_10 (e : Evidence) :
    review check_e59ace26e153_10 e = .met ↔ fulfilled check_e59ace26e153_10 e :=
  met_iff check_e59ace26e153_10 e
example : tests check_e59ace26e153_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十七条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_e59ace26e153_17 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_e59ace26e153_17 (e : Evidence) :
    review check_e59ace26e153_17 e = .met ↔ fulfilled check_e59ace26e153_17 e :=
  met_iff check_e59ace26e153_17 e
example : tests check_e59ace26e153_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第五条（节选）　省人民政府口岸主管部门应当协同口岸查验机构和有关部门健全联合宣传推介机制，
协同职责核对
-/
def check_0d599cdc0152_5 : Rule := ⟨"省人民政府口岸主管部门", .coordination, "协同", "口岸查验机构和有关部门健全联合宣传推介机制"⟩
theorem rule_0d599cdc0152_5 (e : Evidence) :
    review check_0d599cdc0152_5 e = .met ↔ fulfilled check_0d599cdc0152_5 e :=
  met_iff check_0d599cdc0152_5 e
example : tests check_0d599cdc0152_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第二十九条（节选）　省人民政府口岸主管部门应当协调配合口岸查验机构创新区域通关监管模式，
协调职责核对
-/
def check_0d599cdc0152_29 : Rule := ⟨"省人民政府口岸主管部门", .coordination, "协调", "配合口岸查验机构创新区域通关监管模式"⟩
theorem rule_0d599cdc0152_29 (e : Evidence) :
    review check_0d599cdc0152_29 e = .met ↔ fulfilled check_0d599cdc0152_29 e :=
  met_iff check_0d599cdc0152_29 e
example : tests check_0d599cdc0152_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十二条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_82e591382a37_32 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_82e591382a37_32 (e : Evidence) :
    review check_82e591382a37_32 e = .met ↔ fulfilled check_82e591382a37_32 e :=
  met_iff check_82e591382a37_32 e
example : tests check_82e591382a37_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十五条（节选）　未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门应当会同生态环境、自然资源主管部门进行土壤污染状况调查，
会同职责核对
-/
def check_ab2f3d2a2ddd_35 : Rule := ⟨"未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门", .coordination, "会同", "生态环境、自然资源主管部门进行土壤污染状况调查"⟩
theorem rule_ab2f3d2a2ddd_35 (e : Evidence) :
    review check_ab2f3d2a2ddd_35 e = .met ↔ fulfilled check_ab2f3d2a2ddd_35 e :=
  met_iff check_ab2f3d2a2ddd_35 e
example : tests check_ab2f3d2a2ddd_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十条（节选）　编纂地方志应当加强调查研究，
加强工作力度核对
-/
def check_d100e2576239_10 : Rule := ⟨"编纂地方志", .strengthen, "加强", "调查研究"⟩
theorem rule_d100e2576239_10 (e : Evidence) :
    review check_d100e2576239_10 e = .met ↔ fulfilled check_d100e2576239_10 e :=
  met_iff check_d100e2576239_10 e
example : tests check_d100e2576239_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三十条（节选）　社会团体、企业事业单位、其他组织和个人应当配合有关部门营造良好的外来投资环境。
配合职责核对
-/
def check_29ddc9b31494_30 : Rule := ⟨"社会团体、企业事业单位、其他组织和个人", .assistance, "配合", "有关部门营造良好的外来投资环境"⟩
theorem rule_29ddc9b31494_30 (e : Evidence) :
    review check_29ddc9b31494_30 e = .met ↔ fulfilled check_29ddc9b31494_30 e :=
  met_iff check_29ddc9b31494_30 e
example : tests check_29ddc9b31494_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第八条（节选）　用人单位按照当年本单位应当参加失业保险职工的工资总额的2％缴纳失业保险费，
参加职责核对
-/
def check_5613db692789_8 : Rule := ⟨"用人单位按照当年本单位", .procedure, "参加", "失业保险职工的工资总额的2％缴纳失业保险费"⟩
theorem rule_5613db692789_8 (e : Evidence) :
    review check_5613db692789_8 e = .met ↔ fulfilled check_5613db692789_8 e :=
  met_iff check_5613db692789_8 e
example : tests check_5613db692789_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当鼓励支持安全生产科学技术研究和创新，
鼓励职责核对
-/
def check_2f23ad7f1a9c_11 : Rule := ⟨"县级以上人民政府及其有关部门", .promotion, "鼓励", "支持安全生产科学技术研究和创新"⟩
theorem rule_2f23ad7f1a9c_11 (e : Evidence) :
    review check_2f23ad7f1a9c_11 e = .met ↔ fulfilled check_2f23ad7f1a9c_11 e :=
  met_iff check_2f23ad7f1a9c_11 e
example : tests check_2f23ad7f1a9c_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二十四条（节选）　省人民政府和民族自治地方人民政府及有关部门，应当组织做好民族文字义务教育教材的翻译、出版工作。
组织职责核对
-/
def check_e8176409a317_24 : Rule := ⟨"省人民政府和民族自治地方人民政府及有关部门，", .coordination, "组织", "做好民族文字义务教育教材的翻译、出版工作"⟩
theorem rule_e8176409a317_24 (e : Evidence) :
    review check_e8176409a317_24 e = .met ↔ fulfilled check_e8176409a317_24 e :=
  met_iff check_e8176409a317_24 e
example : tests check_e8176409a317_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十八条（节选）　乡、民族乡、镇的人民代表大会代表应当参加上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训。
参加职责核对
-/
def check_45c62a798ac7_38 : Rule := ⟨"乡、民族乡、镇的人民代表大会代表", .procedure, "参加", "上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训"⟩
theorem rule_45c62a798ac7_38 (e : Evidence) :
    review check_45c62a798ac7_38 e = .met ↔ fulfilled check_45c62a798ac7_38 e :=
  met_iff check_45c62a798ac7_38 e
example : tests check_45c62a798ac7_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十四条（节选）　县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当加强对本级人民代表大会代表的履职管理和监督，
加强工作力度核对
-/
def check_45c62a798ac7_44 : Rule := ⟨"县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .strengthen, "加强", "对本级人民代表大会代表的履职管理和监督"⟩
theorem rule_45c62a798ac7_44 (e : Evidence) :
    review check_45c62a798ac7_44 e = .met ↔ fulfilled check_45c62a798ac7_44 e :=
  met_iff check_45c62a798ac7_44 e
example : tests check_45c62a798ac7_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十四条（节选）　各级妇女联合会应当配合有关部门建立妇女人才库、培养和选拔妇女人才。
配合职责核对
-/
def check_8db231baf677_14 : Rule := ⟨"各级妇女联合会", .assistance, "配合", "有关部门建立妇女人才库、培养和选拔妇女人才"⟩
theorem rule_8db231baf677_14 (e : Evidence) :
    review check_8db231baf677_14 e = .met ↔ fulfilled check_8db231baf677_14 e :=
  met_iff check_8db231baf677_14 e
example : tests check_8db231baf677_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十六条（节选）　地方总工会、产业工会应当指导基层工会做好劳动争议调解工作。
指导职责核对
-/
def check_422f3b11db0d_16 : Rule := ⟨"地方总工会、产业工会", .assistance, "指导", "基层工会做好劳动争议调解工作"⟩
theorem rule_422f3b11db0d_16 (e : Evidence) :
    review check_422f3b11db0d_16 e = .met ↔ fulfilled check_422f3b11db0d_16 e :=
  met_iff check_422f3b11db0d_16 e
example : tests check_422f3b11db0d_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第七条（节选）　各级国家机关在研究有关民族自治地方经济、社会等重大问题时应当听取本级民族工作部门的意见。
听取职责核对
-/
def check_f6470282491c_7 : Rule := ⟨"各级国家机关在研究有关民族自治地方经济、社会等重大问题时", .procedure, "听取", "本级民族工作部门的意见"⟩
theorem rule_f6470282491c_7 (e : Evidence) :
    review check_f6470282491c_7 e = .met ↔ fulfilled check_f6470282491c_7 e :=
  met_iff check_f6470282491c_7 e
example : tests check_f6470282491c_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二十一条（节选）　上级人民政府及其有关行政部门应当加大对民族自治地方的扶贫开发力度，
加强工作力度核对
-/
def check_f6470282491c_21 : Rule := ⟨"上级人民政府及其有关行政部门", .strengthen, "加大", "对民族自治地方的扶贫开发力度"⟩
theorem rule_f6470282491c_21 (e : Evidence) :
    review check_f6470282491c_21 e = .met ↔ fulfilled check_f6470282491c_21 e :=
  met_iff check_f6470282491c_21 e
example : tests check_f6470282491c_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第三十二条（节选）　省教育、民族等行政部门应当加大对省属民族中小学、省属民族中学、省属民族大中专院校的资金投入；
加强工作力度核对
-/
def check_f6470282491c_32 : Rule := ⟨"省教育、民族等行政部门", .strengthen, "加大", "对省属民族中小学、省属民族中学、省属民族大中专院校的资金投入"⟩
theorem rule_f6470282491c_32 (e : Evidence) :
    review check_f6470282491c_32 e = .met ↔ fulfilled check_f6470282491c_32 e :=
  met_iff check_f6470282491c_32 e
example : tests check_f6470282491c_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第三十三条（节选）　省教育、民族等行政部门应当组织发达地区各级各类学校对口支援民族自治地方的学校。
组织职责核对
-/
def check_f6470282491c_33 : Rule := ⟨"省教育、民族等行政部门", .coordination, "组织", "发达地区各级各类学校对口支援民族自治地方的学校"⟩
theorem rule_f6470282491c_33 (e : Evidence) :
    review check_f6470282491c_33 e = .met ↔ fulfilled check_f6470282491c_33 e :=
  met_iff check_f6470282491c_33 e
example : tests check_f6470282491c_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十七条（节选）　各级国家机关应当督促检查《中华人民共和国民族区域自治法》和本办法的执行情况。
督促职责核对
-/
def check_f6470282491c_47 : Rule := ⟨"各级国家机关", .procedure, "督促", "检查《中华人民共和国民族区域自治法》和本办法的执行情况"⟩
theorem rule_f6470282491c_47 (e : Evidence) :
    review check_f6470282491c_47 e = .met ↔ fulfilled check_f6470282491c_47 e :=
  met_iff check_f6470282491c_47 e
example : tests check_f6470282491c_47 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十二条（节选）　以木材为主要生活燃料的地区，当地人民政府及其有关主管部门应当组织营造薪炭林，
组织职责核对
-/
def check_0ce113956418_12 : Rule := ⟨"以木材为主要生活燃料的地区，当地人民政府及其有关主管部门", .coordination, "组织", "营造薪炭林"⟩
theorem rule_0ce113956418_12 (e : Evidence) :
    review check_0ce113956418_12 e = .met ↔ fulfilled check_0ce113956418_12 e :=
  met_iff check_0ce113956418_12 e
example : tests check_0ce113956418_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十六条（节选）　水量分配和紧急调水应当统筹考虑经济社会需求、水资源的可持续利用和水质保护。
统筹职责核对
-/
def check_69744c08ff10_26 : Rule := ⟨"水量分配和紧急调水", .coordination, "统筹", "考虑经济社会需求、水资源的可持续利用和水质保护"⟩
theorem rule_69744c08ff10_26 (e : Evidence) :
    review check_69744c08ff10_26 e = .met ↔ fulfilled check_69744c08ff10_26 e :=
  met_iff check_69744c08ff10_26 e
example : tests check_69744c08ff10_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第三条（节选）　少数民族教育应当统筹规划、因地制宜、分类指导、重点扶持。
统筹职责核对
-/
def check_e0f5dbee46f3_3 : Rule := ⟨"少数民族教育", .coordination, "统筹", "规划、因地制宜、分类指导、重点扶持"⟩
theorem rule_e0f5dbee46f3_3 (e : Evidence) :
    review check_e0f5dbee46f3_3 e = .met ↔ fulfilled check_e0f5dbee46f3_3 e :=
  met_iff check_e0f5dbee46f3_3 e
example : tests check_e0f5dbee46f3_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第七条（节选）　各级人民政府及其建设、地震等部门在建设工程抗震设防管理工作中，应当强化责任意识，
加强工作力度核对
-/
def check_6f45621a6835_7 : Rule := ⟨"各级人民政府及其建设、地震等部门在建设工程抗震设防管理工作中，", .strengthen, "强化", "责任意识"⟩
theorem rule_6f45621a6835_7 (e : Evidence) :
    review check_6f45621a6835_7 e = .met ↔ fulfilled check_6f45621a6835_7 e :=
  met_iff check_6f45621a6835_7 e
example : tests check_6f45621a6835_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十七条（节选）　招标单位应当邀请上级主管部门、投标单位和有关单位参加开标，
邀请职责核对
-/
def check_573adf6dec53_17 : Rule := ⟨"招标单位", .procedure, "邀请", "上级主管部门、投标单位和有关单位参加开标"⟩
theorem rule_573adf6dec53_17 (e : Evidence) :
    review check_573adf6dec53_17 e = .met ↔ fulfilled check_573adf6dec53_17 e :=
  met_iff check_573adf6dec53_17 e
example : tests check_573adf6dec53_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十条（节选）　勘察、设计单位应当参加图纸会审和进行技术交底；
参加职责核对
-/
def check_4b13c7f8c6f2_20 : Rule := ⟨"勘察、设计单位", .procedure, "参加", "图纸会审和进行技术交底"⟩
theorem rule_4b13c7f8c6f2_20 (e : Evidence) :
    review check_4b13c7f8c6f2_20 e = .met ↔ fulfilled check_4b13c7f8c6f2_20 e :=
  met_iff check_4b13c7f8c6f2_20 e
example : tests check_4b13c7f8c6f2_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十七条（节选）　玉溪市、有关县级人民政府应当推进农村卫生户厕建设，
推进职责核对
-/
def check_825220ef7a38_37 : Rule := ⟨"玉溪市、有关县级人民政府", .promotion, "推进", "农村卫生户厕建设"⟩
theorem rule_825220ef7a38_37 (e : Evidence) :
    review check_825220ef7a38_37 e = .met ↔ fulfilled check_825220ef7a38_37 e :=
  met_iff check_825220ef7a38_37 e
example : tests check_825220ef7a38_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十一条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_825220ef7a38_61 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_825220ef7a38_61 (e : Evidence) :
    review check_825220ef7a38_61 e = .met ↔ fulfilled check_825220ef7a38_61 e :=
  met_iff check_825220ef7a38_61 e
example : tests check_825220ef7a38_61 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第五条（节选）　乡（镇）人民政府应当协助有关部门做好散装水泥的发展和应用工作。
协助职责核对
-/
def check_8d5c6e2b6953_5 : Rule := ⟨"乡（镇）人民政府", .assistance, "协助", "有关部门做好散装水泥的发展和应用工作"⟩
theorem rule_8d5c6e2b6953_5 (e : Evidence) :
    review check_8d5c6e2b6953_5 e = .met ↔ fulfilled check_8d5c6e2b6953_5 e :=
  met_iff check_8d5c6e2b6953_5 e
example : tests check_8d5c6e2b6953_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十七条（节选）　规划行政主管部门在制定城市规划时，应当征求无线电管理机构的意见，
征求职责核对
-/
def check_aeea00442006_17 : Rule := ⟨"规划行政主管部门在制定城市规划时，", .procedure, "征求", "无线电管理机构的意见"⟩
theorem rule_aeea00442006_17 (e : Evidence) :
    review check_aeea00442006_17 e = .met ↔ fulfilled check_aeea00442006_17 e :=
  met_iff check_aeea00442006_17 e
example : tests check_aeea00442006_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十五条（节选）　玉溪市人民政府、江川区人民政府应当推进星云湖流域农村卫生户厕建设，
推进职责核对
-/
def check_ca9129c41251_35 : Rule := ⟨"玉溪市人民政府、江川区人民政府", .promotion, "推进", "星云湖流域农村卫生户厕建设"⟩
theorem rule_ca9129c41251_35 (e : Evidence) :
    review check_ca9129c41251_35 e = .met ↔ fulfilled check_ca9129c41251_35 e :=
  met_iff check_ca9129c41251_35 e
example : tests check_ca9129c41251_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五十二条（节选）　玉溪市人民政府、江川区人民政府及其有关部门应当协同推进星云湖流域乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_ca9129c41251_52 : Rule := ⟨"玉溪市人民政府、江川区人民政府及其有关部门", .coordination, "协同", "推进星云湖流域乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_ca9129c41251_52 (e : Evidence) :
    review check_ca9129c41251_52 e = .met ↔ fulfilled check_ca9129c41251_52 e :=
  met_iff check_ca9129c41251_52 e
example : tests check_ca9129c41251_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十三条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_ca9129c41251_63 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_ca9129c41251_63 (e : Evidence) :
    review check_ca9129c41251_63 e = .met ↔ fulfilled check_ca9129c41251_63 e :=
  met_iff check_ca9129c41251_63 e
example : tests check_ca9129c41251_63 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十一条（节选）　拟定地方性法规、自治条例、单行条例、规章及其他文件，涉及机构编制事宜的，应当征求同级机构编制管理机关的意见。
征求职责核对
-/
def check_9e3bf129cc3b_41 : Rule := ⟨"拟定地方性法规、自治条例、单行条例、规章及其他文件，涉及机构编制事宜的，", .procedure, "征求", "同级机构编制管理机关的意见"⟩
theorem rule_9e3bf129cc3b_41 (e : Evidence) :
    review check_9e3bf129cc3b_41 e = .met ↔ fulfilled check_9e3bf129cc3b_41 e :=
  met_iff check_9e3bf129cc3b_41 e
example : tests check_9e3bf129cc3b_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十九条（节选）　玉溪市、通海县人民政府应当推进农村卫生户厕建设，
推进职责核对
-/
def check_3987c82b6028_39 : Rule := ⟨"玉溪市、通海县人民政府", .promotion, "推进", "农村卫生户厕建设"⟩
theorem rule_3987c82b6028_39 (e : Evidence) :
    review check_3987c82b6028_39 e = .met ↔ fulfilled check_3987c82b6028_39 e :=
  met_iff check_3987c82b6028_39 e
example : tests check_3987c82b6028_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十二条（节选）　玉溪市、通海县人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_3987c82b6028_52 : Rule := ⟨"玉溪市、通海县人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_3987c82b6028_52 (e : Evidence) :
    review check_3987c82b6028_52 e = .met ↔ fulfilled check_3987c82b6028_52 e :=
  met_iff check_3987c82b6028_52 e
example : tests check_3987c82b6028_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十一条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_3987c82b6028_61 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_3987c82b6028_61 (e : Evidence) :
    review check_3987c82b6028_61 e = .met ↔ fulfilled check_3987c82b6028_61 e :=
  met_iff check_3987c82b6028_61 e
example : tests check_3987c82b6028_61 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十六条（节选）　机关和经法律法规授权的具有管理公共事务职能的组织，以及公共服务运营单位应当加强公共数据电子文件归档管理，
加强工作力度核对
-/
def check_771023c484ae_46 : Rule := ⟨"机关和经法律法规授权的具有管理公共事务职能的组织，以及公共服务运营单位", .strengthen, "加强", "公共数据电子文件归档管理"⟩
theorem rule_771023c484ae_46 (e : Evidence) :
    review check_771023c484ae_46 e = .met ↔ fulfilled check_771023c484ae_46 e :=
  met_iff check_771023c484ae_46 e
example : tests check_771023c484ae_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十六条（节选）　县以上财政部门应当加大对民族乡财政转移支付的力度，
加强工作力度核对
-/
def check_31b103bfedbe_16 : Rule := ⟨"县以上财政部门", .strengthen, "加大", "对民族乡财政转移支付的力度"⟩
theorem rule_31b103bfedbe_16 (e : Evidence) :
    review check_31b103bfedbe_16 e = .met ↔ fulfilled check_31b103bfedbe_16 e :=
  met_iff check_31b103bfedbe_16 e
example : tests check_31b103bfedbe_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十一条（节选）　国家工作人员、企业事业单位经营管理人员应当参加统一组织的法律知识考试。
参加职责核对
-/
def check_1b19e59470e3_21 : Rule := ⟨"国家工作人员、企业事业单位经营管理人员", .procedure, "参加", "统一组织的法律知识考试"⟩
theorem rule_1b19e59470e3_21 (e : Evidence) :
    review check_1b19e59470e3_21 e = .met ↔ fulfilled check_1b19e59470e3_21 e :=
  met_iff check_1b19e59470e3_21 e
example : tests check_1b19e59470e3_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三条（节选）　泸沽湖的保护和管理应当统筹兼顾当地民族传统文化、风俗习惯和传统村落建筑、风貌等的保护。
统筹职责核对
-/
def check_73344a18beca_3 : Rule := ⟨"泸沽湖的保护和管理", .coordination, "统筹", "兼顾当地民族传统文化、风俗习惯和传统村落建筑、风貌等的保护"⟩
theorem rule_73344a18beca_3 (e : Evidence) :
    review check_73344a18beca_3 e = .met ↔ fulfilled check_73344a18beca_3 e :=
  met_iff check_73344a18beca_3 e
example : tests check_73344a18beca_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十八条（节选）　市、县人民政府应当推进农村卫生户厕建设，
推进职责核对
-/
def check_73344a18beca_38 : Rule := ⟨"市、县人民政府", .promotion, "推进", "农村卫生户厕建设"⟩
theorem rule_73344a18beca_38 (e : Evidence) :
    review check_73344a18beca_38 e = .met ↔ fulfilled check_73344a18beca_38 e :=
  met_iff check_73344a18beca_38 e
example : tests check_73344a18beca_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十九条（节选）　市、县人民政府自然资源主管部门应当会同生态环境、农业农村、水行政、林草等部门以及泸沽湖管理机构定期组织泸沽湖流域土地、矿产、水流、森林、湿地等自然资源状况调查，
会同职责核对
-/
def check_73344a18beca_39 : Rule := ⟨"市、县人民政府自然资源主管部门", .coordination, "会同", "生态环境、农业农村、水行政、林草等部门以及泸沽湖管理机构定期组织泸沽湖流域土地、矿产、水流、森林、湿地等自然资源状况调查"⟩
theorem rule_73344a18beca_39 (e : Evidence) :
    review check_73344a18beca_39 e = .met ↔ fulfilled check_73344a18beca_39 e :=
  met_iff check_73344a18beca_39 e
example : tests check_73344a18beca_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十六条（节选）　市、县人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_73344a18beca_46 : Rule := ⟨"市、县人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_73344a18beca_46 (e : Evidence) :
    review check_73344a18beca_46 e = .met ↔ fulfilled check_73344a18beca_46 e :=
  met_iff check_73344a18beca_46 e
example : tests check_73344a18beca_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十七条（节选）　市、县人民政府应当统筹推进减污降碳协同增效，
统筹推进职责核对
-/
def check_73344a18beca_47 : Rule := ⟨"市、县人民政府", .combined, "统筹推进", "减污降碳协同增效"⟩
theorem rule_73344a18beca_47 (e : Evidence) :
    review check_73344a18beca_47 e = .met ↔ fulfilled check_73344a18beca_47 e :=
  met_iff check_73344a18beca_47 e
example : tests check_73344a18beca_47 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十七条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_73344a18beca_57 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_73344a18beca_57 (e : Evidence) :
    review check_73344a18beca_57 e = .met ↔ fulfilled check_73344a18beca_57 e :=
  met_iff check_73344a18beca_57 e
example : tests check_73344a18beca_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十七条（节选）　县级以上人民政府及其测绘地理信息主管部门和其他有关部门，应当加强数字区域地理空间信息框架的建设和管理，
加强工作力度核对
-/
def check_b472300564e1_37 : Rule := ⟨"县级以上人民政府及其测绘地理信息主管部门和其他有关部门，", .strengthen, "加强", "数字区域地理空间信息框架的建设和管理"⟩
theorem rule_b472300564e1_37 (e : Evidence) :
    review check_b472300564e1_37 e = .met ↔ fulfilled check_b472300564e1_37 e :=
  met_iff check_b472300564e1_37 e
example : tests check_b472300564e1_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第十九条（节选）　滇池保护规划应当统筹水资源保护、水环境治理、水生态修复，
统筹职责核对
-/
def check_d6c95ee6fdca_19 : Rule := ⟨"滇池保护规划", .coordination, "统筹", "水资源保护、水环境治理、水生态修复"⟩
theorem rule_d6c95ee6fdca_19 (e : Evidence) :
    review check_d6c95ee6fdca_19 e = .met ↔ fulfilled check_d6c95ee6fdca_19 e :=
  met_iff check_d6c95ee6fdca_19 e
example : tests check_d6c95ee6fdca_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十一条（节选）　在生态保护核心区从事科研、考古、影视拍摄工作和水上水下活动的，有关行业主管部门，应当征求昆明市滇池管理部门意见，
征求职责核对
-/
def check_d6c95ee6fdca_31 : Rule := ⟨"在生态保护核心区从事科研、考古、影视拍摄工作和水上水下活动的，有关行业主管部门，", .procedure, "征求", "昆明市滇池管理部门意见"⟩
theorem rule_d6c95ee6fdca_31 (e : Evidence) :
    review check_d6c95ee6fdca_31 e = .met ↔ fulfilled check_d6c95ee6fdca_31 e :=
  met_iff check_d6c95ee6fdca_31 e
example : tests check_d6c95ee6fdca_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十二条（节选）　昆明市人民政府、有关县级人民政府应当推动农村厕所改造，
推动职责核对
-/
def check_d6c95ee6fdca_42 : Rule := ⟨"昆明市人民政府、有关县级人民政府", .promotion, "推动", "农村厕所改造"⟩
theorem rule_d6c95ee6fdca_42 (e : Evidence) :
    review check_d6c95ee6fdca_42 e = .met ↔ fulfilled check_d6c95ee6fdca_42 e :=
  met_iff check_d6c95ee6fdca_42 e
example : tests check_d6c95ee6fdca_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十二条（节选）　昆明市人民政府、有关县级人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_d6c95ee6fdca_62 : Rule := ⟨"昆明市人民政府、有关县级人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_d6c95ee6fdca_62 (e : Evidence) :
    review check_d6c95ee6fdca_62 e = .met ↔ fulfilled check_d6c95ee6fdca_62 e :=
  met_iff check_d6c95ee6fdca_62 e
example : tests check_d6c95ee6fdca_62 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十四条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_d6c95ee6fdca_74 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_d6c95ee6fdca_74 (e : Evidence) :
    review check_d6c95ee6fdca_74 e = .met ↔ fulfilled check_d6c95ee6fdca_74 e :=
  met_iff check_d6c95ee6fdca_74 e
example : tests check_d6c95ee6fdca_74 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第九条（节选）　有关行政管理部门在审批项目时，涉及保护范围内土地、矿藏、森林、野生动植物、水、旅游等资源的，应当征求澄江化石地管理机构意见。
征求职责核对
-/
def check_f3783eef4937_9 : Rule := ⟨"有关行政管理部门在审批项目时，涉及保护范围内土地、矿藏、森林、野生动植物、水、旅游等资源的，", .procedure, "征求", "澄江化石地管理机构意见"⟩
theorem rule_f3783eef4937_9 (e : Evidence) :
    review check_f3783eef4937_9 e = .met ↔ fulfilled check_f3783eef4937_9 e :=
  met_iff check_f3783eef4937_9 e
example : tests check_f3783eef4937_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第十二条（节选）　新建、改建房屋建设工程，建设单位应当会同燃气经营企业确定包括燃气供应方式、配套设施建设安排等内容的燃气供应方案。
会同职责核对
-/
def check_945afbc0a546_12 : Rule := ⟨"新建、改建房屋建设工程，建设单位", .coordination, "会同", "燃气经营企业确定包括燃气供应方式、配套设施建设安排等内容的燃气供应方案"⟩
theorem rule_945afbc0a546_12 (e : Evidence) :
    review check_945afbc0a546_12 e = .met ↔ fulfilled check_945afbc0a546_12 e :=
  met_iff check_945afbc0a546_12 e
example : tests check_945afbc0a546_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第五十五条（节选）　县级以上人民政府应当推动园区绿色低碳循环发展，
推动职责核对
-/
def check_7c44ac69deaa_55 : Rule := ⟨"县级以上人民政府", .promotion, "推动", "园区绿色低碳循环发展"⟩
theorem rule_7c44ac69deaa_55 (e : Evidence) :
    review check_7c44ac69deaa_55 e = .met ↔ fulfilled check_7c44ac69deaa_55 e :=
  met_iff check_7c44ac69deaa_55 e
example : tests check_7c44ac69deaa_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十四条（节选）　各级人民政府生态环境主管部门和其他负有生态环境监督管理职责的部门，应当加大生态环境信息的公开力度，
加强工作力度核对
-/
def check_7c44ac69deaa_64 : Rule := ⟨"各级人民政府生态环境主管部门和其他负有生态环境监督管理职责的部门，", .strengthen, "加大", "生态环境信息的公开力度"⟩
theorem rule_7c44ac69deaa_64 (e : Evidence) :
    review check_7c44ac69deaa_64 e = .met ↔ fulfilled check_7c44ac69deaa_64 e :=
  met_iff check_7c44ac69deaa_64 e
example : tests check_7c44ac69deaa_64 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十二条（节选）　州（市）、县（市、区）、乡镇（街道）、村（社区）应当加强矛盾纠纷多元化解综合性服务平台建设，
加强工作力度核对
-/
def check_107e7062defb_42 : Rule := ⟨"州（市）、县（市、区）、乡镇（街道）、村（社区）", .strengthen, "加强", "矛盾纠纷多元化解综合性服务平台建设"⟩
theorem rule_107e7062defb_42 (e : Evidence) :
    review check_107e7062defb_42 e = .met ↔ fulfilled check_107e7062defb_42 e :=
  met_iff check_107e7062defb_42 e
example : tests check_107e7062defb_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第五条（节选）　勘查、开采矿产资源应当加强地质环境保护、地质灾害防治、水土保持、土地复垦和矿山安全工作。
加强工作力度核对
-/
def check_6f9021159113_5 : Rule := ⟨"勘查、开采矿产资源", .strengthen, "加强", "地质环境保护、地质灾害防治、水土保持、土地复垦和矿山安全工作"⟩
theorem rule_6f9021159113_5 (e : Evidence) :
    review check_6f9021159113_5 e = .met ↔ fulfilled check_6f9021159113_5 e :=
  met_iff check_6f9021159113_5 e
example : tests check_6f9021159113_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十条（节选）　地方税务机关在征收税费过程中发现应当参加社会保险而未参加的缴费单位和缴费个人，
参加职责核对
-/
def check_86cf78450574_20 : Rule := ⟨"地方税务机关在征收税费过程中发现", .procedure, "参加", "社会保险而未参加的缴费单位和缴费个人"⟩
theorem rule_86cf78450574_20 (e : Evidence) :
    review check_86cf78450574_20 e = .met ↔ fulfilled check_86cf78450574_20 e :=
  met_iff check_86cf78450574_20 e
example : tests check_86cf78450574_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十七条（节选）　编制地方失信惩戒措施补充清单，应当征求有关部门、单位和相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众意见。
征求职责核对
-/
def check_646339c1cae0_27 : Rule := ⟨"编制地方失信惩戒措施补充清单，", .procedure, "征求", "有关部门、单位和相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众意见"⟩
theorem rule_646339c1cae0_27 (e : Evidence) :
    review check_646339c1cae0_27 e = .met ↔ fulfilled check_646339c1cae0_27 e :=
  met_iff check_646339c1cae0_27 e
example : tests check_646339c1cae0_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十七条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织以及行业协会、商会等组织，应当加强诚信宣传教育，
加强工作力度核对
-/
def check_646339c1cae0_57 : Rule := ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织以及行业协会、商会等组织，", .strengthen, "加强", "诚信宣传教育"⟩
theorem rule_646339c1cae0_57 (e : Evidence) :
    review check_646339c1cae0_57 e = .met ↔ fulfilled check_646339c1cae0_57 e :=
  met_iff check_646339c1cae0_57 e
example : tests check_646339c1cae0_57 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当推动人才、成果、场馆、设施等社会科学普及资源的整合共享，
推动职责核对
-/
def check_60ebaf5d7016_8 : Rule := ⟨"县级以上人民政府及其有关部门", .promotion, "推动", "人才、成果、场馆、设施等社会科学普及资源的整合共享"⟩
theorem rule_60ebaf5d7016_8 (e : Evidence) :
    review check_60ebaf5d7016_8 e = .met ↔ fulfilled check_60ebaf5d7016_8 e :=
  met_iff check_60ebaf5d7016_8 e
example : tests check_60ebaf5d7016_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十一条（节选）　省社科联应当督促实施社会科学普及示范基地建设标准和管理规范，
督促职责核对
-/
def check_60ebaf5d7016_31 : Rule := ⟨"省社科联", .procedure, "督促", "实施社会科学普及示范基地建设标准和管理规范"⟩
theorem rule_60ebaf5d7016_31 (e : Evidence) :
    review check_60ebaf5d7016_31 e = .met ↔ fulfilled check_60ebaf5d7016_31 e :=
  met_iff check_60ebaf5d7016_31 e
example : tests check_60ebaf5d7016_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第八条（节选）　各级科学技术协会是科普工作的主要社会力量，应当组织有关学会、协会和专业技术研究会开展科普活动，
组织职责核对
-/
def check_38bcbcf0f3e8_8 : Rule := ⟨"各级科学技术协会是科普工作的主要社会力量，", .coordination, "组织", "有关学会、协会和专业技术研究会开展科普活动"⟩
theorem rule_38bcbcf0f3e8_8 (e : Evidence) :
    review check_38bcbcf0f3e8_8 e = .met ↔ fulfilled check_38bcbcf0f3e8_8 e :=
  met_iff check_38bcbcf0f3e8_8 e
example : tests check_38bcbcf0f3e8_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十六条（节选）　在生态保护核心区开展科研、考古、影视拍摄、体育竞赛、大型水上活动的，有关行业主管部门应当征求程海管理机构意见，
征求职责核对
-/
def check_aa0082819e1f_26 : Rule := ⟨"在生态保护核心区开展科研、考古、影视拍摄、体育竞赛、大型水上活动的，有关行业主管部门", .procedure, "征求", "程海管理机构意见"⟩
theorem rule_aa0082819e1f_26 (e : Evidence) :
    review check_aa0082819e1f_26 e = .met ↔ fulfilled check_aa0082819e1f_26 e :=
  met_iff check_aa0082819e1f_26 e
example : tests check_aa0082819e1f_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十四条（节选）　生态保护缓冲区内应当推进污水管网全覆盖，
推进职责核对
-/
def check_aa0082819e1f_34 : Rule := ⟨"生态保护缓冲区内", .promotion, "推进", "污水管网全覆盖"⟩
theorem rule_aa0082819e1f_34 (e : Evidence) :
    review check_aa0082819e1f_34 e = .met ↔ fulfilled check_aa0082819e1f_34 e :=
  met_iff check_aa0082819e1f_34 e
example : tests check_aa0082819e1f_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十五条（节选）　绿色发展区应当推进城镇污水处理、雨污分流设施改造，
推进职责核对
-/
def check_aa0082819e1f_35 : Rule := ⟨"绿色发展区", .promotion, "推进", "城镇污水处理、雨污分流设施改造"⟩
theorem rule_aa0082819e1f_35 (e : Evidence) :
    review check_aa0082819e1f_35 e = .met ↔ fulfilled check_aa0082819e1f_35 e :=
  met_iff check_aa0082819e1f_35 e
example : tests check_aa0082819e1f_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十七条（节选）　丽江市、永胜县人民政府应当推进农村卫生户厕建设，
推进职责核对
-/
def check_aa0082819e1f_37 : Rule := ⟨"丽江市、永胜县人民政府", .promotion, "推进", "农村卫生户厕建设"⟩
theorem rule_aa0082819e1f_37 (e : Evidence) :
    review check_aa0082819e1f_37 e = .met ↔ fulfilled check_aa0082819e1f_37 e :=
  met_iff check_aa0082819e1f_37 e
example : tests check_aa0082819e1f_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十一条（节选）　丽江市、永胜县人民政府自然资源主管部门应当会同生态环境、农业农村、水行政、林草等部门以及程海管理机构定期组织程海流域土地、矿产、水流、森林、湿地等自然资源状况调查，
会同职责核对
-/
def check_aa0082819e1f_41 : Rule := ⟨"丽江市、永胜县人民政府自然资源主管部门", .coordination, "会同", "生态环境、农业农村、水行政、林草等部门以及程海管理机构定期组织程海流域土地、矿产、水流、森林、湿地等自然资源状况调查"⟩
theorem rule_aa0082819e1f_41 (e : Evidence) :
    review check_aa0082819e1f_41 e = .met ↔ fulfilled check_aa0082819e1f_41 e :=
  met_iff check_aa0082819e1f_41 e
example : tests check_aa0082819e1f_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十一条（节选）　丽江市、永胜县人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_aa0082819e1f_51 : Rule := ⟨"丽江市、永胜县人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_aa0082819e1f_51 (e : Evidence) :
    review check_aa0082819e1f_51 e = .met ↔ fulfilled check_aa0082819e1f_51 e :=
  met_iff check_aa0082819e1f_51 e
example : tests check_aa0082819e1f_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十二条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_aa0082819e1f_62 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_aa0082819e1f_62 (e : Evidence) :
    review check_aa0082819e1f_62 e = .met ↔ fulfilled check_aa0082819e1f_62 e :=
  met_iff check_aa0082819e1f_62 e
example : tests check_aa0082819e1f_62 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十一条（节选）　县级以上红十字会应当加强备灾工作，
加强工作力度核对
-/
def check_73c3d006b287_11 : Rule := ⟨"县级以上红十字会", .strengthen, "加强", "备灾工作"⟩
theorem rule_73c3d006b287_11 (e : Evidence) :
    review check_73c3d006b287_11 e = .met ↔ fulfilled check_73c3d006b287_11 e :=
  met_iff check_73c3d006b287_11 e
example : tests check_73c3d006b287_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十二条（节选）　县级以上红十字会应当加强应急救护工作，
加强工作力度核对
-/
def check_73c3d006b287_12 : Rule := ⟨"县级以上红十字会", .strengthen, "加强", "应急救护工作"⟩
theorem rule_73c3d006b287_12 (e : Evidence) :
    review check_73c3d006b287_12 e = .met ↔ fulfilled check_73c3d006b287_12 e :=
  met_iff check_73c3d006b287_12 e
example : tests check_73c3d006b287_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十三条（节选）　县级以上红十字会应当加强人道救助工作，
加强工作力度核对
-/
def check_73c3d006b287_13 : Rule := ⟨"县级以上红十字会", .strengthen, "加强", "人道救助工作"⟩
theorem rule_73c3d006b287_13 (e : Evidence) :
    review check_73c3d006b287_13 e = .met ↔ fulfilled check_73c3d006b287_13 e :=
  met_iff check_73c3d006b287_13 e
example : tests check_73c3d006b287_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十八条（节选）　县级以上红十字会应当指导学校开展有益于青少年身心健康的红十字青少年活动，
指导职责核对
-/
def check_73c3d006b287_18 : Rule := ⟨"县级以上红十字会", .assistance, "指导", "学校开展有益于青少年身心健康的红十字青少年活动"⟩
theorem rule_73c3d006b287_18 (e : Evidence) :
    review check_73c3d006b287_18 e = .met ↔ fulfilled check_73c3d006b287_18 e :=
  met_iff check_73c3d006b287_18 e
example : tests check_73c3d006b287_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第四十一条（节选）　新闻媒体应当加强对红十字事业的宣传报道，
加强工作力度核对
-/
def check_73c3d006b287_41 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对红十字事业的宣传报道"⟩
theorem rule_73c3d006b287_41 (e : Evidence) :
    review check_73c3d006b287_41 e = .met ↔ fulfilled check_73c3d006b287_41 e :=
  met_iff check_73c3d006b287_41 e
example : tests check_73c3d006b287_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第六条（节选）　县级以上人民政府节能行政主管部门应当组织有关部门对重点用能单位的能源利用状况进行监督检查，
组织职责核对
-/
def check_cd5dce7ffe4d_6 : Rule := ⟨"县级以上人民政府节能行政主管部门", .coordination, "组织", "有关部门对重点用能单位的能源利用状况进行监督检查"⟩
theorem rule_cd5dce7ffe4d_6 (e : Evidence) :
    review check_cd5dce7ffe4d_6 e = .met ↔ fulfilled check_cd5dce7ffe4d_6 e :=
  met_iff check_cd5dce7ffe4d_6 e
example : tests check_cd5dce7ffe4d_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十四条（节选）　省、有关州市县人民政府应当推进花卉企业信用制度建设，
推进职责核对
-/
def check_a9c82b6ba4c4_34 : Rule := ⟨"省、有关州市县人民政府", .promotion, "推进", "花卉企业信用制度建设"⟩
theorem rule_a9c82b6ba4c4_34 (e : Evidence) :
    review check_a9c82b6ba4c4_34 e = .met ↔ fulfilled check_a9c82b6ba4c4_34 e :=
  met_iff check_a9c82b6ba4c4_34 e
example : tests check_a9c82b6ba4c4_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第四条（节选）　省人民政府、昭通市及镇雄县、威信县人民政府（以下简称县级以上人民政府）应当加强对赤水河流域保护工作的领导，
加强工作力度核对
-/
def check_b8ffb56a6d1d_4 : Rule := ⟨"省人民政府、昭通市及镇雄县、威信县人民政府（以下简称县级以上人民政府）", .strengthen, "加强", "对赤水河流域保护工作的领导"⟩
theorem rule_b8ffb56a6d1d_4 (e : Evidence) :
    review check_b8ffb56a6d1d_4 e = .met ↔ fulfilled check_b8ffb56a6d1d_4 e :=
  met_iff check_b8ffb56a6d1d_4 e
example : tests check_b8ffb56a6d1d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第八条（节选）　各级河长按照规定组织领导相应入湖河道的保护治理工作，各级河长联系部门应当协助各级河长开展相关工作。
协助职责核对
-/
def check_4579c6346962_8 : Rule := ⟨"各级河长按照规定组织领导相应入湖河道的保护治理工作，各级河长联系部门", .assistance, "协助", "各级河长开展相关工作"⟩
theorem rule_4579c6346962_8 (e : Evidence) :
    review check_4579c6346962_8 e = .met ↔ fulfilled check_4579c6346962_8 e :=
  met_iff check_4579c6346962_8 e
example : tests check_4579c6346962_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三十三条（节选）　昆明市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当加强入河排污口监督管理，
加强工作力度核对
-/
def check_a6c1c93fcfac_33 : Rule := ⟨"昆明市人民政府组织实施排污口排查溯源工作，生态环境主管部门", .strengthen, "加强", "入河排污口监督管理"⟩
theorem rule_a6c1c93fcfac_33 (e : Evidence) :
    review check_a6c1c93fcfac_33 e = .met ↔ fulfilled check_a6c1c93fcfac_33 e :=
  met_iff check_a6c1c93fcfac_33 e
example : tests check_a6c1c93fcfac_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第四十一条（节选）　昆明市人民政府、管理机构应当推动农村厕所改造，
推动职责核对
-/
def check_a6c1c93fcfac_41 : Rule := ⟨"昆明市人民政府、管理机构", .promotion, "推动", "农村厕所改造"⟩
theorem rule_a6c1c93fcfac_41 (e : Evidence) :
    review check_a6c1c93fcfac_41 e = .met ↔ fulfilled check_a6c1c93fcfac_41 e :=
  met_iff check_a6c1c93fcfac_41 e
example : tests check_a6c1c93fcfac_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十四条（节选）　被检查单位应当配合检查，
配合职责核对
-/
def check_a6c1c93fcfac_64 : Rule := ⟨"被检查单位", .assistance, "配合", "检查"⟩
theorem rule_a6c1c93fcfac_64 (e : Evidence) :
    review check_a6c1c93fcfac_64 e = .met ↔ fulfilled check_a6c1c93fcfac_64 e :=
  met_iff check_a6c1c93fcfac_64 e
example : tests check_a6c1c93fcfac_64 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十二条（节选）　文化、工商、版权等行政管理部门，应当指导非物质文化遗产项目保护责任单位和代表性传承人依法保护其享有的知识产权。
指导职责核对
-/
def check_f5ea3bef7e3b_22 : Rule := ⟨"文化、工商、版权等行政管理部门，", .assistance, "指导", "非物质文化遗产项目保护责任单位和代表性传承人依法保护其享有的知识产权"⟩
theorem rule_f5ea3bef7e3b_22 (e : Evidence) :
    review check_f5ea3bef7e3b_22 e = .met ↔ fulfilled check_f5ea3bef7e3b_22 e :=
  met_iff check_f5ea3bef7e3b_22 e
example : tests check_f5ea3bef7e3b_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十八条（节选）　人大常委会、乡（镇）人民代表大会主席团应当加强对预算执行的监督，
加强工作力度核对
-/
def check_e7cdf2e70fbc_28 : Rule := ⟨"人大常委会、乡（镇）人民代表大会主席团", .strengthen, "加强", "对预算执行的监督"⟩
theorem rule_e7cdf2e70fbc_28 (e : Evidence) :
    review check_e7cdf2e70fbc_28 e = .met ↔ fulfilled check_e7cdf2e70fbc_28 e :=
  met_iff check_e7cdf2e70fbc_28 e
example : tests check_e7cdf2e70fbc_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第七条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，应当协助各级人民政府及其有关部门、人民检察院和人民法院做好预防未成年人犯罪工作，
协助职责核对
-/
def check_ad2cf94bfbcd_7 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院和人民法院做好预防未成年人犯罪工作"⟩
theorem rule_ad2cf94bfbcd_7 (e : Evidence) :
    review check_ad2cf94bfbcd_7 e = .met ↔ fulfilled check_ad2cf94bfbcd_7 e :=
  met_iff check_ad2cf94bfbcd_7 e
example : tests check_ad2cf94bfbcd_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
