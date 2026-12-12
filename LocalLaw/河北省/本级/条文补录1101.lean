import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十八条（节选）　塞罕坝机械林场周边区域管理机构和围场满族蒙古族自治县人民政府农业和农村、林业和草原主管部门和乡（镇）人民政府应当加强对放牧活动的管理，制定管理制度，落实管理责任。
并列三项任务
-/
def check_53829ec33b70_38 : Rule := ⟨"塞罕坝机械林场周边区域管理机构和围场满族蒙古族自治县人民政府农业和农村、林业和草原主管部门和乡（镇）人民政府", "加强对放牧活动的管理", "制定管理制度", ["落实管理责任"]⟩
theorem rule_53829ec33b70_38 (x : Record) :
    review check_53829ec33b70_38 x = .missing ↔ gap check_53829ec33b70_38 x :=
  missing_iff check_53829ec33b70_38 x
example : tests check_53829ec33b70_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第二十条（节选）　县级以上人民政府及其发展改革、乡村振兴等部门应当建立健全易地搬迁后续扶持机制，完善易地搬迁集中安置区配套设施和公共服务，加大安置区配套产业培育力度，开展搬迁群众就业帮扶，加强安置区社会治理，促进搬迁群众安居乐业。
并列六项任务
-/
def check_8d090338a9f8_20 : Rule := ⟨"县级以上人民政府及其发展改革、乡村振兴等部门", "建立健全易地搬迁后续扶持机制", "完善易地搬迁集中安置区配套设施和公共服务", ["加大安置区配套产业培育力度", "开展搬迁群众就业帮扶", "加强安置区社会治理", "促进搬迁群众安居乐业"]⟩
theorem rule_8d090338a9f8_20 (x : Record) :
    review check_8d090338a9f8_20 x = .missing ↔ gap check_8d090338a9f8_20 x :=
  missing_iff check_8d090338a9f8_20 x
example : tests check_8d090338a9f8_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第五十二条（节选）　各级人民政府及文化和旅游、体育等部门应当健全完善乡村公共文化服务体系，加强乡村公共文化体育设施和综合性文化服务中心建设，培育乡土文化人才，实施文化惠民工程，拓宽乡村文化服务渠道，提高文化服务质量。
并列六项任务
-/
def check_8d090338a9f8_52 : Rule := ⟨"各级人民政府及文化和旅游、体育等部门", "健全完善乡村公共文化服务体系", "加强乡村公共文化体育设施和综合性文化服务中心建设", ["培育乡土文化人才", "实施文化惠民工程", "拓宽乡村文化服务渠道", "提高文化服务质量"]⟩
theorem rule_8d090338a9f8_52 (x : Record) :
    review check_8d090338a9f8_52 x = .missing ↔ gap check_8d090338a9f8_52 x :=
  missing_iff check_8d090338a9f8_52 x
example : tests check_8d090338a9f8_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第二十九条（节选）　县级以上人民政府有关部门、乡镇人民政府应当组织在村庄内部及周边、河道沟渠两侧、荒山荒地和乡村道路两侧开展植树绿化活动，保护和改善生态环境。
并列两项任务
-/
def check_7b6cd4d00a7e_29 : Rule := ⟨"县级以上人民政府有关部门、乡镇人民政府", "组织在村庄内部及周边、河道沟渠两侧、荒山荒地和乡村道路两侧开展植树绿化活动", "保护和改善生态环境", []⟩
theorem rule_7b6cd4d00a7e_29 (x : Record) :
    review check_7b6cd4d00a7e_29 x = .missing ↔ gap check_7b6cd4d00a7e_29 x :=
  missing_iff check_7b6cd4d00a7e_29 x
example : tests check_7b6cd4d00a7e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第七条（节选）　各级人民政府及有关部门、企业事业单位和居（村）民委员会应当加强扬尘污染防治的宣传教育，普及扬尘污染防治的法律法规和科学知识，提高公众的扬尘污染防治意识，推动公众参与扬尘污染防治。
并列四项任务
-/
def check_0f9c5f9df0f8_7 : Rule := ⟨"各级人民政府及有关部门、企业事业单位和居（村）民委员会", "加强扬尘污染防治的宣传教育", "普及扬尘污染防治的法律法规和科学知识", ["提高公众的扬尘污染防治意识", "推动公众参与扬尘污染防治"]⟩
theorem rule_0f9c5f9df0f8_7 (x : Record) :
    review check_0f9c5f9df0f8_7 x = .missing ↔ gap check_0f9c5f9df0f8_7 x :=
  missing_iff check_0f9c5f9df0f8_7 x
example : tests check_0f9c5f9df0f8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第八条（节选）　省、设区的市人民政府应当鼓励和支持扬尘污染防治科学技术研究，开展对扬尘污染来源及其变化趋势的分析，推广和应用先进的防治技术，发挥科学技术在扬尘污染防治中的支撑作用。
并列四项任务
-/
def check_0f9c5f9df0f8_8 : Rule := ⟨"省、设区的市人民政府", "鼓励和支持扬尘污染防治科学技术研究", "开展对扬尘污染来源及其变化趋势的分析", ["推广和应用先进的防治技术", "发挥科学技术在扬尘污染防治中的支撑作用"]⟩
theorem rule_0f9c5f9df0f8_8 (x : Record) :
    review check_0f9c5f9df0f8_8 x = .missing ↔ gap check_0f9c5f9df0f8_8 x :=
  missing_iff check_0f9c5f9df0f8_8 x
example : tests check_0f9c5f9df0f8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十条（节选）　参与工程建设的施工单位、运输单位应当建立扬尘污染防治责任制，制定施工、运输扬尘污染防治实施方案，采取有效防治措施。
并列三项任务
-/
def check_0f9c5f9df0f8_10 : Rule := ⟨"参与工程建设的施工单位、运输单位", "建立扬尘污染防治责任制", "制定施工、运输扬尘污染防治实施方案", ["采取有效防治措施"]⟩
theorem rule_0f9c5f9df0f8_10 (x : Record) :
    review check_0f9c5f9df0f8_10 x = .missing ↔ gap check_0f9c5f9df0f8_10 x :=
  missing_iff check_0f9c5f9df0f8_10 x
example : tests check_0f9c5f9df0f8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第十一条（节选）　各级广播电视、文化和旅游、网信等有关部门应当强化对音视频信息的管理，制止攀比摆阔、奢侈浪费等现象。
并列两项任务
-/
def check_18b160e79133_11 : Rule := ⟨"各级广播电视、文化和旅游、网信等有关部门", "强化对音视频信息的管理", "制止攀比摆阔、奢侈浪费等现象", []⟩
theorem rule_18b160e79133_11 (x : Record) :
    review check_18b160e79133_11 x = .missing ↔ gap check_18b160e79133_11 x :=
  missing_iff check_18b160e79133_11 x
example : tests check_18b160e79133_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第十二条（节选）　消费者权益保护委员会以及其他消费者权益保护组织应当加强消费教育，倡导文明健康消费方式，引导消费者形成文明节俭餐饮消费理念。
并列三项任务
-/
def check_18b160e79133_12 : Rule := ⟨"消费者权益保护委员会以及其他消费者权益保护组织", "加强消费教育", "倡导文明健康消费方式", ["引导消费者形成文明节俭餐饮消费理念"]⟩
theorem rule_18b160e79133_12 (x : Record) :
    review check_18b160e79133_12 x = .missing ↔ gap check_18b160e79133_12 x :=
  missing_iff check_18b160e79133_12 x
example : tests check_18b160e79133_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十三条（节选）　景区、饭店民宿、旅游餐饮等经营者及其从业人员应当履行厉行节约、反对餐饮浪费的社会责任，加强行业自律，完善餐饮节约标语标识，引导和鼓励游客科学用餐。
并列四项任务
-/
def check_18b160e79133_23 : Rule := ⟨"景区、饭店民宿、旅游餐饮等经营者及其从业人员", "履行厉行节约、反对餐饮浪费的社会责任", "加强行业自律", ["完善餐饮节约标语标识", "引导和鼓励游客科学用餐"]⟩
theorem rule_18b160e79133_23 (x : Record) :
    review check_18b160e79133_23 x = .missing ↔ gap check_18b160e79133_23 x :=
  missing_iff check_18b160e79133_23 x
example : tests check_18b160e79133_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十六条（节选）　省人大常委会应当完善立法专家顾问制度，健全立法专家顾问库。
并列两项任务
-/
def check_1d20e7b2c661_16 : Rule := ⟨"省人大常委会", "完善立法专家顾问制度", "健全立法专家顾问库", []⟩
theorem rule_1d20e7b2c661_16 (x : Record) :
    review check_1d20e7b2c661_16 x = .missing ↔ gap check_1d20e7b2c661_16 x :=
  missing_iff check_1d20e7b2c661_16 x
example : tests check_1d20e7b2c661_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第十四条（节选）　行业组织、具有价格垄断地位的经营者应当加强价格自律，维护本行业的价格秩序。
并列两项任务
-/
def check_5c978e7381f0_14 : Rule := ⟨"行业组织、具有价格垄断地位的经营者", "加强价格自律", "维护本行业的价格秩序", []⟩
theorem rule_5c978e7381f0_14 (x : Record) :
    review check_5c978e7381f0_14 x = .missing ↔ gap check_5c978e7381f0_14 x :=
  missing_iff check_5c978e7381f0_14 x
example : tests check_5c978e7381f0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第七条（节选）　省人民政府政务服务管理机构、行政审批部门应当优化一体化政务服务平台和政务服务大厅一站式服务功能，组织行政许可事项纳入一体化政务服务平台和政务服务大厅，推进行政许可事项线上线下融合办理。
并列三项任务
-/
def check_cf896130120c_7 : Rule := ⟨"省人民政府政务服务管理机构、行政审批部门", "优化一体化政务服务平台和政务服务大厅一站式服务功能", "组织行政许可事项纳入一体化政务服务平台和政务服务大厅", ["推进行政许可事项线上线下融合办理"]⟩
theorem rule_cf896130120c_7 (x : Record) :
    review check_cf896130120c_7 x = .missing ↔ gap check_cf896130120c_7 x :=
  missing_iff check_cf896130120c_7 x
example : tests check_cf896130120c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十一条（节选）　省人民政府政务服务管理机构应当组织编制全省统一的行政许可事项清单，明确行政许可事项的名称、设定依据、办理层级、办理机关、行业主管部门等基本要素。
并列两项任务
-/
def check_cf896130120c_11 : Rule := ⟨"省人民政府政务服务管理机构", "组织编制全省统一的行政许可事项清单", "明确行政许可事项的名称、设定依据、办理层级、办理机关、行业主管部门等基本要素", []⟩
theorem rule_cf896130120c_11 (x : Record) :
    review check_cf896130120c_11 x = .missing ↔ gap check_cf896130120c_11 x :=
  missing_iff check_cf896130120c_11 x
