import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第八条（节选）　县级人民政府应当定期开展乡村振兴示范带用地、用海、用林需求情况统计调查并建立重点项目库，调查结果作为安排乡村振兴示范带建设用地、用海、用林计划指标的重要依据。
并列两项任务
-/
def check_39234059e347_8 : Rule := ⟨"县级人民政府", "定期开展乡村振兴示范带用地、用海、用林需求情况统计调查并建立重点项目库", "调查结果作为安排乡村振兴示范带建设用地、用海、用林计划指标的重要依据", []⟩
theorem rule_39234059e347_8 (x : Record) :
    review check_39234059e347_8 x = .missing ↔ gap check_39234059e347_8 x :=
  missing_iff check_39234059e347_8 x
example : tests check_39234059e347_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第十三条（节选）　各级人民政府应当建立健全乡村公共文化服务体系，发挥新时代文明实践中心（所、站）作用，支持村史馆、农家书屋、乡村体育广场、综合文化活动室、非物质文化遗产传习基地等文体活动场所建设，组织开展新时代文明实践活动、文明村镇、文明家庭创建活动，扶持群众文艺发展、传统技艺传承，鼓励开展民俗节庆等丰富多彩的群众性文化体育活动。
并列六项任务
-/
def check_39234059e347_13 : Rule := ⟨"各级人民政府", "建立健全乡村公共文化服务体系", "发挥新时代文明实践中心（所、站）作用", ["支持村史馆、农家书屋、乡村体育广场、综合文化活动室、非物质文化遗产传习基地等文体活动场所建设", "组织开展新时代文明实践活动、文明村镇、文明家庭创建活动", "扶持群众文艺发展、传统技艺传承", "鼓励开展民俗节庆等丰富多彩的群众性文化体育活动"]⟩
theorem rule_39234059e347_13 (x : Record) :
    review check_39234059e347_13 x = .missing ↔ gap check_39234059e347_13 x :=
  missing_iff check_39234059e347_13 x
example : tests check_39234059e347_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十二条（节选）　市、县级人民政府应当鼓励村集体经济组织参与绿美产业经营，推动培育新型集体绿美经营主体，探索绿美集体经济新的实现形式和运行机制，建设林下经济示范基地、优先安排产业配套道路建设，提高村集体自我发展能力。
并列五项任务
-/
def check_2e46446fe4ad_22 : Rule := ⟨"市、县级人民政府", "鼓励村集体经济组织参与绿美产业经营", "推动培育新型集体绿美经营主体", ["探索绿美集体经济新的实现形式和运行机制", "建设林下经济示范基地、优先安排产业配套道路建设", "提高村集体自我发展能力"]⟩
theorem rule_2e46446fe4ad_22 (x : Record) :
    review check_2e46446fe4ad_22 x = .missing ↔ gap check_2e46446fe4ad_22 x :=
  missing_iff check_2e46446fe4ad_22 x
example : tests check_2e46446fe4ad_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十四条（节选）　市、县级人民政府应当引导金融机构为乡村绿美产业发展提供融资、保险等金融服务，加强林业碳汇项目开发和储备，支持并引导乡村参与林业碳普惠项目。
并列三项任务
-/
def check_2e46446fe4ad_24 : Rule := ⟨"市、县级人民政府", "引导金融机构为乡村绿美产业发展提供融资、保险等金融服务", "加强林业碳汇项目开发和储备", ["支持并引导乡村参与林业碳普惠项目"]⟩
theorem rule_2e46446fe4ad_24 (x : Record) :
    review check_2e46446fe4ad_24 x = .missing ↔ gap check_2e46446fe4ad_24 x :=
  missing_iff check_2e46446fe4ad_24 x
example : tests check_2e46446fe4ad_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十五条（节选）　市、县级人民政府应当支持高等院校、科研院所、企业等单位开展乡村绿美关键核心技术、重大工艺设备研发、优良林业种苗培育等科技创新活动，建设产学研基地，培育发展绿美新质生产力。
并列三项任务
-/
def check_2e46446fe4ad_25 : Rule := ⟨"市、县级人民政府", "支持高等院校、科研院所、企业等单位开展乡村绿美关键核心技术、重大工艺设备研发、优良林业种苗培育等科技创新活动", "建设产学研基地", ["培育发展绿美新质生产力"]⟩
theorem rule_2e46446fe4ad_25 (x : Record) :
    review check_2e46446fe4ad_25 x = .missing ↔ gap check_2e46446fe4ad_25 x :=
  missing_iff check_2e46446fe4ad_25 x
