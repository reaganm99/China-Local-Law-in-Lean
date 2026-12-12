import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十四条（节选）　海关、边检、金融、税务等部门应当依法履行相关监管职责，落实自贸试验区投资开放、贸易便利和金融创新等政策措施，支持自贸试验区改革创新工作。
并列三项任务
-/
def check_614625c854e5_14 : Rule := ⟨"海关、边检、金融、税务等部门", "依法履行相关监管职责", "落实自贸试验区投资开放、贸易便利和金融创新等政策措施", ["支持自贸试验区改革创新工作"]⟩
theorem rule_614625c854e5_14 (x : Record) :
    review check_614625c854e5_14 x = .missing ↔ gap check_614625c854e5_14 x :=
  missing_iff check_614625c854e5_14 x
example : tests check_614625c854e5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十二条（节选）　县级以上人民政府应当支持中药材专业市场建设，发展中药材现代商贸服务，完善仓储物流、电子商务、期货交易等配套建设；
并列三项任务
-/
def check_c552c996af78_32 : Rule := ⟨"县级以上人民政府", "支持中药材专业市场建设", "发展中药材现代商贸服务", ["完善仓储物流、电子商务、期货交易等配套建设"]⟩
theorem rule_c552c996af78_32 (x : Record) :
    review check_c552c996af78_32 x = .missing ↔ gap check_c552c996af78_32 x :=
  missing_iff check_c552c996af78_32 x
example : tests check_c552c996af78_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当支持农产品批发市场、综合加工配送中心、产地集中配送中心建设，完善产地仓储保鲜设施和一体化冷链物流体系，健全农产品销售公共服务平台，推动适应农产品网络销售的供应链体系、运营服务体系和支撑保障体系建设；
并列四项任务
-/
def check_7d7d74c86e4d_10 : Rule := ⟨"县级以上人民政府及其有关部门", "支持农产品批发市场、综合加工配送中心、产地集中配送中心建设", "完善产地仓储保鲜设施和一体化冷链物流体系", ["健全农产品销售公共服务平台", "推动适应农产品网络销售的供应链体系、运营服务体系和支撑保障体系建设"]⟩
theorem rule_7d7d74c86e4d_10 (x : Record) :
    review check_7d7d74c86e4d_10 x = .missing ↔ gap check_7d7d74c86e4d_10 x :=
  missing_iff check_7d7d74c86e4d_10 x
example : tests check_7d7d74c86e4d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二十六条（节选）　各级人民政府和民政等有关行政主管部门、共青团、妇联、残联等人民团体应当建立农村留守儿童、妇女和老年人以及残疾人、困境儿童的关爱服务体系和帮扶制度，鼓励企业事业单位、社会组织和志愿者参与关爱服务和帮扶工作。
并列两项任务
-/
def check_7d7d74c86e4d_26 : Rule := ⟨"各级人民政府和民政等有关行政主管部门、共青团、妇联、残联等人民团体", "建立农村留守儿童、妇女和老年人以及残疾人、困境儿童的关爱服务体系和帮扶制度", "鼓励企业事业单位、社会组织和志愿者参与关爱服务和帮扶工作", []⟩
theorem rule_7d7d74c86e4d_26 (x : Record) :
    review check_7d7d74c86e4d_26 x = .missing ↔ gap check_7d7d74c86e4d_26 x :=
  missing_iff check_7d7d74c86e4d_26 x
example : tests check_7d7d74c86e4d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第六条（节选）　县级以上人力资源和社会保障行政主管部门、工会和企业方代表组织应当加强对协调劳动关系三方机制的建设，推动本区域内工资集体协商工作，协调解决工资集体协商工作中的相关问题。
并列三项任务
-/
def check_99a20e2e8c05_6 : Rule := ⟨"县级以上人力资源和社会保障行政主管部门、工会和企业方代表组织", "加强对协调劳动关系三方机制的建设", "推动本区域内工资集体协商工作", ["协调解决工资集体协商工作中的相关问题"]⟩
theorem rule_99a20e2e8c05_6 (x : Record) :
    review check_99a20e2e8c05_6 x = .missing ↔ gap check_99a20e2e8c05_6 x :=
  missing_iff check_99a20e2e8c05_6 x
example : tests check_99a20e2e8c05_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第五条（节选）　〔政府职责〕省、设区的市人民政府应当编制社会信用体系建设规划，建立联席会议制度，统筹社会信用体系建设，协调解决公共信用信息工作中的重大问题。
并列四项任务
-/
def check_dc5012fa6e24_5 : Rule := ⟨"〔政府职责〕省、设区的市人民政府", "编制社会信用体系建设规划", "建立联席会议制度", ["统筹社会信用体系建设", "协调解决公共信用信息工作中的重大问题"]⟩
theorem rule_dc5012fa6e24_5 (x : Record) :
    review check_dc5012fa6e24_5 x = .missing ↔ gap check_dc5012fa6e24_5 x :=
  missing_iff check_dc5012fa6e24_5 x
example : tests check_dc5012fa6e24_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第八条（节选）　〔健全机制〕各级人民政府及其有关部门应当建立守信激励和失信惩戒机制，推进信用评价、信用报告等信用服务的推广应用，提高社会管理和公共服务水平。
并列三项任务
-/
def check_dc5012fa6e24_8 : Rule := ⟨"〔健全机制〕各级人民政府及其有关部门", "建立守信激励和失信惩戒机制", "推进信用评价、信用报告等信用服务的推广应用", ["提高社会管理和公共服务水平"]⟩
theorem rule_dc5012fa6e24_8 (x : Record) :
    review check_dc5012fa6e24_8 x = .missing ↔ gap check_dc5012fa6e24_8 x :=
  missing_iff check_dc5012fa6e24_8 x
example : tests check_dc5012fa6e24_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第九条（节选）　〔政府推动〕省、设区的市人民政府应当支持和协调有关机关和组织建立健全本行业、本系统信用信息体系，提供经费保障，推动行业信用建设。
并列三项任务
-/
def check_dc5012fa6e24_9 : Rule := ⟨"〔政府推动〕省、设区的市人民政府", "支持和协调有关机关和组织建立健全本行业、本系统信用信息体系", "提供经费保障", ["推动行业信用建设"]⟩
theorem rule_dc5012fa6e24_9 (x : Record) :
    review check_dc5012fa6e24_9 x = .missing ↔ gap check_dc5012fa6e24_9 x :=
  missing_iff check_dc5012fa6e24_9 x