example : tests check_cf896130120c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十九条（节选）　牵头部门应当明确审批流程、审批标准、审批时限，整合办理环节和申请材料。
并列两项任务
-/
def check_cf896130120c_29 : Rule := ⟨"牵头部门", "明确审批流程、审批标准、审批时限", "整合办理环节和申请材料", []⟩
theorem rule_cf896130120c_29 (x : Record) :
    review check_cf896130120c_29 x = .missing ↔ gap check_cf896130120c_29 x :=
  missing_iff check_cf896130120c_29 x
example : tests check_cf896130120c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十条（节选）　省人民政府政务服务管理机构、行政审批部门应当加强对政务服务大厅的管理,建立政务服务大厅效能评估机制，规范政务服务大厅工作人员行为,提升窗口服务水平,保证行政审批工作规范、高效、有序运行。
并列两项任务
-/
def check_cf896130120c_50 : Rule := ⟨"省人民政府政务服务管理机构、行政审批部门", "加强对政务服务大厅的管理,建立政务服务大厅效能评估机制", "规范政务服务大厅工作人员行为,提升窗口服务水平,保证行政审批工作规范、高效、有序运行", []⟩
theorem rule_cf896130120c_50 (x : Record) :
    review check_cf896130120c_50 x = .missing ↔ gap check_cf896130120c_50 x :=
  missing_iff check_cf896130120c_50 x
example : tests check_cf896130120c_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第七条（节选）　设区的市、县级人民政府应当统筹管网工程建设资金来源，支持通过政府和社会资本合作、混合经营等方式，引导社会资本有序参与供热经营活动。
并列三项任务
-/
def check_cd7fc4f3f073_7 : Rule := ⟨"设区的市、县级人民政府", "统筹管网工程建设资金来源", "支持通过政府和社会资本合作、混合经营等方式", ["引导社会资本有序参与供热经营活动"]⟩
theorem rule_cd7fc4f3f073_7 (x : Record) :
    review check_cd7fc4f3f073_7 x = .missing ↔ gap check_cd7fc4f3f073_7 x :=
  missing_iff check_cd7fc4f3f073_7 x
example : tests check_cd7fc4f3f073_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十条（节选）　省、设区的市人民政府应当设立工业转型升级（技改）专项资金，确定一定比例用于支持企业技术创新活动。
并列两项任务
-/
def check_7f143edc13b5_10 : Rule := ⟨"省、设区的市人民政府", "设立工业转型升级（技改）专项资金", "确定一定比例用于支持企业技术创新活动", []⟩
theorem rule_7f143edc13b5_10 (x : Record) :
    review check_7f143edc13b5_10 x = .missing ↔ gap check_7f143edc13b5_10 x :=
  missing_iff check_7f143edc13b5_10 x
example : tests check_7f143edc13b5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第三十条（节选）　县级以上人民政府应当完善京津冀企业技术创新交流长效机制，推动京津冀协同创新，鼓励本地企业与京津高等院校、科研机构、科技社会团体、企业等联合开展技术攻关、共建技术创新平台等合作，推动京津科技资源与本地应用研发和产业、企业相结合，吸引京津创新成果向本地聚集，促进京津科技成果向本地转移转化。
并列六项任务
-/
def check_7f143edc13b5_30 : Rule := ⟨"县级以上人民政府", "完善京津冀企业技术创新交流长效机制", "推动京津冀协同创新", ["鼓励本地企业与京津高等院校、科研机构、科技社会团体、企业等联合开展技术攻关、共建技术创新平台等合作", "推动京津科技资源与本地应用研发和产业、企业相结合", "吸引京津创新成果向本地聚集", "促进京津科技成果向本地转移转化"]⟩
theorem rule_7f143edc13b5_30 (x : Record) :
    review check_7f143edc13b5_30 x = .missing ↔ gap check_7f143edc13b5_30 x :=
  missing_iff check_7f143edc13b5_30 x
example : tests check_7f143edc13b5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第二十七条（节选）　设区的市、县级人民政府应当制定鼓励政策，促进装配式建筑相关产业和市场发展，推进新型建筑工业化。
并列三项任务
-/
def check_a3771ea957b4_27 : Rule := ⟨"设区的市、县级人民政府", "制定鼓励政策", "促进装配式建筑相关产业和市场发展", ["推进新型建筑工业化"]⟩
theorem rule_a3771ea957b4_27 (x : Record) :
    review check_a3771ea957b4_27 x = .missing ↔ gap check_a3771ea957b4_27 x :=
  missing_iff check_a3771ea957b4_27 x
example : tests check_a3771ea957b4_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第三十八条（节选）　省、设区的市人民政府应当统筹推进电子政务基础设施集约化建设，加快完善全省统一的电子政务网络。
并列两项任务
-/
def check_c9b994ca9f88_38 : Rule := ⟨"省、设区的市人民政府", "统筹推进电子政务基础设施集约化建设", "加快完善全省统一的电子政务网络", []⟩
theorem rule_c9b994ca9f88_38 (x : Record) :
    review check_c9b994ca9f88_38 x = .missing ↔ gap check_c9b994ca9f88_38 x :=
  missing_iff check_c9b994ca9f88_38 x
example : tests check_c9b994ca9f88_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十二条（节选）　县级以上宣传、文化和旅游等有关部门应当加快文化资源数字化建设，推进发展新型文化企业、文化业态、文化消费模式，提升公共文化信息化水平。
并列三项任务
-/
def check_c9b994ca9f88_42 : Rule := ⟨"县级以上宣传、文化和旅游等有关部门", "加快文化资源数字化建设", "推进发展新型文化企业、文化业态、文化消费模式", ["提升公共文化信息化水平"]⟩
theorem rule_c9b994ca9f88_42 (x : Record) :
    review check_c9b994ca9f88_42 x = .missing ↔ gap check_c9b994ca9f88_42 x :=
  missing_iff check_c9b994ca9f88_42 x
example : tests check_c9b994ca9f88_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第二十二条（节选）　省人民政府工业和信息化、科学技术等部门应当加大先进制造业科技创新支持力度，整合科技创新资源，实施重大科技专项，推动关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新。
并列四项任务
-/
def check_094226f769fc_22 : Rule := ⟨"省人民政府工业和信息化、科学技术等部门", "加大先进制造业科技创新支持力度", "整合科技创新资源", ["实施重大科技专项", "推动关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新"]⟩
theorem rule_094226f769fc_22 (x : Record) :
    review check_094226f769fc_22 x = .missing ↔ gap check_094226f769fc_22 x :=
  missing_iff check_094226f769fc_22 x
example : tests check_094226f769fc_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第二十四条（节选）　省人民政府工业和信息化、科学技术等部门应当支持优势基础产品升级，推进核心基础零部件、基础元器件、基础材料、基础软件、基础工艺、产业技术基础等领域科技创新，加快基础产品产业化，推动产业基础再造和重大技术装备攻关，提升产业链自主可控水平。
并列五项任务
-/
def check_094226f769fc_24 : Rule := ⟨"省人民政府工业和信息化、科学技术等部门", "支持优势基础产品升级", "推进核心基础零部件、基础元器件、基础材料、基础软件、基础工艺、产业技术基础等领域科技创新", ["加快基础产品产业化", "推动产业基础再造和重大技术装备攻关", "提升产业链自主可控水平"]⟩
theorem rule_094226f769fc_24 (x : Record) :
    review check_094226f769fc_24 x = .missing ↔ gap check_094226f769fc_24 x :=
  missing_iff check_094226f769fc_24 x
example : tests check_094226f769fc_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第二十八条（节选）　省人民政府工业和信息化、科学技术等部门应当加强对工业诊断服务机构、科技特派团的评价，实施动态管理。
并列两项任务
-/
def check_094226f769fc_28 : Rule := ⟨"省人民政府工业和信息化、科学技术等部门", "加强对工业诊断服务机构、科技特派团的评价", "实施动态管理", []⟩
theorem rule_094226f769fc_28 (x : Record) :
    review check_094226f769fc_28 x = .missing ↔ gap check_094226f769fc_28 x :=
  missing_iff check_094226f769fc_28 x
example : tests check_094226f769fc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第五十七条（节选）　县级以上人民政府及其有关部门应当建立健全涉外法律服务机制，提供政策法规和国际规则的信息服务；
并列两项任务
-/
def check_094226f769fc_57 : Rule := ⟨"县级以上人民政府及其有关部门", "建立健全涉外法律服务机制", "提供政策法规和国际规则的信息服务", []⟩
theorem rule_094226f769fc_57 (x : Record) :
    review check_094226f769fc_57 x = .missing ↔ gap check_094226f769fc_57 x :=
  missing_iff check_094226f769fc_57 x
example : tests check_094226f769fc_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第六条（节选）　省人民政府及其有关部门应当支持科研机构、生产企业及科技人员研究开发先进适用的农业机械新机具、新技术，并组织相关单位采取技术攻关等措施，促进基础性、关键性、公益性农业机械的研究开发和技术创新；
并列三项任务
-/
def check_f7dd40b06231_6 : Rule := ⟨"省人民政府及其有关部门", "支持科研机构、生产企业及科技人员研究开发先进适用的农业机械新机具、新技术", "并组织相关单位采取技术攻关等措施", ["促进基础性、关键性、公益性农业机械的研究开发和技术创新"]⟩
theorem rule_f7dd40b06231_6 (x : Record) :
    review check_f7dd40b06231_6 x = .missing ↔ gap check_f7dd40b06231_6 x :=
  missing_iff check_f7dd40b06231_6 x
example : tests check_f7dd40b06231_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十七条（节选）　县级人民政府农业、林业等农村土地承包管理部门和乡、镇人民政府应当建立农村土地承包经营权流转信息库，及时公布农村土地承包经营权流转供求信息。
并列两项任务
-/
def check_178af47c225c_27 : Rule := ⟨"县级人民政府农业、林业等农村土地承包管理部门和乡、镇人民政府", "建立农村土地承包经营权流转信息库", "及时公布农村土地承包经营权流转供求信息", []⟩
theorem rule_178af47c225c_27 (x : Record) :
    review check_178af47c225c_27 x = .missing ↔ gap check_178af47c225c_27 x :=
  missing_iff check_178af47c225c_27 x
example : tests check_178af47c225c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第十一条（节选）　医院协会、医师协会等行业协会应当加强行业自律，引导、促进医疗机构及其医务人员加强医德医风建设，提高医疗服务水平和质量，加强与疾病治疗相关的医学常识的宣传。
并列四项任务
-/
def check_fe38963de0b1_11 : Rule := ⟨"医院协会、医师协会等行业协会", "加强行业自律", "引导、促进医疗机构及其医务人员加强医德医风建设", ["提高医疗服务水平和质量", "加强与疾病治疗相关的医学常识的宣传"]⟩
theorem rule_fe38963de0b1_11 (x : Record) :
    review check_fe38963de0b1_11 x = .missing ↔ gap check_fe38963de0b1_11 x :=
  missing_iff check_fe38963de0b1_11 x
