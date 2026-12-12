import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第四条（节选）　市、县（区）人民政府应当建立乡村人居环境改善工作统筹协调机制，研究解决乡村人居环境改善工作中的重大事项；
并列两项任务
-/
def check_cea68238e033_4 : Rule := ⟨"市、县（区）人民政府", "建立乡村人居环境改善工作统筹协调机制", "研究解决乡村人居环境改善工作中的重大事项", []⟩
theorem rule_cea68238e033_4 (x : Record) :
    review check_cea68238e033_4 x = .missing ↔ gap check_cea68238e033_4 x :=
  missing_iff check_cea68238e033_4 x
example : tests check_cea68238e033_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第九条（节选）　乡村人居环境改善基础设施和公共服务设施的管理人应当建立健全管理制度，保障基础设施和公共服务设施正常使用。
并列两项任务
-/
def check_cea68238e033_9 : Rule := ⟨"乡村人居环境改善基础设施和公共服务设施的管理人", "建立健全管理制度", "保障基础设施和公共服务设施正常使用", []⟩
theorem rule_cea68238e033_9 (x : Record) :
    review check_cea68238e033_9 x = .missing ↔ gap check_cea68238e033_9 x :=
  missing_iff check_cea68238e033_9 x
example : tests check_cea68238e033_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十一条（节选）　相关部门应当优化外籍人才在淮安工作便利服务措施，落实外籍人员来华工作许可省内互认、外籍人员工作许可与工作类居留许可一窗办理相关政策。
并列两项任务
-/
def check_86e46b5115c1_11 : Rule := ⟨"相关部门", "优化外籍人才在淮安工作便利服务措施", "落实外籍人员来华工作许可省内互认、外籍人员工作许可与工作类居留许可一窗办理相关政策", []⟩
theorem rule_86e46b5115c1_11 (x : Record) :
    review check_86e46b5115c1_11 x = .missing ↔ gap check_86e46b5115c1_11 x :=
  missing_iff check_86e46b5115c1_11 x
example : tests check_86e46b5115c1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文节选
第二条（节选）　市、县（区）人民政府应当加强对住宅小区电动自行车充电安全管理工作的领导，加大对住宅小区电动自行车充电场所和设施建设的推进力度，督促有关部门和单位依法履行职责。
并列三项任务
-/
def check_2ab5bfabcb36_2 : Rule := ⟨"市、县（区）人民政府", "加强对住宅小区电动自行车充电安全管理工作的领导", "加大对住宅小区电动自行车充电场所和设施建设的推进力度", ["督促有关部门和单位依法履行职责"]⟩
theorem rule_2ab5bfabcb36_2 (x : Record) :
    review check_2ab5bfabcb36_2 x = .missing ↔ gap check_2ab5bfabcb36_2 x :=
  missing_iff check_2ab5bfabcb36_2 x
example : tests check_2ab5bfabcb36_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第三条（节选）　市、县（区）人民政府应当建立联席会议制度，协调处理住宅物业管理工作中的突出矛盾和问题。
并列两项任务
-/
def check_103ab5ba880e_3 : Rule := ⟨"市、县（区）人民政府", "建立联席会议制度", "协调处理住宅物业管理工作中的突出矛盾和问题", []⟩
theorem rule_103ab5ba880e_3 (x : Record) :
    review check_103ab5ba880e_3 x = .missing ↔ gap check_103ab5ba880e_3 x :=
  missing_iff check_103ab5ba880e_3 x
example : tests check_103ab5ba880e_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十四条（节选）　市、县（区）人民政府应当制定政策，支持老旧小区既有住宅加装电梯，改善居住条件。
并列三项任务
-/
def check_103ab5ba880e_74 : Rule := ⟨"市、县（区）人民政府", "制定政策", "支持老旧小区既有住宅加装电梯", ["改善居住条件"]⟩
theorem rule_103ab5ba880e_74 (x : Record) :
    review check_103ab5ba880e_74 x = .missing ↔ gap check_103ab5ba880e_74 x :=
  missing_iff check_103ab5ba880e_74 x
