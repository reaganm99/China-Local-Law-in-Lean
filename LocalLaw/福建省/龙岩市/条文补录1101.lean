import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十二条（节选）　教育主管部门应当建立健全校舍维护管理、保障维护经费、监督检查等相关制度，督促学校履行对校舍进行检查、维护的主体责任。
并列两项任务
-/
def check_7629b2acbbe3_22 : Rule := ⟨"教育主管部门", "建立健全校舍维护管理、保障维护经费、监督检查等相关制度", "督促学校履行对校舍进行检查、维护的主体责任", []⟩
theorem rule_7629b2acbbe3_22 (x : Record) :
    review check_7629b2acbbe3_22 x = .missing ↔ gap check_7629b2acbbe3_22 x :=
  missing_iff check_7629b2acbbe3_22 x
example : tests check_7629b2acbbe3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十九条（节选）　市、县两级有关主管部门应当推进农村清洁能源高效利用，鼓励使用电能、太阳能、液化气、沼气等清洁能源。
并列两项任务
-/
def check_3599a8bb4526_49 : Rule := ⟨"市、县两级有关主管部门", "推进农村清洁能源高效利用", "鼓励使用电能、太阳能、液化气、沼气等清洁能源", []⟩
theorem rule_3599a8bb4526_49 (x : Record) :
    review check_3599a8bb4526_49 x = .missing ↔ gap check_3599a8bb4526_49 x :=
  missing_iff check_3599a8bb4526_49 x
example : tests check_3599a8bb4526_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十八条（节选）　市、县（市、区）林长制工作机构应当加强基层管护力量的人才培养和队伍建设，定期组织开展基层监管员和护林员业务能力培训，提高基层管护能力。
并列三项任务
-/
def check_76674ea6bbe2_18 : Rule := ⟨"市、县（市、区）林长制工作机构", "加强基层管护力量的人才培养和队伍建设", "定期组织开展基层监管员和护林员业务能力培训", ["提高基层管护能力"]⟩
theorem rule_76674ea6bbe2_18 (x : Record) :
    review check_76674ea6bbe2_18 x = .missing ↔ gap check_76674ea6bbe2_18 x :=
  missing_iff check_76674ea6bbe2_18 x
example : tests check_76674ea6bbe2_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第五条（节选）　市、县两级人民政府应当建立河湖管理保护部门联动和执法协作机制，协调和督促有关行政管理部门做好河湖管理、保护和治理的相关工作。
并列两项任务
-/
def check_7a4ff55686e5_5 : Rule := ⟨"市、县两级人民政府", "建立河湖管理保护部门联动和执法协作机制", "协调和督促有关行政管理部门做好河湖管理、保护和治理的相关工作", []⟩
theorem rule_7a4ff55686e5_5 (x : Record) :
    review check_7a4ff55686e5_5 x = .missing ↔ gap check_7a4ff55686e5_5 x :=
  missing_iff check_7a4ff55686e5_5 x
example : tests check_7a4ff55686e5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十三条（节选）　市、县人民政府应当建立流域执法指挥平台和部门联合执法机制，优化流域环境监管和行政执法职能配置，加强行政执法与刑事司法的衔接。
并列三项任务
-/
def check_7a4ff55686e5_23 : Rule := ⟨"市、县人民政府", "建立流域执法指挥平台和部门联合执法机制", "优化流域环境监管和行政执法职能配置", ["加强行政执法与刑事司法的衔接"]⟩
theorem rule_7a4ff55686e5_23 (x : Record) :
    review check_7a4ff55686e5_23 x = .missing ↔ gap check_7a4ff55686e5_23 x :=
  missing_iff check_7a4ff55686e5_23 x
example : tests check_7a4ff55686e5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十九条（节选）　市、县两级人民政府应当支持地方戏曲剧团创新机制，推动客家文化的可持续发展。
并列两项任务
-/
def check_c731c0733e39_29 : Rule := ⟨"市、县两级人民政府", "支持地方戏曲剧团创新机制", "推动客家文化的可持续发展", []⟩
theorem rule_c731c0733e39_29 (x : Record) :
    review check_c731c0733e39_29 x = .missing ↔ gap check_c731c0733e39_29 x :=
  missing_iff check_c731c0733e39_29 x