example : tests check_fe38963de0b1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十三条（节选）　医疗责任保险承保机构应当加强与医疗机构、医调委的沟通配合，建立快速有效的医疗纠纷调处理赔机制并及时理赔。
并列两项任务
-/
def check_fe38963de0b1_53 : Rule := ⟨"医疗责任保险承保机构", "加强与医疗机构、医调委的沟通配合", "建立快速有效的医疗纠纷调处理赔机制并及时理赔", []⟩
theorem rule_fe38963de0b1_53 (x : Record) :
    review check_fe38963de0b1_53 x = .missing ↔ gap check_fe38963de0b1_53 x :=
  missing_iff check_fe38963de0b1_53 x
example : tests check_fe38963de0b1_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十三条（节选）　公安机关、司法行政部门、人民法院、人民检察院应当建立健全家庭暴力典型案例收集、整理和发布机制，开展以案释法和警示教育活动。
并列两项任务
-/
def check_5afa12e380ba_13 : Rule := ⟨"公安机关、司法行政部门、人民法院、人民检察院", "建立健全家庭暴力典型案例收集、整理和发布机制", "开展以案释法和警示教育活动", []⟩
theorem rule_5afa12e380ba_13 (x : Record) :
    review check_5afa12e380ba_13 x = .missing ↔ gap check_5afa12e380ba_13 x :=
  missing_iff check_5afa12e380ba_13 x
example : tests check_5afa12e380ba_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第八条（节选）　哲学社会科学工作主管部门、教育行政部门、社科联以及哲学社会科学机构应当加强哲学社会科学学术研究和学科建设，培育具有河北特色、在全国有影响力的一流学科、优势学科和特色研究方向。
并列两项任务
-/
def check_c6ceb3512dff_8 : Rule := ⟨"哲学社会科学工作主管部门、教育行政部门、社科联以及哲学社会科学机构", "加强哲学社会科学学术研究和学科建设", "培育具有河北特色、在全国有影响力的一流学科、优势学科和特色研究方向", []⟩
theorem rule_c6ceb3512dff_8 (x : Record) :
    review check_c6ceb3512dff_8 x = .missing ↔ gap check_c6ceb3512dff_8 x :=
  missing_iff check_c6ceb3512dff_8 x
example : tests check_c6ceb3512dff_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第十四条（节选）　新型智库建设单位应当健全智库内部治理结构，健全组织形式和管理方式，完善以质量创新和实际贡献为导向的评价办法。
并列三项任务
-/
def check_c6ceb3512dff_14 : Rule := ⟨"新型智库建设单位", "健全智库内部治理结构", "健全组织形式和管理方式", ["完善以质量创新和实际贡献为导向的评价办法"]⟩
theorem rule_c6ceb3512dff_14 (x : Record) :
    review check_c6ceb3512dff_14 x = .missing ↔ gap check_c6ceb3512dff_14 x :=
  missing_iff check_c6ceb3512dff_14 x
example : tests check_c6ceb3512dff_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第二十六条（节选）　省哲学社会科学工作主管部门、有关部门、社科联、哲学社会科学机构应当加强哲学社会科学专家库建设，完善动态管理和退出机制，发挥专业人员在项目评审、成果鉴定、决策咨询、人才培养等工作中的作用。
并列三项任务
-/
def check_c6ceb3512dff_26 : Rule := ⟨"省哲学社会科学工作主管部门、有关部门、社科联、哲学社会科学机构", "加强哲学社会科学专家库建设", "完善动态管理和退出机制", ["发挥专业人员在项目评审、成果鉴定、决策咨询、人才培养等工作中的作用"]⟩
theorem rule_c6ceb3512dff_26 (x : Record) :
    review check_c6ceb3512dff_26 x = .missing ↔ gap check_c6ceb3512dff_26 x :=
  missing_iff check_c6ceb3512dff_26 x
example : tests check_c6ceb3512dff_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十二条（节选）　省人民政府生态环境、住房城乡建设、农业农村、卫生健康等部门应当建立健全固体废物统计制度，完善固体废物数据统计范围、口径和方法。
并列两项任务
-/
def check_9283ed4b6456_12 : Rule := ⟨"省人民政府生态环境、住房城乡建设、农业农村、卫生健康等部门", "建立健全固体废物统计制度", "完善固体废物数据统计范围、口径和方法", []⟩
theorem rule_9283ed4b6456_12 (x : Record) :
    review check_9283ed4b6456_12 x = .missing ↔ gap check_9283ed4b6456_12 x :=
  missing_iff check_9283ed4b6456_12 x
example : tests check_9283ed4b6456_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十七条（节选）　设区的市、县级人大常委会和地区人大工作委员会应当支持省人大代表依法开展工作，受理省人大代表对本级国家机关和组织提出的建议、批评和意见。
并列两项任务
-/
def check_595d2e57a812_27 : Rule := ⟨"设区的市、县级人大常委会和地区人大工作委员会", "支持省人大代表依法开展工作", "受理省人大代表对本级国家机关和组织提出的建议、批评和意见", []⟩
theorem rule_595d2e57a812_27 (x : Record) :
    review check_595d2e57a812_27 x = .missing ↔ gap check_595d2e57a812_27 x :=
  missing_iff check_595d2e57a812_27 x
example : tests check_595d2e57a812_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第三十九条（节选）　县级以上人民政府应当加强湿地保护和管理，发挥湿地在净化水质、补给涵养地下水中的功能和作用；
并列两项任务
-/
def check_128de23a49b2_39 : Rule := ⟨"县级以上人民政府", "加强湿地保护和管理", "发挥湿地在净化水质、补给涵养地下水中的功能和作用", []⟩
theorem rule_128de23a49b2_39 (x : Record) :
    review check_128de23a49b2_39 x = .missing ↔ gap check_128de23a49b2_39 x :=
  missing_iff check_128de23a49b2_39 x
example : tests check_128de23a49b2_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第四十五条（节选）　物业管理委员会、业主委员会、物业服务企业应当做好居住区生活垃圾分类宣传和指导工作，组织居民开展生活垃圾源头减量和分类投放工作。
并列两项任务
-/
def check_8b9a2175b1ed_45 : Rule := ⟨"物业管理委员会、业主委员会、物业服务企业", "做好居住区生活垃圾分类宣传和指导工作", "组织居民开展生活垃圾源头减量和分类投放工作", []⟩
theorem rule_8b9a2175b1ed_45 (x : Record) :
    review check_8b9a2175b1ed_45 x = .missing ↔ gap check_8b9a2175b1ed_45 x :=
  missing_iff check_8b9a2175b1ed_45 x
example : tests check_8b9a2175b1ed_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第八条（节选）　设区的市、县（市）人民政府应当鼓励和支持城市地下管网的科学技术研究，推广新技术、新材料、新工艺和新设备，提高城市地下管网的规划、建设和管理水平。
并列三项任务
-/
def check_18369956bb4f_8 : Rule := ⟨"设区的市、县（市）人民政府", "鼓励和支持城市地下管网的科学技术研究", "推广新技术、新材料、新工艺和新设备", ["提高城市地下管网的规划、建设和管理水平"]⟩
theorem rule_18369956bb4f_8 (x : Record) :
    review check_18369956bb4f_8 x = .missing ↔ gap check_18369956bb4f_8 x :=
  missing_iff check_18369956bb4f_8 x
example : tests check_18369956bb4f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十七条（节选）　人民检察院应当依法履行法律监督职责，完善参与纠纷化解工作机制，引导当事人选择适宜的途径解决纠纷。
并列三项任务
-/
def check_e8c1c5396bf2_17 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "完善参与纠纷化解工作机制", ["引导当事人选择适宜的途径解决纠纷"]⟩
theorem rule_e8c1c5396bf2_17 (x : Record) :
    review check_e8c1c5396bf2_17 x = .missing ↔ gap check_e8c1c5396bf2_17 x :=
  missing_iff check_e8c1c5396bf2_17 x
example : tests check_e8c1c5396bf2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六十一条（节选）　有关国家机关、人民团体和其他社会组织应当完善调解员培训机制，加强对调解员的业务培训，推动调解员专业化建设。
并列三项任务
-/
def check_e8c1c5396bf2_61 : Rule := ⟨"有关国家机关、人民团体和其他社会组织", "完善调解员培训机制", "加强对调解员的业务培训", ["推动调解员专业化建设"]⟩
theorem rule_e8c1c5396bf2_61 (x : Record) :
    review check_e8c1c5396bf2_61 x = .missing ↔ gap check_e8c1c5396bf2_61 x :=
  missing_iff check_e8c1c5396bf2_61 x
example : tests check_e8c1c5396bf2_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第六十三条（节选）　县级以上人民代表大会常务委员会应当采取执法检查、质询、询问、代表视察等方式，加强大气污染防治监督。
并列两项任务
-/
def check_72943cdb3206_63 : Rule := ⟨"县级以上人民代表大会常务委员会", "采取执法检查、质询、询问、代表视察等方式", "加强大气污染防治监督", []⟩
theorem rule_72943cdb3206_63 (x : Record) :
    review check_72943cdb3206_63 x = .missing ↔ gap check_72943cdb3206_63 x :=
  missing_iff check_72943cdb3206_63 x
example : tests check_72943cdb3206_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十六条（节选）　教育行政主管部门、学校应当采取措施，保障妇女在招生录取、学业奖励、授予学位、派出留学等方面享有与男子平等的权利。
并列两项任务
-/
def check_efb3addc320f_26 : Rule := ⟨"教育行政主管部门、学校", "采取措施", "保障妇女在招生录取、学业奖励、授予学位、派出留学等方面享有与男子平等的权利", []⟩
theorem rule_efb3addc320f_26 (x : Record) :
    review check_efb3addc320f_26 x = .missing ↔ gap check_efb3addc320f_26 x :=
  missing_iff check_efb3addc320f_26 x
example : tests check_efb3addc320f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十二条（节选）　矿山、金属冶炼、建筑施工以及危险物品的生产、经营、储存、装卸单位应当建立并落实单位负责人现场带班制度，定期公布带班计划、带班情况并接受从业人员监督。
并列两项任务
-/
def check_16c5d607e5bb_42 : Rule := ⟨"矿山、金属冶炼、建筑施工以及危险物品的生产、经营、储存、装卸单位", "建立并落实单位负责人现场带班制度", "定期公布带班计划、带班情况并接受从业人员监督", []⟩
theorem rule_16c5d607e5bb_42 (x : Record) :
    review check_16c5d607e5bb_42 x = .missing ↔ gap check_16c5d607e5bb_42 x :=
  missing_iff check_16c5d607e5bb_42 x