example : tests check_2e46446fe4ad_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十条（节选）　市、县级人民政府及其住房和城乡建设等有关部门应当制定并公布本地工程建设项目风险划分标准和风险等级目录，优化审批手续，实行差异化审批和精准化监管。
并列三项任务
-/
def check_485ca466dd1f_10 : Rule := ⟨"市、县级人民政府及其住房和城乡建设等有关部门", "制定并公布本地工程建设项目风险划分标准和风险等级目录", "优化审批手续", ["实行差异化审批和精准化监管"]⟩
theorem rule_485ca466dd1f_10 (x : Record) :
    review check_485ca466dd1f_10 x = .missing ↔ gap check_485ca466dd1f_10 x :=
  missing_iff check_485ca466dd1f_10 x
example : tests check_485ca466dd1f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十五条（节选）　市、县级人民政府及其有关部门应当建立健全要素保障工作机制，保障各类市场主体依法平等使用土地、海洋、人力资源、资金、技术、数据等要素和公共服务资源；
并列两项任务
-/
def check_485ca466dd1f_15 : Rule := ⟨"市、县级人民政府及其有关部门", "建立健全要素保障工作机制", "保障各类市场主体依法平等使用土地、海洋、人力资源、资金、技术、数据等要素和公共服务资源", []⟩
theorem rule_485ca466dd1f_15 (x : Record) :
    review check_485ca466dd1f_15 x = .missing ↔ gap check_485ca466dd1f_15 x :=
  missing_iff check_485ca466dd1f_15 x
example : tests check_485ca466dd1f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十九条（节选）　市、县级人民政府及其科学技术等有关部门应当完善对市场主体创新创业的扶持激励政策，建设创新创业集聚区和公共创新平台，加大创新研发扶持力度，鼓励企业加大科技创新和研究开发投入，支持科研人员、创业团队和企业家等创新创业创造。
并列五项任务
-/
def check_485ca466dd1f_19 : Rule := ⟨"市、县级人民政府及其科学技术等有关部门", "完善对市场主体创新创业的扶持激励政策", "建设创新创业集聚区和公共创新平台", ["加大创新研发扶持力度", "鼓励企业加大科技创新和研究开发投入", "支持科研人员、创业团队和企业家等创新创业创造"]⟩
theorem rule_485ca466dd1f_19 (x : Record) :
    review check_485ca466dd1f_19 x = .missing ↔ gap check_485ca466dd1f_19 x :=
  missing_iff check_485ca466dd1f_19 x
example : tests check_485ca466dd1f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十五条（节选）　市、县级人民政府及其有关部门应当鼓励和支持开展数字技术研发和推广应用，培育和发展数字经济新产业、新业态和新模式，支持生产生活、交通出行、城市治理等各领域应用场景建设。
并列三项任务
-/
def check_485ca466dd1f_25 : Rule := ⟨"市、县级人民政府及其有关部门", "鼓励和支持开展数字技术研发和推广应用", "培育和发展数字经济新产业、新业态和新模式", ["支持生产生活、交通出行、城市治理等各领域应用场景建设"]⟩
theorem rule_485ca466dd1f_25 (x : Record) :
    review check_485ca466dd1f_25 x = .missing ↔ gap check_485ca466dd1f_25 x :=
  missing_iff check_485ca466dd1f_25 x
example : tests check_485ca466dd1f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十八条（节选）　市、县级人民政府及其有关部门应当加强与粤港澳大湾区城市的交流合作，推进改革举措、制度建设和工作机制等方面对接，推动市场规则衔接和政务服务协作。
并列三项任务
-/
def check_485ca466dd1f_28 : Rule := ⟨"市、县级人民政府及其有关部门", "加强与粤港澳大湾区城市的交流合作", "推进改革举措、制度建设和工作机制等方面对接", ["推动市场规则衔接和政务服务协作"]⟩
theorem rule_485ca466dd1f_28 (x : Record) :
    review check_485ca466dd1f_28 x = .missing ↔ gap check_485ca466dd1f_28 x :=
  missing_iff check_485ca466dd1f_28 x
