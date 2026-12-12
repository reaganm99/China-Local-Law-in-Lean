import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十八条（节选）　市、县（区）人民政府应当制定相关措施，引导、支持符合环保要求、有一定规模和经营规范的再生资源综合利用企业和再生资源回收、加工企业发展连锁经营，开展便民、快捷的服务。
并列三项任务
-/
def check_b32ac3500a45_28 : Rule := ⟨"市、县（区）人民政府", "制定相关措施", "引导、支持符合环保要求、有一定规模和经营规范的再生资源综合利用企业和再生资源回收、加工企业发展连锁经营", ["开展便民、快捷的服务"]⟩
theorem rule_b32ac3500a45_28 (x : Record) :
    review check_b32ac3500a45_28 x = .missing ↔ gap check_b32ac3500a45_28 x :=
  missing_iff check_b32ac3500a45_28 x
example : tests check_b32ac3500a45_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当开展依法养犬、规范养犬、文明养犬和防治狂犬病等方面的宣传教育，引导形成良好的养犬习惯和秩序。
并列两项任务
-/
def check_5432534a8641_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "开展依法养犬、规范养犬、文明养犬和防治狂犬病等方面的宣传教育", "引导形成良好的养犬习惯和秩序", []⟩
theorem rule_5432534a8641_6 (x : Record) :
    review check_5432534a8641_6 x = .missing ↔ gap check_5432534a8641_6 x :=
  missing_iff check_5432534a8641_6 x
example : tests check_5432534a8641_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十五条（节选）　市、县（区）人民政府应当组织住房和城乡建设、城市管理、水务、应急管理、公安、气象、电力和电信等部门和单位，建立内涝防治预警、会商、联动机制。
并列两项任务
-/
def check_81893798a640_15 : Rule := ⟨"市、县（区）人民政府", "组织住房和城乡建设、城市管理、水务、应急管理、公安、气象、电力和电信等部门和单位", "建立内涝防治预警、会商、联动机制", []⟩
theorem rule_81893798a640_15 (x : Record) :
    review check_81893798a640_15 x = .missing ↔ gap check_81893798a640_15 x :=
  missing_iff check_81893798a640_15 x
example : tests check_81893798a640_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十六条（节选）　市、县（区）人民政府应当组织编制排水防涝应急预案，统筹安排应对突发事件以及排涝所必需的物资。
并列两项任务
-/
def check_81893798a640_16 : Rule := ⟨"市、县（区）人民政府", "组织编制排水防涝应急预案", "统筹安排应对突发事件以及排涝所必需的物资", []⟩
theorem rule_81893798a640_16 (x : Record) :
    review check_81893798a640_16 x = .missing ↔ gap check_81893798a640_16 x :=
  missing_iff check_81893798a640_16 x
example : tests check_81893798a640_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第五条（节选）　市、县（区）人民政府应当加强御河流域生态保护的领导，实行河长制，建立流域生态保护工作联席会议制度，协调解决流域生态保护重大问题，落实保护措施。
并列五项任务
-/
def check_d55b51104188_5 : Rule := ⟨"市、县（区）人民政府", "加强御河流域生态保护的领导", "实行河长制", ["建立流域生态保护工作联席会议制度", "协调解决流域生态保护重大问题", "落实保护措施"]⟩
theorem rule_d55b51104188_5 (x : Record) :
    review check_d55b51104188_5 x = .missing ↔ gap check_d55b51104188_5 x :=
  missing_iff check_d55b51104188_5 x
example : tests check_d55b51104188_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十三条（节选）　市、县（区）人民政府应当划定河流源头保护区，实施科学造林种草，提高植被覆盖率，促进生态自然修复。
并列四项任务
-/
def check_d55b51104188_13 : Rule := ⟨"市、县（区）人民政府", "划定河流源头保护区", "实施科学造林种草", ["提高植被覆盖率", "促进生态自然修复"]⟩
theorem rule_d55b51104188_13 (x : Record) :
    review check_d55b51104188_13 x = .missing ↔ gap check_d55b51104188_13 x :=
  missing_iff check_d55b51104188_13 x