example : tests check_16c5d607e5bb_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十四条（节选）　管理组织应当宣传贯彻法律、法规、规章和政策，维护国家安全、民族团结、宗教和睦，维护宗教活动场所和信教公民的合法权益。
并列三项任务
-/
def check_111af4b3a8ea_24 : Rule := ⟨"管理组织", "宣传贯彻法律、法规、规章和政策", "维护国家安全、民族团结、宗教和睦", ["维护宗教活动场所和信教公民的合法权益"]⟩
theorem rule_111af4b3a8ea_24 (x : Record) :
    review check_111af4b3a8ea_24 x = .missing ↔ gap check_111af4b3a8ea_24 x :=
  missing_iff check_111af4b3a8ea_24 x
example : tests check_111af4b3a8ea_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十四条（节选）　宗教教职人员应当遵守宗教团体、宗教活动场所的管理制度，教育引导信教公民依法参加宗教活动。
并列两项任务
-/
def check_111af4b3a8ea_34 : Rule := ⟨"宗教教职人员", "遵守宗教团体、宗教活动场所的管理制度", "教育引导信教公民依法参加宗教活动", []⟩
theorem rule_111af4b3a8ea_34 (x : Record) :
    review check_111af4b3a8ea_34 x = .missing ↔ gap check_111af4b3a8ea_34 x :=
  missing_iff check_111af4b3a8ea_34 x
example : tests check_111af4b3a8ea_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十六条（节选）　计划、财政、银行、建设、土地等有关部门应当制定优先优惠措施，支持教师住房建设。
并列两项任务
-/
def check_63b1c111e238_26 : Rule := ⟨"计划、财政、银行、建设、土地等有关部门", "制定优先优惠措施", "支持教师住房建设", []⟩
theorem rule_63b1c111e238_26 (x : Record) :
    review check_63b1c111e238_26 x = .missing ↔ gap check_63b1c111e238_26 x :=
  missing_iff check_63b1c111e238_26 x
example : tests check_63b1c111e238_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十五条（节选）　县级以上人民政府民政、工商部门应当加强对居家养老服务机构的监督管理，定期公布和更新居家养老服务机构的名录，并提供查询服务；
并列三项任务
-/
def check_4a5cec0e75f6_25 : Rule := ⟨"县级以上人民政府民政、工商部门", "加强对居家养老服务机构的监督管理", "定期公布和更新居家养老服务机构的名录", ["并提供查询服务"]⟩
theorem rule_4a5cec0e75f6_25 (x : Record) :
    review check_4a5cec0e75f6_25 x = .missing ↔ gap check_4a5cec0e75f6_25 x :=
  missing_iff check_4a5cec0e75f6_25 x
example : tests check_4a5cec0e75f6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第三十六条（节选）　县级以上人民政府应当健全网络综合治理体系，完善网络安全、数据安全和个人信息保护制度，健全风险评估、报告、信息共享、监测预警、应急处置机制；
并列三项任务
-/
def check_64f30e7d3c81_36 : Rule := ⟨"县级以上人民政府", "健全网络综合治理体系", "完善网络安全、数据安全和个人信息保护制度", ["健全风险评估、报告、信息共享、监测预警、应急处置机制"]⟩
theorem rule_64f30e7d3c81_36 (x : Record) :
    review check_64f30e7d3c81_36 x = .missing ↔ gap check_64f30e7d3c81_36 x :=
  missing_iff check_64f30e7d3c81_36 x
example : tests check_64f30e7d3c81_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十七条（节选）　行业协会、商会等社会组织应当发挥行业自律作用，指导和支持会员参与平安建设活动，协助有关部门做好本行业平安建设相关工作。
并列三项任务
-/
def check_64f30e7d3c81_47 : Rule := ⟨"行业协会、商会等社会组织", "发挥行业自律作用", "指导和支持会员参与平安建设活动", ["协助有关部门做好本行业平安建设相关工作"]⟩
theorem rule_64f30e7d3c81_47 (x : Record) :
    review check_64f30e7d3c81_47 x = .missing ↔ gap check_64f30e7d3c81_47 x :=
  missing_iff check_64f30e7d3c81_47 x
example : tests check_64f30e7d3c81_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第五条（节选）　工会组织、科学技术协会、行业协会应当发挥自身优势，促进技术交易和技术交易服务活动的开展。
并列两项任务
-/
def check_e3ca36c8df5f_5 : Rule := ⟨"工会组织、科学技术协会、行业协会", "发挥自身优势", "促进技术交易和技术交易服务活动的开展", []⟩
theorem rule_e3ca36c8df5f_5 (x : Record) :
    review check_e3ca36c8df5f_5 x = .missing ↔ gap check_e3ca36c8df5f_5 x :=
  missing_iff check_e3ca36c8df5f_5 x
example : tests check_e3ca36c8df5f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十一条（节选）　人力资源和社会保障、数据和政务服务及其他用卡场景业务主管部门应当加强线上线下业务安全管理，建立突发事件应急处置机制，加强风险监测，采取相应的技术措施和其他必要措施，做好京津冀一卡通相关数据安全和网络安全工作；
并列五项任务
-/
def check_e02e09e1c7c2_21 : Rule := ⟨"人力资源和社会保障、数据和政务服务及其他用卡场景业务主管部门", "加强线上线下业务安全管理", "建立突发事件应急处置机制", ["加强风险监测", "采取相应的技术措施和其他必要措施", "做好京津冀一卡通相关数据安全和网络安全工作"]⟩
theorem rule_e02e09e1c7c2_21 (x : Record) :
    review check_e02e09e1c7c2_21 x = .missing ↔ gap check_e02e09e1c7c2_21 x :=
  missing_iff check_e02e09e1c7c2_21 x
example : tests check_e02e09e1c7c2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十二条（节选）　省人民政府发展改革部门、工业和信息化主管部门、省网信部门和省通信管理部门应当统筹推进新型数据中心、云计算中心、超算中心、智能计算中心等建设及传统数据中心升级改造，支持企业建设公共算力服务平台，构建布局合理、存算均衡、绿色低碳、安全高效的算力基础设施。
并列三项任务
-/
def check_85c95cf21135_12 : Rule := ⟨"省人民政府发展改革部门、工业和信息化主管部门、省网信部门和省通信管理部门", "统筹推进新型数据中心、云计算中心、超算中心、智能计算中心等建设及传统数据中心升级改造", "支持企业建设公共算力服务平台", ["构建布局合理、存算均衡、绿色低碳、安全高效的算力基础设施"]⟩
theorem rule_85c95cf21135_12 (x : Record) :
    review check_85c95cf21135_12 x = .missing ↔ gap check_85c95cf21135_12 x :=
  missing_iff check_85c95cf21135_12 x
example : tests check_85c95cf21135_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十四条（节选）　省通信管理部门、省人民政府工业和信息化主管部门应当推动工业互联网基础设施建设，完善工业互联网标识解析体系，构建工业互联网平台体系，建立健全工业互联网安全保障体系。
并列四项任务
-/
def check_85c95cf21135_14 : Rule := ⟨"省通信管理部门、省人民政府工业和信息化主管部门", "推动工业互联网基础设施建设", "完善工业互联网标识解析体系", ["构建工业互联网平台体系", "建立健全工业互联网安全保障体系"]⟩
theorem rule_85c95cf21135_14 (x : Record) :
    review check_85c95cf21135_14 x = .missing ↔ gap check_85c95cf21135_14 x :=
  missing_iff check_85c95cf21135_14 x
example : tests check_85c95cf21135_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第四十一条（节选）　省人民政府发展改革、生态环境等部门应当推动建设生态环境保护信息化平台，构建资源能源和污染物公共数据库，提升资源能源管理与环保治理精准化水平。
并列三项任务
-/
def check_85c95cf21135_41 : Rule := ⟨"省人民政府发展改革、生态环境等部门", "推动建设生态环境保护信息化平台", "构建资源能源和污染物公共数据库", ["提升资源能源管理与环保治理精准化水平"]⟩
theorem rule_85c95cf21135_41 (x : Record) :
    review check_85c95cf21135_41 x = .missing ↔ gap check_85c95cf21135_41 x :=
  missing_iff check_85c95cf21135_41 x
example : tests check_85c95cf21135_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第五十六条（节选）　省人民政府发展改革部门、省网信部门应当统筹指导新型智慧城市建设，构建智慧城市评价激励体系，推进城市综合管理涉及的各类数据互联互通。
并列三项任务
-/
def check_85c95cf21135_56 : Rule := ⟨"省人民政府发展改革部门、省网信部门", "统筹指导新型智慧城市建设", "构建智慧城市评价激励体系", ["推进城市综合管理涉及的各类数据互联互通"]⟩
theorem rule_85c95cf21135_56 (x : Record) :
    review check_85c95cf21135_56 x = .missing ↔ gap check_85c95cf21135_56 x :=
  missing_iff check_85c95cf21135_56 x
example : tests check_85c95cf21135_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第三十条（节选）　省、设区的市人民政府科学技术、发展改革、工业和信息化等部门应当推动太阳能发电系统、风机装备、抽水蓄能发电关键装备、新型储能电池、储氢设备等新能源装备领域科技创新与示范应用，推动新技术、新材料研发应用，促进新能源装备与能源电子产业融合发展。
并列三项任务
-/
def check_d5f07b27a876_30 : Rule := ⟨"省、设区的市人民政府科学技术、发展改革、工业和信息化等部门", "推动太阳能发电系统、风机装备、抽水蓄能发电关键装备、新型储能电池、储氢设备等新能源装备领域科技创新与示范应用", "推动新技术、新材料研发应用", ["促进新能源装备与能源电子产业融合发展"]⟩
theorem rule_d5f07b27a876_30 (x : Record) :
    review check_d5f07b27a876_30 x = .missing ↔ gap check_d5f07b27a876_30 x :=
  missing_iff check_d5f07b27a876_30 x
example : tests check_d5f07b27a876_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当加强旅游基础设施建设，完善旅游景区、旅游线路沿线、乡村旅游点、旅游集散地、休闲步行街区等区域的公共卫生服务设施；
并列两项任务
-/
def check_a2d6edecef1c_15 : Rule := ⟨"县级以上人民政府及其有关部门", "加强旅游基础设施建设", "完善旅游景区、旅游线路沿线、乡村旅游点、旅游集散地、休闲步行街区等区域的公共卫生服务设施", []⟩
theorem rule_a2d6edecef1c_15 (x : Record) :
    review check_a2d6edecef1c_15 x = .missing ↔ gap check_a2d6edecef1c_15 x :=
  missing_iff check_a2d6edecef1c_15 x
example : tests check_a2d6edecef1c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十二条（节选）　县级以上人民政府应当采取措施优先发展公共交通，健全和完善公共交通系统，提高公共交通出行比例；
并列三项任务
-/
def check_a72f1bb9e6b2_12 : Rule := ⟨"县级以上人民政府", "采取措施优先发展公共交通", "健全和完善公共交通系统", ["提高公共交通出行比例"]⟩
theorem rule_a72f1bb9e6b2_12 (x : Record) :
    review check_a72f1bb9e6b2_12 x = .missing ↔ gap check_a72f1bb9e6b2_12 x :=
  missing_iff check_a72f1bb9e6b2_12 x