example : tests check_dc5012fa6e24_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第六十六条（节选）　县级以上民政、体育、住房城乡建设等部门应当推进适合老年人体育健身的场地设施建设和使用，支持建立多种类型的老年人体育组织，普及健身知识，组织开展老年人体育健身活动。
并列四项任务
-/
def check_a2b3d4085241_66 : Rule := ⟨"县级以上民政、体育、住房城乡建设等部门", "推进适合老年人体育健身的场地设施建设和使用", "支持建立多种类型的老年人体育组织", ["普及健身知识", "组织开展老年人体育健身活动"]⟩
theorem rule_a2b3d4085241_66 (x : Record) :
    review check_a2b3d4085241_66 x = .missing ↔ gap check_a2b3d4085241_66 x :=
  missing_iff check_a2b3d4085241_66 x
example : tests check_a2b3d4085241_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十四条（节选）　县级人大常委会应当组织人大街道工委组成人员、工作人员参加人大业务培训，提高其工作能力和水平。
并列两项任务
-/
def check_87fbb739f86f_14 : Rule := ⟨"县级人大常委会", "组织人大街道工委组成人员、工作人员参加人大业务培训", "提高其工作能力和水平", []⟩
theorem rule_87fbb739f86f_14 (x : Record) :
    review check_87fbb739f86f_14 x = .missing ↔ gap check_87fbb739f86f_14 x :=
  missing_iff check_87fbb739f86f_14 x
example : tests check_87fbb739f86f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第六条（节选）　省、设区的市人民政府应当加强司法鉴定管理工作领导和协调，推进司法鉴定统一管理体制的建立和完善。
并列两项任务
-/
def check_081fce7e2528_6 : Rule := ⟨"省、设区的市人民政府", "加强司法鉴定管理工作领导和协调", "推进司法鉴定统一管理体制的建立和完善", []⟩
theorem rule_081fce7e2528_6 (x : Record) :
    review check_081fce7e2528_6 x = .missing ↔ gap check_081fce7e2528_6 x :=
  missing_iff check_081fce7e2528_6 x
example : tests check_081fce7e2528_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第十七条（节选）　新闻出版部门、哲学社会科学机构应当完善哲学社会科学成果出版资助制度，支持哲学社会科学成果出版。
并列两项任务
-/
def check_e73d1826ba70_17 : Rule := ⟨"新闻出版部门、哲学社会科学机构", "完善哲学社会科学成果出版资助制度", "支持哲学社会科学成果出版", []⟩
theorem rule_e73d1826ba70_17 (x : Record) :
    review check_e73d1826ba70_17 x = .missing ↔ gap check_e73d1826ba70_17 x :=
  missing_iff check_e73d1826ba70_17 x
example : tests check_e73d1826ba70_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五条（节选）　省和设区的市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_83bf6fcfef56_5 : Rule := ⟨"省和设区的市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_83bf6fcfef56_5 (x : Record) :
    review check_83bf6fcfef56_5 x = .missing ↔ gap check_83bf6fcfef56_5 x :=
  missing_iff check_83bf6fcfef56_5 x
example : tests check_83bf6fcfef56_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十二条（节选）　城市管理综合执法人员应当配备执法记录仪，记录执法过程。
并列两项任务
-/
def check_472d861e4bd9_22 : Rule := ⟨"城市管理综合执法人员", "配备执法记录仪", "记录执法过程", []⟩
theorem rule_472d861e4bd9_22 (x : Record) :
    review check_472d861e4bd9_22 x = .missing ↔ gap check_472d861e4bd9_22 x :=
  missing_iff check_472d861e4bd9_22 x
example : tests check_472d861e4bd9_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当加强政务数据开发利用和共享，统筹推进电信、广电、能源、交通、金融等跨行业跨领域大数据协同应用；
并列两项任务
-/
def check_81c10b79a073_33 : Rule := ⟨"县级以上人民政府及其有关部门", "加强政务数据开发利用和共享", "统筹推进电信、广电、能源、交通、金融等跨行业跨领域大数据协同应用", []⟩
theorem rule_81c10b79a073_33 (x : Record) :
    review check_81c10b79a073_33 x = .missing ↔ gap check_81c10b79a073_33 x :=
  missing_iff check_81c10b79a073_33 x
example : tests check_81c10b79a073_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十六条（节选）　大数据主管部门应当健全相关安全管控体系，建立政务数据安全风险评估、监测预警、应急处置等制度，保障数据共享交换平台安全可靠运行。
并列三项任务
-/
def check_81c10b79a073_66 : Rule := ⟨"大数据主管部门", "健全相关安全管控体系", "建立政务数据安全风险评估、监测预警、应急处置等制度", ["保障数据共享交换平台安全可靠运行"]⟩
theorem rule_81c10b79a073_66 (x : Record) :
    review check_81c10b79a073_66 x = .missing ↔ gap check_81c10b79a073_66 x :=
  missing_iff check_81c10b79a073_66 x
example : tests check_81c10b79a073_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第二十二条（节选）　县级以上林业行政主管部门应当组织修复质量评价，规范天然林保护修复档案管理。
并列两项任务
-/
def check_06f6b2a2872b_22 : Rule := ⟨"县级以上林业行政主管部门", "组织修复质量评价", "规范天然林保护修复档案管理", []⟩
theorem rule_06f6b2a2872b_22 (x : Record) :
    review check_06f6b2a2872b_22 x = .missing ↔ gap check_06f6b2a2872b_22 x :=
  missing_iff check_06f6b2a2872b_22 x
example : tests check_06f6b2a2872b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第七条（节选）　负有安全生产监督管理职责的部门应当依法履行相关行业、领域安全生产监督管理职责，制定相关行业规范和地方标准，加强安全生产的监管和执法。
并列三项任务
-/
def check_a97f9804cb12_7 : Rule := ⟨"负有安全生产监督管理职责的部门", "依法履行相关行业、领域安全生产监督管理职责", "制定相关行业规范和地方标准", ["加强安全生产的监管和执法"]⟩
theorem rule_a97f9804cb12_7 (x : Record) :
    review check_a97f9804cb12_7 x = .missing ↔ gap check_a97f9804cb12_7 x :=
  missing_iff check_a97f9804cb12_7 x