example : tests check_103ab5ba880e_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第十三条（节选）　市、县（区）人民政府应当制定农贸市场建设、改造的扶持政策，鼓励、支持、引导各类投资主体按照农贸市场专项规划和建设规范新建、改建、扩建和升级改造农贸市场，建立农贸市场经营管理星级评定以及奖励制度。
并列三项任务
-/
def check_be9b66173cfc_13 : Rule := ⟨"市、县（区）人民政府", "制定农贸市场建设、改造的扶持政策", "鼓励、支持、引导各类投资主体按照农贸市场专项规划和建设规范新建、改建、扩建和升级改造农贸市场", ["建立农贸市场经营管理星级评定以及奖励制度"]⟩
theorem rule_be9b66173cfc_13 (x : Record) :
    review check_be9b66173cfc_13 x = .missing ↔ gap check_be9b66173cfc_13 x :=
  missing_iff check_be9b66173cfc_13 x
example : tests check_be9b66173cfc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十七条（节选）　住房和城乡建设行政主管部门应当建立古淮河排水口台账，加强日常监管；
并列两项任务
-/
def check_886a0c835495_17 : Rule := ⟨"住房和城乡建设行政主管部门", "建立古淮河排水口台账", "加强日常监管", []⟩
theorem rule_886a0c835495_17 (x : Record) :
    review check_886a0c835495_17 x = .missing ↔ gap check_886a0c835495_17 x :=
  missing_iff check_886a0c835495_17 x
example : tests check_886a0c835495_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十五条（节选）　洪泽区、清江浦区、淮阴区人民政府应当加强古淮河上游清水通道维护区管理工作，做好区域内的河道码头、船舶修造厂、货场、种植养殖、坟墓和住家船等清理、整治工作。
并列两项任务
-/
def check_886a0c835495_25 : Rule := ⟨"洪泽区、清江浦区、淮阴区人民政府", "加强古淮河上游清水通道维护区管理工作", "做好区域内的河道码头、船舶修造厂、货场、种植养殖、坟墓和住家船等清理、整治工作", []⟩
theorem rule_886a0c835495_25 (x : Record) :
    review check_886a0c835495_25 x = .missing ↔ gap check_886a0c835495_25 x :=
  missing_iff check_886a0c835495_25 x
example : tests check_886a0c835495_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十三条（节选）　各级各类教育机构应当发挥纪念地党性教育基地、爱国主义教育基地作用，开展革命传统教育和社会实践活动。
并列两项任务
-/
def check_82a6b1e7246f_33 : Rule := ⟨"各级各类教育机构", "发挥纪念地党性教育基地、爱国主义教育基地作用", "开展革命传统教育和社会实践活动", []⟩
theorem rule_82a6b1e7246f_33 (x : Record) :
    review check_82a6b1e7246f_33 x = .missing ↔ gap check_82a6b1e7246f_33 x :=
  missing_iff check_82a6b1e7246f_33 x
example : tests check_82a6b1e7246f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十四条（节选）　国家机关、企业事业单位、社会团体应当加强纪念地保护的公益宣传，引导公众积极参与纪念地保护，传承弘扬周恩来崇高精神。
并列三项任务
-/
def check_82a6b1e7246f_34 : Rule := ⟨"国家机关、企业事业单位、社会团体", "加强纪念地保护的公益宣传", "引导公众积极参与纪念地保护", ["传承弘扬周恩来崇高精神"]⟩
theorem rule_82a6b1e7246f_34 (x : Record) :
    review check_82a6b1e7246f_34 x = .missing ↔ gap check_82a6b1e7246f_34 x :=
  missing_iff check_82a6b1e7246f_34 x
example : tests check_82a6b1e7246f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第五条（节选）　市、县（区）人民政府应当加强地下管线安全监督管理工作，组织有关部门和单位制定地下管线安全管理制度和应急处置预案。
并列两项任务
-/
def check_519bd1f33e7f_5 : Rule := ⟨"市、县（区）人民政府", "加强地下管线安全监督管理工作", "组织有关部门和单位制定地下管线安全管理制度和应急处置预案", []⟩
theorem rule_519bd1f33e7f_5 (x : Record) :
    review check_519bd1f33e7f_5 x = .missing ↔ gap check_519bd1f33e7f_5 x :=
  missing_iff check_519bd1f33e7f_5 x