example : tests check_485ca466dd1f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第四条（节选）　品清湖沿岸各街道办事处、镇人民政府应当做好本区域内品清湖生态环境保护工作，及时制止围填、圈占、污染等损害品清湖生态环境的行为。
并列两项任务
-/
def check_413127287423_4 : Rule := ⟨"品清湖沿岸各街道办事处、镇人民政府", "做好本区域内品清湖生态环境保护工作", "及时制止围填、圈占、污染等损害品清湖生态环境的行为", []⟩
theorem rule_413127287423_4 (x : Record) :
    review check_413127287423_4 x = .missing ↔ gap check_413127287423_4 x :=
  missing_iff check_413127287423_4 x
example : tests check_413127287423_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第八条（节选）　市、城区人民政府应当加强品清湖生态环境保护的宣传教育工作，鼓励和支持基层群众性自治组织、社会组织、环境保护志愿者开展品清湖生态环境保护公益性活动。
并列两项任务
-/
def check_413127287423_8 : Rule := ⟨"市、城区人民政府", "加强品清湖生态环境保护的宣传教育工作", "鼓励和支持基层群众性自治组织、社会组织、环境保护志愿者开展品清湖生态环境保护公益性活动", []⟩
theorem rule_413127287423_8 (x : Record) :
    review check_413127287423_8 x = .missing ↔ gap check_413127287423_8 x :=
  missing_iff check_413127287423_8 x
example : tests check_413127287423_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十八条（节选）　市、城区人民政府应当统筹规划和组织建设城镇污水集中处理设施、污水管网和污水再利用系统，加强品清湖沿岸截污综合整治。
并列两项任务
-/
def check_413127287423_18 : Rule := ⟨"市、城区人民政府", "统筹规划和组织建设城镇污水集中处理设施、污水管网和污水再利用系统", "加强品清湖沿岸截污综合整治", []⟩
theorem rule_413127287423_18 (x : Record) :
    review check_413127287423_18 x = .missing ↔ gap check_413127287423_18 x :=
  missing_iff check_413127287423_18 x
example : tests check_413127287423_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十条（节选）　市、县级人民政府应当统筹城乡发展实际，制定差异化生活垃圾处理收费办法并向社会公布。
并列两项任务
-/
def check_6bcbf1f710e4_10 : Rule := ⟨"市、县级人民政府", "统筹城乡发展实际", "制定差异化生活垃圾处理收费办法并向社会公布", []⟩
theorem rule_6bcbf1f710e4_10 (x : Record) :
    review check_6bcbf1f710e4_10 x = .missing ↔ gap check_6bcbf1f710e4_10 x :=
  missing_iff check_6bcbf1f710e4_10 x
example : tests check_6bcbf1f710e4_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十条（节选）　市、县级人民政府应当加强对三线安全运行管理工作的领导，组织三线主管部门以及其他有关部门开展三线安全检查，建立风险监测、分析预警、联动处置机制。
并列三项任务
-/
def check_7ff37d4643af_20 : Rule := ⟨"市、县级人民政府", "加强对三线安全运行管理工作的领导", "组织三线主管部门以及其他有关部门开展三线安全检查", ["建立风险监测、分析预警、联动处置机制"]⟩
theorem rule_7ff37d4643af_20 (x : Record) :
    review check_7ff37d4643af_20 x = .missing ↔ gap check_7ff37d4643af_20 x :=
  missing_iff check_7ff37d4643af_20 x
example : tests check_7ff37d4643af_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十一条（节选）　市、县级人民政府应当推进智慧城市建设和数字化治理，提高城市公共事务管理和公共服务的数字化、智慧化水平；
并列两项任务
-/
def check_a24f30ef88c4_11 : Rule := ⟨"市、县级人民政府", "推进智慧城市建设和数字化治理", "提高城市公共事务管理和公共服务的数字化、智慧化水平", []⟩
theorem rule_a24f30ef88c4_11 (x : Record) :
    review check_a24f30ef88c4_11 x = .missing ↔ gap check_a24f30ef88c4_11 x :=
  missing_iff check_a24f30ef88c4_11 x