example : tests check_d55b51104188_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十五条（节选）　市、县（区）精神文明建设工作机构应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明建设活动，推动文明行为促进工作。
并列两项任务
-/
def check_bfb042dda410_15 : Rule := ⟨"市、县（区）精神文明建设工作机构", "定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明建设活动", "推动文明行为促进工作", []⟩
theorem rule_bfb042dda410_15 (x : Record) :
    review check_bfb042dda410_15 x = .missing ↔ gap check_bfb042dda410_15 x :=
  missing_iff check_bfb042dda410_15 x
example : tests check_bfb042dda410_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十五条（节选）　公安机关应当加强文瀛湖景区治安管理，指导和协助文瀛湖景区管理机构采取有效措施，保护公共财产，保障游客生命财产安全。
并列四项任务
-/
def check_49f911ba85e6_15 : Rule := ⟨"公安机关", "加强文瀛湖景区治安管理", "指导和协助文瀛湖景区管理机构采取有效措施", ["保护公共财产", "保障游客生命财产安全"]⟩
theorem rule_49f911ba85e6_15 (x : Record) :
    review check_49f911ba85e6_15 x = .missing ↔ gap check_49f911ba85e6_15 x :=
  missing_iff check_49f911ba85e6_15 x
example : tests check_49f911ba85e6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第九条（节选）　市、县（区）人民政府应当制定优惠政策，鼓励国内外投资者在本行政区域依法开展旅游经营活动。
并列两项任务
-/
def check_6749ea80942f_9 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "鼓励国内外投资者在本行政区域依法开展旅游经营活动", []⟩
theorem rule_6749ea80942f_9 (x : Record) :
    review check_6749ea80942f_9 x = .missing ↔ gap check_6749ea80942f_9 x :=
  missing_iff check_6749ea80942f_9 x
example : tests check_6749ea80942f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十三条（节选）　市、县（区）人民政府应当扶持开发具有地方特色、民俗特点、文化内涵的旅游纪念品、土特产品、工艺品等旅游商品，促进旅游商品的产业化、品牌化。
并列两项任务
-/
def check_6749ea80942f_13 : Rule := ⟨"市、县（区）人民政府", "扶持开发具有地方特色、民俗特点、文化内涵的旅游纪念品、土特产品、工艺品等旅游商品", "促进旅游商品的产业化、品牌化", []⟩
theorem rule_6749ea80942f_13 (x : Record) :
    review check_6749ea80942f_13 x = .missing ↔ gap check_6749ea80942f_13 x :=
  missing_iff check_6749ea80942f_13 x
example : tests check_6749ea80942f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十二条（节选）　市、县（区）人民政府应当加强旅游执法队伍建设，完善旅游执法专业装备配备，创新监管执法手段，提高科技运用水平，加强旅游市场监管。
并列五项任务
-/
def check_6749ea80942f_42 : Rule := ⟨"市、县（区）人民政府", "加强旅游执法队伍建设", "完善旅游执法专业装备配备", ["创新监管执法手段", "提高科技运用水平", "加强旅游市场监管"]⟩
theorem rule_6749ea80942f_42 (x : Record) :
    review check_6749ea80942f_42 x = .missing ↔ gap check_6749ea80942f_42 x :=
  missing_iff check_6749ea80942f_42 x
example : tests check_6749ea80942f_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十八条（节选）　市、县（区）人民政府应当建设医疗、教育、社保、就业、养老、交通、文化、气象、支付、公共安全等民生领域的智慧化应用，提供多样化、普惠性、创新性便民服务，提高公共服务响应度，推进城市公共服务智慧化。
并列四项任务
-/
def check_e5835f755be7_18 : Rule := ⟨"市、县（区）人民政府", "建设医疗、教育、社保、就业、养老、交通、文化、气象、支付、公共安全等民生领域的智慧化应用", "提供多样化、普惠性、创新性便民服务", ["提高公共服务响应度", "推进城市公共服务智慧化"]⟩
theorem rule_e5835f755be7_18 (x : Record) :
    review check_e5835f755be7_18 x = .missing ↔ gap check_e5835f755be7_18 x :=
  missing_iff check_e5835f755be7_18 x