example : tests check_a72f1bb9e6b2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织应当履行档案工作主体责任，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度。
并列三项任务
-/
def check_eba6ccc7c2d7_18 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "履行档案工作主体责任", "落实档案工作领导责任、管理责任、执行责任", ["健全单位主要负责人承担档案完整与安全第一责任人职责相关制度"]⟩
theorem rule_eba6ccc7c2d7_18 (x : Record) :
    review check_eba6ccc7c2d7_18 x = .missing ↔ gap check_eba6ccc7c2d7_18 x :=
  missing_iff check_eba6ccc7c2d7_18 x
example : tests check_eba6ccc7c2d7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强红色档案的征集、保管、保护，积极开展抢救、修复。
并列两项任务
-/
def check_eba6ccc7c2d7_44 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "加强红色档案的征集、保管、保护", "积极开展抢救、修复", []⟩
theorem rule_eba6ccc7c2d7_44 (x : Record) :
    review check_eba6ccc7c2d7_44 x = .missing ↔ gap check_eba6ccc7c2d7_44 x :=
  missing_iff check_eba6ccc7c2d7_44 x
example : tests check_eba6ccc7c2d7_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第三十五条（节选）　运输机场运营人、公共航空运输企业和有关驻场单位应当建立健全航班运行保障制度和协调机制，保障航班正点运营。
并列两项任务
-/
def check_31b9e74b77e8_35 : Rule := ⟨"运输机场运营人、公共航空运输企业和有关驻场单位", "建立健全航班运行保障制度和协调机制", "保障航班正点运营", []⟩
theorem rule_31b9e74b77e8_35 (x : Record) :
    review check_31b9e74b77e8_35 x = .missing ↔ gap check_31b9e74b77e8_35 x :=
  missing_iff check_31b9e74b77e8_35 x
example : tests check_31b9e74b77e8_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第六条（节选）　省、设区的市人民政府应当加强气候资源保护和开发利用领域的科学技术研究，促进产业化发展和技术进步。
并列两项任务
-/
def check_bae668b900a5_6 : Rule := ⟨"省、设区的市人民政府", "加强气候资源保护和开发利用领域的科学技术研究", "促进产业化发展和技术进步", []⟩
theorem rule_bae668b900a5_6 (x : Record) :
    review check_bae668b900a5_6 x = .missing ↔ gap check_bae668b900a5_6 x :=
  missing_iff check_bae668b900a5_6 x
example : tests check_bae668b900a5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第二十八条（节选）　各级人民政府应当加强海绵城市建设，推进雨污分流，支持对雨水的收集和利用，鼓励公共建筑和其他民用建筑配套设计、安装雨（雪）水回收利用设施；
并列四项任务
-/
def check_bae668b900a5_28 : Rule := ⟨"各级人民政府", "加强海绵城市建设", "推进雨污分流", ["支持对雨水的收集和利用", "鼓励公共建筑和其他民用建筑配套设计、安装雨（雪）水回收利用设施"]⟩
theorem rule_bae668b900a5_28 (x : Record) :
    review check_bae668b900a5_28 x = .missing ↔ gap check_bae668b900a5_28 x :=
  missing_iff check_bae668b900a5_28 x
example : tests check_bae668b900a5_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十四条（节选）　县级以上气象主管机构和交通运输、工业和信息化、自然资源、体育等有关部门应当推动气象数据在交通运输、工业制造、海洋经济、冰雪运动等行业融合应用，充分发挥气象数据的生产要素作用。
并列两项任务
-/
def check_e597296f2b7a_34 : Rule := ⟨"县级以上气象主管机构和交通运输、工业和信息化、自然资源、体育等有关部门", "推动气象数据在交通运输、工业制造、海洋经济、冰雪运动等行业融合应用", "充分发挥气象数据的生产要素作用", []⟩
theorem rule_e597296f2b7a_34 (x : Record) :
    review check_e597296f2b7a_34 x = .missing ↔ gap check_e597296f2b7a_34 x :=
  missing_iff check_e597296f2b7a_34 x
example : tests check_e597296f2b7a_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十七条（节选）　县级以上气象主管机构和财政、金融监管等有关部门应当推动气象数据在保险、信贷、期货等领域的应用，鼓励和支持保险机构开发巨灾保险、气象指数保险等金融产品，提高金融服务能力。
并列三项任务
-/
def check_e597296f2b7a_37 : Rule := ⟨"县级以上气象主管机构和财政、金融监管等有关部门", "推动气象数据在保险、信贷、期货等领域的应用", "鼓励和支持保险机构开发巨灾保险、气象指数保险等金融产品", ["提高金融服务能力"]⟩
theorem rule_e597296f2b7a_37 (x : Record) :
    review check_e597296f2b7a_37 x = .missing ↔ gap check_e597296f2b7a_37 x :=
  missing_iff check_e597296f2b7a_37 x
example : tests check_e597296f2b7a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十条（节选）　县级人民政府应当加强乡、镇基层水利、水土保持管理服务机构的建设，充分发挥其作用。
并列两项任务
-/
def check_7c2b09fcee1e_10 : Rule := ⟨"县级人民政府", "加强乡、镇基层水利、水土保持管理服务机构的建设", "充分发挥其作用", []⟩
theorem rule_7c2b09fcee1e_10 (x : Record) :
    review check_7c2b09fcee1e_10 x = .missing ↔ gap check_7c2b09fcee1e_10 x :=
  missing_iff check_7c2b09fcee1e_10 x
example : tests check_7c2b09fcee1e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第五条（节选）　受益的设区的市人民政府应当安排相应的资金，支持当地水文事业的发展。
并列两项任务
-/
def check_27b0267123e0_5 : Rule := ⟨"受益的设区的市人民政府", "安排相应的资金", "支持当地水文事业的发展", []⟩
theorem rule_27b0267123e0_5 (x : Record) :
    review check_27b0267123e0_5 x = .missing ↔ gap check_27b0267123e0_5 x :=
  missing_iff check_27b0267123e0_5 x
example : tests check_27b0267123e0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第十三条（节选）　永定河流域县级以上人民政府应当统筹流域防洪设施建设提升和城市开发建设更新、城市内涝治理等，提升城市建筑、交通、供排水等基础设施的防洪标准和安全韧性。
并列两项任务
-/
def check_6f3c9167d9fc_13 : Rule := ⟨"永定河流域县级以上人民政府", "统筹流域防洪设施建设提升和城市开发建设更新、城市内涝治理等", "提升城市建筑、交通、供排水等基础设施的防洪标准和安全韧性", []⟩
theorem rule_6f3c9167d9fc_13 (x : Record) :
    review check_6f3c9167d9fc_13 x = .missing ↔ gap check_6f3c9167d9fc_13 x :=
  missing_iff check_6f3c9167d9fc_13 x
example : tests check_6f3c9167d9fc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第十四条（节选）　省人民政府、有关设区的市人民政府及其有关部门应当推动建立健全生态环境分区管控制度，保障生态功能，改善环境质量。
并列三项任务
-/
def check_6f3c9167d9fc_14 : Rule := ⟨"省人民政府、有关设区的市人民政府及其有关部门", "推动建立健全生态环境分区管控制度", "保障生态功能", ["改善环境质量"]⟩
theorem rule_6f3c9167d9fc_14 (x : Record) :
    review check_6f3c9167d9fc_14 x = .missing ↔ gap check_6f3c9167d9fc_14 x :=
  missing_iff check_6f3c9167d9fc_14 x
example : tests check_6f3c9167d9fc_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十八条（节选）　省人民政府及其有关部门、张家口市人民政府应当加强与北京市人民政府及其有关部门沟通协商，充分发挥官厅水库防洪、兴利功能，支持周边地区战略性新兴产业发展和生态、生活用水需求。
并列三项任务
-/
def check_6f3c9167d9fc_28 : Rule := ⟨"省人民政府及其有关部门、张家口市人民政府", "加强与北京市人民政府及其有关部门沟通协商", "充分发挥官厅水库防洪、兴利功能", ["支持周边地区战略性新兴产业发展和生态、生活用水需求"]⟩
theorem rule_6f3c9167d9fc_28 (x : Record) :
    review check_6f3c9167d9fc_28 x = .missing ↔ gap check_6f3c9167d9fc_28 x :=
  missing_iff check_6f3c9167d9fc_28 x
example : tests check_6f3c9167d9fc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十六条（节选）　永定河流域县级以上人民政府及其水行政、文化和旅游、文物行政等有关部门应当开展永定河流域文化宣传，统筹利用博物馆、纪念馆、展览馆、水工程等资源，加强文化展示，支持开展文化传承、传播活动。
并列四项任务
-/
def check_6f3c9167d9fc_46 : Rule := ⟨"永定河流域县级以上人民政府及其水行政、文化和旅游、文物行政等有关部门", "开展永定河流域文化宣传", "统筹利用博物馆、纪念馆、展览馆、水工程等资源", ["加强文化展示", "支持开展文化传承、传播活动"]⟩
theorem rule_6f3c9167d9fc_46 (x : Record) :
    review check_6f3c9167d9fc_46 x = .missing ↔ gap check_6f3c9167d9fc_46 x :=
  missing_iff check_6f3c9167d9fc_46 x
example : tests check_6f3c9167d9fc_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第六条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，做好权利告知、申请转交、案件办理等方面的衔接工作，保障法律援助工作正常开展。
并列三项任务
-/
def check_78fa0e06bc4f_6 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全沟通协调机制", "做好权利告知、申请转交、案件办理等方面的衔接工作", ["保障法律援助工作正常开展"]⟩
theorem rule_78fa0e06bc4f_6 (x : Record) :
    review check_78fa0e06bc4f_6 x = .missing ↔ gap check_78fa0e06bc4f_6 x :=
  missing_iff check_78fa0e06bc4f_6 x
example : tests check_78fa0e06bc4f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十条（节选）　应急管理、卫生健康、公安等部门应当组织开展自然灾害、事故灾难、公共卫生事件和社会安全事件应对的法治宣传教育，推动全社会提高突发事件预防和应对能力。
并列两项任务
-/
def check_413d8c4abd9b_20 : Rule := ⟨"应急管理、卫生健康、公安等部门", "组织开展自然灾害、事故灾难、公共卫生事件和社会安全事件应对的法治宣传教育", "推动全社会提高突发事件预防和应对能力", []⟩
theorem rule_413d8c4abd9b_20 (x : Record) :
    review check_413d8c4abd9b_20 x = .missing ↔ gap check_413d8c4abd9b_20 x :=
  missing_iff check_413d8c4abd9b_20 x