example : tests check_a24f30ef88c4_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十五条（节选）　市、县级人民政府应当建立与城市空间承载能力、停放设施资源、公共出行需求等相匹配的共享单车投放调控机制，规范共享单车经营，强化部门监管责任，促进共享单车健康有序发展。
并列四项任务
-/
def check_a24f30ef88c4_25 : Rule := ⟨"市、县级人民政府", "建立与城市空间承载能力、停放设施资源、公共出行需求等相匹配的共享单车投放调控机制", "规范共享单车经营", ["强化部门监管责任", "促进共享单车健康有序发展"]⟩
theorem rule_a24f30ef88c4_25 (x : Record) :
    review check_a24f30ef88c4_25 x = .missing ↔ gap check_a24f30ef88c4_25 x :=
  missing_iff check_a24f30ef88c4_25 x
example : tests check_a24f30ef88c4_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十三条（节选）　市、县级人民政府应当推进城市防台风、防洪排涝、消防安全、地质灾害防治、防冲撞硬质隔离等基础设施建设，完善防汛防旱防风防冻指挥系统和灾害监测预警系统。
并列两项任务
-/
def check_a24f30ef88c4_33 : Rule := ⟨"市、县级人民政府", "推进城市防台风、防洪排涝、消防安全、地质灾害防治、防冲撞硬质隔离等基础设施建设", "完善防汛防旱防风防冻指挥系统和灾害监测预警系统", []⟩
theorem rule_a24f30ef88c4_33 (x : Record) :
    review check_a24f30ef88c4_33 x = .missing ↔ gap check_a24f30ef88c4_33 x :=
  missing_iff check_a24f30ef88c4_33 x
example : tests check_a24f30ef88c4_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十七条（节选）　城市管理行政主管部门和有关部门应当建立健全城市管理行政执法和司法衔接机制，完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度。
并列两项任务
-/
def check_a24f30ef88c4_37 : Rule := ⟨"城市管理行政主管部门和有关部门", "建立健全城市管理行政执法和司法衔接机制", "完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度", []⟩
theorem rule_a24f30ef88c4_37 (x : Record) :
    review check_a24f30ef88c4_37 x = .missing ↔ gap check_a24f30ef88c4_37 x :=
  missing_iff check_a24f30ef88c4_37 x
example : tests check_a24f30ef88c4_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第九条（节选）　县级卫生健康、人力资源社会保障主管部门应当加强县域医疗卫生人才一体化配置和管理，完善县招县管镇用、镇聘村用的基层医疗卫生人才管理机制。
并列两项任务
-/
def check_e4d13a3da7b5_9 : Rule := ⟨"县级卫生健康、人力资源社会保障主管部门", "加强县域医疗卫生人才一体化配置和管理", "完善县招县管镇用、镇聘村用的基层医疗卫生人才管理机制", []⟩
theorem rule_e4d13a3da7b5_9 (x : Record) :
    review check_e4d13a3da7b5_9 x = .missing ↔ gap check_e4d13a3da7b5_9 x :=
  missing_iff check_e4d13a3da7b5_9 x
example : tests check_e4d13a3da7b5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第十一条（节选）　县级人民政府及其有关部门应当鼓励和支持乡村医生参加学历教育、考取执业（助理）医师资格，推动乡村医生向执业（助理）医师转化。
并列两项任务
-/
def check_e4d13a3da7b5_11 : Rule := ⟨"县级人民政府及其有关部门", "鼓励和支持乡村医生参加学历教育、考取执业（助理）医师资格", "推动乡村医生向执业（助理）医师转化", []⟩
theorem rule_e4d13a3da7b5_11 (x : Record) :
    review check_e4d13a3da7b5_11 x = .missing ↔ gap check_e4d13a3da7b5_11 x :=
  missing_iff check_e4d13a3da7b5_11 x
