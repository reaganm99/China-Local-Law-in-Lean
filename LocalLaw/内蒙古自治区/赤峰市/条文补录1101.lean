import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十一条（节选）　市、旗县区人民政府及其有关部门应当完善促进消费体制机制，强化促进消费政策协同落实，支持消费品以旧换新，推动消费升级。
并列四项任务
-/
def check_f5e52353b555_11 : Rule := ⟨"市、旗县区人民政府及其有关部门", "完善促进消费体制机制", "强化促进消费政策协同落实", ["支持消费品以旧换新", "推动消费升级"]⟩
theorem rule_f5e52353b555_11 (x : Record) :
    review check_f5e52353b555_11 x = .missing ↔ gap check_f5e52353b555_11 x :=
  missing_iff check_f5e52353b555_11 x
example : tests check_f5e52353b555_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十六条（节选）　市、旗县区人民政府政务数据共享管理部门应当组织编制本行政区域内的政务数据目录，统筹平台建设管理，建立供需对接机制，明确工作流程，加强数据共享监督管理，协调推动政务数据跨层级、跨地域、跨系统、跨部门、跨业务安全有序高效共享利用。
并列六项任务
-/
def check_f5e52353b555_16 : Rule := ⟨"市、旗县区人民政府政务数据共享管理部门", "组织编制本行政区域内的政务数据目录", "统筹平台建设管理", ["建立供需对接机制", "明确工作流程", "加强数据共享监督管理", "协调推动政务数据跨层级、跨地域、跨系统、跨部门、跨业务安全有序高效共享利用"]⟩
theorem rule_f5e52353b555_16 (x : Record) :
    review check_f5e52353b555_16 x = .missing ↔ gap check_f5e52353b555_16 x :=
  missing_iff check_f5e52353b555_16 x
example : tests check_f5e52353b555_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十二条（节选）　市、旗县区人民政府应当建立政务信用管理体系，加强公职人员诚信教育和信用管理，建立健全公职人员诚信档案，实行公职人员政务失信责任追究制度。
并列四项任务
-/
def check_f5e52353b555_22 : Rule := ⟨"市、旗县区人民政府", "建立政务信用管理体系", "加强公职人员诚信教育和信用管理", ["建立健全公职人员诚信档案", "实行公职人员政务失信责任追究制度"]⟩
theorem rule_f5e52353b555_22 (x : Record) :
    review check_f5e52353b555_22 x = .missing ↔ gap check_f5e52353b555_22 x :=
  missing_iff check_f5e52353b555_22 x
example : tests check_f5e52353b555_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十三条（节选）　市、旗县区人民政府及其有关部门应当完善惠企政策跟踪落实制度，采取催办督办、组织协调、情况反馈等措施督促政策落实。
并列两项任务
-/
def check_f5e52353b555_23 : Rule := ⟨"市、旗县区人民政府及其有关部门", "完善惠企政策跟踪落实制度", "采取催办督办、组织协调、情况反馈等措施督促政策落实", []⟩
theorem rule_f5e52353b555_23 (x : Record) :
    review check_f5e52353b555_23 x = .missing ↔ gap check_f5e52353b555_23 x :=
  missing_iff check_f5e52353b555_23 x
example : tests check_f5e52353b555_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十一条（节选）　市、旗县区人民政府应当完善以企业为主体、市场为导向、产学研用深度融合的创新体系，强化科技创新要素保障，支持科技创新平台建设，鼓励市场主体与高等院校、科研机构开展联合创新攻关，促进科技成果转化。
并列五项任务
-/
def check_f5e52353b555_31 : Rule := ⟨"市、旗县区人民政府", "完善以企业为主体、市场为导向、产学研用深度融合的创新体系", "强化科技创新要素保障", ["支持科技创新平台建设", "鼓励市场主体与高等院校、科研机构开展联合创新攻关", "促进科技成果转化"]⟩
theorem rule_f5e52353b555_31 (x : Record) :
    review check_f5e52353b555_31 x = .missing ↔ gap check_f5e52353b555_31 x :=
  missing_iff check_f5e52353b555_31 x