example : tests check_a97f9804cb12_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当鼓励和引导中小企业创立企业品牌，加大对中小企业海外知识产权维权援助；
并列两项任务
-/
def check_4bdb5d66fb2b_40 : Rule := ⟨"县级以上人民政府及其有关部门", "鼓励和引导中小企业创立企业品牌", "加大对中小企业海外知识产权维权援助", []⟩
theorem rule_4bdb5d66fb2b_40 (x : Record) :
    review check_4bdb5d66fb2b_40 x = .missing ↔ gap check_4bdb5d66fb2b_40 x :=
  missing_iff check_4bdb5d66fb2b_40 x
example : tests check_4bdb5d66fb2b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十七条（节选）　县级以上教育行政部门应当建立学校校长、教师交流制度，采取多种方式，帮助农村边远学校和城镇薄弱学校提高教育教学和管理水平。
并列三项任务
-/
def check_d267e6151080_27 : Rule := ⟨"县级以上教育行政部门", "建立学校校长、教师交流制度", "采取多种方式", ["帮助农村边远学校和城镇薄弱学校提高教育教学和管理水平"]⟩
theorem rule_d267e6151080_27 (x : Record) :
    review check_d267e6151080_27 x = .missing ↔ gap check_d267e6151080_27 x :=
  missing_iff check_d267e6151080_27 x
example : tests check_d267e6151080_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当采取多种形式开展家庭美德和反家庭暴力宣传教育，普及反家庭暴力知识。
并列两项任务
-/
def check_9820746e7b81_9 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", "采取多种形式开展家庭美德和反家庭暴力宣传教育", "普及反家庭暴力知识", []⟩
theorem rule_9820746e7b81_9 (x : Record) :
    review check_9820746e7b81_9 x = .missing ↔ gap check_9820746e7b81_9 x :=
  missing_iff check_9820746e7b81_9 x
example : tests check_9820746e7b81_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十六条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当开展反家庭暴力以案释法和警示教育工作，做好典型案例的收集、整理和发布。
并列两项任务
-/
def check_9820746e7b81_16 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "开展反家庭暴力以案释法和警示教育工作", "做好典型案例的收集、整理和发布", []⟩
theorem rule_9820746e7b81_16 (x : Record) :
    review check_9820746e7b81_16 x = .missing ↔ gap check_9820746e7b81_16 x :=
  missing_iff check_9820746e7b81_16 x
example : tests check_9820746e7b81_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第六条（节选）　人民法院、人民检察院应当发挥职能作用，做好妇女权益保障工作。
并列两项任务
-/
def check_14f4b20b85f3_6 : Rule := ⟨"人民法院、人民检察院", "发挥职能作用", "做好妇女权益保障工作", []⟩
theorem rule_14f4b20b85f3_6 (x : Record) :
    review check_14f4b20b85f3_6 x = .missing ↔ gap check_14f4b20b85f3_6 x :=
  missing_iff check_14f4b20b85f3_6 x
example : tests check_14f4b20b85f3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十四条（节选）　国家机关、群团组织、企业事业单位应当加强对女干部的培训，保障女干部培训的机会，提高女干部政治文化素质和决策管理能力。
并列三项任务
-/
def check_14f4b20b85f3_14 : Rule := ⟨"国家机关、群团组织、企业事业单位", "加强对女干部的培训", "保障女干部培训的机会", ["提高女干部政治文化素质和决策管理能力"]⟩
theorem rule_14f4b20b85f3_14 (x : Record) :
    review check_14f4b20b85f3_14 x = .missing ↔ gap check_14f4b20b85f3_14 x :=
  missing_iff check_14f4b20b85f3_14 x
example : tests check_14f4b20b85f3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十八条（节选）　县级以上民政、教育等部门应当采取措施，促进慈善事业的理论研究、组织管理、项目实施、专业服务和宣传推广等方面的人才培养。
并列两项任务
-/
def check_ede803ddb212_48 : Rule := ⟨"县级以上民政、教育等部门", "采取措施", "促进慈善事业的理论研究、组织管理、项目实施、专业服务和宣传推广等方面的人才培养", []⟩
theorem rule_ede803ddb212_48 (x : Record) :
    review check_ede803ddb212_48 x = .missing ↔ gap check_ede803ddb212_48 x :=
  missing_iff check_ede803ddb212_48 x
example : tests check_ede803ddb212_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十六条（节选）　教育、卫生健康部门应当指导学校加强未成年人心理健康教育，开展心理健康状况评估与监测工作，提供心理疾病防治等卫生保健服务；
并列三项任务
-/
def check_22c5cd8c48b6_46 : Rule := ⟨"教育、卫生健康部门", "指导学校加强未成年人心理健康教育", "开展心理健康状况评估与监测工作", ["提供心理疾病防治等卫生保健服务"]⟩
theorem rule_22c5cd8c48b6_46 (x : Record) :
    review check_22c5cd8c48b6_46 x = .missing ↔ gap check_22c5cd8c48b6_46 x :=
  missing_iff check_22c5cd8c48b6_46 x
example : tests check_22c5cd8c48b6_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第三十九条（节选）　县级以上人民政府及其商务、发展改革、司法行政、市场监督管理、外事等有关部门和相关人民团体应当充分发挥职能优势，建立健全涉外法律、政策、风险提示等方面综合服务机制，组织民营经济组织及其经营者参加对外贸易、境外投资、贸易摩擦应对等方面的培训，加强对民营经济组织开拓国际市场、海外投资、维护海外合法权益等方面的指导和服务。
并列四项任务
-/
def check_5824505e4a11_39 : Rule := ⟨"县级以上人民政府及其商务、发展改革、司法行政、市场监督管理、外事等有关部门和相关人民团体", "充分发挥职能优势", "建立健全涉外法律、政策、风险提示等方面综合服务机制", ["组织民营经济组织及其经营者参加对外贸易、境外投资、贸易摩擦应对等方面的培训", "加强对民营经济组织开拓国际市场、海外投资、维护海外合法权益等方面的指导和服务"]⟩
theorem rule_5824505e4a11_39 (x : Record) :
    review check_5824505e4a11_39 x = .missing ↔ gap check_5824505e4a11_39 x :=
  missing_iff check_5824505e4a11_39 x
example : tests check_5824505e4a11_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第八条（节选）　渔业行政主管部门应当组织做好种苗繁育、培育和供应工作，加强渔业科学技术研究、推广和技术培训，提供技术服务。
并列三项任务
-/
def check_94e5dbdee1f6_8 : Rule := ⟨"渔业行政主管部门", "组织做好种苗繁育、培育和供应工作", "加强渔业科学技术研究、推广和技术培训", ["提供技术服务"]⟩
theorem rule_94e5dbdee1f6_8 (x : Record) :
    review check_94e5dbdee1f6_8 x = .missing ↔ gap check_94e5dbdee1f6_8 x :=
  missing_iff check_94e5dbdee1f6_8 x