example : tests check_e4d13a3da7b5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第二十条（节选）　市、县级卫生健康主管部门应当实施出生缺陷综合防治，完善涵盖婚前、孕前、孕期、新生儿、儿童各阶段的出生缺陷防治体系。
并列两项任务
-/
def check_e4d13a3da7b5_20 : Rule := ⟨"市、县级卫生健康主管部门", "实施出生缺陷综合防治", "完善涵盖婚前、孕前、孕期、新生儿、儿童各阶段的出生缺陷防治体系", []⟩
theorem rule_e4d13a3da7b5_20 (x : Record) :
    review check_e4d13a3da7b5_20 x = .missing ↔ gap check_e4d13a3da7b5_20 x :=
  missing_iff check_e4d13a3da7b5_20 x
example : tests check_e4d13a3da7b5_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三十条（节选）　县级卫生健康主管部门应当健全家庭医生签约服务机制，强化基层医疗卫生服务网络功能。
并列两项任务
-/
def check_e4d13a3da7b5_30 : Rule := ⟨"县级卫生健康主管部门", "健全家庭医生签约服务机制", "强化基层医疗卫生服务网络功能", []⟩
theorem rule_e4d13a3da7b5_30 (x : Record) :
    review check_e4d13a3da7b5_30 x = .missing ↔ gap check_e4d13a3da7b5_30 x :=
  missing_iff check_e4d13a3da7b5_30 x
example : tests check_e4d13a3da7b5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第二十五条（节选）　公安机关、消防救援机构、住房和城乡建设等有关部门应当建立联合执法机制，定期开展居住出租房屋安全检查。
并列两项任务
-/
def check_1f7a8b958c6a_25 : Rule := ⟨"公安机关、消防救援机构、住房和城乡建设等有关部门", "建立联合执法机制", "定期开展居住出租房屋安全检查", []⟩
theorem rule_1f7a8b958c6a_25 (x : Record) :
    review check_1f7a8b958c6a_25 x = .missing ↔ gap check_1f7a8b958c6a_25 x :=
  missing_iff check_1f7a8b958c6a_25 x
example : tests check_1f7a8b958c6a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十条（节选）　责任人应当建立健全山体保护制度，加强日常巡查，及时制止、报告破坏山体生态环境行为。
并列三项任务
-/
def check_d1635d5953e7_10 : Rule := ⟨"责任人", "建立健全山体保护制度", "加强日常巡查", ["及时制止、报告破坏山体生态环境行为"]⟩
theorem rule_d1635d5953e7_10 (x : Record) :
    review check_d1635d5953e7_10 x = .missing ↔ gap check_d1635d5953e7_10 x :=
  missing_iff check_d1635d5953e7_10 x
example : tests check_d1635d5953e7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第二十一条（节选）　市、县级人民政府应当制定植树造林规划，组织各行各业和城乡居民完成植树造林规划确定的任务。
并列两项任务
-/
def check_d1635d5953e7_21 : Rule := ⟨"市、县级人民政府", "制定植树造林规划", "组织各行各业和城乡居民完成植树造林规划确定的任务", []⟩
theorem rule_d1635d5953e7_21 (x : Record) :
    review check_d1635d5953e7_21 x = .missing ↔ gap check_d1635d5953e7_21 x :=
  missing_iff check_d1635d5953e7_21 x
example : tests check_d1635d5953e7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十条（节选）　市、县级人民政府应当完善文化旅游公共服务体系，建设旅游集散中心、游客服务中心、新型公共文化服务空间等文化旅游基础配套设施。
并列两项任务
-/
def check_fb670b6773b9_10 : Rule := ⟨"市、县级人民政府", "完善文化旅游公共服务体系", "建设旅游集散中心、游客服务中心、新型公共文化服务空间等文化旅游基础配套设施", []⟩
theorem rule_fb670b6773b9_10 (x : Record) :
    review check_fb670b6773b9_10 x = .missing ↔ gap check_fb670b6773b9_10 x :=
  missing_iff check_fb670b6773b9_10 x