example : tests check_f5e52353b555_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第四十二条（节选）　市、旗县区监察机关应当加强对公职人员履行优化营商环境工作职责情况的监督，依法查处损害、破坏营商环境的行为。
并列两项任务
-/
def check_f5e52353b555_42 : Rule := ⟨"市、旗县区监察机关", "加强对公职人员履行优化营商环境工作职责情况的监督", "依法查处损害、破坏营商环境的行为", []⟩
theorem rule_f5e52353b555_42 (x : Record) :
    review check_f5e52353b555_42 x = .missing ↔ gap check_f5e52353b555_42 x :=
  missing_iff check_f5e52353b555_42 x
example : tests check_f5e52353b555_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第八条（节选）　市、旗县区人民政府农牧主管部门应当健全小米良种推广体系，指导生产经营主体种植适合本地的小米优良品种。
并列两项任务
-/
def check_d2e50ce4c58f_8 : Rule := ⟨"市、旗县区人民政府农牧主管部门", "健全小米良种推广体系", "指导生产经营主体种植适合本地的小米优良品种", []⟩
theorem rule_d2e50ce4c58f_8 (x : Record) :
    review check_d2e50ce4c58f_8 x = .missing ↔ gap check_d2e50ce4c58f_8 x :=
  missing_iff check_d2e50ce4c58f_8 x
example : tests check_d2e50ce4c58f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第九条（节选）　市、旗县区人民政府应当鼓励生产经营主体依法通过土地流转、合作经营等方式，发展小米规模化种植。
并列两项任务
-/
def check_d2e50ce4c58f_9 : Rule := ⟨"市、旗县区人民政府", "鼓励生产经营主体依法通过土地流转、合作经营等方式", "发展小米规模化种植", []⟩
theorem rule_d2e50ce4c58f_9 (x : Record) :
    review check_d2e50ce4c58f_9 x = .missing ↔ gap check_d2e50ce4c58f_9 x :=
  missing_iff check_d2e50ce4c58f_9 x
example : tests check_d2e50ce4c58f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十五条（节选）　市、旗县区人民政府应当统筹规划、合理布局小米营销设施建设，推动健全仓储物流设施，建设供需和价格信息平台，建设具有全国影响力的小米集散市场。
并列四项任务
-/
def check_d2e50ce4c58f_15 : Rule := ⟨"市、旗县区人民政府", "统筹规划、合理布局小米营销设施建设", "推动健全仓储物流设施", ["建设供需和价格信息平台", "建设具有全国影响力的小米集散市场"]⟩
theorem rule_d2e50ce4c58f_15 (x : Record) :
    review check_d2e50ce4c58f_15 x = .missing ↔ gap check_d2e50ce4c58f_15 x :=
  missing_iff check_d2e50ce4c58f_15 x
example : tests check_d2e50ce4c58f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十八条（节选）　市、旗县区人民政府文化和旅游部门应当加强小米文化挖掘、整理和传播，推动小米产业与文旅产业融合发展。
并列两项任务
-/
def check_d2e50ce4c58f_18 : Rule := ⟨"市、旗县区人民政府文化和旅游部门", "加强小米文化挖掘、整理和传播", "推动小米产业与文旅产业融合发展", []⟩
theorem rule_d2e50ce4c58f_18 (x : Record) :
    review check_d2e50ce4c58f_18 x = .missing ↔ gap check_d2e50ce4c58f_18 x :=
  missing_iff check_d2e50ce4c58f_18 x
example : tests check_d2e50ce4c58f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十九条（节选）　市、旗县区人民政府应当统筹安排乡村振兴产业发展等基金和财政资金，重点支持小米种质资源保护、良种繁育、小米收储、品牌打造、先进技术研究推广、销售体系建设和人才培养等。
并列两项任务
-/
def check_d2e50ce4c58f_19 : Rule := ⟨"市、旗县区人民政府", "统筹安排乡村振兴产业发展等基金和财政资金", "重点支持小米种质资源保护、良种繁育、小米收储、品牌打造、先进技术研究推广、销售体系建设和人才培养等", []⟩
theorem rule_d2e50ce4c58f_19 (x : Record) :
    review check_d2e50ce4c58f_19 x = .missing ↔ gap check_d2e50ce4c58f_19 x :=
  missing_iff check_d2e50ce4c58f_19 x