example : tests check_c731c0733e39_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治工作投诉、举报制度，设置举报平台，公布举报电话。
并列三项任务
-/
def check_87d2ab12bcb9_33 : Rule := ⟨"市、县（市、区）人民政府", "建立扬尘污染防治工作投诉、举报制度", "设置举报平台", ["公布举报电话"]⟩
theorem rule_87d2ab12bcb9_33 (x : Record) :
    review check_87d2ab12bcb9_33 x = .missing ↔ gap check_87d2ab12bcb9_33 x :=
  missing_iff check_87d2ab12bcb9_33 x
example : tests check_87d2ab12bcb9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第八条（节选）　公民、法人和其他组织应当履行法定义务，配合和支持暴雨灾害应对工作。
并列两项任务
-/
def check_26d719a891ec_8 : Rule := ⟨"公民、法人和其他组织", "履行法定义务", "配合和支持暴雨灾害应对工作", []⟩
theorem rule_26d719a891ec_8 (x : Record) :
    review check_26d719a891ec_8 x = .missing ↔ gap check_26d719a891ec_8 x :=
  missing_iff check_26d719a891ec_8 x
example : tests check_26d719a891ec_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第二十九条（节选）　暴雨灾害发生地的村民委员会、居民委员会和其他组织应当组织群众开展自救互救，协助维护社会秩序。
并列两项任务
-/
def check_26d719a891ec_29 : Rule := ⟨"暴雨灾害发生地的村民委员会、居民委员会和其他组织", "组织群众开展自救互救", "协助维护社会秩序", []⟩
theorem rule_26d719a891ec_29 (x : Record) :
    review check_26d719a891ec_29 x = .missing ↔ gap check_26d719a891ec_29 x :=
  missing_iff check_26d719a891ec_29 x
example : tests check_26d719a891ec_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立健全应急通信保障体系，完善应急通信系统；
并列两项任务
-/
def check_26d719a891ec_34 : Rule := ⟨"市、县（市、区）人民政府", "建立健全应急通信保障体系", "完善应急通信系统", []⟩
theorem rule_26d719a891ec_34 (x : Record) :
    review check_26d719a891ec_34 x = .missing ↔ gap check_26d719a891ec_34 x :=
  missing_iff check_26d719a891ec_34 x
example : tests check_26d719a891ec_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十六条（节选）　市、县（区）人民政府应当组织开展植树造林、林分改造、封山育林、森林防灭火等工作，提高汀江流域森林资源数量和质量，优化生态公益林布局、规模和结构。
并列三项任务
-/
def check_e2176cbef33e_16 : Rule := ⟨"市、县（区）人民政府", "组织开展植树造林、林分改造、封山育林、森林防灭火等工作", "提高汀江流域森林资源数量和质量", ["优化生态公益林布局、规模和结构"]⟩
theorem rule_e2176cbef33e_16 (x : Record) :
    review check_e2176cbef33e_16 x = .missing ↔ gap check_e2176cbef33e_16 x :=
  missing_iff check_e2176cbef33e_16 x
example : tests check_e2176cbef33e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第四十二条（节选）　市、县（区）人民政府及其有关主管部门应当组织开展跨行政区域、重点生态区位和生态环境违法案件高发区域的联合执法，加强汀江流域水污染联合防治。
并列两项任务
-/
def check_e2176cbef33e_42 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", "组织开展跨行政区域、重点生态区位和生态环境违法案件高发区域的联合执法", "加强汀江流域水污染联合防治", []⟩
theorem rule_e2176cbef33e_42 (x : Record) :
    review check_e2176cbef33e_42 x = .missing ↔ gap check_e2176cbef33e_42 x :=
  missing_iff check_e2176cbef33e_42 x
example : tests check_e2176cbef33e_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其相关主管部门应当建立海绵城市信息管理系统，运用大数据等技术手段，提升海绵城市建设管理和运行维护管理的信息化水平。
并列三项任务
-/
def check_3b8c7ecd69cf_25 : Rule := ⟨"市、县（市、区）人民政府及其相关主管部门", "建立海绵城市信息管理系统", "运用大数据等技术手段", ["提升海绵城市建设管理和运行维护管理的信息化水平"]⟩
theorem rule_3b8c7ecd69cf_25 (x : Record) :
    review check_3b8c7ecd69cf_25 x = .missing ↔ gap check_3b8c7ecd69cf_25 x :=
  missing_iff check_3b8c7ecd69cf_25 x