example : tests check_fb670b6773b9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十六条（节选）　市、县级人民政府应当加强文化旅游信息化建设，组织开展本行政区域内文化旅游资源的普查、评估，建立健全文化旅游资源保护和开发数据库，实行动态管理，促进文化旅游产业结构和数字化治理水平优化升级。
并列五项任务
-/
def check_fb670b6773b9_16 : Rule := ⟨"市、县级人民政府", "加强文化旅游信息化建设", "组织开展本行政区域内文化旅游资源的普查、评估", ["建立健全文化旅游资源保护和开发数据库", "实行动态管理", "促进文化旅游产业结构和数字化治理水平优化升级"]⟩
theorem rule_fb670b6773b9_16 (x : Record) :
    review check_fb670b6773b9_16 x = .missing ↔ gap check_fb670b6773b9_16 x :=
  missing_iff check_fb670b6773b9_16 x
example : tests check_fb670b6773b9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十四条（节选）　市、县级人民政府应当鼓励和支持科研院所、文化机构及市场主体积极开发研学旅游产品，建设研学旅游基地。
并列两项任务
-/
def check_fb670b6773b9_24 : Rule := ⟨"市、县级人民政府", "鼓励和支持科研院所、文化机构及市场主体积极开发研学旅游产品", "建设研学旅游基地", []⟩
theorem rule_fb670b6773b9_24 (x : Record) :
    review check_fb670b6773b9_24 x = .missing ↔ gap check_fb670b6773b9_24 x :=
  missing_iff check_fb670b6773b9_24 x
example : tests check_fb670b6773b9_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十六条（节选）　市、县级人民政府应当促进自驾车、旅居车旅游产业基础设施和配套服务体系构建，培育串联主要景区、度假区、营地等自驾游精品线路。
并列两项任务
-/
def check_fb670b6773b9_26 : Rule := ⟨"市、县级人民政府", "促进自驾车、旅居车旅游产业基础设施和配套服务体系构建", "培育串联主要景区、度假区、营地等自驾游精品线路", []⟩
theorem rule_fb670b6773b9_26 (x : Record) :
    review check_fb670b6773b9_26 x = .missing ↔ gap check_fb670b6773b9_26 x :=
  missing_iff check_fb670b6773b9_26 x
example : tests check_fb670b6773b9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十八条（节选）　市、县级人民政府应当引导发展集夜演、夜读、夜展、夜购、夜宴、夜市、夜宿等为一体的城市夜游集聚区，加强城市夜景照明设施建设，增设夜间临时停车场和公交线路班次，促进夜间文化旅游消费业态发展。
并列四项任务
-/
def check_fb670b6773b9_28 : Rule := ⟨"市、县级人民政府", "引导发展集夜演、夜读、夜展、夜购、夜宴、夜市、夜宿等为一体的城市夜游集聚区", "加强城市夜景照明设施建设", ["增设夜间临时停车场和公交线路班次", "促进夜间文化旅游消费业态发展"]⟩
theorem rule_fb670b6773b9_28 (x : Record) :
    review check_fb670b6773b9_28 x = .missing ↔ gap check_fb670b6773b9_28 x :=
  missing_iff check_fb670b6773b9_28 x
example : tests check_fb670b6773b9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十九条（节选）　市、县级人民政府应当鼓励开发符合旅游者消费需求的特色文化产品，提升汕尾手信的文化内涵和品牌效应，促进文化旅游消费转型升级。
并列三项任务
-/
def check_fb670b6773b9_29 : Rule := ⟨"市、县级人民政府", "鼓励开发符合旅游者消费需求的特色文化产品", "提升汕尾手信的文化内涵和品牌效应", ["促进文化旅游消费转型升级"]⟩
theorem rule_fb670b6773b9_29 (x : Record) :
    review check_fb670b6773b9_29 x = .missing ↔ gap check_fb670b6773b9_29 x :=
  missing_iff check_fb670b6773b9_29 x
example : tests check_fb670b6773b9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十三条（节选）　市、县级人民政府应当制定政策措施，建立健全文化旅游高层次人才培养、引进、奖励工作机制，建设高素质复合型文化旅游人才队伍。
并列三项任务
-/
def check_fb670b6773b9_33 : Rule := ⟨"市、县级人民政府", "制定政策措施", "建立健全文化旅游高层次人才培养、引进、奖励工作机制", ["建设高素质复合型文化旅游人才队伍"]⟩
theorem rule_fb670b6773b9_33 (x : Record) :
    review check_fb670b6773b9_33 x = .missing ↔ gap check_fb670b6773b9_33 x :=
  missing_iff check_fb670b6773b9_33 x