example : tests check_94e5dbdee1f6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十一条（节选）　工会、共青团、妇联等人民团体应当发挥各自优势，组织开展禁毒宣传教育、社会帮扶、志愿服务活动等工作。
并列两项任务
-/
def check_22c99d627fbe_11 : Rule := ⟨"工会、共青团、妇联等人民团体", "发挥各自优势", "组织开展禁毒宣传教育、社会帮扶、志愿服务活动等工作", []⟩
theorem rule_22c99d627fbe_11 (x : Record) :
    review check_22c99d627fbe_11 x = .missing ↔ gap check_22c99d627fbe_11 x :=
  missing_iff check_22c99d627fbe_11 x
example : tests check_22c99d627fbe_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第八条（节选）　省农业农村、林业行政主管部门应当组织开展省内种质资源普查，做好种质资源的收集、整理、鉴定、登记、保存、交流、利用和安全管控工作，加强种质资源的基础性、公益性研究。
并列三项任务
-/
def check_ca61f025824a_8 : Rule := ⟨"省农业农村、林业行政主管部门", "组织开展省内种质资源普查", "做好种质资源的收集、整理、鉴定、登记、保存、交流、利用和安全管控工作", ["加强种质资源的基础性、公益性研究"]⟩
theorem rule_ca61f025824a_8 (x : Record) :
    review check_ca61f025824a_8 x = .missing ↔ gap check_ca61f025824a_8 x :=
  missing_iff check_ca61f025824a_8 x
example : tests check_ca61f025824a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十四条（节选）　〔应急通讯保障〕电信运营企业应当保障突发事件应对通信系统畅通，保障应急指令的传输。
并列两项任务
-/
def check_8aee92e0b832_34 : Rule := ⟨"〔应急通讯保障〕电信运营企业", "保障突发事件应对通信系统畅通", "保障应急指令的传输", []⟩
theorem rule_8aee92e0b832_34 (x : Record) :
    review check_8aee92e0b832_34 x = .missing ↔ gap check_8aee92e0b832_34 x :=
  missing_iff check_8aee92e0b832_34 x
example : tests check_8aee92e0b832_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第二十九条（节选）　县级以上人民政府应当发挥粮食生产区域优势，鼓励和引导粮食加工业发展，支持粮食加工新技术、新工艺、新设备的推广应用；
并列三项任务
-/
def check_835ba899f1a9_29 : Rule := ⟨"县级以上人民政府", "发挥粮食生产区域优势", "鼓励和引导粮食加工业发展", ["支持粮食加工新技术、新工艺、新设备的推广应用"]⟩
theorem rule_835ba899f1a9_29 (x : Record) :
    review check_835ba899f1a9_29 x = .missing ↔ gap check_835ba899f1a9_29 x :=
  missing_iff check_835ba899f1a9_29 x
example : tests check_835ba899f1a9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十三条（节选）　县级以上教育、人力资源社会保障部门应当加强职业教育研究机构和专家队伍建设，组织学校、科研院所、企业等开展职业教育的政策理论、科学技术、实践应用研究，推进职业教育资源跨区域、跨行业、跨部门共建共享。
并列三项任务
-/
def check_732fcf0854bd_33 : Rule := ⟨"县级以上教育、人力资源社会保障部门", "加强职业教育研究机构和专家队伍建设", "组织学校、科研院所、企业等开展职业教育的政策理论、科学技术、实践应用研究", ["推进职业教育资源跨区域、跨行业、跨部门共建共享"]⟩
theorem rule_732fcf0854bd_33 (x : Record) :
    review check_732fcf0854bd_33 x = .missing ↔ gap check_732fcf0854bd_33 x :=
  missing_iff check_732fcf0854bd_33 x
example : tests check_732fcf0854bd_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十五条（节选）　县级以上人民政府应当完善职业教育教师培养培训体系和企业实践制度，提升教师理论教学水平和实践教学能力；
并列两项任务
-/
def check_732fcf0854bd_35 : Rule := ⟨"县级以上人民政府", "完善职业教育教师培养培训体系和企业实践制度", "提升教师理论教学水平和实践教学能力", []⟩
theorem rule_732fcf0854bd_35 (x : Record) :
    review check_732fcf0854bd_35 x = .missing ↔ gap check_732fcf0854bd_35 x :=
  missing_iff check_732fcf0854bd_35 x
example : tests check_732fcf0854bd_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十六条（节选）　县级以上教育、人力资源社会保障部门以及其他有关部门应当建立校企人员双向流动、相互兼职的常态运行机制，促进职业学校与企业人才的合理流动、有效配置。
并列两项任务
-/
def check_732fcf0854bd_36 : Rule := ⟨"县级以上教育、人力资源社会保障部门以及其他有关部门", "建立校企人员双向流动、相互兼职的常态运行机制", "促进职业学校与企业人才的合理流动、有效配置", []⟩
theorem rule_732fcf0854bd_36 (x : Record) :
    review check_732fcf0854bd_36 x = .missing ↔ gap check_732fcf0854bd_36 x :=
  missing_iff check_732fcf0854bd_36 x
example : tests check_732fcf0854bd_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第五条（节选）　各级人民政府应当加强对防洪工作的统一领导，健全保障机制，加大基础性投入，加强防洪工程设施和应急救援力量建设；
并列四项任务
-/
def check_0fe6b905fee2_5 : Rule := ⟨"各级人民政府", "加强对防洪工作的统一领导", "健全保障机制", ["加大基础性投入", "加强防洪工程设施和应急救援力量建设"]⟩
theorem rule_0fe6b905fee2_5 (x : Record) :
    review check_0fe6b905fee2_5 x = .missing ↔ gap check_0fe6b905fee2_5 x :=
  missing_iff check_0fe6b905fee2_5 x
example : tests check_0fe6b905fee2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十条（节选）　城市人民政府应当统筹城市防洪和排涝工作，加强城市防洪排涝设施建设和管理，完善城市洪涝灾害监测预警机制，健全城市防灾减灾体系，提升城市洪涝灾害防御和应对能力。
并列五项任务
-/
def check_0fe6b905fee2_10 : Rule := ⟨"城市人民政府", "统筹城市防洪和排涝工作", "加强城市防洪排涝设施建设和管理", ["完善城市洪涝灾害监测预警机制", "健全城市防灾减灾体系", "提升城市洪涝灾害防御和应对能力"]⟩
theorem rule_0fe6b905fee2_10 (x : Record) :
    review check_0fe6b905fee2_10 x = .missing ↔ gap check_0fe6b905fee2_10 x :=
  missing_iff check_0fe6b905fee2_10 x