example : tests check_3b8c7ecd69cf_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十一条（节选）　市、县两级文化（文物）主管部门应当定期组织开展红色文化遗存的调查，做好红色文化遗存的认定、记录、建档工作，并运用信息技术对红色文化遗存进行文字、数据、图片、视频等资料的收集整理，建立以数字技术为基础的红色文化遗存档案。
并列四项任务
-/
def check_099bab24fe28_11 : Rule := ⟨"市、县两级文化（文物）主管部门", "定期组织开展红色文化遗存的调查", "做好红色文化遗存的认定、记录、建档工作", ["并运用信息技术对红色文化遗存进行文字、数据、图片、视频等资料的收集整理", "建立以数字技术为基础的红色文化遗存档案"]⟩
theorem rule_099bab24fe28_11 (x : Record) :
    review check_099bab24fe28_11 x = .missing ↔ gap check_099bab24fe28_11 x :=
  missing_iff check_099bab24fe28_11 x
example : tests check_099bab24fe28_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十七条（节选）　收藏、研究等文化机构应当建立健全收藏、保管制度，完善收藏、保管条件。
并列两项任务
-/
def check_099bab24fe28_27 : Rule := ⟨"收藏、研究等文化机构", "建立健全收藏、保管制度", "完善收藏、保管条件", []⟩
theorem rule_099bab24fe28_27 (x : Record) :
    review check_099bab24fe28_27 x = .missing ↔ gap check_099bab24fe28_27 x :=
  missing_iff check_099bab24fe28_27 x
example : tests check_099bab24fe28_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十四条（节选）　市、县人民政府应当建立功能齐全、响应迅速、运转高效的水土流失区森林防灭火监测预警系统和应急指挥系统，强化森林消防队伍应急能力建设，加大隐患排查整治力度，提高森林火灾的科学预防、扑救和处置水平。
并列四项任务
-/
def check_02ca895d971c_24 : Rule := ⟨"市、县人民政府", "建立功能齐全、响应迅速、运转高效的水土流失区森林防灭火监测预警系统和应急指挥系统", "强化森林消防队伍应急能力建设", ["加大隐患排查整治力度", "提高森林火灾的科学预防、扑救和处置水平"]⟩
theorem rule_02ca895d971c_24 (x : Record) :
    review check_02ca895d971c_24 x = .missing ↔ gap check_02ca895d971c_24 x :=
  missing_iff check_02ca895d971c_24 x
example : tests check_02ca895d971c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十三条（节选）　市、县人民政府及其有关主管部门应当加强生态文化基础设施建设，提升水土保持科教园建设水平。
并列两项任务
-/
def check_02ca895d971c_33 : Rule := ⟨"市、县人民政府及其有关主管部门", "加强生态文化基础设施建设", "提升水土保持科教园建设水平", []⟩
theorem rule_02ca895d971c_33 (x : Record) :
    review check_02ca895d971c_33 x = .missing ↔ gap check_02ca895d971c_33 x :=
  missing_iff check_02ca895d971c_33 x
example : tests check_02ca895d971c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第八条（节选）　市、县、乡三级人民政府和相关部门应当组织开展饮用水水源保护和节约用水的宣传教育，鼓励和支持社会组织、志愿者开展饮用水水源保护的相关工作，提高公众参与饮用水水源保护的意识和能力。
并列三项任务
-/
def check_c2062644816b_8 : Rule := ⟨"市、县、乡三级人民政府和相关部门", "组织开展饮用水水源保护和节约用水的宣传教育", "鼓励和支持社会组织、志愿者开展饮用水水源保护的相关工作", ["提高公众参与饮用水水源保护的意识和能力"]⟩
theorem rule_c2062644816b_8 (x : Record) :
    review check_c2062644816b_8 x = .missing ↔ gap check_c2062644816b_8 x :=
  missing_iff check_c2062644816b_8 x
example : tests check_c2062644816b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十一条（节选）　相关重点水污染物排放单位、供水单位应当编制本单位饮用水水源污染事故的应急方案，做好应急准备工作。
并列两项任务
-/
def check_c2062644816b_31 : Rule := ⟨"相关重点水污染物排放单位、供水单位", "编制本单位饮用水水源污染事故的应急方案", "做好应急准备工作", []⟩
theorem rule_c2062644816b_31 (x : Record) :
    review check_c2062644816b_31 x = .missing ↔ gap check_c2062644816b_31 x :=
  missing_iff check_c2062644816b_31 x
example : tests check_c2062644816b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