example : tests check_fb670b6773b9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十五条（节选）　市、县级人民政府应当加大文化旅游项目招商引资力度，完善投资奖励政策，做好招商引资信息咨询、政策指导、项目推介等服务，优化文化旅游产业链发展，支持景区提质升级。
并列五项任务
-/
def check_fb670b6773b9_35 : Rule := ⟨"市、县级人民政府", "加大文化旅游项目招商引资力度", "完善投资奖励政策", ["做好招商引资信息咨询、政策指导、项目推介等服务", "优化文化旅游产业链发展", "支持景区提质升级"]⟩
theorem rule_fb670b6773b9_35 (x : Record) :
    review check_fb670b6773b9_35 x = .missing ↔ gap check_fb670b6773b9_35 x :=
  missing_iff check_fb670b6773b9_35 x
example : tests check_fb670b6773b9_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十六条（节选）　市、县级人民政府应当引导金融机构开发符合本地区文化旅游产业特点的金融产品和服务，鼓励金融机构加大信贷支持力度，鼓励保险机构开发文化旅游保险产品并优化服务项目。
并列三项任务
-/
def check_fb670b6773b9_36 : Rule := ⟨"市、县级人民政府", "引导金融机构开发符合本地区文化旅游产业特点的金融产品和服务", "鼓励金融机构加大信贷支持力度", ["鼓励保险机构开发文化旅游保险产品并优化服务项目"]⟩
theorem rule_fb670b6773b9_36 (x : Record) :
    review check_fb670b6773b9_36 x = .missing ↔ gap check_fb670b6773b9_36 x :=
  missing_iff check_fb670b6773b9_36 x
example : tests check_fb670b6773b9_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第六条（节选）　群团组织、社会组织、企业事业单位应当发挥各自作用，积极参与文明行为促进工作。
并列两项任务
-/
def check_91b5f1221b2f_6 : Rule := ⟨"群团组织、社会组织、企业事业单位", "发挥各自作用", "积极参与文明行为促进工作", []⟩
theorem rule_91b5f1221b2f_6 (x : Record) :
    review check_91b5f1221b2f_6 x = .missing ↔ gap check_91b5f1221b2f_6 x :=
  missing_iff check_91b5f1221b2f_6 x
example : tests check_91b5f1221b2f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当加大不文明行为治理力度，协调和推进不文明行为的治理工作，建立和完善不文明行为治理体系。
并列三项任务
-/
def check_91b5f1221b2f_34 : Rule := ⟨"市、县（市、区）人民政府", "加大不文明行为治理力度", "协调和推进不文明行为的治理工作", ["建立和完善不文明行为治理体系"]⟩
theorem rule_91b5f1221b2f_34 (x : Record) :
    review check_91b5f1221b2f_34 x = .missing ↔ gap check_91b5f1221b2f_34 x :=
  missing_iff check_91b5f1221b2f_34 x
example : tests check_91b5f1221b2f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十条（节选）　市、沿海县级人民政府及其有关部门应当加大对地方特色海洋渔业种质资源研发和保护的支持力度，推动晨洲蚝、海胆、海马、鲍鱼等海水养殖品种的种业振兴。
并列两项任务
-/
def check_b1902ca1f376_10 : Rule := ⟨"市、沿海县级人民政府及其有关部门", "加大对地方特色海洋渔业种质资源研发和保护的支持力度", "推动晨洲蚝、海胆、海马、鲍鱼等海水养殖品种的种业振兴", []⟩
theorem rule_b1902ca1f376_10 (x : Record) :
    review check_b1902ca1f376_10 x = .missing ↔ gap check_b1902ca1f376_10 x :=
  missing_iff check_b1902ca1f376_10 x
example : tests check_b1902ca1f376_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十一条（节选）　涉海企业应当规范使用国家批准的渔药、饲料和饲料添加剂，保障养殖产品质量安全。
并列两项任务
-/
def check_b1902ca1f376_11 : Rule := ⟨"涉海企业", "规范使用国家批准的渔药、饲料和饲料添加剂", "保障养殖产品质量安全", []⟩
theorem rule_b1902ca1f376_11 (x : Record) :
    review check_b1902ca1f376_11 x = .missing ↔ gap check_b1902ca1f376_11 x :=
  missing_iff check_b1902ca1f376_11 x