example : tests check_0fe6b905fee2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十八条（节选）　教育部门应当制定法治宣传教育规划，指导学校开展未成年学生法治宣传教育。
并列两项任务
-/
def check_77f92a76a749_18 : Rule := ⟨"教育部门", "制定法治宣传教育规划", "指导学校开展未成年学生法治宣传教育", []⟩
theorem rule_77f92a76a749_18 (x : Record) :
    review check_77f92a76a749_18 x = .missing ↔ gap check_77f92a76a749_18 x :=
  missing_iff check_77f92a76a749_18 x
example : tests check_77f92a76a749_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十二条（节选）　社会工作服务机构应当加强专业能力建设，开展专业服务，提高服务质量。
并列三项任务
-/
def check_77f92a76a749_32 : Rule := ⟨"社会工作服务机构", "加强专业能力建设", "开展专业服务", ["提高服务质量"]⟩
theorem rule_77f92a76a749_32 (x : Record) :
    review check_77f92a76a749_32 x = .missing ↔ gap check_77f92a76a749_32 x :=
  missing_iff check_77f92a76a749_32 x
example : tests check_77f92a76a749_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第八条（节选）　延安革命旧址所有人、使用人、管理人应当遵守有关法律、法规规定，履行日常维护义务，支持、配合延安革命旧址保护、管理和利用工作。
并列三项任务
-/
def check_d3a5f625d69f_8 : Rule := ⟨"延安革命旧址所有人、使用人、管理人", "遵守有关法律、法规规定", "履行日常维护义务", ["支持、配合延安革命旧址保护、管理和利用工作"]⟩
theorem rule_d3a5f625d69f_8 (x : Record) :
    review check_d3a5f625d69f_8 x = .missing ↔ gap check_d3a5f625d69f_8 x :=
  missing_iff check_d3a5f625d69f_8 x
example : tests check_d3a5f625d69f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十七条（节选）　延安市、县（市、区）文物行政主管部门应当组织开展与革命旧址相关的可移动文物、资料的征集和认定工作，充实革命旧址陈列展示内容。
并列两项任务
-/
def check_d3a5f625d69f_27 : Rule := ⟨"延安市、县（市、区）文物行政主管部门", "组织开展与革命旧址相关的可移动文物、资料的征集和认定工作", "充实革命旧址陈列展示内容", []⟩
theorem rule_d3a5f625d69f_27 (x : Record) :
    review check_d3a5f625d69f_27 x = .missing ↔ gap check_d3a5f625d69f_27 x :=
  missing_iff check_d3a5f625d69f_27 x
example : tests check_d3a5f625d69f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十条（节选）　承包单位必须接受监理单位的监理，提供技术、经济资料。
并列两项任务
-/
def check_7e62a9b07b49_40 : Rule := ⟨"承包单位", "接受监理单位的监理", "提供技术、经济资料", []⟩
theorem rule_7e62a9b07b49_40 (x : Record) :
    review check_7e62a9b07b49_40 x = .missing ↔ gap check_7e62a9b07b49_40 x :=
  missing_iff check_7e62a9b07b49_40 x
example : tests check_7e62a9b07b49_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十一条（节选）　律师协会应当建立健全党的建设工作管理制度、行业管理制度，完善议事、决策、执行和监督机制。
并列两项任务
-/
def check_90dd1051502b_51 : Rule := ⟨"律师协会", "建立健全党的建设工作管理制度、行业管理制度", "完善议事、决策、执行和监督机制", []⟩
theorem rule_90dd1051502b_51 (x : Record) :
    review check_90dd1051502b_51 x = .missing ↔ gap check_90dd1051502b_51 x :=
  missing_iff check_90dd1051502b_51 x
example : tests check_90dd1051502b_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十三条（节选）　旅游客运经营者应当加强对从业人员交通安全和法制、职业道德教育，保障服务质量和运输安全。
并列两项任务
-/
def check_115f71d614de_43 : Rule := ⟨"旅游客运经营者", "加强对从业人员交通安全和法制、职业道德教育", "保障服务质量和运输安全", []⟩
theorem rule_115f71d614de_43 (x : Record) :
    review check_115f71d614de_43 x = .missing ↔ gap check_115f71d614de_43 x :=
  missing_iff check_115f71d614de_43 x
example : tests check_115f71d614de_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十四条（节选）　县（市、区）、乡（镇）人民政府以及村民委员会应当加强乡村旅游公共厕所、垃圾收集容器、垃圾集中处理场所等环境卫生基础设施建设和改造，组织开展杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及清除其孳生地的活动，改善乡村旅游地的环境卫生。
并列三项任务
-/
def check_115f71d614de_54 : Rule := ⟨"县（市、区）、乡（镇）人民政府以及村民委员会", "加强乡村旅游公共厕所、垃圾收集容器、垃圾集中处理场所等环境卫生基础设施建设和改造", "组织开展杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及清除其孳生地的活动", ["改善乡村旅游地的环境卫生"]⟩
theorem rule_115f71d614de_54 (x : Record) :
    review check_115f71d614de_54 x = .missing ↔ gap check_115f71d614de_54 x :=
  missing_iff check_115f71d614de_54 x
example : tests check_115f71d614de_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第七十三条（节选）　县级以上旅游行政主管部门、人力资源和社会保障部门、有关工会组织应当指导督促旅行社按照旅游法、劳动法、劳动合同法等法律、法规规定与导游签订劳动合同，保障导游的合法权益。
并列两项任务
-/
def check_115f71d614de_73 : Rule := ⟨"县级以上旅游行政主管部门、人力资源和社会保障部门、有关工会组织", "指导督促旅行社按照旅游法、劳动法、劳动合同法等法律、法规规定与导游签订劳动合同", "保障导游的合法权益", []⟩
theorem rule_115f71d614de_73 (x : Record) :
    review check_115f71d614de_73 x = .missing ↔ gap check_115f71d614de_73 x :=
  missing_iff check_115f71d614de_73 x