example : tests check_e5835f755be7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十五条（节选）　市、县（区）公安机关应当推进智慧警务建设，整合城市信息资源，统筹公安业务应用系统，推广智慧应用，提高处理突发事件、维护公共安全、保障社会稳定能力；
并列五项任务
-/
def check_e5835f755be7_25 : Rule := ⟨"市、县（区）公安机关", "推进智慧警务建设", "整合城市信息资源", ["统筹公安业务应用系统", "推广智慧应用", "提高处理突发事件、维护公共安全、保障社会稳定能力"]⟩
theorem rule_e5835f755be7_25 (x : Record) :
    review check_e5835f755be7_25 x = .missing ↔ gap check_e5835f755be7_25 x :=
  missing_iff check_e5835f755be7_25 x
example : tests check_e5835f755be7_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十七条（节选）　市、县（区）人民政府城市管理相关部门应当整合城市管理信息资源，拓展智慧城市管理平台的服务功能，促进电网、管网、水务、市政、园林、环卫等管理的智慧化。
并列三项任务
-/
def check_e5835f755be7_27 : Rule := ⟨"市、县（区）人民政府城市管理相关部门", "整合城市管理信息资源", "拓展智慧城市管理平台的服务功能", ["促进电网、管网、水务、市政、园林、环卫等管理的智慧化"]⟩
theorem rule_e5835f755be7_27 (x : Record) :
    review check_e5835f755be7_27 x = .missing ↔ gap check_e5835f755be7_27 x :=
  missing_iff check_e5835f755be7_27 x
example : tests check_e5835f755be7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十九条（节选）　市、县（区）人民政府应急管理部门应当建设安全生产信息网络，构建安全生产综合信息平台，建立重大危害源监控和预警预报体系，建立企业安全生产动态监控和预警预报体系，创新安全生产监管方式，提高安全生产监管智慧化水平。
并列六项任务
-/
def check_e5835f755be7_29 : Rule := ⟨"市、县（区）人民政府应急管理部门", "建设安全生产信息网络", "构建安全生产综合信息平台", ["建立重大危害源监控和预警预报体系", "建立企业安全生产动态监控和预警预报体系", "创新安全生产监管方式", "提高安全生产监管智慧化水平"]⟩
theorem rule_e5835f755be7_29 (x : Record) :
    review check_e5835f755be7_29 x = .missing ↔ gap check_e5835f755be7_29 x :=
  missing_iff check_e5835f755be7_29 x
example : tests check_e5835f755be7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十二条（节选）　市、县（区）人民政府应当建立网格化、全覆盖的智慧应急预案体系、指挥系统、保障体系、平台体系，完善应急响应和应急处置机制，提升突发事件的预防和处置能力。
并列三项任务
-/
def check_e5835f755be7_32 : Rule := ⟨"市、县（区）人民政府", "建立网格化、全覆盖的智慧应急预案体系、指挥系统、保障体系、平台体系", "完善应急响应和应急处置机制", ["提升突发事件的预防和处置能力"]⟩
theorem rule_e5835f755be7_32 (x : Record) :
    review check_e5835f755be7_32 x = .missing ↔ gap check_e5835f755be7_32 x :=
  missing_iff check_e5835f755be7_32 x