example : tests check_519bd1f33e7f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第八条（节选）　与地理标志相关的各类行业、产业协会应当加强行业自律，提供宣传培训、信息互通、技术共享、品牌共建、市场拓展、权益保护等服务。
并列两项任务
-/
def check_c37894ddbe51_8 : Rule := ⟨"与地理标志相关的各类行业、产业协会", "加强行业自律", "提供宣传培训、信息互通、技术共享、品牌共建、市场拓展、权益保护等服务", []⟩
theorem rule_c37894ddbe51_8 (x : Record) :
    review check_c37894ddbe51_8 x = .missing ↔ gap check_c37894ddbe51_8 x :=
  missing_iff check_c37894ddbe51_8 x
example : tests check_c37894ddbe51_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第十三条（节选）　市、县（区）人民政府应当加强应用标准、检验检测、认证等质量基础设施建设，建立健全政府监管、行业管理、生产经营者自律的地理标志产品质量保证体系。
并列两项任务
-/
def check_c37894ddbe51_13 : Rule := ⟨"市、县（区）人民政府", "加强应用标准、检验检测、认证等质量基础设施建设", "建立健全政府监管、行业管理、生产经营者自律的地理标志产品质量保证体系", []⟩
theorem rule_c37894ddbe51_13 (x : Record) :
    review check_c37894ddbe51_13 x = .missing ↔ gap check_c37894ddbe51_13 x :=
  missing_iff check_c37894ddbe51_13 x
example : tests check_c37894ddbe51_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第六条（节选）　市人民政府应当建立大运河文化遗产综合保护协调机制，统筹解决大运河文化遗产保护、传承和利用中的重大问题；
并列两项任务
-/
def check_6d9eb4f7537e_6 : Rule := ⟨"市人民政府", "建立大运河文化遗产综合保护协调机制", "统筹解决大运河文化遗产保护、传承和利用中的重大问题", []⟩
theorem rule_6d9eb4f7537e_6 (x : Record) :
    review check_6d9eb4f7537e_6 x = .missing ↔ gap check_6d9eb4f7537e_6 x :=
  missing_iff check_6d9eb4f7537e_6 x
example : tests check_6d9eb4f7537e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第四十九条（节选）　市、县（区）人民政府应当加强数字城管建设，建立健全城市管理部门与其他有关行政管理部门之间的信息互通、资源共享、巡查监督、联动执法工作机制。
并列两项任务
-/
def check_3abed9de5f4e_49 : Rule := ⟨"市、县（区）人民政府", "加强数字城管建设", "建立健全城市管理部门与其他有关行政管理部门之间的信息互通、资源共享、巡查监督、联动执法工作机制", []⟩
theorem rule_3abed9de5f4e_49 (x : Record) :
    review check_3abed9de5f4e_49 x = .missing ↔ gap check_3abed9de5f4e_49 x :=
  missing_iff check_3abed9de5f4e_49 x
example : tests check_3abed9de5f4e_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织开展文明城市、文明村镇、文明单位（行业）、文明校园、文明社区、文明家庭等创建活动，建立健全创建机制。
并列两项任务
-/
def check_da58e444018b_24 : Rule := ⟨"市、县（区）人民政府", "组织开展文明城市、文明村镇、文明单位（行业）、文明校园、文明社区、文明家庭等创建活动", "建立健全创建机制", []⟩
theorem rule_da58e444018b_24 (x : Record) :
    review check_da58e444018b_24 x = .missing ↔ gap check_da58e444018b_24 x :=
  missing_iff check_da58e444018b_24 x
example : tests check_da58e444018b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强文明促进基础设施的规划、建设和管理，加大对文明促进基础设施的投入。
并列两项任务
-/
def check_da58e444018b_29 : Rule := ⟨"市、县（区）人民政府", "加强文明促进基础设施的规划、建设和管理", "加大对文明促进基础设施的投入", []⟩
theorem rule_da58e444018b_29 (x : Record) :
    review check_da58e444018b_29 x = .missing ↔ gap check_da58e444018b_29 x :=
  missing_iff check_da58e444018b_29 x