example : tests check_115f71d614de_73 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第八条（节选）　各级机关应当加强对机关运行保障经费的管理，提高资金使用效益，并接受社会监督。
并列三项任务
-/
def check_c400b3f14503_8 : Rule := ⟨"各级机关", "加强对机关运行保障经费的管理", "提高资金使用效益", ["并接受社会监督"]⟩
theorem rule_c400b3f14503_8 (x : Record) :
    review check_c400b3f14503_8 x = .missing ↔ gap check_c400b3f14503_8 x :=
  missing_iff check_c400b3f14503_8 x
example : tests check_c400b3f14503_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十七条（节选）　森林公园管理组织应当加强濒危、珍稀野生动植物保护，定期组织调查，建立管理档案；
并列三项任务
-/
def check_47c4715ba7f8_27 : Rule := ⟨"森林公园管理组织", "加强濒危、珍稀野生动植物保护", "定期组织调查", ["建立管理档案"]⟩
theorem rule_47c4715ba7f8_27 (x : Record) :
    review check_47c4715ba7f8_27 x = .missing ↔ gap check_47c4715ba7f8_27 x :=
  missing_iff check_47c4715ba7f8_27 x
example : tests check_47c4715ba7f8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十五条（节选）　省住房城乡建设主管部门应当组织编制农房建设绿色技术导则以及设计图集等，免费提供给农村自建住宅使用。
并列两项任务
-/
def check_60dc079f50f2_55 : Rule := ⟨"省住房城乡建设主管部门", "组织编制农房建设绿色技术导则以及设计图集等", "免费提供给农村自建住宅使用", []⟩
theorem rule_60dc079f50f2_55 (x : Record) :
    review check_60dc079f50f2_55 x = .missing ↔ gap check_60dc079f50f2_55 x :=
  missing_iff check_60dc079f50f2_55 x
example : tests check_60dc079f50f2_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十四条（节选）　交通运输主管部门应当加强对航道及其设施的监测、养护，保障船舶安全通行。
并列两项任务
-/
def check_6a6d80b280cc_14 : Rule := ⟨"交通运输主管部门", "加强对航道及其设施的监测、养护", "保障船舶安全通行", []⟩
theorem rule_6a6d80b280cc_14 (x : Record) :
    review check_6a6d80b280cc_14 x = .missing ↔ gap check_6a6d80b280cc_14 x :=
  missing_iff check_6a6d80b280cc_14 x
example : tests check_6a6d80b280cc_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第三条（节选）　省人民政府应当统筹协调汉江丹江流域的水资源、水生态、水环境的保护工作，落实分级分部门管理责任。
并列两项任务
-/
def check_57107dad1d56_3 : Rule := ⟨"省人民政府", "统筹协调汉江丹江流域的水资源、水生态、水环境的保护工作", "落实分级分部门管理责任", []⟩
theorem rule_57107dad1d56_3 (x : Record) :
    review check_57107dad1d56_3 x = .missing ↔ gap check_57107dad1d56_3 x :=
  missing_iff check_57107dad1d56_3 x
example : tests check_57107dad1d56_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十条（节选）　汉江、丹江流域设区的市、县（市、区）人民政府应当组织对所辖区域各类排污口开展排查整治，明确责任主体，实施分类管理。
并列三项任务
-/
def check_57107dad1d56_20 : Rule := ⟨"汉江、丹江流域设区的市、县（市、区）人民政府", "组织对所辖区域各类排污口开展排查整治", "明确责任主体", ["实施分类管理"]⟩
theorem rule_57107dad1d56_20 (x : Record) :
    review check_57107dad1d56_20 x = .missing ↔ gap check_57107dad1d56_20 x :=
  missing_iff check_57107dad1d56_20 x
example : tests check_57107dad1d56_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十二条（节选）　县级以上人民政府应当建立健全政府部门之间的地理信息资源共建共享机制，提高地理信息资源的利用效能；
并列两项任务
-/
def check_e5abfe534a05_22 : Rule := ⟨"县级以上人民政府", "建立健全政府部门之间的地理信息资源共建共享机制", "提高地理信息资源的利用效能", []⟩
theorem rule_e5abfe534a05_22 (x : Record) :
    review check_e5abfe534a05_22 x = .missing ↔ gap check_e5abfe534a05_22 x :=
  missing_iff check_e5abfe534a05_22 x
example : tests check_e5abfe534a05_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七条（节选）　消费者应当遵守法律、法规和社会公德，依法维护自身权益。
并列两项任务
-/
def check_79513a30ca8f_7 : Rule := ⟨"消费者", "遵守法律、法规和社会公德", "依法维护自身权益", []⟩
theorem rule_79513a30ca8f_7 (x : Record) :
    review check_79513a30ca8f_7 x = .missing ↔ gap check_79513a30ca8f_7 x :=
  missing_iff check_79513a30ca8f_7 x
example : tests check_79513a30ca8f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十条（节选）　县级以上水利、农业农村主管部门应当完善渭河流域农业节水社会化服务体系，加强农业节水技术的指导、示范和培训，加快灌区骨干灌排设施建设；
并列三项任务
-/
def check_872bf1468634_40 : Rule := ⟨"县级以上水利、农业农村主管部门", "完善渭河流域农业节水社会化服务体系", "加强农业节水技术的指导、示范和培训", ["加快灌区骨干灌排设施建设"]⟩
theorem rule_872bf1468634_40 (x : Record) :
    review check_872bf1468634_40 x = .missing ↔ gap check_872bf1468634_40 x :=
  missing_iff check_872bf1468634_40 x
example : tests check_872bf1468634_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十四条（节选）　渭河流域设区的市、县（市、区）人民政府应当统筹城乡和工业集聚区污水集中处理设施、配套管网以及污泥无害化处理处置设施建设，加强对污水集中处理设施运营的监督管理，提高污水收集处理能力。
并列三项任务
-/
def check_872bf1468634_64 : Rule := ⟨"渭河流域设区的市、县（市、区）人民政府", "统筹城乡和工业集聚区污水集中处理设施、配套管网以及污泥无害化处理处置设施建设", "加强对污水集中处理设施运营的监督管理", ["提高污水收集处理能力"]⟩
theorem rule_872bf1468634_64 (x : Record) :
    review check_872bf1468634_64 x = .missing ↔ gap check_872bf1468634_64 x :=
  missing_iff check_872bf1468634_64 x