example : tests check_e5835f755be7_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十五条（节选）　市、县（区）人民政府应当推进互联网与煤炭、电力、机械制造、医药等传统产业融合发展，加快工业企业技术创新、产品创新、业务创新和管理创新，培育发展工业互联网、物联网等新业态，发展基于互联网的云制造、云设计、云服务等智能制造模式。
并列四项任务
-/
def check_e5835f755be7_35 : Rule := ⟨"市、县（区）人民政府", "推进互联网与煤炭、电力、机械制造、医药等传统产业融合发展", "加快工业企业技术创新、产品创新、业务创新和管理创新", ["培育发展工业互联网、物联网等新业态", "发展基于互联网的云制造、云设计、云服务等智能制造模式"]⟩
theorem rule_e5835f755be7_35 (x : Record) :
    review check_e5835f755be7_35 x = .missing ↔ gap check_e5835f755be7_35 x :=
  missing_iff check_e5835f755be7_35 x
example : tests check_e5835f755be7_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第六条（节选）　行业组织应当加强行业自律和信用体系建设，制定行业标准，规范开展档案服务。
并列三项任务
-/
def check_ce4ce292a7cb_6 : Rule := ⟨"行业组织", "加强行业自律和信用体系建设", "制定行业标准", ["规范开展档案服务"]⟩
theorem rule_ce4ce292a7cb_6 (x : Record) :
    review check_ce4ce292a7cb_6 x = .missing ↔ gap check_ce4ce292a7cb_6 x :=
  missing_iff check_ce4ce292a7cb_6 x
example : tests check_ce4ce292a7cb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十四条（节选）　市、县（区）档案主管部门应当定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库。
并列三项任务
-/
def check_ce4ce292a7cb_14 : Rule := ⟨"市、县（区）档案主管部门", "定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作", "组织有关专家开展红色档案认定", ["指导建立红色档案专题目录和数据库"]⟩
theorem rule_ce4ce292a7cb_14 (x : Record) :
    review check_ce4ce292a7cb_14 x = .missing ↔ gap check_ce4ce292a7cb_14 x :=
  missing_iff check_ce4ce292a7cb_14 x
example : tests check_ce4ce292a7cb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十四条（节选）　市、县（区）人民政府应当统筹安排城镇污水集中处理设施的建设，提高城镇污水处理能力和处理质量。
并列两项任务
-/
def check_e3b261dde8e6_24 : Rule := ⟨"市、县（区）人民政府", "统筹安排城镇污水集中处理设施的建设", "提高城镇污水处理能力和处理质量", []⟩
theorem rule_e3b261dde8e6_24 (x : Record) :
    review check_e3b261dde8e6_24 x = .missing ↔ gap check_e3b261dde8e6_24 x :=
  missing_iff check_e3b261dde8e6_24 x
example : tests check_e3b261dde8e6_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十八条（节选）　市、县（区）、乡（镇）人民政府应当统筹规划建设农村污水、垃圾处理设施，推进农村污水、垃圾集中处理。
并列两项任务
-/
def check_e3b261dde8e6_28 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "统筹规划建设农村污水、垃圾处理设施", "推进农村污水、垃圾集中处理", []⟩
theorem rule_e3b261dde8e6_28 (x : Record) :
    review check_e3b261dde8e6_28 x = .missing ↔ gap check_e3b261dde8e6_28 x :=
  missing_iff check_e3b261dde8e6_28 x
example : tests check_e3b261dde8e6_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十一条（节选）　市、县（区）人民政府应当建立健全节水长效机制，推广节水农业、加强工业节水，推进节水型社会建设。
并列三项任务
-/
def check_479b0ee48358_11 : Rule := ⟨"市、县（区）人民政府", "建立健全节水长效机制", "推广节水农业、加强工业节水", ["推进节水型社会建设"]⟩
theorem rule_479b0ee48358_11 (x : Record) :
    review check_479b0ee48358_11 x = .missing ↔ gap check_479b0ee48358_11 x :=
  missing_iff check_479b0ee48358_11 x