example : tests check_d2e50ce4c58f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十三条（节选）　市、旗县区人民政府应当实施财政、金融和项目扶持等政策，培育壮大自主创新能力强、加工销售水平高、示范引领效果好的小米产业龙头企业，提升小米产业整体水平。
并列三项任务
-/
def check_d2e50ce4c58f_23 : Rule := ⟨"市、旗县区人民政府", "实施财政、金融和项目扶持等政策", "培育壮大自主创新能力强、加工销售水平高、示范引领效果好的小米产业龙头企业", ["提升小米产业整体水平"]⟩
theorem rule_d2e50ce4c58f_23 (x : Record) :
    review check_d2e50ce4c58f_23 x = .missing ↔ gap check_d2e50ce4c58f_23 x :=
  missing_iff check_d2e50ce4c58f_23 x
example : tests check_d2e50ce4c58f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十六条（节选）　市、旗县区人民政府应当支持开展种植、加工和销售等专业技术培训，制定优惠政策，引进小米育种、加工、营销和鉴定等专业技术人才。
并列三项任务
-/
def check_d2e50ce4c58f_26 : Rule := ⟨"市、旗县区人民政府", "支持开展种植、加工和销售等专业技术培训", "制定优惠政策", ["引进小米育种、加工、营销和鉴定等专业技术人才"]⟩
theorem rule_d2e50ce4c58f_26 (x : Record) :
    review check_d2e50ce4c58f_26 x = .missing ↔ gap check_d2e50ce4c58f_26 x :=
  missing_iff check_d2e50ce4c58f_26 x
example : tests check_d2e50ce4c58f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十八条（节选）　市、旗县区人民政府应当鼓励、引导小米生产经营主体与高等院校、科研机构共同建立技术研究机构、公共科研平台、专家工作站等，促进小米产业关键技术、设备、产品的研发和科技成果转化，依法保护相关知识产权。
并列三项任务
-/
def check_d2e50ce4c58f_28 : Rule := ⟨"市、旗县区人民政府", "鼓励、引导小米生产经营主体与高等院校、科研机构共同建立技术研究机构、公共科研平台、专家工作站等", "促进小米产业关键技术、设备、产品的研发和科技成果转化", ["依法保护相关知识产权"]⟩
theorem rule_d2e50ce4c58f_28 (x : Record) :
    review check_d2e50ce4c58f_28 x = .missing ↔ gap check_d2e50ce4c58f_28 x :=
  missing_iff check_d2e50ce4c58f_28 x
example : tests check_d2e50ce4c58f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十一条（节选）　市、旗县区人民政府农牧、水行政和生态环境等部门应当定期组织对小米种植区域的土壤环境、灌溉用水水质、大气环境质量进行监测，指导小米生产经营主体进行相关污染防治，保护产地环境和安全。
并列三项任务
-/
def check_d2e50ce4c58f_31 : Rule := ⟨"市、旗县区人民政府农牧、水行政和生态环境等部门", "定期组织对小米种植区域的土壤环境、灌溉用水水质、大气环境质量进行监测", "指导小米生产经营主体进行相关污染防治", ["保护产地环境和安全"]⟩
theorem rule_d2e50ce4c58f_31 (x : Record) :
    review check_d2e50ce4c58f_31 x = .missing ↔ gap check_d2e50ce4c58f_31 x :=
  missing_iff check_d2e50ce4c58f_31 x
example : tests check_d2e50ce4c58f_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十七条（节选）　市、旗县区人民政府市场监督管理部门应当加强对小米品牌的保护，依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为，开展跨区域执法协作和维权援助，维护小米市场秩序。
并列四项任务
-/
def check_d2e50ce4c58f_37 : Rule := ⟨"市、旗县区人民政府市场监督管理部门", "加强对小米品牌的保护", "依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为", ["开展跨区域执法协作和维权援助", "维护小米市场秩序"]⟩
theorem rule_d2e50ce4c58f_37 (x : Record) :
    review check_d2e50ce4c58f_37 x = .missing ↔ gap check_d2e50ce4c58f_37 x :=
  missing_iff check_d2e50ce4c58f_37 x