example : tests check_b1902ca1f376_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十七条（节选）　市、县级人民政府及其有关部门应当制定相关政策，加强对现代化海洋牧场全产业链发展的财政资金支持和金融服务保障。
并列两项任务
-/
def check_b1902ca1f376_17 : Rule := ⟨"市、县级人民政府及其有关部门", "制定相关政策", "加强对现代化海洋牧场全产业链发展的财政资金支持和金融服务保障", []⟩
theorem rule_b1902ca1f376_17 (x : Record) :
    review check_b1902ca1f376_17 x = .missing ↔ gap check_b1902ca1f376_17 x :=
  missing_iff check_b1902ca1f376_17 x
example : tests check_b1902ca1f376_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十条（节选）　市、县级人民政府应当加强法治政府建设、诚信体系建设，保障市场主体依法享有公平竞争权。
并列两项任务
-/
def check_b1902ca1f376_20 : Rule := ⟨"市、县级人民政府", "加强法治政府建设、诚信体系建设", "保障市场主体依法享有公平竞争权", []⟩
theorem rule_b1902ca1f376_20 (x : Record) :
    review check_b1902ca1f376_20 x = .missing ↔ gap check_b1902ca1f376_20 x :=
  missing_iff check_b1902ca1f376_20 x
example : tests check_b1902ca1f376_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十一条（节选）　市、沿海县级人民政府生态环境、农业农村、科学技术等有关主管部门应当推动新兴技术、绿色低碳技术应用，推进传统水产养殖产业绿色低碳改造，培育海洋循环经济先进企业。
并列三项任务
-/
def check_b1902ca1f376_21 : Rule := ⟨"市、沿海县级人民政府生态环境、农业农村、科学技术等有关主管部门", "推动新兴技术、绿色低碳技术应用", "推进传统水产养殖产业绿色低碳改造", ["培育海洋循环经济先进企业"]⟩
theorem rule_b1902ca1f376_21 (x : Record) :
    review check_b1902ca1f376_21 x = .missing ↔ gap check_b1902ca1f376_21 x :=
  missing_iff check_b1902ca1f376_21 x
example : tests check_b1902ca1f376_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十五条（节选）　市、县级人民政府应当建立容错免责机制，鼓励各有关单位及个人在促进现代化海洋牧场发展工作中勇于创新、担当作为，推动新技术、新产业、新业态、新模式发展。
并列三项任务
-/
def check_b1902ca1f376_25 : Rule := ⟨"市、县级人民政府", "建立容错免责机制", "鼓励各有关单位及个人在促进现代化海洋牧场发展工作中勇于创新、担当作为", ["推动新技术、新产业、新业态、新模式发展"]⟩
theorem rule_b1902ca1f376_25 (x : Record) :
    review check_b1902ca1f376_25 x = .missing ↔ gap check_b1902ca1f376_25 x :=
  missing_iff check_b1902ca1f376_25 x
example : tests check_b1902ca1f376_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第十六条（节选）　市、县级人民政府应当支持和规范发展外卖配送、快递物流、直播电商、网约车等新就业形态，明确有关部门对新就业形态的监管职责，建立健全跨地区、跨行业联合监管机制，加强新就业形态矛盾纠纷源头治理，依法维护新就业形态劳动者权益。
并列五项任务
-/
def check_9cb46f0e8a75_16 : Rule := ⟨"市、县级人民政府", "支持和规范发展外卖配送、快递物流、直播电商、网约车等新就业形态", "明确有关部门对新就业形态的监管职责", ["建立健全跨地区、跨行业联合监管机制", "加强新就业形态矛盾纠纷源头治理", "依法维护新就业形态劳动者权益"]⟩
theorem rule_9cb46f0e8a75_16 (x : Record) :
    review check_9cb46f0e8a75_16 x = .missing ↔ gap check_9cb46f0e8a75_16 x :=
  missing_iff check_9cb46f0e8a75_16 x
example : tests check_9cb46f0e8a75_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