example : tests check_413d8c4abd9b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十一条（节选）　县级以上人民政府及其交通运输、发展改革等有关部门应当统筹港口、铁路、公路、机场、管廊和管道等基础设施的布局建设，加强港区内铁路、公路与干线铁路、公路有效衔接；
并列两项任务
-/
def check_eec7fa385f1c_31 : Rule := ⟨"县级以上人民政府及其交通运输、发展改革等有关部门", "统筹港口、铁路、公路、机场、管廊和管道等基础设施的布局建设", "加强港区内铁路、公路与干线铁路、公路有效衔接", []⟩
theorem rule_eec7fa385f1c_31 (x : Record) :
    review check_eec7fa385f1c_31 x = .missing ↔ gap check_eec7fa385f1c_31 x :=
  missing_iff check_eec7fa385f1c_31 x
example : tests check_eec7fa385f1c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十二条（节选）　港口经营人应当加强码头自动化控制、生产作业等重要信息系统的网络安全管理、安全检测与风险评估，完善网络和数据安全防护体系，提升网络和数据安全能力。
并列三项任务
-/
def check_eec7fa385f1c_32 : Rule := ⟨"港口经营人", "加强码头自动化控制、生产作业等重要信息系统的网络安全管理、安全检测与风险评估", "完善网络和数据安全防护体系", ["提升网络和数据安全能力"]⟩
theorem rule_eec7fa385f1c_32 (x : Record) :
    review check_eec7fa385f1c_32 x = .missing ↔ gap check_eec7fa385f1c_32 x :=
  missing_iff check_eec7fa385f1c_32 x
example : tests check_eec7fa385f1c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十九条（节选）　港口管理、自然资源、渔业等有关部门和海事、海关等有关机构应当推进港口基础设施、港口生产经营、气象、海况等信息共享，加强政策衔接、执法联动，提升港口运营监管与服务保障效能。
并列三项任务
-/
def check_eec7fa385f1c_49 : Rule := ⟨"港口管理、自然资源、渔业等有关部门和海事、海关等有关机构", "推进港口基础设施、港口生产经营、气象、海况等信息共享", "加强政策衔接、执法联动", ["提升港口运营监管与服务保障效能"]⟩
theorem rule_eec7fa385f1c_49 (x : Record) :
    review check_eec7fa385f1c_49 x = .missing ↔ gap check_eec7fa385f1c_49 x :=
  missing_iff check_eec7fa385f1c_49 x
example : tests check_eec7fa385f1c_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第二十一条（节选）　省人民政府林业草原主管部门应当加强湿地公园管理，建立健全保护管理制度。
并列两项任务
-/
def check_a1e3bca57542_21 : Rule := ⟨"省人民政府林业草原主管部门", "加强湿地公园管理", "建立健全保护管理制度", []⟩
theorem rule_a1e3bca57542_21 (x : Record) :
    review check_a1e3bca57542_21 x = .missing ↔ gap check_a1e3bca57542_21 x :=
  missing_iff check_a1e3bca57542_21 x
example : tests check_a1e3bca57542_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十二条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立健全卫生管理制度，完善有关卫生设施，落实门前包卫生、包绿化、包秩序和门内卫生达标责任制，开展经常性的爱国卫生活动。
并列四项任务
-/
def check_b40629d06a8d_12 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "建立健全卫生管理制度", "完善有关卫生设施", ["落实门前包卫生、包绿化、包秩序和门内卫生达标责任制", "开展经常性的爱国卫生活动"]⟩
theorem rule_b40629d06a8d_12 (x : Record) :
    review check_b40629d06a8d_12 x = .missing ↔ gap check_b40629d06a8d_12 x :=
  missing_iff check_b40629d06a8d_12 x
example : tests check_b40629d06a8d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第十条（节选）　省、设区的市人民政府及其发展改革、交通运输等有关部门应当优化机场布局，支持枢纽机场改扩建，建设支线机场；
并列三项任务
-/
def check_6271251644c5_10 : Rule := ⟨"省、设区的市人民政府及其发展改革、交通运输等有关部门", "优化机场布局", "支持枢纽机场改扩建", ["建设支线机场"]⟩
theorem rule_6271251644c5_10 (x : Record) :
    review check_6271251644c5_10 x = .missing ↔ gap check_6271251644c5_10 x :=
  missing_iff check_6271251644c5_10 x
example : tests check_6271251644c5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十五条（节选）　省、设区的市人民政府及其发展改革、商务等有关部门和海关、邮政管理机构应当支持综合保税区创新升级，发展关联产业，优化产业结构，开展保税研发、保税租赁、保税维修、保税培训等业态。
并列四项任务
-/
def check_6271251644c5_25 : Rule := ⟨"省、设区的市人民政府及其发展改革、商务等有关部门和海关、邮政管理机构", "支持综合保税区创新升级", "发展关联产业", ["优化产业结构", "开展保税研发、保税租赁、保税维修、保税培训等业态"]⟩
theorem rule_6271251644c5_25 (x : Record) :
    review check_6271251644c5_25 x = .missing ↔ gap check_6271251644c5_25 x :=
  missing_iff check_6271251644c5_25 x
example : tests check_6271251644c5_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十二条（节选）　省、设区的市人民政府交通运输、发展改革、港航等有关部门应当构建多样化国际物流服务体系，鼓励国际航运、航空与国际班列等协同联动。
并列两项任务
-/
def check_6271251644c5_32 : Rule := ⟨"省、设区的市人民政府交通运输、发展改革、港航等有关部门", "构建多样化国际物流服务体系", "鼓励国际航运、航空与国际班列等协同联动", []⟩
theorem rule_6271251644c5_32 (x : Record) :
    review check_6271251644c5_32 x = .missing ↔ gap check_6271251644c5_32 x :=
  missing_iff check_6271251644c5_32 x
example : tests check_6271251644c5_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十九条（节选）　省人民政府及其工业和信息化、发展改革等有关部门应当引导物流装备生产制造、维修服务等产业发展，推动建设物流装备产业基地。
并列两项任务
-/
def check_6271251644c5_39 : Rule := ⟨"省人民政府及其工业和信息化、发展改革等有关部门", "引导物流装备生产制造、维修服务等产业发展", "推动建设物流装备产业基地", []⟩
theorem rule_6271251644c5_39 (x : Record) :
    review check_6271251644c5_39 x = .missing ↔ gap check_6271251644c5_39 x :=
  missing_iff check_6271251644c5_39 x
example : tests check_6271251644c5_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十四条（节选）　电力企业应当加大电力建设、改造、安全等相关投入，提高电力系统安全运行能力。
并列两项任务
-/
def check_7cba8fe9d43a_24 : Rule := ⟨"电力企业", "加大电力建设、改造、安全等相关投入", "提高电力系统安全运行能力", []⟩
theorem rule_7cba8fe9d43a_24 (x : Record) :
    review check_7cba8fe9d43a_24 x = .missing ↔ gap check_7cba8fe9d43a_24 x :=
  missing_iff check_7cba8fe9d43a_24 x
example : tests check_7cba8fe9d43a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十二条（节选）　使用电动自行车从事快递、外卖的经营单位和互联网租赁电动自行车经营单位应当落实企业主体责任，建立道路交通安全责任制度，加强对从业人员的安全教育，强化对其遵守道路交通安全法律、法规和有关规章制度的监督。
并列四项任务
-/
def check_5929cc01053f_32 : Rule := ⟨"使用电动自行车从事快递、外卖的经营单位和互联网租赁电动自行车经营单位", "落实企业主体责任", "建立道路交通安全责任制度", ["加强对从业人员的安全教育", "强化对其遵守道路交通安全法律、法规和有关规章制度的监督"]⟩
theorem rule_5929cc01053f_32 (x : Record) :
    review check_5929cc01053f_32 x = .missing ↔ gap check_5929cc01053f_32 x :=
  missing_iff check_5929cc01053f_32 x
example : tests check_5929cc01053f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第九条（节选）　省人民政府知识产权主管部门、管理部门应当加强与北京市、天津市以及其他省（区、市）有关部门在知识产权创造、运用、保护、管理、服务等方面协同协作，完善案件移送、联合调查、协助执行、联合执法等工作机制，推动专家智库、数据信息、服务机构等资源共享。
并列三项任务
-/
def check_e6bc2931737d_9 : Rule := ⟨"省人民政府知识产权主管部门、管理部门", "加强与北京市、天津市以及其他省（区、市）有关部门在知识产权创造、运用、保护、管理、服务等方面协同协作", "完善案件移送、联合调查、协助执行、联合执法等工作机制", ["推动专家智库、数据信息、服务机构等资源共享"]⟩
theorem rule_e6bc2931737d_9 (x : Record) :
    review check_e6bc2931737d_9 x = .missing ↔ gap check_e6bc2931737d_9 x :=
  missing_iff check_e6bc2931737d_9 x
example : tests check_e6bc2931737d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十一条（节选）　人民检察院应当加强知识产权民事、刑事、行政案件法律监督，开展知识产权领域的公益诉讼。
并列两项任务
-/
def check_e6bc2931737d_41 : Rule := ⟨"人民检察院", "加强知识产权民事、刑事、行政案件法律监督", "开展知识产权领域的公益诉讼", []⟩
theorem rule_e6bc2931737d_41 (x : Record) :
    review check_e6bc2931737d_41 x = .missing ↔ gap check_e6bc2931737d_41 x :=
  missing_iff check_e6bc2931737d_41 x
example : tests check_e6bc2931737d_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十五条（节选）　商业秘密权利人应当加强商业秘密管理，采取约定保密义务、签订竞业限制协议和加强秘密载体管控等方式，保护商业秘密。
并列三项任务
-/
def check_e6bc2931737d_45 : Rule := ⟨"商业秘密权利人", "加强商业秘密管理", "采取约定保密义务、签订竞业限制协议和加强秘密载体管控等方式", ["保护商业秘密"]⟩
theorem rule_e6bc2931737d_45 (x : Record) :
    review check_e6bc2931737d_45 x = .missing ↔ gap check_e6bc2931737d_45 x :=
  missing_iff check_e6bc2931737d_45 x
example : tests check_e6bc2931737d_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第三十条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当发挥自身优势，帮助社区矫正对象解决就学、就业、生活、婚姻家庭等方面的实际困难，依法维护其合法权益。
并列三项任务
-/
def check_6a4ee9848080_30 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", "发挥自身优势", "帮助社区矫正对象解决就学、就业、生活、婚姻家庭等方面的实际困难", ["依法维护其合法权益"]⟩
theorem rule_6a4ee9848080_30 (x : Record) :
    review check_6a4ee9848080_30 x = .missing ↔ gap check_6a4ee9848080_30 x :=
  missing_iff check_6a4ee9848080_30 x