example : tests check_479b0ee48358_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十五条（节选）　市、县（区）人民政府应当加强泉域范围水环境综合治理，加强城镇污水集中处理设施及配套管网建设。
并列两项任务
-/
def check_0d75c8bb2881_15 : Rule := ⟨"市、县（区）人民政府", "加强泉域范围水环境综合治理", "加强城镇污水集中处理设施及配套管网建设", []⟩
theorem rule_0d75c8bb2881_15 (x : Record) :
    review check_0d75c8bb2881_15 x = .missing ↔ gap check_0d75c8bb2881_15 x :=
  missing_iff check_0d75c8bb2881_15 x
example : tests check_0d75c8bb2881_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十六条（节选）　市、县（区）人民政府应当统筹规划建设泉域周边农村污水、垃圾集中统一处理设施，并保障其正常运行；
并列两项任务
-/
def check_0d75c8bb2881_16 : Rule := ⟨"市、县（区）人民政府", "统筹规划建设泉域周边农村污水、垃圾集中统一处理设施", "并保障其正常运行", []⟩
theorem rule_0d75c8bb2881_16 (x : Record) :
    review check_0d75c8bb2881_16 x = .missing ↔ gap check_0d75c8bb2881_16 x :=
  missing_iff check_0d75c8bb2881_16 x
example : tests check_0d75c8bb2881_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市投资、建设、运营和维护。
并列两项任务
-/
def check_f1fbfd5b9a98_24 : Rule := ⟨"市、县（区）人民政府", "建立多元化海绵城市建设投融资机制", "鼓励吸引社会资本参与海绵城市投资、建设、运营和维护", []⟩
theorem rule_f1fbfd5b9a98_24 (x : Record) :
    review check_f1fbfd5b9a98_24 x = .missing ↔ gap check_f1fbfd5b9a98_24 x :=
  missing_iff check_f1fbfd5b9a98_24 x
example : tests check_f1fbfd5b9a98_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十七条（节选）　市、县（区）人民政府应当运用大数据、物联网等现代信息技术进行城市洪涝实时监测预警和智慧调度，提升海绵城市建设管理水平。
并列两项任务
-/
def check_f1fbfd5b9a98_27 : Rule := ⟨"市、县（区）人民政府", "运用大数据、物联网等现代信息技术进行城市洪涝实时监测预警和智慧调度", "提升海绵城市建设管理水平", []⟩
theorem rule_f1fbfd5b9a98_27 (x : Record) :
    review check_f1fbfd5b9a98_27 x = .missing ↔ gap check_f1fbfd5b9a98_27 x :=
  missing_iff check_f1fbfd5b9a98_27 x
example : tests check_f1fbfd5b9a98_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十五条（节选）　市、县（区）人民政府应当建立完善的民用优质煤炭采购、储存、供应机制，保障优质煤炭和洁净型煤供应。
并列两项任务
-/
def check_712ad7bfcee8_15 : Rule := ⟨"市、县（区）人民政府", "建立完善的民用优质煤炭采购、储存、供应机制", "保障优质煤炭和洁净型煤供应", []⟩
theorem rule_712ad7bfcee8_15 (x : Record) :
    review check_712ad7bfcee8_15 x = .missing ↔ gap check_712ad7bfcee8_15 x :=
  missing_iff check_712ad7bfcee8_15 x
example : tests check_712ad7bfcee8_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第八条（节选）　市、县（区）人民政府发展改革、工业和信息化、商务、市场监督管理、文化和旅游、邮政等有关部门和单位应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，促进资源节约和循环利用。
并列两项任务
-/
def check_08e395906c66_8 : Rule := ⟨"市、县（区）人民政府发展改革、工业和信息化、商务、市场监督管理、文化和旅游、邮政等有关部门和单位", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制", "促进资源节约和循环利用", []⟩
theorem rule_08e395906c66_8 (x : Record) :
    review check_08e395906c66_8 x = .missing ↔ gap check_08e395906c66_8 x :=
  missing_iff check_08e395906c66_8 x
example : tests check_08e395906c66_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