example : tests check_872bf1468634_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十九条（节选）　设区的市、县（市、区）人民政府应当落实渭河生态区保护利用规划和分区管控要求，调整优化渭河生态区产业布局，落实生态区保护治理责任。
并列三项任务
-/
def check_872bf1468634_79 : Rule := ⟨"设区的市、县（市、区）人民政府", "落实渭河生态区保护利用规划和分区管控要求", "调整优化渭河生态区产业布局", ["落实生态区保护治理责任"]⟩
theorem rule_872bf1468634_79 (x : Record) :
    review check_872bf1468634_79 x = .missing ↔ gap check_872bf1468634_79 x :=
  missing_iff check_872bf1468634_79 x
example : tests check_872bf1468634_79 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第八十五条（节选）　渭河流域县级以上人民政府应当支持开展通信网络、数据中心、物联网等新型基础设施建设，推进智能市政、智能建造等新兴基础设施建设，完善交通、水利、能源、防灾减灾等基础设施网络；
并列三项任务
-/
def check_872bf1468634_85 : Rule := ⟨"渭河流域县级以上人民政府", "支持开展通信网络、数据中心、物联网等新型基础设施建设", "推进智能市政、智能建造等新兴基础设施建设", ["完善交通、水利、能源、防灾减灾等基础设施网络"]⟩
theorem rule_872bf1468634_85 (x : Record) :
    review check_872bf1468634_85 x = .missing ↔ gap check_872bf1468634_85 x :=
  missing_iff check_872bf1468634_85 x
example : tests check_872bf1468634_85 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第九十八条（节选）　县级以上人民政府及其水利、生态环境、公安、财政、自然资源、农业农村、文化和旅游、应急管理、林业等主管部门应当依法履行监督管理和行政执法职责，做好渭河流域生态环境保护治理的监督管理工作。
并列两项任务
-/
def check_872bf1468634_98 : Rule := ⟨"县级以上人民政府及其水利、生态环境、公安、财政、自然资源、农业农村、文化和旅游、应急管理、林业等主管部门", "依法履行监督管理和行政执法职责", "做好渭河流域生态环境保护治理的监督管理工作", []⟩
theorem rule_872bf1468634_98 (x : Record) :
    review check_872bf1468634_98 x = .missing ↔ gap check_872bf1468634_98 x :=
  missing_iff check_872bf1468634_98 x
example : tests check_872bf1468634_98 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十五条（节选）　县级以上生态环境、市场监督管理和其他负有生态环境监测服务监督管理职责的部门应当建立联合执法机制，鼓励通过非现场检查、使用非接触式技术手段定期对本辖区生态环境监测机构及其生态环境监测活动开展日常监督检查；
并列两项任务
-/
def check_459b02bc5b9d_15 : Rule := ⟨"县级以上生态环境、市场监督管理和其他负有生态环境监测服务监督管理职责的部门", "建立联合执法机制", "鼓励通过非现场检查、使用非接触式技术手段定期对本辖区生态环境监测机构及其生态环境监测活动开展日常监督检查", []⟩
theorem rule_459b02bc5b9d_15 (x : Record) :
    review check_459b02bc5b9d_15 x = .missing ↔ gap check_459b02bc5b9d_15 x :=
  missing_iff check_459b02bc5b9d_15 x
example : tests check_459b02bc5b9d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第七条（节选）　县级以上环境卫生主管部门应当组织生活垃圾集中收集、转运、处理设施对公众开放，健全生活垃圾分类示范教育场所。
并列两项任务
-/
def check_8c4495325ef9_7 : Rule := ⟨"县级以上环境卫生主管部门", "组织生活垃圾集中收集、转运、处理设施对公众开放", "健全生活垃圾分类示范教育场所", []⟩
theorem rule_8c4495325ef9_7 (x : Record) :
    review check_8c4495325ef9_7 x = .missing ↔ gap check_8c4495325ef9_7 x :=
  missing_iff check_8c4495325ef9_7 x
example : tests check_8c4495325ef9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十七条（节选）　设区的市、县（市、区）人民政府应当指导、推动和监督低值可回收物的回收工作，组织有关部门制定、更新并公布低值可回收物目录、优惠政策和激励措施，引导企业参与低值可回收物的回收利用。
并列三项任务
-/
def check_8c4495325ef9_37 : Rule := ⟨"设区的市、县（市、区）人民政府", "指导、推动和监督低值可回收物的回收工作", "组织有关部门制定、更新并公布低值可回收物目录、优惠政策和激励措施", ["引导企业参与低值可回收物的回收利用"]⟩
theorem rule_8c4495325ef9_37 (x : Record) :
    review check_8c4495325ef9_37 x = .missing ↔ gap check_8c4495325ef9_37 x :=
  missing_iff check_8c4495325ef9_37 x
example : tests check_8c4495325ef9_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十九条（节选）　县级以上商务、文化旅游、市场监督管理等部门应当推动建立老字号名录管理机制，加强老字号与商标一体化保护。
并列两项任务
-/
def check_4c67cd539f8b_19 : Rule := ⟨"县级以上商务、文化旅游、市场监督管理等部门", "推动建立老字号名录管理机制", "加强老字号与商标一体化保护", []⟩
theorem rule_4c67cd539f8b_19 (x : Record) :
    review check_4c67cd539f8b_19 x = .missing ↔ gap check_4c67cd539f8b_19 x :=
  missing_iff check_4c67cd539f8b_19 x
example : tests check_4c67cd539f8b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十一条（节选）　省人民政府及知识产权主管部门、负有知识产权保护职责的部门及其他有关部门应当完善知识产权转移转化体制机制，提升知识产权转移转化效益。
并列两项任务
-/
def check_4c67cd539f8b_21 : Rule := ⟨"省人民政府及知识产权主管部门、负有知识产权保护职责的部门及其他有关部门", "完善知识产权转移转化体制机制", "提升知识产权转移转化效益", []⟩
theorem rule_4c67cd539f8b_21 (x : Record) :
    review check_4c67cd539f8b_21 x = .missing ↔ gap check_4c67cd539f8b_21 x :=
  missing_iff check_4c67cd539f8b_21 x
example : tests check_4c67cd539f8b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十六条（节选）　县级以上知识产权主管部门、负有知识产权保护职责的部门应当运用信息技术，建立健全知识产权纠纷网上处理机制，运用源头追溯、实时监测、在线识别、网络存证、统计分析、跟踪预警等技术手段，依法查处知识产权违法行为。
并列四项任务
-/
def check_4c67cd539f8b_26 : Rule := ⟨"县级以上知识产权主管部门、负有知识产权保护职责的部门", "运用信息技术", "建立健全知识产权纠纷网上处理机制", ["运用源头追溯、实时监测、在线识别、网络存证、统计分析、跟踪预警等技术手段", "依法查处知识产权违法行为"]⟩
theorem rule_4c67cd539f8b_26 (x : Record) :
    review check_4c67cd539f8b_26 x = .missing ↔ gap check_4c67cd539f8b_26 x :=
  missing_iff check_4c67cd539f8b_26 x