example : tests check_da58e444018b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十五条（节选）　市、县（区）人民政府应当设置公益广告专用设施，建立爱心公园、好人广场、荣誉墙等道德宣传教育场所。
并列两项任务
-/
def check_da58e444018b_35 : Rule := ⟨"市、县（区）人民政府", "设置公益广告专用设施", "建立爱心公园、好人广场、荣誉墙等道德宣传教育场所", []⟩
theorem rule_da58e444018b_35 (x : Record) :
    review check_da58e444018b_35 x = .missing ↔ gap check_da58e444018b_35 x :=
  missing_iff check_da58e444018b_35 x
example : tests check_da58e444018b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十条（节选）　市、县（区）人民政府应当建立不文明行为举报、投诉、受理制度，公布投诉举报电话、信箱等，鼓励单位和个人对不文明行为投诉举报。
并列三项任务
-/
def check_da58e444018b_40 : Rule := ⟨"市、县（区）人民政府", "建立不文明行为举报、投诉、受理制度", "公布投诉举报电话、信箱等", ["鼓励单位和个人对不文明行为投诉举报"]⟩
theorem rule_da58e444018b_40 (x : Record) :
    review check_da58e444018b_40 x = .missing ↔ gap check_da58e444018b_40 x :=
  missing_iff check_da58e444018b_40 x
example : tests check_da58e444018b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第六条（节选）　市、县（区）人民政府应当制定政策，鼓励社会资本和社会力量参与文物保护和利用。
并列两项任务
-/
def check_0cf3cf18efbb_6 : Rule := ⟨"市、县（区）人民政府", "制定政策", "鼓励社会资本和社会力量参与文物保护和利用", []⟩
theorem rule_0cf3cf18efbb_6 (x : Record) :
    review check_0cf3cf18efbb_6 x = .missing ↔ gap check_0cf3cf18efbb_6 x :=
  missing_iff check_0cf3cf18efbb_6 x
example : tests check_0cf3cf18efbb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第十三条（节选）　永久性绿地管理责任单位应当建立管护制度，明确日常管护责任人和管护责任；
并列两项任务
-/
def check_9fdb08eda5ed_13 : Rule := ⟨"永久性绿地管理责任单位", "建立管护制度", "明确日常管护责任人和管护责任", []⟩
theorem rule_9fdb08eda5ed_13 (x : Record) :
    review check_9fdb08eda5ed_13 x = .missing ↔ gap check_9fdb08eda5ed_13 x :=
  missing_iff check_9fdb08eda5ed_13 x
example : tests check_9fdb08eda5ed_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当组织开展湿地保护科学研究，推广应用科研成果，提高湿地保护水平。
并列三项任务
-/
def check_bfc91567ae57_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "组织开展湿地保护科学研究", "推广应用科研成果", ["提高湿地保护水平"]⟩
theorem rule_bfc91567ae57_6 (x : Record) :
    review check_bfc91567ae57_6 x = .missing ↔ gap check_bfc91567ae57_6 x :=
  missing_iff check_bfc91567ae57_6 x
example : tests check_bfc91567ae57_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三十条（节选）　市、县（区）人民政府应当建立湿地保护联合执法机制，依法查处破坏、侵占湿地的违法行为。
并列两项任务
-/
def check_bfc91567ae57_30 : Rule := ⟨"市、县（区）人民政府", "建立湿地保护联合执法机制", "依法查处破坏、侵占湿地的违法行为", []⟩
theorem rule_bfc91567ae57_30 (x : Record) :
    review check_bfc91567ae57_30 x = .missing ↔ gap check_bfc91567ae57_30 x :=
  missing_iff check_bfc91567ae57_30 x
example : tests check_bfc91567ae57_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第十六条（节选）　公安机关应当加强对餐厨垃圾收集、运输专用车辆的道路交通安全管理，依法查处利用餐厨垃圾加工的油脂进行生产经营危害环境与人身健康的犯罪行为。
并列两项任务
-/
def check_98ee892d7c26_16 : Rule := ⟨"公安机关", "加强对餐厨垃圾收集、运输专用车辆的道路交通安全管理", "依法查处利用餐厨垃圾加工的油脂进行生产经营危害环境与人身健康的犯罪行为", []⟩
theorem rule_98ee892d7c26_16 (x : Record) :
    review check_98ee892d7c26_16 x = .missing ↔ gap check_98ee892d7c26_16 x :=
  missing_iff check_98ee892d7c26_16 x
example : tests check_98ee892d7c26_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