example : tests check_d2e50ce4c58f_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十条（节选）　市、旗县区人民政府应当引导建立粮食、蔬菜、中药材等农作物秸秆收集、运输、储存和利用一体化体系，促进秸秆综合利用规模化、产业化发展。
并列两项任务
-/
def check_8447f03c27c9_30 : Rule := ⟨"市、旗县区人民政府", "引导建立粮食、蔬菜、中药材等农作物秸秆收集、运输、储存和利用一体化体系", "促进秸秆综合利用规模化、产业化发展", []⟩
theorem rule_8447f03c27c9_30 (x : Record) :
    review check_8447f03c27c9_30 x = .missing ↔ gap check_8447f03c27c9_30 x :=
  missing_iff check_8447f03c27c9_30 x
example : tests check_8447f03c27c9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十四条（节选）　市、旗县区人民政府应当加强对河道采砂、农村牧区垃圾处理和废井、废弃矿坑的管理，采取措施防止地下水污染。
并列两项任务
-/
def check_793c0398bb33_24 : Rule := ⟨"市、旗县区人民政府", "加强对河道采砂、农村牧区垃圾处理和废井、废弃矿坑的管理", "采取措施防止地下水污染", []⟩
theorem rule_793c0398bb33_24 (x : Record) :
    review check_793c0398bb33_24 x = .missing ↔ gap check_793c0398bb33_24 x :=
  missing_iff check_793c0398bb33_24 x
example : tests check_793c0398bb33_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十八条（节选）　市、旗县区人民政府应当加强物料运输车辆管理，引导物料运输企业化发展，规范车辆密闭标准，实行智能化监管。
并列四项任务
-/
def check_ae57c8ed8677_28 : Rule := ⟨"市、旗县区人民政府", "加强物料运输车辆管理", "引导物料运输企业化发展", ["规范车辆密闭标准", "实行智能化监管"]⟩
theorem rule_ae57c8ed8677_28 (x : Record) :
    review check_ae57c8ed8677_28 x = .missing ↔ gap check_ae57c8ed8677_28 x :=
  missing_iff check_ae57c8ed8677_28 x
example : tests check_ae57c8ed8677_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第六条（节选）　嘎查村民委员会、社区居民委员会应当加强文明行为宣传、教育和引导，做好文明行为促进相关工作。
并列两项任务
-/
def check_ca1911cce052_6 : Rule := ⟨"嘎查村民委员会、社区居民委员会", "加强文明行为宣传、教育和引导", "做好文明行为促进相关工作", []⟩
theorem rule_ca1911cce052_6 (x : Record) :
    review check_ca1911cce052_6 x = .missing ↔ gap check_ca1911cce052_6 x :=
  missing_iff check_ca1911cce052_6 x
example : tests check_ca1911cce052_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十八条（节选）　市、旗县区精神文明建设委员会工作机构应当建立志愿服务记录制度和激励机制，鼓励单位和个人参加志愿服务活动。
并列两项任务
-/
def check_ca1911cce052_28 : Rule := ⟨"市、旗县区精神文明建设委员会工作机构", "建立志愿服务记录制度和激励机制", "鼓励单位和个人参加志愿服务活动", []⟩
theorem rule_ca1911cce052_28 (x : Record) :
    review check_ca1911cce052_28 x = .missing ↔ gap check_ca1911cce052_28 x :=
  missing_iff check_ca1911cce052_28 x
example : tests check_ca1911cce052_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十五条（节选）　市、旗县区人民政府及其有关部门应当优化旅游服务质量提升政策措施，强化旅游经营者质量主体责任，培育和壮大优质服务品牌，提高旅游服务质量。
并列四项任务
-/
def check_d778c271d5ab_25 : Rule := ⟨"市、旗县区人民政府及其有关部门", "优化旅游服务质量提升政策措施", "强化旅游经营者质量主体责任", ["培育和壮大优质服务品牌", "提高旅游服务质量"]⟩
theorem rule_d778c271d5ab_25 (x : Record) :
    review check_d778c271d5ab_25 x = .missing ↔ gap check_d778c271d5ab_25 x :=
  missing_iff check_d778c271d5ab_25 x