example : tests check_6a4ee9848080_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十条（节选）　省、设区的市人民政府应当加强强制隔离戒毒场所建设，完善场所设备设施，健全强制隔离戒毒场所各项功能。
并列三项任务
-/
def check_4797477adf6c_40 : Rule := ⟨"省、设区的市人民政府", "加强强制隔离戒毒场所建设", "完善场所设备设施", ["健全强制隔离戒毒场所各项功能"]⟩
theorem rule_4797477adf6c_40 (x : Record) :
    review check_4797477adf6c_40 x = .missing ↔ gap check_4797477adf6c_40 x :=
  missing_iff check_4797477adf6c_40 x
example : tests check_4797477adf6c_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十七条（节选）　省人民政府农业农村、林业草原部门会同科技等部门应当组织科研机构、高等学校和种业企业等单位和个人开展核心技术和种业创新联合攻关，推进人工智能等驱动的育种体系创新。
并列两项任务
-/
def check_072129e34398_17 : Rule := ⟨"省人民政府农业农村、林业草原部门会同科技等部门", "组织科研机构、高等学校和种业企业等单位和个人开展核心技术和种业创新联合攻关", "推进人工智能等驱动的育种体系创新", []⟩
theorem rule_072129e34398_17 (x : Record) :
    review check_072129e34398_17 x = .missing ↔ gap check_072129e34398_17 x :=
  missing_iff check_072129e34398_17 x
example : tests check_072129e34398_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十九条（节选）　省人民政府及其农业农村、林业草原主管部门应当加强与周边区域协调合作、信息共享、数据互认、联合执法，推动同一生态类型区的品种选育、审定，加强知识产权保护协作。
并列三项任务
-/
def check_072129e34398_69 : Rule := ⟨"省人民政府及其农业农村、林业草原主管部门", "加强与周边区域协调合作、信息共享、数据互认、联合执法", "推动同一生态类型区的品种选育、审定", ["加强知识产权保护协作"]⟩
theorem rule_072129e34398_69 (x : Record) :
    review check_072129e34398_69 x = .missing ↔ gap check_072129e34398_69 x :=
  missing_iff check_072129e34398_69 x
example : tests check_072129e34398_69 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十三条（节选）　各级科学技术协会应当发挥普及科学技术主力军的作用，参与制定有关政策、总体规划和工作计划；
并列两项任务
-/
def check_a84fe293e96d_13 : Rule := ⟨"各级科学技术协会", "发挥普及科学技术主力军的作用", "参与制定有关政策、总体规划和工作计划", []⟩
theorem rule_a84fe293e96d_13 (x : Record) :
    review check_a84fe293e96d_13 x = .missing ↔ gap check_a84fe293e96d_13 x :=
  missing_iff check_a84fe293e96d_13 x
example : tests check_a84fe293e96d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第十三条（节选）　省、设区的市人民政府教育行政主管部门应当协调指导高等院校参与国家和省创新体系建设、学科建设，统筹省内高等院校科技创新平台建设，推动产学研融合和科技成果转化。
并列三项任务
-/
def check_cbd3cffa2f55_13 : Rule := ⟨"省、设区的市人民政府教育行政主管部门", "协调指导高等院校参与国家和省创新体系建设、学科建设", "统筹省内高等院校科技创新平台建设", ["推动产学研融合和科技成果转化"]⟩
theorem rule_cbd3cffa2f55_13 (x : Record) :
    review check_cbd3cffa2f55_13 x = .missing ↔ gap check_cbd3cffa2f55_13 x :=
  missing_iff check_cbd3cffa2f55_13 x
example : tests check_cbd3cffa2f55_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当支持人口健康、食品安全、智慧交通、绿色建筑等民生方面关键技术的研究开发及应用，组织核心技术攻关；
并列两项任务
-/
def check_cbd3cffa2f55_25 : Rule := ⟨"县级以上人民政府及其有关部门", "支持人口健康、食品安全、智慧交通、绿色建筑等民生方面关键技术的研究开发及应用", "组织核心技术攻关", []⟩
theorem rule_cbd3cffa2f55_25 (x : Record) :
    review check_cbd3cffa2f55_25 x = .missing ↔ gap check_cbd3cffa2f55_25 x :=
  missing_iff check_cbd3cffa2f55_25 x
example : tests check_cbd3cffa2f55_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十一条（节选）　县级以上人民政府应当制定突发事件总体应急预案，并组织有关部门和单位制定本级的专项应急预案；
并列两项任务
-/
def check_1479882e7e1d_11 : Rule := ⟨"县级以上人民政府", "制定突发事件总体应急预案", "并组织有关部门和单位制定本级的专项应急预案", []⟩
theorem rule_1479882e7e1d_11 (x : Record) :
    review check_1479882e7e1d_11 x = .missing ↔ gap check_1479882e7e1d_11 x :=
  missing_iff check_1479882e7e1d_11 x
example : tests check_1479882e7e1d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立健全教育培训制度，制定培训计划，开展教育培训活动，提高在职人员素质。
并列四项任务
-/
def check_1b439d67e303_9 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "建立健全教育培训制度", "制定培训计划", ["开展教育培训活动", "提高在职人员素质"]⟩
theorem rule_1b439d67e303_9 (x : Record) :
    review check_1b439d67e303_9 x = .missing ↔ gap check_1b439d67e303_9 x :=
  missing_iff check_1b439d67e303_9 x
example : tests check_1b439d67e303_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第十一条（节选）　县级以上人民政府农业、教育等有关部门及科协等组织应当加强相关设施建设，开展以农村劳动力转移、农民工返乡创业、失地农民培训、农村实用技术推广、新型职业农民培训为重点的农民教育培训工作，提高农民劳动技能和文化素质。
并列三项任务
-/
def check_1b439d67e303_11 : Rule := ⟨"县级以上人民政府农业、教育等有关部门及科协等组织", "加强相关设施建设", "开展以农村劳动力转移、农民工返乡创业、失地农民培训、农村实用技术推广、新型职业农民培训为重点的农民教育培训工作", ["提高农民劳动技能和文化素质"]⟩
theorem rule_1b439d67e303_11 (x : Record) :
    review check_1b439d67e303_11 x = .missing ↔ gap check_1b439d67e303_11 x :=
  missing_iff check_1b439d67e303_11 x
example : tests check_1b439d67e303_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第六条（节选）　基层群众性自治组织应当建立老年人信息档案和家庭访问制度，组织开展互助养老和文化娱乐、体育健身以及以老年人为对象的志愿服务活动，调解涉老纠纷。
并列三项任务
-/
def check_278e2a2c3dd0_6 : Rule := ⟨"基层群众性自治组织", "建立老年人信息档案和家庭访问制度", "组织开展互助养老和文化娱乐、体育健身以及以老年人为对象的志愿服务活动", ["调解涉老纠纷"]⟩
theorem rule_278e2a2c3dd0_6 (x : Record) :
    review check_278e2a2c3dd0_6 x = .missing ↔ gap check_278e2a2c3dd0_6 x :=
  missing_iff check_278e2a2c3dd0_6 x
example : tests check_278e2a2c3dd0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十三条（节选）　县级以上人民政府应当支持节能技术应用研究和重点行业共性、关键性节能技术的研究开发，推广能源节约、替代和循环利用的先进适用技术；
并列两项任务
-/
def check_4c37fd95da13_43 : Rule := ⟨"县级以上人民政府", "支持节能技术应用研究和重点行业共性、关键性节能技术的研究开发", "推广能源节约、替代和循环利用的先进适用技术", []⟩
theorem rule_4c37fd95da13_43 (x : Record) :
    review check_4c37fd95da13_43 x = .missing ↔ gap check_4c37fd95da13_43 x :=
  missing_iff check_4c37fd95da13_43 x
example : tests check_4c37fd95da13_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十七条（节选）　设区的市、县级人民政府应当制定特许经营实施方案，推进城乡公共交通服务方式多样化发展。
并列两项任务
-/
def check_58bf283e4050_17 : Rule := ⟨"设区的市、县级人民政府", "制定特许经营实施方案", "推进城乡公共交通服务方式多样化发展", []⟩
theorem rule_58bf283e4050_17 (x : Record) :
    review check_58bf283e4050_17 x = .missing ↔ gap check_58bf283e4050_17 x :=
  missing_iff check_58bf283e4050_17 x
example : tests check_58bf283e4050_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第五条（节选）　各级司法、行政执法机关应当建立健全以执法责任制为中心的各项规章制度，完善执法程序，规范执法活动，强化监督制约机制；
并列四项任务
-/
def check_cf68aa3299a4_5 : Rule := ⟨"各级司法、行政执法机关", "建立健全以执法责任制为中心的各项规章制度", "完善执法程序", ["规范执法活动", "强化监督制约机制"]⟩
theorem rule_cf68aa3299a4_5 (x : Record) :
    review check_cf68aa3299a4_5 x = .missing ↔ gap check_cf68aa3299a4_5 x :=
  missing_iff check_cf68aa3299a4_5 x
example : tests check_cf68aa3299a4_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第十七条（节选）　省人民政府文物主管部门应当建立长城档案数据库，加强长城档案数字化建设和管理。
并列两项任务
-/
def check_ef59704e481b_17 : Rule := ⟨"省人民政府文物主管部门", "建立长城档案数据库", "加强长城档案数字化建设和管理", []⟩
theorem rule_ef59704e481b_17 (x : Record) :
    review check_ef59704e481b_17 x = .missing ↔ gap check_ef59704e481b_17 x :=
  missing_iff check_ef59704e481b_17 x
example : tests check_ef59704e481b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十三条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村民委员会、居民委员会、有关单位应当加强防汛避险宣传和安全教育，普及防汛避险知识，公布防汛避险人员转移路线和安置场所位置，提高公众安全防范意识和自我防护能力。
并列四项任务
-/
def check_959df57371de_13 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村民委员会、居民委员会、有关单位", "加强防汛避险宣传和安全教育", "普及防汛避险知识", ["公布防汛避险人员转移路线和安置场所位置", "提高公众安全防范意识和自我防护能力"]⟩
theorem rule_959df57371de_13 (x : Record) :
    review check_959df57371de_13 x = .missing ↔ gap check_959df57371de_13 x :=
  missing_iff check_959df57371de_13 x
example : tests check_959df57371de_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十八条（节选）　河道、水库上下游跨地区的各级人民政府及有关部门应当建立常态化水情监测预警信息共享机制，加强灾情预判；
并列两项任务
-/
def check_959df57371de_18 : Rule := ⟨"河道、水库上下游跨地区的各级人民政府及有关部门", "建立常态化水情监测预警信息共享机制", "加强灾情预判", []⟩
theorem rule_959df57371de_18 (x : Record) :
    review check_959df57371de_18 x = .missing ↔ gap check_959df57371de_18 x :=
  missing_iff check_959df57371de_18 x