example : tests check_4c67cd539f8b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十五条（节选）　企业、高等院校、科研机构应当加强知识产权规范化管理，建立健全覆盖科技创新全类型、全流程的知识产权管理制度。
并列两项任务
-/
def check_4c67cd539f8b_55 : Rule := ⟨"企业、高等院校、科研机构", "加强知识产权规范化管理", "建立健全覆盖科技创新全类型、全流程的知识产权管理制度", []⟩
theorem rule_4c67cd539f8b_55 (x : Record) :
    review check_4c67cd539f8b_55 x = .missing ↔ gap check_4c67cd539f8b_55 x :=
  missing_iff check_4c67cd539f8b_55 x
example : tests check_4c67cd539f8b_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十八条（节选）　石峁遗址管理机构应当开展相关专业领域的理论及应用研究，提高业务水平，促进专业人才的成长；
并列三项任务
-/
def check_e26d9d33de57_28 : Rule := ⟨"石峁遗址管理机构", "开展相关专业领域的理论及应用研究", "提高业务水平", ["促进专业人才的成长"]⟩
theorem rule_e26d9d33de57_28 (x : Record) :
    review check_e26d9d33de57_28 x = .missing ↔ gap check_e26d9d33de57_28 x :=
  missing_iff check_e26d9d33de57_28 x
example : tests check_e26d9d33de57_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十一条（节选）　县级以上教育、文化旅游行政主管部门应当推动开展秦腔艺术进校园活动，推进中华优秀传统文化传承发展。
并列两项任务
-/
def check_e4bf013a2fbe_21 : Rule := ⟨"县级以上教育、文化旅游行政主管部门", "推动开展秦腔艺术进校园活动", "推进中华优秀传统文化传承发展", []⟩
theorem rule_e4bf013a2fbe_21 (x : Record) :
    review check_e4bf013a2fbe_21 x = .missing ↔ gap check_e4bf013a2fbe_21 x :=
  missing_iff check_e4bf013a2fbe_21 x
example : tests check_e4bf013a2fbe_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十二条（节选）　县级以上文化旅游、市场监督等有关部门应当加强对秦腔艺术演出市场的监督管理，推动秦腔艺术演出市场健康发展。
并列两项任务
-/
def check_e4bf013a2fbe_32 : Rule := ⟨"县级以上文化旅游、市场监督等有关部门", "加强对秦腔艺术演出市场的监督管理", "推动秦腔艺术演出市场健康发展", []⟩
theorem rule_e4bf013a2fbe_32 (x : Record) :
    review check_e4bf013a2fbe_32 x = .missing ↔ gap check_e4bf013a2fbe_32 x :=
  missing_iff check_e4bf013a2fbe_32 x
example : tests check_e4bf013a2fbe_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第十三条（节选）　文化、广播电视、新闻出版行政部门应当组织新闻媒体开展艾滋病防治宣传教育工作，督促和检查落实情况。
并列两项任务
-/
def check_cd25b39cb4e5_13 : Rule := ⟨"文化、广播电视、新闻出版行政部门", "组织新闻媒体开展艾滋病防治宣传教育工作", "督促和检查落实情况", []⟩
theorem rule_cd25b39cb4e5_13 (x : Record) :
    review check_cd25b39cb4e5_13 x = .missing ↔ gap check_cd25b39cb4e5_13 x :=
  missing_iff check_cd25b39cb4e5_13 x
example : tests check_cd25b39cb4e5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当推进节水技术创新体系建设，培育发展节水产业，推动现代信息技术与节水技术、管理和产品的深度融合；
并列三项任务
-/
def check_d0ebfe740a93_6 : Rule := ⟨"县级以上人民政府及其有关部门", "推进节水技术创新体系建设", "培育发展节水产业", ["推动现代信息技术与节水技术、管理和产品的深度融合"]⟩
theorem rule_d0ebfe740a93_6 (x : Record) :
    review check_d0ebfe740a93_6 x = .missing ↔ gap check_d0ebfe740a93_6 x :=
  missing_iff check_d0ebfe740a93_6 x
example : tests check_d0ebfe740a93_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三十五条（节选）　省发展改革行政主管部门应当建立本省重点用能单位能耗在线监测系统，加强能耗运行监测。
并列两项任务
-/
def check_4c1341e9c87e_35 : Rule := ⟨"省发展改革行政主管部门", "建立本省重点用能单位能耗在线监测系统", "加强能耗运行监测", []⟩
theorem rule_4c1341e9c87e_35 (x : Record) :
    review check_4c1341e9c87e_35 x = .missing ↔ gap check_4c1341e9c87e_35 x :=
  missing_iff check_4c1341e9c87e_35 x
example : tests check_4c1341e9c87e_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十三条（节选）　邮政企业、快递企业应当制定突发事件应急预案，建立突发事件应急机制。
并列两项任务
-/
def check_1dd78c77459d_53 : Rule := ⟨"邮政企业、快递企业", "制定突发事件应急预案", "建立突发事件应急机制", []⟩
theorem rule_1dd78c77459d_53 (x : Record) :
    review check_1dd78c77459d_53 x = .missing ↔ gap check_1dd78c77459d_53 x :=
  missing_iff check_1dd78c77459d_53 x
example : tests check_1dd78c77459d_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第三十二条（节选）　广播、电视、互联网、通信等媒体和单位应当建立地震预警信息接收播发机制，配合省地震工作主管部门及时、准确、无偿向社会公众播发地震预警信息。
并列两项任务
-/
def check_0e4ea36d8450_32 : Rule := ⟨"广播、电视、互联网、通信等媒体和单位", "建立地震预警信息接收播发机制", "配合省地震工作主管部门及时、准确、无偿向社会公众播发地震预警信息", []⟩
theorem rule_0e4ea36d8450_32 (x : Record) :
    review check_0e4ea36d8450_32 x = .missing ↔ gap check_0e4ea36d8450_32 x :=
  missing_iff check_0e4ea36d8450_32 x
example : tests check_0e4ea36d8450_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