example : tests check_d778c271d5ab_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十七条（节选）　市、旗县区人民政府应当建立健全跨部门、跨区域联合执法机制，细化部门执法责任，明确部门联合执法响应流程，提高执法效率；
并列四项任务
-/
def check_d778c271d5ab_27 : Rule := ⟨"市、旗县区人民政府", "建立健全跨部门、跨区域联合执法机制", "细化部门执法责任", ["明确部门联合执法响应流程", "提高执法效率"]⟩
theorem rule_d778c271d5ab_27 (x : Record) :
    review check_d778c271d5ab_27 x = .missing ↔ gap check_d778c271d5ab_27 x :=
  missing_iff check_d778c271d5ab_27 x
example : tests check_d778c271d5ab_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第五条（节选）　市、旗县区人民政府应当加强电动车管理工作，建立工作协调机制，保障工作经费，督促有关部门依法履行管理职责。
并列四项任务
-/
def check_0519e3739ad1_5 : Rule := ⟨"市、旗县区人民政府", "加强电动车管理工作", "建立工作协调机制", ["保障工作经费", "督促有关部门依法履行管理职责"]⟩
theorem rule_0519e3739ad1_5 (x : Record) :
    review check_0519e3739ad1_5 x = .missing ↔ gap check_0519e3739ad1_5 x :=
  missing_iff check_0519e3739ad1_5 x
example : tests check_0519e3739ad1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十三条（节选）　旗县区人民政府林业草原主管部门、苏木乡镇人民政府应当建立管护组织，配备人员装备，制定管护制度，落实管护责任。
并列四项任务
-/
def check_eb9d6bd10dd5_13 : Rule := ⟨"旗县区人民政府林业草原主管部门、苏木乡镇人民政府", "建立管护组织", "配备人员装备", ["制定管护制度", "落实管护责任"]⟩
theorem rule_eb9d6bd10dd5_13 (x : Record) :
    review check_eb9d6bd10dd5_13 x = .missing ↔ gap check_eb9d6bd10dd5_13 x :=
  missing_iff check_eb9d6bd10dd5_13 x
example : tests check_eb9d6bd10dd5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十八条（节选）　市、旗县区人民政府林业草原主管部门、苏木乡镇人民政府和嘎查村民委员会应当建立禁牧休牧和草畜平衡巡查制度、举报制度和情况通报制度，加强对禁牧休牧和草畜平衡实施情况的监督检查。
并列两项任务
-/
def check_eb9d6bd10dd5_18 : Rule := ⟨"市、旗县区人民政府林业草原主管部门、苏木乡镇人民政府和嘎查村民委员会", "建立禁牧休牧和草畜平衡巡查制度、举报制度和情况通报制度", "加强对禁牧休牧和草畜平衡实施情况的监督检查", []⟩
theorem rule_eb9d6bd10dd5_18 (x : Record) :
    review check_eb9d6bd10dd5_18 x = .missing ↔ gap check_eb9d6bd10dd5_18 x :=
  missing_iff check_eb9d6bd10dd5_18 x
example : tests check_eb9d6bd10dd5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第七条（节选）　市、旗县区人民政府应当加强辽代都城州城帝陵遗址保护人才队伍建设，建立健全人才培养、使用、评价和激励制度。
并列两项任务
-/
def check_f4b4f5e90d3d_7 : Rule := ⟨"市、旗县区人民政府", "加强辽代都城州城帝陵遗址保护人才队伍建设", "建立健全人才培养、使用、评价和激励制度", []⟩
theorem rule_f4b4f5e90d3d_7 (x : Record) :
    review check_f4b4f5e90d3d_7 x = .missing ↔ gap check_f4b4f5e90d3d_7 x :=
  missing_iff check_f4b4f5e90d3d_7 x
example : tests check_f4b4f5e90d3d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