example : tests check_959df57371de_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十一条（节选）　有山洪灾害和地质灾害防御任务的行政村、单位应当建立群测群防队伍，并配备必要的监测预警设施设备，确定专人负责雨情水情险情、地质灾害隐患监测预警。
并列三项任务
-/
def check_959df57371de_21 : Rule := ⟨"有山洪灾害和地质灾害防御任务的行政村、单位", "建立群测群防队伍", "并配备必要的监测预警设施设备", ["确定专人负责雨情水情险情、地质灾害隐患监测预警"]⟩
theorem rule_959df57371de_21 (x : Record) :
    review check_959df57371de_21 x = .missing ↔ gap check_959df57371de_21 x :=
  missing_iff check_959df57371de_21 x
example : tests check_959df57371de_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十条（节选）　省和沿海设区的市、县（市）人民政府应当加强海域地震监测台网建设和海域地震活动的监测工作，提高对近海海域的地震监测预报能力。
并列两项任务
-/
def check_61f683a2d737_10 : Rule := ⟨"省和沿海设区的市、县（市）人民政府", "加强海域地震监测台网建设和海域地震活动的监测工作", "提高对近海海域的地震监测预报能力", []⟩
theorem rule_61f683a2d737_10 (x : Record) :
    review check_61f683a2d737_10 x = .missing ↔ gap check_61f683a2d737_10 x :=
  missing_iff check_61f683a2d737_10 x
example : tests check_61f683a2d737_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第九条（节选）　县级以上人大财政经济委员会应当建立与有关专门委员会的预算会商机制，充分发挥有关专门委员会在各自专业领域监督的优势作用。
并列两项任务
-/
def check_7de628630cf4_9 : Rule := ⟨"县级以上人大财政经济委员会", "建立与有关专门委员会的预算会商机制", "充分发挥有关专门委员会在各自专业领域监督的优势作用", []⟩
theorem rule_7de628630cf4_9 (x : Record) :
    review check_7de628630cf4_9 x = .missing ↔ gap check_7de628630cf4_9 x :=
  missing_iff check_7de628630cf4_9 x
example : tests check_7de628630cf4_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十二条（节选）　社会工作服务机构等社会组织应当加强专业能力建设，开展专业服务，提高服务质量。
并列三项任务
-/
def check_b7359f663cf3_12 : Rule := ⟨"社会工作服务机构等社会组织", "加强专业能力建设", "开展专业服务", ["提高服务质量"]⟩
theorem rule_b7359f663cf3_12 (x : Record) :
    review check_b7359f663cf3_12 x = .missing ↔ gap check_b7359f663cf3_12 x :=
  missing_iff check_b7359f663cf3_12 x
example : tests check_b7359f663cf3_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第六条（节选）　与食品有关的行业组织应当推进行业自律，加强行业诚信建设，引导规范小作坊、小餐饮、小摊点依法生产经营，促进本行业食品安全水平提升。
并列四项任务
-/
def check_aa22771d1c87_6 : Rule := ⟨"与食品有关的行业组织", "推进行业自律", "加强行业诚信建设", ["引导规范小作坊、小餐饮、小摊点依法生产经营", "促进本行业食品安全水平提升"]⟩
theorem rule_aa22771d1c87_6 (x : Record) :
    review check_aa22771d1c87_6 x = .missing ↔ gap check_aa22771d1c87_6 x :=
  missing_iff check_aa22771d1c87_6 x
example : tests check_aa22771d1c87_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十八条（节选）　省人民政府、雄安新区管理委员会应当建立有利于鼓励改革创新的容错纠错机制，明确适用于容错纠错的具体情形和认定程序。
并列两项任务
-/
def check_c3cbbfd622d8_78 : Rule := ⟨"省人民政府、雄安新区管理委员会", "建立有利于鼓励改革创新的容错纠错机制", "明确适用于容错纠错的具体情形和认定程序", []⟩
theorem rule_c3cbbfd622d8_78 (x : Record) :
    review check_c3cbbfd622d8_78 x = .missing ↔ gap check_c3cbbfd622d8_78 x :=
  missing_iff check_c3cbbfd622d8_78 x
example : tests check_c3cbbfd622d8_78 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第四条（节选）　轨道快线沿线设区的市、县级人民政府应当落实属地责任，做好本行政区域内轨道快线沿线护线联防、安全保护区管理、运营安全环境治理和应急处置等工作。
并列两项任务
-/
def check_0c61d0d66c1f_4 : Rule := ⟨"轨道快线沿线设区的市、县级人民政府", "落实属地责任", "做好本行政区域内轨道快线沿线护线联防、安全保护区管理、运营安全环境治理和应急处置等工作", []⟩
theorem rule_0c61d0d66c1f_4 (x : Record) :
    review check_0c61d0d66c1f_4 x = .missing ↔ gap check_0c61d0d66c1f_4 x :=
  missing_iff check_0c61d0d66c1f_4 x
example : tests check_0c61d0d66c1f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第七条（节选）　省人民政府、雄安新区管理委员会应当加强雄安新区防洪安全体系建设，调整完善流域防洪布局，统筹流域防洪与区域防洪、城市排涝，构建预防为主、蓄泄结合、分区设防、确保重点的现代化防洪排涝减灾体系，提高防灾、减灾、抗灾、救灾能力。
并列五项任务
-/
def check_907bf1a50a3d_7 : Rule := ⟨"省人民政府、雄安新区管理委员会", "加强雄安新区防洪安全体系建设", "调整完善流域防洪布局", ["统筹流域防洪与区域防洪、城市排涝", "构建预防为主、蓄泄结合、分区设防、确保重点的现代化防洪排涝减灾体系", "提高防灾、减灾、抗灾、救灾能力"]⟩
theorem rule_907bf1a50a3d_7 (x : Record) :
    review check_907bf1a50a3d_7 x = .missing ↔ gap check_907bf1a50a3d_7 x :=
  missing_iff check_907bf1a50a3d_7 x
example : tests check_907bf1a50a3d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第七十八条（节选）　水行政主管部门应当加强防洪工程的安全监管，加强涉水建设项目和穿、跨、临河湖以及穿堤工程设施的监督检查，依法查处影响防洪安全的违法行为。
并列三项任务
-/
def check_907bf1a50a3d_78 : Rule := ⟨"水行政主管部门", "加强防洪工程的安全监管", "加强涉水建设项目和穿、跨、临河湖以及穿堤工程设施的监督检查", ["依法查处影响防洪安全的违法行为"]⟩
theorem rule_907bf1a50a3d_78 (x : Record) :
    review check_907bf1a50a3d_78 x = .missing ↔ gap check_907bf1a50a3d_78 x :=
  missing_iff check_907bf1a50a3d_78 x
example : tests check_907bf1a50a3d_78 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第七条（节选）　省、衡水市、自然保护区内县级人民政府及其有关部门应当加强衡水湖保护和治理宣传教育，普及相关法律法规以及政策知识，提升全社会生态环境保护和绿色发展意识。
并列三项任务
-/
def check_98953e5f8e97_7 : Rule := ⟨"省、衡水市、自然保护区内县级人民政府及其有关部门", "加强衡水湖保护和治理宣传教育", "普及相关法律法规以及政策知识", ["提升全社会生态环境保护和绿色发展意识"]⟩
theorem rule_98953e5f8e97_7 (x : Record) :
    review check_98953e5f8e97_7 x = .missing ↔ gap check_98953e5f8e97_7 x :=
  missing_iff check_98953e5f8e97_7 x
example : tests check_98953e5f8e97_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二十条（节选）　衡水市、自然保护区内县级人民政府应当推进节水型社会建设，加强节水宣传教育，提高全社会节水意识。
并列三项任务
-/
def check_98953e5f8e97_20 : Rule := ⟨"衡水市、自然保护区内县级人民政府", "推进节水型社会建设", "加强节水宣传教育", ["提高全社会节水意识"]⟩
theorem rule_98953e5f8e97_20 (x : Record) :
    review check_98953e5f8e97_20 x = .missing ↔ gap check_98953e5f8e97_20 x :=
  missing_iff check_98953e5f8e97_20 x
example : tests check_98953e5f8e97_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十三条（节选）　衡水市、自然保护区内县级人民政府应当统筹自然保护区水资源利用与防灾减灾、防洪排涝与生态治理，加强自然保护区防洪工程设施建设，发挥衡水湖蓄水、补水、抗旱、防洪和改善生态环境作用。
并列三项任务
-/
def check_98953e5f8e97_33 : Rule := ⟨"衡水市、自然保护区内县级人民政府", "统筹自然保护区水资源利用与防灾减灾、防洪排涝与生态治理", "加强自然保护区防洪工程设施建设", ["发挥衡水湖蓄水、补水、抗旱、防洪和改善生态环境作用"]⟩
theorem rule_98953e5f8e97_33 (x : Record) :
    review check_98953e5f8e97_33 x = .missing ↔ gap check_98953e5f8e97_33 x :=
  missing_iff check_98953e5f8e97_33 x
example : tests check_98953e5f8e97_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十五条（节选）　衡水市、自然保护区内县级人民政府应当加强河道整治，推进河湖贯通、水系相连，强化河湖资源保护，维护河湖水系生态功能。
并列四项任务
-/
def check_98953e5f8e97_35 : Rule := ⟨"衡水市、自然保护区内县级人民政府", "加强河道整治", "推进河湖贯通、水系相连", ["强化河湖资源保护", "维护河湖水系生态功能"]⟩
theorem rule_98953e5f8e97_35 (x : Record) :
    review check_98953e5f8e97_35 x = .missing ↔ gap check_98953e5f8e97_35 x :=
  missing_iff check_98953e5f8e97_35 x
example : tests check_98953e5f8e97_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十五条（节选）　省人民政府及其有关部门、衡水市人民政府应当加大资金投入力度，建立健全财政投入为主、社会资本广泛参与的多元化融资机制。
并列两项任务
-/
def check_98953e5f8e97_45 : Rule := ⟨"省人民政府及其有关部门、衡水市人民政府", "加大资金投入力度", "建立健全财政投入为主、社会资本广泛参与的多元化融资机制", []⟩
theorem rule_98953e5f8e97_45 (x : Record) :
    review check_98953e5f8e97_45 x = .missing ↔ gap check_98953e5f8e97_45 x :=
  missing_iff check_98953e5f8e97_45 x
example : tests check_98953e5f8e97_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十条（节选）　省、衡水市人民政府及其有关部门应当加强衡水湖保护和治理的监督管理，组织实施专项检查。
并列两项任务
-/
def check_98953e5f8e97_50 : Rule := ⟨"省、衡水市人民政府及其有关部门", "加强衡水湖保护和治理的监督管理", "组织实施专项检查", []⟩
theorem rule_98953e5f8e97_50 (x : Record) :
    review check_98953e5f8e97_50 x = .missing ↔ gap check_98953e5f8e97_50 x :=
  missing_iff check_98953e5f8e97_50 x
example : tests check_98953e5f8e97_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
