import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第二十一条（节选）　县级以上人民政府商务、市场监督管理、林业和草原、农业农村等部门应当支持中药材专业市场建设，完善与发展中药材现代贸易相关的仓储物流、电子商务等配套建设，健全中药材生产流通追溯体系，保障中药材质量安全。
县级以上职责
-/
def check_bcead7c4429f_21 : Rule := ⟨.countyUp, "县级以上人民政府商务、市场监督管理、林业和草原、农业农村等部门", "支持中药材专业市场建设，完善与发展中药材现代贸易相关的仓储物流、电子商务等配套建设，健全中药材生产流通追溯体系，保障中药材质量安全", false⟩
theorem rule_bcead7c4429f_21 (xs : List Entry) :
    review check_bcead7c4429f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bcead7c4429f_21 x :=
  witness _ _
example : tests check_bcead7c4429f_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第二条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度，协调解决乡村振兴促进工作中的重大问题。
各级职责
-/
def check_49e682f66b74_2 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度，协调解决乡村振兴促进工作中的重大问题", false⟩
theorem rule_49e682f66b74_2 (xs : List Entry) :
    review check_49e682f66b74_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49e682f66b74_2 x :=
  witness _ _
example : tests check_49e682f66b74_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、损毁界碑、标志和标识。
普遍禁止
-/
def check_92055c2e7f47_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁界碑、标志和标识", true⟩
theorem rule_92055c2e7f47_11 (xs : List Entry) :
    review check_92055c2e7f47_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92055c2e7f47_11 x :=
  witness _ _
example : tests check_92055c2e7f47_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十条（节选）　任何组织和个人不得随意放生。
普遍禁止
-/
def check_92055c2e7f47_20 : Rule := ⟨.publicActors, "任何组织和个人", "随意放生", true⟩
theorem rule_92055c2e7f47_20 (xs : List Entry) :
    review check_92055c2e7f47_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92055c2e7f47_20 x :=
  witness _ _
example : tests check_92055c2e7f47_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第三十六条（节选）　各级人民政府有关部门应当推行公共资源配置决策、执行、管理、服务、结果全过程信息公开，保障各类市场主体平等参与交易活动。
各级职责
-/
def check_1d01b2bea735_36 : Rule := ⟨.localLevels, "各级人民政府有关部门", "推行公共资源配置决策、执行、管理、服务、结果全过程信息公开，保障各类市场主体平等参与交易活动", false⟩
theorem rule_1d01b2bea735_36 (xs : List Entry) :
    review check_1d01b2bea735_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d01b2bea735_36 x :=
  witness _ _
example : tests check_1d01b2bea735_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十八条（节选）　任何单位和个人不得强制或者变相强制市场主体入会、退会。
普遍禁止
-/
def check_1d01b2bea735_48 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制市场主体入会、退会", true⟩
theorem rule_1d01b2bea735_48 (xs : List Entry) :
    review check_1d01b2bea735_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d01b2bea735_48 x :=
  witness _ _
example : tests check_1d01b2bea735_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_21c924dc56f4_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_21c924dc56f4_14 (xs : List Entry) :
    review check_21c924dc56f4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21c924dc56f4_14 x :=
  witness _ _
example : tests check_21c924dc56f4_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十八条（节选）　县级以上人民政府应当在政策、资金、基础设施建设等方面，优先支持集中连片保护利用的传统村落。
县级以上职责
-/
def check_21c924dc56f4_28 : Rule := ⟨.countyUp, "县级以上人民政府", "在政策、资金、基础设施建设等方面，优先支持集中连片保护利用的传统村落", false⟩
theorem rule_21c924dc56f4_28 (xs : List Entry) :
    review check_21c924dc56f4_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21c924dc56f4_28 x :=
  witness _ _
example : tests check_21c924dc56f4_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第三十二条（节选）　村（居）民委员会应当与村（居）民就原宅基地上的传统建筑处置依法达成协议。
村居委员会职责
-/
def check_21c924dc56f4_32 : Rule := ⟨.committees, "村（居）民委员会", "与村（居）民就原宅基地上的传统建筑处置依法达成协议", false⟩
theorem rule_21c924dc56f4_32 (xs : List Entry) :
    review check_21c924dc56f4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21c924dc56f4_32 x :=
  witness _ _
example : tests check_21c924dc56f4_32 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第十三条（节选）　村民委员会、居民委员会应当在乡（镇）人民政府或者街道办事处的指导和帮助下，组织开展形式多样的群众性健身活动。
村居委员会职责
-/
def check_87760d182a8a_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "在乡（镇）人民政府或者街道办事处的指导和帮助下，组织开展形式多样的群众性健身活动", false⟩
theorem rule_87760d182a8a_13 (xs : List Entry) :
    review check_87760d182a8a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87760d182a8a_13 x :=
  witness _ _
example : tests check_87760d182a8a_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第二十条（节选）　县级以上人民政府教育、体育行政部门应当对高水平运动队在训练、竞赛、保障等方面给予支持，将高水平运动员纳入竞技体育后备人才培养序列。
县级以上职责
-/
def check_87760d182a8a_20 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育行政部门", "对高水平运动队在训练、竞赛、保障等方面给予支持，将高水平运动员纳入竞技体育后备人才培养序列", false⟩
theorem rule_87760d182a8a_20 (xs : List Entry) :
    review check_87760d182a8a_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87760d182a8a_20 x :=
  witness _ _
example : tests check_87760d182a8a_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第二十四条（节选）　县级以上人民政府教育、体育、财政、人力资源和社会保障等部门应当为学校设立体育教练员岗位提供支持。
县级以上职责
-/
def check_87760d182a8a_24 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育、财政、人力资源和社会保障等部门", "为学校设立体育教练员岗位提供支持", false⟩
theorem rule_87760d182a8a_24 (xs : List Entry) :
    review check_87760d182a8a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87760d182a8a_24 x :=
  witness _ _
example : tests check_87760d182a8a_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第三十二条（节选）　县级以上人民政府教育、体育行政部门应当加强竞技体育后备人才的招收、培养、引进，建立和完善体育后备人才培养和输送机制。
县级以上职责
-/
def check_87760d182a8a_32 : Rule := ⟨.countyUp, "县级以上人民政府教育、体育行政部门", "加强竞技体育后备人才的招收、培养、引进，建立和完善体育后备人才培养和输送机制", false⟩
theorem rule_87760d182a8a_32 (xs : List Entry) :
    review check_87760d182a8a_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87760d182a8a_32 x :=
  witness _ _
example : tests check_87760d182a8a_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十五条（节选）　县级以上人民政府体育行政部门应当组织反兴奋剂机构、体育组织、体育赛事活动组织者等开展反兴奋剂宣传教育。
县级以上职责
-/
def check_87760d182a8a_55 : Rule := ⟨.countyUp, "县级以上人民政府体育行政部门", "组织反兴奋剂机构、体育组织、体育赛事活动组织者等开展反兴奋剂宣传教育", false⟩
theorem rule_87760d182a8a_55 (xs : List Entry) :
    review check_87760d182a8a_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87760d182a8a_55 x :=
  witness _ _
example : tests check_87760d182a8a_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当督促拖欠方按约履行偿付义务。
县级以上职责
-/
def check_a42e4ce8b814_26 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "督促拖欠方按约履行偿付义务", false⟩
theorem rule_a42e4ce8b814_26 (xs : List Entry) :
    review check_a42e4ce8b814_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a42e4ce8b814_26 x :=
  witness _ _
example : tests check_a42e4ce8b814_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十四条（节选）　县级以上人民政府应当支持银行业金融机构在科技资源集聚区设立科技金融服务网点。
县级以上职责
-/
def check_fdba6997c789_24 : Rule := ⟨.countyUp, "县级以上人民政府", "支持银行业金融机构在科技资源集聚区设立科技金融服务网点", false⟩
theorem rule_fdba6997c789_24 (xs : List Entry) :
    review check_fdba6997c789_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdba6997c789_24 x :=
  witness _ _
example : tests check_fdba6997c789_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十六条（节选）　任何单位和个人不得改变科技成果转化引导基金的投资方向。
普遍禁止
-/
def check_fdba6997c789_26 : Rule := ⟨.publicActors, "任何单位和个人", "改变科技成果转化引导基金的投资方向", true⟩
theorem rule_fdba6997c789_26 (xs : List Entry) :
    review check_fdba6997c789_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdba6997c789_26 x :=
  witness _ _
example : tests check_fdba6997c789_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十二条（节选）　县级以上人民政府应当发挥中医药在突发公共卫生事件应急工作中的作用，加强中医药应急物资、设备、设施、技术与人才资源储备。
县级以上职责
-/
def check_1f56b77b9fd0_22 : Rule := ⟨.countyUp, "县级以上人民政府", "发挥中医药在突发公共卫生事件应急工作中的作用，加强中医药应急物资、设备、设施、技术与人才资源储备", false⟩
theorem rule_1f56b77b9fd0_22 (xs : List Entry) :
    review check_1f56b77b9fd0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f56b77b9fd0_22 x :=
  witness _ _
example : tests check_1f56b77b9fd0_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十五条（节选）　县级以上人民政府应当逐步提高未与县级医疗集团签订合同的乡村医生参加城乡居民基本养老保险缴费的补助标准。
县级以上职责
-/
def check_1f56b77b9fd0_25 : Rule := ⟨.countyUp, "县级以上人民政府", "逐步提高未与县级医疗集团签订合同的乡村医生参加城乡居民基本养老保险缴费的补助标准", false⟩
theorem rule_1f56b77b9fd0_25 (xs : List Entry) :
    review check_1f56b77b9fd0_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f56b77b9fd0_25 x :=
  witness _ _
example : tests check_1f56b77b9fd0_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第九条（节选）　任何单位和个人不得损毁或者擅自拆除、迁移电信网、广播电视网、互联网等公共信息基础设施。
普遍禁止
-/
def check_5116096802ad_9 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自拆除、迁移电信网、广播电视网、互联网等公共信息基础设施", true⟩
theorem rule_5116096802ad_9 (xs : List Entry) :
    review check_5116096802ad_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5116096802ad_9 x :=
  witness _ _
example : tests check_5116096802ad_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十条（节选）　各级人民政府及其相关部门应当支持公共图书馆地方文献收集和保护工作，将其出版、编印的适当数量的文献资料定期移交所在地公共图书馆，纳入公共图书馆的馆藏体系。
各级职责
-/
def check_64d1420e8d2b_20 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "支持公共图书馆地方文献收集和保护工作，将其出版、编印的适当数量的文献资料定期移交所在地公共图书馆，纳入公共图书馆的馆藏体系", false⟩
theorem rule_64d1420e8d2b_20 (xs : List Entry) :
    review check_64d1420e8d2b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64d1420e8d2b_20 x :=
  witness _ _
example : tests check_64d1420e8d2b_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第三十四条（节选）　县级以上人民政府教育行政部门应当统筹协调学校与公共图书馆合作开展阅读推广活动。
县级以上职责
-/
def check_64d1420e8d2b_34 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "统筹协调学校与公共图书馆合作开展阅读推广活动", false⟩
theorem rule_64d1420e8d2b_34 (xs : List Entry) :
    review check_64d1420e8d2b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64d1420e8d2b_34 x :=
  witness _ _
example : tests check_64d1420e8d2b_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第二十一条（节选）　县级以上人民政府应当为流动公共文化服务活动配置和更新必要的设备。
县级以上职责
-/
def check_e37694a748cb_21 : Rule := ⟨.countyUp, "县级以上人民政府", "为流动公共文化服务活动配置和更新必要的设备", false⟩
theorem rule_e37694a748cb_21 (xs : List Entry) :
    review check_e37694a748cb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e37694a748cb_21 x :=
  witness _ _
example : tests check_e37694a748cb_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十七条（节选）　任何单位和个人不得损坏、擅自移动公路建筑控制区内由县级以上人民政府交通运输主管部门设置的标桩、界桩。
普遍禁止
-/
def check_42190a381f1e_27 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、擅自移动公路建筑控制区内由县级以上人民政府交通运输主管部门设置的标桩、界桩", true⟩
theorem rule_42190a381f1e_27 (xs : List Entry) :
    review check_42190a381f1e_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42190a381f1e_27 x :=
  witness _ _
example : tests check_42190a381f1e_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十三条（节选）　县级以上人民政府产品质量监督、工商行政管理和主管农业机械化工作的部门应当按照各自的职责分工，加强对农业机械产品质量、维修质量和作业质量的监督管理工作。
县级以上职责
-/
def check_b56e1dea9421_13 : Rule := ⟨.countyUp, "县级以上人民政府产品质量监督、工商行政管理和主管农业机械化工作的部门", "按照各自的职责分工，加强对农业机械产品质量、维修质量和作业质量的监督管理工作", false⟩
theorem rule_b56e1dea9421_13 (xs : List Entry) :
    review check_b56e1dea9421_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b56e1dea9421_13 x :=
  witness _ _
example : tests check_b56e1dea9421_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十二条（节选）　县级以上人民政府、公安、交通、价格等有关部门应当配合同级人民政府主管农业机械化工作的部门，维护作业秩序，为跨区作业的农机户和农业机械服务组织提供服务。
县级以上职责
-/
def check_b56e1dea9421_22 : Rule := ⟨.countyUp, "县级以上人民政府、公安、交通、价格等有关部门", "配合同级人民政府主管农业机械化工作的部门，维护作业秩序，为跨区作业的农机户和农业机械服务组织提供服务", false⟩
theorem rule_b56e1dea9421_22 (xs : List Entry) :
    review check_b56e1dea9421_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b56e1dea9421_22 x :=
  witness _ _
example : tests check_b56e1dea9421_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第六条（节选）　县级以上人民政府农业农村、林业草原主管部门应当定期对本行政区域农产品质量安全风险监测结果进行会商分析，将监测数据、分析结果和采取的措施报送上级主管部门，并向同级市场监督管理、卫生健康等部门及时通报。
县级以上职责
-/
def check_9d0126ff3feb_6 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原主管部门", "定期对本行政区域农产品质量安全风险监测结果进行会商分析，将监测数据、分析结果和采取的措施报送上级主管部门，并向同级市场监督管理、卫生健康等部门及时通报", false⟩
theorem rule_9d0126ff3feb_6 (xs : List Entry) :
    review check_9d0126ff3feb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d0126ff3feb_6 x :=
  witness _ _
example : tests check_9d0126ff3feb_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十五条（节选）　任何单位和个人不得违反有关环境保护法律、法规的规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
普遍禁止
-/
def check_9d0126ff3feb_15 : Rule := ⟨.publicActors, "任何单位和个人", "违反有关环境保护法律、法规的规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质", true⟩
theorem rule_9d0126ff3feb_15 (xs : List Entry) :
    review check_9d0126ff3feb_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d0126ff3feb_15 x :=
  witness _ _
example : tests check_9d0126ff3feb_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十条（节选）　县级以上人民政府农业农村、林业草原主管部门应当加强对农业投入品使用的监督管理和指导，建立健全农业投入品安全使用制度，推广农业投入品科学使用技术，引导、普及安全、环保农业投入品的使用。
县级以上职责
-/
def check_9d0126ff3feb_20 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原主管部门", "加强对农业投入品使用的监督管理和指导，建立健全农业投入品安全使用制度，推广农业投入品科学使用技术，引导、普及安全、环保农业投入品的使用", false⟩
theorem rule_9d0126ff3feb_20 (xs : List Entry) :
    review check_9d0126ff3feb_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d0126ff3feb_20 x :=
  witness _ _
example : tests check_9d0126ff3feb_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十四条（节选）　县级以上人民政府农业农村、林业草原主管部门应当实施农产品质量安全风险分级管理，根据农产品质量安全风险监测结果和农产品质量安全状况等，制定监督抽查计划，组织开展抽查检测，并依照有关规定公布检测结果。
县级以上职责
-/
def check_9d0126ff3feb_34 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原主管部门", "实施农产品质量安全风险分级管理，根据农产品质量安全风险监测结果和农产品质量安全状况等，制定监督抽查计划，组织开展抽查检测，并依照有关规定公布检测结果", false⟩
theorem rule_9d0126ff3feb_34 (xs : List Entry) :
    review check_9d0126ff3feb_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d0126ff3feb_34 x :=
  witness _ _
example : tests check_9d0126ff3feb_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十八条（节选）　县级以上人民政府农业农村、林业草原主管部门和市场监督管理等部门应当将农产品生产经营者的行政许可、行政处罚、行政监督检查以及守法诚信等信息进行归集，及时推送至省信用信息共享平台，并依法依规进行公示共享应用。
县级以上职责
-/
def check_9d0126ff3feb_38 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原主管部门和市场监督管理等部门", "将农产品生产经营者的行政许可、行政处罚、行政监督检查以及守法诚信等信息进行归集，及时推送至省信用信息共享平台，并依法依规进行公示共享应用", false⟩
theorem rule_9d0126ff3feb_38 (xs : List Entry) :
    review check_9d0126ff3feb_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d0126ff3feb_38 x :=
  witness _ _
example : tests check_9d0126ff3feb_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二十二条（节选）　各级人民政府应当对农民工进行基本权益保护、法律知识、城市生活常识、职业技能等方面的培训，提高农民工遵守法律法规和依法维护权益的意识。
各级职责
-/
def check_18d161dd8ce5_22 : Rule := ⟨.localLevels, "各级人民政府", "对农民工进行基本权益保护、法律知识、城市生活常识、职业技能等方面的培训，提高农民工遵守法律法规和依法维护权益的意识", false⟩
theorem rule_18d161dd8ce5_22 (xs : List Entry) :
    review check_18d161dd8ce5_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18d161dd8ce5_22 x :=
  witness _ _
example : tests check_18d161dd8ce5_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第三十五条（节选）　县级以上人民政府应当统筹各类补贴资金，支持职业学校开展补贴性培训，完善产教融合的人才培养模式，通过政府购买服务、校企合作等方式，支持、引导社会力量参与紧缺人才培养。
县级以上职责
-/
def check_f217ee8a4972_35 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹各类补贴资金，支持职业学校开展补贴性培训，完善产教融合的人才培养模式，通过政府购买服务、校企合作等方式，支持、引导社会力量参与紧缺人才培养", false⟩
theorem rule_f217ee8a4972_35 (xs : List Entry) :
    review check_f217ee8a4972_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f217ee8a4972_35 x :=
  witness _ _
example : tests check_f217ee8a4972_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四条（节选）　村（居）民委员会应当配合做好历史文化名村和历史建筑的保护工作。
村居委员会职责
-/
def check_19d203796cb7_4 : Rule := ⟨.committees, "村（居）民委员会", "配合做好历史文化名村和历史建筑的保护工作", false⟩
theorem rule_19d203796cb7_4 (xs : List Entry) :
    review check_19d203796cb7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19d203796cb7_4 x :=
  witness _ _
example : tests check_19d203796cb7_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第六条（节选）　县级以上人民政府应当在本级财政预算中安排资金，用于历史建筑保护、传统建筑工匠的培养与管理等工作。
县级以上职责
-/
def check_19d203796cb7_6 : Rule := ⟨.countyUp, "县级以上人民政府", "在本级财政预算中安排资金，用于历史建筑保护、传统建筑工匠的培养与管理等工作", false⟩
theorem rule_19d203796cb7_6 (xs : List Entry) :
    review check_19d203796cb7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19d203796cb7_6 x :=
  witness _ _
example : tests check_19d203796cb7_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十九条（节选）　县级以上人民政府城乡建设规划主管部门应当保护本土建筑特色和传统建筑建造技艺，加强传统建筑工匠的培养，建立传统建筑工匠备案管理制度，逐步实施传统建筑工匠修缮历史建筑技术主持制度。
县级以上职责
-/
def check_19d203796cb7_29 : Rule := ⟨.countyUp, "县级以上人民政府城乡建设规划主管部门", "保护本土建筑特色和传统建筑建造技艺，加强传统建筑工匠的培养，建立传统建筑工匠备案管理制度，逐步实施传统建筑工匠修缮历史建筑技术主持制度", false⟩
theorem rule_19d203796cb7_29 (xs : List Entry) :
    review check_19d203796cb7_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19d203796cb7_29 x :=
  witness _ _
example : tests check_19d203796cb7_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处应当配合、协助监督检查部门及其派出机构依法开展反不正当竞争工作。
乡镇和街道职责
-/
def check_a8b22c7b0bf9_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合、协助监督检查部门及其派出机构依法开展反不正当竞争工作", false⟩
theorem rule_a8b22c7b0bf9_6 (xs : List Entry) :
    review check_a8b22c7b0bf9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8b22c7b0bf9_6 x :=
  witness _ _
example : tests check_a8b22c7b0bf9_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_4d4f4eb0ccae_40 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_4d4f4eb0ccae_40 (xs : List Entry) :
    review check_4d4f4eb0ccae_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d4f4eb0ccae_40 x :=
  witness _ _
example : tests check_4d4f4eb0ccae_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的哲学社会科学普及工作，指导村民委员会、居民委员会开展哲学社会科学普及活动。
乡镇和街道职责
-/
def check_2ea40d7bdc68_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的哲学社会科学普及工作，指导村民委员会、居民委员会开展哲学社会科学普及活动", false⟩
theorem rule_2ea40d7bdc68_8 (xs : List Entry) :
    review check_2ea40d7bdc68_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea40d7bdc68_8 x :=
  witness _ _
example : tests check_2ea40d7bdc68_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第六条（节选）　任何单位和个人不得明示或者暗示编纂人员在地方志中作虚假记述。
普遍禁止
-/
def check_9b2b97be4d2e_6 : Rule := ⟨.publicActors, "任何单位和个人", "明示或者暗示编纂人员在地方志中作虚假记述", true⟩
theorem rule_9b2b97be4d2e_6 (xs : List Entry) :
    review check_9b2b97be4d2e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b2b97be4d2e_6 x :=
  witness _ _
example : tests check_9b2b97be4d2e_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第十六条（节选）　县级以上人民政府农业农村、地方病防治等主管部门应当按照职责分工在克山病病区调整优化种植结构，推广使用种植新技术，开展健康教育和健康促进行动，在防寒、防烟、防潮等方面改善居住条件，降低克山病发病风险。
县级以上职责
-/
def check_cc6f32264b6f_16 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、地方病防治等主管部门", "按照职责分工在克山病病区调整优化种植结构，推广使用种植新技术，开展健康教育和健康促进行动，在防寒、防烟、防潮等方面改善居住条件，降低克山病发病风险", false⟩
theorem rule_cc6f32264b6f_16 (xs : List Entry) :
    review check_cc6f32264b6f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc6f32264b6f_16 x :=
  witness _ _
example : tests check_cc6f32264b6f_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第二十三条（节选）　县级以上人民政府地方病防治主管部门应当按照规定上报地方病统计报表。
县级以上职责
-/
def check_cc6f32264b6f_23 : Rule := ⟨.countyUp, "县级以上人民政府地方病防治主管部门", "按照规定上报地方病统计报表", false⟩
theorem rule_cc6f32264b6f_23 (xs : List Entry) :
    review check_cc6f32264b6f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc6f32264b6f_23 x :=
  witness _ _
example : tests check_cc6f32264b6f_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第六条（节选）　县级以上人民政府国土资源主管部门应当会同有关部门开展本行政区域内地质灾害调查，确定地质灾害隐患点，划定地质灾害易发区和地质灾害危险区，提出分类处置和分级管理的意见。
县级以上职责
-/
def check_97375abc40cf_6 : Rule := ⟨.countyUp, "县级以上人民政府国土资源主管部门", "会同有关部门开展本行政区域内地质灾害调查，确定地质灾害隐患点，划定地质灾害易发区和地质灾害危险区，提出分类处置和分级管理的意见", false⟩
theorem rule_97375abc40cf_6 (xs : List Entry) :
    review check_97375abc40cf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97375abc40cf_6 x :=
  witness _ _
example : tests check_97375abc40cf_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十一条（节选）　村民委员会、居民委员会应当教育和引导村民、居民依法履行赡养义务。
村居委员会职责
-/
def check_215eb8c8f34a_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "教育和引导村民、居民依法履行赡养义务", false⟩
theorem rule_215eb8c8f34a_11 (xs : List Entry) :
    review check_215eb8c8f34a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_215eb8c8f34a_11 x :=
  witness _ _
example : tests check_215eb8c8f34a_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十八条（节选）　任何单位和个人不得擅自占用、挖掘各类道路。
普遍禁止
-/
def check_6a364033d690_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、挖掘各类道路", true⟩
theorem rule_6a364033d690_38 (xs : List Entry) :
    review check_6a364033d690_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a364033d690_38 x :=
  witness _ _
example : tests check_6a364033d690_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第五十一条（节选）　县级以上人民政府应当建立城乡环境综合治理绩效考核制度，将其纳入年度目标责任制考核体系。
县级以上职责
-/
def check_6a364033d690_51 : Rule := ⟨.countyUp, "县级以上人民政府", "建立城乡环境综合治理绩效考核制度，将其纳入年度目标责任制考核体系", false⟩
theorem rule_6a364033d690_51 (xs : List Entry) :
    review check_6a364033d690_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a364033d690_51 x :=
  witness _ _
example : tests check_6a364033d690_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第六条（节选）　县级以上人民政府住房和城乡建设、水行政、生态环境、自然资源、卫生健康等部门应当按照各自职责加强对城市饮用水水源的保护和管理。
县级以上职责
-/
def check_30a492a1f802_6 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、水行政、生态环境、自然资源、卫生健康等部门", "按照各自职责加强对城市饮用水水源的保护和管理", false⟩
theorem rule_30a492a1f802_6 (xs : List Entry) :
    review check_30a492a1f802_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30a492a1f802_6 x :=
  witness _ _
example : tests check_30a492a1f802_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十五条（节选）　县级以上人民政府城市供水主管部门应当参加节约用水设施的竣工验收。
县级以上职责
-/
def check_30a492a1f802_25 : Rule := ⟨.countyUp, "县级以上人民政府城市供水主管部门", "参加节约用水设施的竣工验收", false⟩
theorem rule_30a492a1f802_25 (xs : List Entry) :
    review check_30a492a1f802_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30a492a1f802_25 x :=
  witness _ _
example : tests check_30a492a1f802_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，协同做好房地产交易活动的监督管理工作。
县级以上职责
-/
def check_f9c337ff9d6b_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，协同做好房地产交易活动的监督管理工作", false⟩
theorem rule_f9c337ff9d6b_4 (xs : List Entry) :
    review check_f9c337ff9d6b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9c337ff9d6b_4 x :=
  witness _ _
example : tests check_f9c337ff9d6b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十三条（节选）　县级以上人民政府有关部门应当按照优化营商环境的要求，为城市更新项目实施主体提供规范、便利、高效的政务服务。
县级以上职责
-/
def check_4f5332f62436_23 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照优化营商环境的要求，为城市更新项目实施主体提供规范、便利、高效的政务服务", false⟩
theorem rule_4f5332f62436_23 (xs : List Entry) :
    review check_4f5332f62436_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5332f62436_23 x :=
  witness _ _
example : tests check_4f5332f62436_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当按照有关规定进行核实、处理。
县级以上职责
-/
def check_4f5332f62436_39 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照有关规定进行核实、处理", false⟩
theorem rule_4f5332f62436_39 (xs : List Entry) :
    review check_4f5332f62436_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f5332f62436_39 x :=
  witness _ _
example : tests check_4f5332f62436_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内学校安全工作。
乡镇和街道职责
-/
def check_e27fb7a7b4a1_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内学校安全工作", false⟩
theorem rule_e27fb7a7b4a1_4 (xs : List Entry) :
    review check_e27fb7a7b4a1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e27fb7a7b4a1_4 x :=
  witness _ _
example : tests check_e27fb7a7b4a1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十三条（节选）　任何组织或者个人不得诱使、强迫未成年人参加宗教活动。
普遍禁止
-/
def check_3db002981768_23 : Rule := ⟨.publicActors, "任何组织或者个人", "诱使、强迫未成年人参加宗教活动", true⟩
theorem rule_3db002981768_23 (xs : List Entry) :
    review check_3db002981768_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3db002981768_23 x :=
  witness _ _
example : tests check_3db002981768_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第四条（节选）　县级以上人民政府应当加强对义务教育均衡发展工作的领导，制定义务教育均衡发展的措施，研究解决义务教育经费投入、学校建设、教师队伍建设、教育教学质量和管理等方面的重大问题，逐步实现城乡之间、地区之间、学校之间义务教育均衡发展的目标。
县级以上职责
-/
def check_2a9cad52974b_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对义务教育均衡发展工作的领导，制定义务教育均衡发展的措施，研究解决义务教育经费投入、学校建设、教师队伍建设、教育教学质量和管理等方面的重大问题，逐步实现城乡之间、地区之间、学校之间义务教育均衡发展的目标", false⟩
theorem rule_2a9cad52974b_4 (xs : List Entry) :
    review check_2a9cad52974b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9cad52974b_4 x :=
  witness _ _
example : tests check_2a9cad52974b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第九条（节选）　县级以上人民政府教育行政部门应当定期对义务教育质量进行监测，为同级人民政府实施义务教育提供决策依据。
县级以上职责
-/
def check_2a9cad52974b_9 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "定期对义务教育质量进行监测，为同级人民政府实施义务教育提供决策依据", false⟩
theorem rule_2a9cad52974b_9 (xs : List Entry) :
    review check_2a9cad52974b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9cad52974b_9 x :=
  witness _ _
example : tests check_2a9cad52974b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十二条（节选）　县级以上人民政府教育、机构编制和财政部门应当根据义务教育发展规划、生源变化和学校布局调整等情况，按照国家有关规定核定教师编制并适时进行调整。
县级以上职责
-/
def check_2a9cad52974b_22 : Rule := ⟨.countyUp, "县级以上人民政府教育、机构编制和财政部门", "根据义务教育发展规划、生源变化和学校布局调整等情况，按照国家有关规定核定教师编制并适时进行调整", false⟩
theorem rule_2a9cad52974b_22 (xs : List Entry) :
    review check_2a9cad52974b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9cad52974b_22 x :=
  witness _ _
example : tests check_2a9cad52974b_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第五十条（节选）　各级人民政府应当建立和完善义务教育投入保障机制和义务教育投入公告制度，将义务教育财政拨款分别列入各级人民政府领导任期考核目标。
各级职责
-/
def check_2a9cad52974b_50 : Rule := ⟨.localLevels, "各级人民政府", "建立和完善义务教育投入保障机制和义务教育投入公告制度，将义务教育财政拨款分别列入各级人民政府领导任期考核目标", false⟩
theorem rule_2a9cad52974b_50 (xs : List Entry) :
    review check_2a9cad52974b_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a9cad52974b_50 x :=
  witness _ _
example : tests check_2a9cad52974b_50 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第七条（节选）　县级以上人民政府应当建立与本地区农业产业发展相适应的农业技术推广协同机制，健全服务网络，发挥各类农业技术推广主体的作用，提升农业技术推广整体效能。
县级以上职责
-/
def check_fee73ff7866d_7 : Rule := ⟨.countyUp, "县级以上人民政府", "建立与本地区农业产业发展相适应的农业技术推广协同机制，健全服务网络，发挥各类农业技术推广主体的作用，提升农业技术推广整体效能", false⟩
theorem rule_fee73ff7866d_7 (xs : List Entry) :
    review check_fee73ff7866d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fee73ff7866d_7 x :=
  witness _ _
example : tests check_fee73ff7866d_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第二十九条（节选）　县级以上人民政府有关部门应当支持农业科研单位、有关学校开展农业技术推广相关的学历提升、职业技术教育和技能培训。
县级以上职责
-/
def check_fee73ff7866d_29 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "支持农业科研单位、有关学校开展农业技术推广相关的学历提升、职业技术教育和技能培训", false⟩
theorem rule_fee73ff7866d_29 (xs : List Entry) :
    review check_fee73ff7866d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fee73ff7866d_29 x :=
  witness _ _
example : tests check_fee73ff7866d_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第三条（节选）　各级人民政府应当加强对国家通用语言文字工作的领导，将推广普通话、推行规范汉字作为爱国主义教育和精神文明建设的重要内容，为保障国家通用语言文字工作的正常开展提供必要条件。
各级职责
-/
def check_9d43749ef6bb_3 : Rule := ⟨.localLevels, "各级人民政府", "加强对国家通用语言文字工作的领导，将推广普通话、推行规范汉字作为爱国主义教育和精神文明建设的重要内容，为保障国家通用语言文字工作的正常开展提供必要条件", false⟩
theorem rule_9d43749ef6bb_3 (xs : List Entry) :
    review check_9d43749ef6bb_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d43749ef6bb_3 x :=
  witness _ _
example : tests check_9d43749ef6bb_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十条（节选）　任何组织和个人不得破坏、危害与国防密切相关的设施。
普遍禁止
-/
def check_c3ed34ecc74f_20 : Rule := ⟨.publicActors, "任何组织和个人", "破坏、危害与国防密切相关的设施", true⟩
theorem rule_c3ed34ecc74f_20 (xs : List Entry) :
    review check_c3ed34ecc74f_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3ed34ecc74f_20 x :=
  witness _ _
example : tests check_c3ed34ecc74f_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第十九条（节选）　县级以上人民政府应当对国防教育基地的维护、维修，给予适当补助。
县级以上职责
-/
def check_f9f04e62cf01_19 : Rule := ⟨.countyUp, "县级以上人民政府", "对国防教育基地的维护、维修，给予适当补助", false⟩
theorem rule_f9f04e62cf01_19 (xs : List Entry) :
    review check_f9f04e62cf01_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9f04e62cf01_19 x :=
  witness _ _
example : tests check_f9f04e62cf01_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十二条（节选）　各级人民政府应当建立耕地保护网格化管理机制，实现耕地保护责任全覆盖。
各级职责
-/
def check_d2a70db78af1_12 : Rule := ⟨.localLevels, "各级人民政府", "建立耕地保护网格化管理机制，实现耕地保护责任全覆盖", false⟩
theorem rule_d2a70db78af1_12 (xs : List Entry) :
    review check_d2a70db78af1_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2a70db78af1_12 x :=
  witness _ _
example : tests check_d2a70db78af1_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十六条（节选）　县级以上人民政府农业农村主管部门应当采取措施引导各类农业经营主体和服务主体，通过代耕代种、代管代收、全程托管等社会化服务，恢复闲置、荒芜耕地的耕种。
县级以上职责
-/
def check_d2a70db78af1_16 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "采取措施引导各类农业经营主体和服务主体，通过代耕代种、代管代收、全程托管等社会化服务，恢复闲置、荒芜耕地的耕种", false⟩
theorem rule_d2a70db78af1_16 (xs : List Entry) :
    review check_d2a70db78af1_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2a70db78af1_16 x :=
  witness _ _
example : tests check_d2a70db78af1_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十七条（节选）　任何单位和个人不得借土地整理侵害农民的合法权益。
普遍禁止
-/
def check_d2a70db78af1_17 : Rule := ⟨.publicActors, "任何单位和个人", "借土地整理侵害农民的合法权益", true⟩
theorem rule_d2a70db78af1_17 (xs : List Entry) :
    review check_d2a70db78af1_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2a70db78af1_17 x :=
  witness _ _
example : tests check_d2a70db78af1_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十条（节选）　各级人民政府及工商、劳动、卫生、城建、土地、金融等有关部门应当支持居民委员会兴办的便民利民生产、生活服务事业，在审批场地、办理营业执照、物资供应、融资贷款等方面，给予方便和支持。
各级职责
-/
def check_01a905e14c02_20 : Rule := ⟨.localLevels, "各级人民政府及工商、劳动、卫生、城建、土地、金融等有关部门", "支持居民委员会兴办的便民利民生产、生活服务事业，在审批场地、办理营业执照、物资供应、融资贷款等方面，给予方便和支持", false⟩
theorem rule_01a905e14c02_20 (xs : List Entry) :
    review check_01a905e14c02_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a905e14c02_20 x :=
  witness _ _
example : tests check_01a905e14c02_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第八条（节选）　各级人民政府应当支持妇女联合会工作，研究解决妇女发展重大问题，支持、引领妇女在中国式现代化建设中发挥作用。
各级职责
-/
def check_fac3b17b4d69_8 : Rule := ⟨.localLevels, "各级人民政府", "支持妇女联合会工作，研究解决妇女发展重大问题，支持、引领妇女在中国式现代化建设中发挥作用", false⟩
theorem rule_fac3b17b4d69_8 (xs : List Entry) :
    review check_fac3b17b4d69_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fac3b17b4d69_8 x :=
  witness _ _
example : tests check_fac3b17b4d69_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二十二条（节选）　任何组织和个人不得通过网络以文字、图片、音视频等形式，实施侵害妇女合法权益的行为。
普遍禁止
-/
def check_fac3b17b4d69_22 : Rule := ⟨.publicActors, "任何组织和个人", "通过网络以文字、图片、音视频等形式，实施侵害妇女合法权益的行为", true⟩
theorem rule_fac3b17b4d69_22 (xs : List Entry) :
    review check_fac3b17b4d69_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fac3b17b4d69_22 x :=
  witness _ _
example : tests check_fac3b17b4d69_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十七条（节选）　任何组织和个人不得以风俗习惯、婚姻状况为由，剥夺妇女依法享有的继承权。
普遍禁止
-/
def check_fac3b17b4d69_47 : Rule := ⟨.publicActors, "任何组织和个人", "以风俗习惯、婚姻状况为由，剥夺妇女依法享有的继承权", true⟩
theorem rule_fac3b17b4d69_47 (xs : List Entry) :
    review check_fac3b17b4d69_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fac3b17b4d69_47 x :=
  witness _ _
example : tests check_fac3b17b4d69_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十条（节选）　任何组织和个人不得歧视、虐待、遗弃、残害老龄妇女和病残妇女。
普遍禁止
-/
def check_fac3b17b4d69_50 : Rule := ⟨.publicActors, "任何组织和个人", "歧视、虐待、遗弃、残害老龄妇女和病残妇女", true⟩
theorem rule_fac3b17b4d69_50 (xs : List Entry) :
    review check_fac3b17b4d69_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fac3b17b4d69_50 x :=
  witness _ _
example : tests check_fac3b17b4d69_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障部门应当会同同级工会和企业方面代表，健全完善劳动关系三方协商机制，共同研究解决劳动政策和措施的制定、集体劳动争议和职工突发事件的处理等劳动关系方面的重大问题。
县级以上职责
-/
def check_d71271ee31c6_6 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门", "会同同级工会和企业方面代表，健全完善劳动关系三方协商机制，共同研究解决劳动政策和措施的制定、集体劳动争议和职工突发事件的处理等劳动关系方面的重大问题", false⟩
theorem rule_d71271ee31c6_6 (xs : List Entry) :
    review check_d71271ee31c6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d71271ee31c6_6 x :=
  witness _ _
example : tests check_d71271ee31c6_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第九条（节选）　县级以上人民政府应当将产业工人队伍建设改革纳入改革总体部署和相关考核体系。
县级以上职责
-/
def check_d71271ee31c6_9 : Rule := ⟨.countyUp, "县级以上人民政府", "将产业工人队伍建设改革纳入改革总体部署和相关考核体系", false⟩
theorem rule_d71271ee31c6_9 (xs : List Entry) :
    review check_d71271ee31c6_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d71271ee31c6_9 x :=
  witness _ _
example : tests check_d71271ee31c6_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十一条（节选）　任何单位和个人不得截留师范毕业生。
普遍禁止
-/
def check_5f6d882f3b18_11 : Rule := ⟨.publicActors, "任何单位和个人", "截留师范毕业生", true⟩
theorem rule_5f6d882f3b18_11 (xs : List Entry) :
    review check_5f6d882f3b18_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f6d882f3b18_11 x :=
  witness _ _
example : tests check_5f6d882f3b18_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十五条（节选）　县级以上人民政府应当把天然林保护所需的资金纳入财政预算和国民经济发展计划。
县级以上职责
-/
def check_06e6f8ea9e51_25 : Rule := ⟨.countyUp, "县级以上人民政府", "把天然林保护所需的资金纳入财政预算和国民经济发展计划", false⟩
theorem rule_06e6f8ea9e51_25 (xs : List Entry) :
    review check_06e6f8ea9e51_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06e6f8ea9e51_25 x :=
  witness _ _
example : tests check_06e6f8ea9e51_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三十条（节选）　各级人民政府应当制定植树造林规划，依法确定本行政区域森林覆盖率的奋斗目标，组织本行政区域各行各业的城乡居民完成植树造林规划确定的任务。
各级职责
-/
def check_06e6f8ea9e51_30 : Rule := ⟨.localLevels, "各级人民政府", "制定植树造林规划，依法确定本行政区域森林覆盖率的奋斗目标，组织本行政区域各行各业的城乡居民完成植树造林规划确定的任务", false⟩
theorem rule_06e6f8ea9e51_30 (xs : List Entry) :
    review check_06e6f8ea9e51_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06e6f8ea9e51_30 x :=
  witness _ _
example : tests check_06e6f8ea9e51_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三十五条（节选）　各级人民政府应当根据当地情况，提供公共植树基地，适时组织全民义务植树，保质保量完成义务植树任务。
各级职责
-/
def check_06e6f8ea9e51_35 : Rule := ⟨.localLevels, "各级人民政府", "根据当地情况，提供公共植树基地，适时组织全民义务植树，保质保量完成义务植树任务", false⟩
theorem rule_06e6f8ea9e51_35 (xs : List Entry) :
    review check_06e6f8ea9e51_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06e6f8ea9e51_35 x :=
  witness _ _
example : tests check_06e6f8ea9e51_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三十七条（节选）　任何单位和个人不得超过年度森林采伐限额进行采伐。
普遍禁止
-/
def check_06e6f8ea9e51_37 : Rule := ⟨.publicActors, "任何单位和个人", "超过年度森林采伐限额进行采伐", true⟩
theorem rule_06e6f8ea9e51_37 (xs : List Entry) :
    review check_06e6f8ea9e51_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06e6f8ea9e51_37 x :=
  witness _ _
example : tests check_06e6f8ea9e51_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十条（节选）　任何组织和个人不得违反法律、法规的规定，向民办学校收取或者摊派费用。
普遍禁止
-/
def check_047247a013ef_30 : Rule := ⟨.publicActors, "任何组织和个人", "违反法律、法规的规定，向民办学校收取或者摊派费用", true⟩
theorem rule_047247a013ef_30 (xs : List Entry) :
    review check_047247a013ef_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_047247a013ef_30 x :=
  witness _ _
example : tests check_047247a013ef_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十条（节选）　县级以上人民政府应当按照国家有关规定做好禁渔期渔民的生活保障工作。
县级以上职责
-/
def check_5926530a6f55_20 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家有关规定做好禁渔期渔民的生活保障工作", false⟩
theorem rule_5926530a6f55_20 (xs : List Entry) :
    review check_5926530a6f55_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5926530a6f55_20 x :=
  witness _ _
example : tests check_5926530a6f55_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十二条（节选）　任何单位和个人不得侵占、毁损科普场馆、设施。
普遍禁止
-/
def check_af2c12cd3728_12 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁损科普场馆、设施", true⟩
theorem rule_af2c12cd3728_12 (xs : List Entry) :
    review check_af2c12cd3728_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af2c12cd3728_12 x :=
  witness _ _
example : tests check_af2c12cd3728_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定人员具体负责老年人权益保障工作。
乡镇和街道职责
-/
def check_d192356ce639_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员具体负责老年人权益保障工作", false⟩
theorem rule_d192356ce639_6 (xs : List Entry) :
    review check_d192356ce639_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d192356ce639_6 x :=
  witness _ _
example : tests check_d192356ce639_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第七条（节选）　县级以上人民政府统计、公安、民政、人力资源社会保障、卫生计生等相关部门应当配合负责老龄工作的机构，做好老年人状况统计调查工作。
县级以上职责
-/
def check_d192356ce639_7 : Rule := ⟨.countyUp, "县级以上人民政府统计、公安、民政、人力资源社会保障、卫生计生等相关部门", "配合负责老龄工作的机构，做好老年人状况统计调查工作", false⟩
theorem rule_d192356ce639_7 (xs : List Entry) :
    review check_d192356ce639_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d192356ce639_7 x :=
  witness _ _
example : tests check_d192356ce639_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第二十一条（节选）　县级以上人民政府发展改革、教育、科技、工业和信息化、财政、人力资源社会保障等有关部门应当统筹协调大学科技园、产业园区、创业孵化基地、风险投资基金、社会中介服务机构等，为职业学校学生创新创业提供支持。
县级以上职责
-/
def check_aece02b685da_21 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、教育、科技、工业和信息化、财政、人力资源社会保障等有关部门", "统筹协调大学科技园、产业园区、创业孵化基地、风险投资基金、社会中介服务机构等，为职业学校学生创新创业提供支持", false⟩
theorem rule_aece02b685da_21 (xs : List Entry) :
    review check_aece02b685da_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aece02b685da_21 x :=
  witness _ _
example : tests check_aece02b685da_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第二十八条（节选）　县级以上人民政府教育、发展和改革、科技、工业和信息化、财政、人力资源和社会保障等部门应当统筹协调大学科技园、产业园区、创业孵化基地、风险投资基金、社会中介服务机构等，为教师和学生创新创业提供支持。
县级以上职责
-/
def check_ebe976809862_28 : Rule := ⟨.countyUp, "县级以上人民政府教育、发展和改革、科技、工业和信息化、财政、人力资源和社会保障等部门", "统筹协调大学科技园、产业园区、创业孵化基地、风险投资基金、社会中介服务机构等，为教师和学生创新创业提供支持", false⟩
theorem rule_ebe976809862_28 (xs : List Entry) :
    review check_ebe976809862_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebe976809862_28 x :=
  witness _ _
example : tests check_ebe976809862_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第十九条（节选）　县级以上人民政府公安、司法行政等部门应当按照各自职责，加强保护未成年人合法权益、预防和制止家庭暴力、预防未成年人犯罪等方面的工作。
县级以上职责
-/
def check_0ca0daf1bf8e_19 : Rule := ⟨.countyUp, "县级以上人民政府公安、司法行政等部门", "按照各自职责，加强保护未成年人合法权益、预防和制止家庭暴力、预防未成年人犯罪等方面的工作", false⟩
theorem rule_0ca0daf1bf8e_19 (xs : List Entry) :
    review check_0ca0daf1bf8e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ca0daf1bf8e_19 x :=
  witness _ _
example : tests check_0ca0daf1bf8e_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十一条（节选）　县级以上人民政府文化、广播电视部门应当推动公共文化机构开展家庭教育服务宣传，开发相关公共文化服务产品。
县级以上职责
-/
def check_0ca0daf1bf8e_21 : Rule := ⟨.countyUp, "县级以上人民政府文化、广播电视部门", "推动公共文化机构开展家庭教育服务宣传，开发相关公共文化服务产品", false⟩
theorem rule_0ca0daf1bf8e_21 (xs : List Entry) :
    review check_0ca0daf1bf8e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ca0daf1bf8e_21 x :=
  witness _ _
example : tests check_0ca0daf1bf8e_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当组织开展家庭暴力预防工作。
乡镇和街道职责
-/
def check_81c2dab4fc19_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展家庭暴力预防工作", false⟩
theorem rule_81c2dab4fc19_6 (xs : List Entry) :
    review check_81c2dab4fc19_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c2dab4fc19_6 x :=
  witness _ _
example : tests check_81c2dab4fc19_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十三条（节选）　县级以上人民政府教育、卫生健康、民政等部门应当加强指导、督促落实家庭暴力强制报告制度。
县级以上职责
-/
def check_81c2dab4fc19_13 : Rule := ⟨.countyUp, "县级以上人民政府教育、卫生健康、民政等部门", "加强指导、督促落实家庭暴力强制报告制度", false⟩
theorem rule_81c2dab4fc19_13 (xs : List Entry) :
    review check_81c2dab4fc19_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c2dab4fc19_13 x :=
  witness _ _
example : tests check_81c2dab4fc19_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第二十一条（节选）　县级以上人民政府农业农村、科学技术等部门应当建立健全技术推广体系和科研成果转化机制，推进小杂粮产业科技成果转化应用。
县级以上职责
-/
def check_8ff6659734f8_21 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、科学技术等部门", "建立健全技术推广体系和科研成果转化机制，推进小杂粮产业科技成果转化应用", false⟩
theorem rule_8ff6659734f8_21 (xs : List Entry) :
    review check_8ff6659734f8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6659734f8_21 x :=
  witness _ _
example : tests check_8ff6659734f8_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第二十八条（节选）　县级以上人民政府人力资源和社会保障、农业农村、商务等部门应当加强小杂粮种植、加工、经营等方面的技能培训，开展等级认定和专项职业能力考核，培育小杂粮产业人才。
县级以上职责
-/
def check_8ff6659734f8_28 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障、农业农村、商务等部门", "加强小杂粮种植、加工、经营等方面的技能培训，开展等级认定和专项职业能力考核，培育小杂粮产业人才", false⟩
theorem rule_8ff6659734f8_28 (xs : List Entry) :
    review check_8ff6659734f8_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6659734f8_28 x :=
  witness _ _
example : tests check_8ff6659734f8_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好与促进就业有关的基础性工作，村（居）民委员会配合做好相关工作。
乡镇和街道职责
-/
def check_6a0607183667_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好与促进就业有关的基础性工作，村（居）民委员会配合做好相关工作", false⟩
theorem rule_6a0607183667_4 (xs : List Entry) :
    review check_6a0607183667_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a0607183667_4 x :=
  witness _ _
example : tests check_6a0607183667_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十七条（节选）　任何组织或者个人不得为招标人或者招标代理机构指定开标的时间和地点。
普遍禁止
-/
def check_18b91f7b3923_17 : Rule := ⟨.publicActors, "任何组织或者个人", "为招标人或者招标代理机构指定开标的时间和地点", true⟩
theorem rule_18b91f7b3923_17 (xs : List Entry) :
    review check_18b91f7b3923_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b91f7b3923_17 x :=
  witness _ _
example : tests check_18b91f7b3923_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第九条（节选）　任何单位或者个人不得伪造、变造、倒卖、出租、出借或者以其他形式非法转让企业资质证书、专业技术人员注册执业证书或者执业印章。
普遍禁止
-/
def check_b7b396a2af4b_9 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造、倒卖、出租、出借或者以其他形式非法转让企业资质证书、专业技术人员注册执业证书或者执业印章", true⟩
theorem rule_b7b396a2af4b_9 (xs : List Entry) :
    review check_b7b396a2af4b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7b396a2af4b_9 x :=
  witness _ _
example : tests check_b7b396a2af4b_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第七条（节选）　县级以上人民政府、开发区管理机构应当建立健全存量用地盘活机制，依法分类处置开发区批而未供、闲置土地和低效用地。
县级以上职责
-/
def check_ce976d69f611_7 : Rule := ⟨.countyUp, "县级以上人民政府、开发区管理机构", "建立健全存量用地盘活机制，依法分类处置开发区批而未供、闲置土地和低效用地", false⟩
theorem rule_ce976d69f611_7 (xs : List Entry) :
    review check_ce976d69f611_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce976d69f611_7 x :=
  witness _ _
example : tests check_ce976d69f611_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十五条（节选）　县级以上人民政府、开发区管理机构应当畅通政企联系渠道，及时听取经营主体的反映和诉求，依法协调解决困难和问题，并反馈结果。
县级以上职责
-/
def check_ce976d69f611_35 : Rule := ⟨.countyUp, "县级以上人民政府、开发区管理机构", "畅通政企联系渠道，及时听取经营主体的反映和诉求，依法协调解决困难和问题，并反馈结果", false⟩
theorem rule_ce976d69f611_35 (xs : List Entry) :
    review check_ce976d69f611_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce976d69f611_35 x :=
  witness _ _
example : tests check_ce976d69f611_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第四条（节选）　县级以上人民政府应当将旱灾预防和抗旱减灾工作纳入本级国民经济和社会发展规划，加强旱灾预防和抗旱减灾基础设施建设，完善抗旱工程体系、指挥调度体系和服务体系，推进抗旱减灾先进技术的研究应用。
县级以上职责
-/
def check_8f1c61244536_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将旱灾预防和抗旱减灾工作纳入本级国民经济和社会发展规划，加强旱灾预防和抗旱减灾基础设施建设，完善抗旱工程体系、指挥调度体系和服务体系，推进抗旱减灾先进技术的研究应用", false⟩
theorem rule_8f1c61244536_4 (xs : List Entry) :
    review check_8f1c61244536_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f1c61244536_4 x :=
  witness _ _
example : tests check_8f1c61244536_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第四十一条（节选）　县级以上人民政府应当支持建设城市大脑、数字孪生模型等应用赋能平台，提升城市综合管理治理水平。
县级以上职责
-/
def check_a5742c337488_41 : Rule := ⟨.countyUp, "县级以上人民政府", "支持建设城市大脑、数字孪生模型等应用赋能平台，提升城市综合管理治理水平", false⟩
theorem rule_a5742c337488_41 (xs : List Entry) :
    review check_a5742c337488_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5742c337488_41 x :=
  witness _ _
example : tests check_a5742c337488_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好促进旅游业发展相关工作。
乡镇和街道职责
-/
def check_42fac611b41c_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好促进旅游业发展相关工作", false⟩
theorem rule_42fac611b41c_7 (xs : List Entry) :
    review check_42fac611b41c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42fac611b41c_7 x :=
  witness _ _
example : tests check_42fac611b41c_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第十二条（节选）　县级以上人民政府应当培育和壮大旅游经营主体，支持旅游企业规模化、品牌化、多元化经营。
县级以上职责
-/
def check_42fac611b41c_12 : Rule := ⟨.countyUp, "县级以上人民政府", "培育和壮大旅游经营主体，支持旅游企业规模化、品牌化、多元化经营", false⟩
theorem rule_42fac611b41c_12 (xs : List Entry) :
    review check_42fac611b41c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42fac611b41c_12 x :=
  witness _ _
example : tests check_42fac611b41c_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十五条（节选）　县级以上人民政府应当推动建立旅游与就业增收联结机制，鼓励村（居）民开办农事体验和旅游娱乐项目，销售农产品和旅游商品，参与旅游相关经营服务。
县级以上职责
-/
def check_42fac611b41c_25 : Rule := ⟨.countyUp, "县级以上人民政府", "推动建立旅游与就业增收联结机制，鼓励村（居）民开办农事体验和旅游娱乐项目，销售农产品和旅游商品，参与旅游相关经营服务", false⟩
theorem rule_42fac611b41c_25 (xs : List Entry) :
    review check_42fac611b41c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42fac611b41c_25 x :=
  witness _ _
example : tests check_42fac611b41c_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第七条（节选）　县级以上人民政府有关部门应当根据各自职责，支持、配合旅游管理部门做好旅游工作。
县级以上职责
-/
def check_d1eefdaebe9d_7 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "根据各自职责，支持、配合旅游管理部门做好旅游工作", false⟩
theorem rule_d1eefdaebe9d_7 (xs : List Entry) :
    review check_d1eefdaebe9d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1eefdaebe9d_7 x :=
  witness _ _
example : tests check_d1eefdaebe9d_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第四十四条（节选）　县级以上人民政府公安、市场监督管理、教育等部门应当加强对校外托管、临时看护机构的监督管理。
县级以上职责
-/
def check_cb49d8ffcad8_44 : Rule := ⟨.countyUp, "县级以上人民政府公安、市场监督管理、教育等部门", "加强对校外托管、临时看护机构的监督管理", false⟩
theorem rule_cb49d8ffcad8_44 (xs : List Entry) :
    review check_cb49d8ffcad8_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb49d8ffcad8_44 x :=
  witness _ _
example : tests check_cb49d8ffcad8_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三条（节选）　各级人民政府应当加强档案工作，将档案事业纳入国民经济和社会发展规划，所需经费列入财政预算。
各级职责
-/
def check_41982529919a_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，将档案事业纳入国民经济和社会发展规划，所需经费列入财政预算", false⟩
theorem rule_41982529919a_3 (xs : List Entry) :
    review check_41982529919a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41982529919a_3 x :=
  witness _ _
example : tests check_41982529919a_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十四条（节选）　各级人民政府和有关部门应当按照国家有关规定，加快中心城市无障碍建设和改造，逐步推行小城镇和农村地区无障碍建设和改造，优先改造与残疾人日常工作、生活密切相关的公共服务设施。
各级职责
-/
def check_1f7b732711b3_44 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "按照国家有关规定，加快中心城市无障碍建设和改造，逐步推行小城镇和农村地区无障碍建设和改造，优先改造与残疾人日常工作、生活密切相关的公共服务设施", false⟩
theorem rule_1f7b732711b3_44 (xs : List Entry) :
    review check_1f7b732711b3_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f7b732711b3_44 x :=
  witness _ _
example : tests check_1f7b732711b3_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第七条（节选）　县级以上人民政府其他有关主管部门应当在各自职责范围内，做好民用建筑节能的相关工作。
县级以上职责
-/
def check_fe8bf1208709_7 : Rule := ⟨.countyUp, "县级以上人民政府其他有关主管部门", "在各自职责范围内，做好民用建筑节能的相关工作", false⟩
theorem rule_fe8bf1208709_7 (xs : List Entry) :
    review check_fe8bf1208709_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe8bf1208709_7 x :=
  witness _ _
example : tests check_fe8bf1208709_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十一条（节选）　县级以上人民政府应当制定优惠政策，推动社会资金参与既有民用建筑的节能改造。
县级以上职责
-/
def check_fe8bf1208709_31 : Rule := ⟨.countyUp, "县级以上人民政府", "制定优惠政策，推动社会资金参与既有民用建筑的节能改造", false⟩
theorem rule_fe8bf1208709_31 (xs : List Entry) :
    review check_fe8bf1208709_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe8bf1208709_31 x :=
  witness _ _
example : tests check_fe8bf1208709_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第五条（节选）　县级以上人民政府其他有关部门以及开发区管理机构应当按照各自职责，做好民营经济发展促进相关工作。
县级以上职责
-/
def check_f5bc3fadea96_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门以及开发区管理机构", "按照各自职责，做好民营经济发展促进相关工作", false⟩
theorem rule_f5bc3fadea96_5 (xs : List Entry) :
    review check_f5bc3fadea96_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5bc3fadea96_5 x :=
  witness _ _
example : tests check_f5bc3fadea96_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第十一条（节选）　县级以上人民政府应当按照国家和省有关规定，开展市场准入壁垒问题排查和整改工作，健全市场准入壁垒投诉和处理回应机制。
县级以上职责
-/
def check_f5bc3fadea96_11 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定，开展市场准入壁垒问题排查和整改工作，健全市场准入壁垒投诉和处理回应机制", false⟩
theorem rule_f5bc3fadea96_11 (xs : List Entry) :
    review check_f5bc3fadea96_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5bc3fadea96_11 x :=
  witness _ _
example : tests check_f5bc3fadea96_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十七条（节选）　县级以上人民政府教育、科技、人力资源和社会保障等有关部门应当支持高等学校、职业学校、科研机构与民营企业建立创新合作机制，培养符合民营企业需求的经营管理、专业技术、技能应用等方面的人才。
县级以上职责
-/
def check_f5bc3fadea96_37 : Rule := ⟨.countyUp, "县级以上人民政府教育、科技、人力资源和社会保障等有关部门", "支持高等学校、职业学校、科研机构与民营企业建立创新合作机制，培养符合民营企业需求的经营管理、专业技术、技能应用等方面的人才", false⟩
theorem rule_f5bc3fadea96_37 (xs : List Entry) :
    review check_f5bc3fadea96_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5bc3fadea96_37 x :=
  witness _ _
example : tests check_f5bc3fadea96_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第四十一条（节选）　任何单位和个人不得干扰、阻碍民营企业和个体工商户的正常生产经营秩序。
普遍禁止
-/
def check_f5bc3fadea96_41 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、阻碍民营企业和个体工商户的正常生产经营秩序", true⟩
theorem rule_f5bc3fadea96_41 (xs : List Entry) :
    review check_f5bc3fadea96_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5bc3fadea96_41 x :=
  witness _ _
example : tests check_f5bc3fadea96_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当在各自的职责范围内，做好气候资源开发利用和保护的相关工作。
县级以上职责
-/
def check_8722c52b9c5c_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自的职责范围内，做好气候资源开发利用和保护的相关工作", false⟩
theorem rule_8722c52b9c5c_5 (xs : List Entry) :
    review check_8722c52b9c5c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8722c52b9c5c_5 x :=
  witness _ _
example : tests check_8722c52b9c5c_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责，做好本行政区域内气象灾害防御的相关工作。
县级以上职责
-/
def check_19e7972f0834_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好本行政区域内气象灾害防御的相关工作", false⟩
theorem rule_19e7972f0834_5 (xs : List Entry) :
    review check_19e7972f0834_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19e7972f0834_5 x :=
  witness _ _
example : tests check_19e7972f0834_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第十五条（节选）　任何单位和个人不得侵占、损毁或者擅自移动气象灾害监测设施。
普遍禁止
-/
def check_19e7972f0834_15 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁或者擅自移动气象灾害监测设施", true⟩
theorem rule_19e7972f0834_15 (xs : List Entry) :
    review check_19e7972f0834_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19e7972f0834_15 x :=
  witness _ _
example : tests check_19e7972f0834_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当对在水污染防治工作中做出显著成绩的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_13905b1b4cad_9 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对在水污染防治工作中做出显著成绩的单位和个人给予表彰和奖励", false⟩
theorem rule_13905b1b4cad_9 (xs : List Entry) :
    review check_13905b1b4cad_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13905b1b4cad_9 x :=
  witness _ _
example : tests check_13905b1b4cad_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十九条（节选）　县级以上人民政府应当采取措施，依法淘汰钢铁、焦化、化工、造纸等行业严重污染水环境的落后工艺和设备。
县级以上职责
-/
def check_13905b1b4cad_19 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，依法淘汰钢铁、焦化、化工、造纸等行业严重污染水环境的落后工艺和设备", false⟩
theorem rule_13905b1b4cad_19 (xs : List Entry) :
    review check_13905b1b4cad_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13905b1b4cad_19 x :=
  witness _ _
example : tests check_13905b1b4cad_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十三条（节选）　县级以上人民政府应急管理部门、生态环境主管部门应当会同有关部门加强汾河、桑干河、滹沱河、漳河、沁河等流域及饮用水水源地水环境风险防控工作，确定重点水环境风险源清单，建立应急物资储备库及保障机制。
县级以上职责
-/
def check_13905b1b4cad_53 : Rule := ⟨.countyUp, "县级以上人民政府应急管理部门、生态环境主管部门", "会同有关部门加强汾河、桑干河、滹沱河、漳河、沁河等流域及饮用水水源地水环境风险防控工作，确定重点水环境风险源清单，建立应急物资储备库及保障机制", false⟩
theorem rule_13905b1b4cad_53 (xs : List Entry) :
    review check_13905b1b4cad_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13905b1b4cad_53 x :=
  witness _ _
example : tests check_13905b1b4cad_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第十六条（节选）　县级以上人民政府应当采取措施，建设替代水源，保证本区域的生活、生产和生态环境用水。
县级以上职责
-/
def check_1afa8a0a96d5_16 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，建设替代水源，保证本区域的生活、生产和生态环境用水", false⟩
theorem rule_1afa8a0a96d5_16 (xs : List Entry) :
    review check_1afa8a0a96d5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1afa8a0a96d5_16 x :=
  witness _ _
example : tests check_1afa8a0a96d5_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四十八条（节选）　县级以上人民政府水行政主管部门应当公布举报电话，受理对水行政违法行为的举报，并及时予以处理。
县级以上职责
-/
def check_1afa8a0a96d5_48 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "公布举报电话，受理对水行政违法行为的举报，并及时予以处理", false⟩
theorem rule_1afa8a0a96d5_48 (xs : List Entry) :
    review check_1afa8a0a96d5_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1afa8a0a96d5_48 x :=
  witness _ _
example : tests check_1afa8a0a96d5_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第五条（节选）　县级以上人民政府应当将永久性生态公益林保护纳入国民经济和社会发展规划，统筹协调永久性生态公益林保护工作中的重大事项。
县级以上职责
-/
def check_52ff6c746df4_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将永久性生态公益林保护纳入国民经济和社会发展规划，统筹协调永久性生态公益林保护工作中的重大事项", false⟩
theorem rule_52ff6c746df4_5 (xs : List Entry) :
    review check_52ff6c746df4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52ff6c746df4_5 x :=
  witness _ _
example : tests check_52ff6c746df4_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第二十九条（节选）　县级以上人民政府水行政主管部门应当按照水功能区划对水质的要求和水体的自然净化能力，核定水域的纳污能力，向同级环境保护主管部门提出水域限制排污总量意见，实施排污总量控制。
县级以上职责
-/
def check_900383ee45fc_29 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照水功能区划对水质的要求和水体的自然净化能力，核定水域的纳污能力，向同级环境保护主管部门提出水域限制排污总量意见，实施排污总量控制", false⟩
theorem rule_900383ee45fc_29 (xs : List Entry) :
    review check_900383ee45fc_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_900383ee45fc_29 x :=
  witness _ _
example : tests check_900383ee45fc_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十七条（节选）　任何单位和个人不得任意砍伐护堤护岸林木。
普遍禁止
-/
def check_5fd285067b00_17 : Rule := ⟨.publicActors, "任何单位和个人", "任意砍伐护堤护岸林木", true⟩
theorem rule_5fd285067b00_17 (xs : List Entry) :
    review check_5fd285067b00_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fd285067b00_17 x :=
  witness _ _
example : tests check_5fd285067b00_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二十八条（节选）　县级以上人民政府水行政、生态环境等主管部门应当建立从事泉域水资源节约、保护、利用活动的单位和个人的诚信档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公示。
县级以上职责
-/
def check_24e5e4512db4_28 : Rule := ⟨.countyUp, "县级以上人民政府水行政、生态环境等主管部门", "建立从事泉域水资源节约、保护、利用活动的单位和个人的诚信档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公示", false⟩
theorem rule_24e5e4512db4_28 (xs : List Entry) :
    review check_24e5e4512db4_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24e5e4512db4_28 x :=
  witness _ _
example : tests check_24e5e4512db4_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第三十一条（节选）　县级以上人民政府应当在本行政区域内设立消费者协会，支持消费者协会依法履行职责，并提供必要的经费保障。
县级以上职责
-/
def check_1e40c6ff9d63_31 : Rule := ⟨.countyUp, "县级以上人民政府", "在本行政区域内设立消费者协会，支持消费者协会依法履行职责，并提供必要的经费保障", false⟩
theorem rule_1e40c6ff9d63_31 (xs : List Entry) :
    review check_1e40c6ff9d63_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e40c6ff9d63_31 x :=
  witness _ _
example : tests check_1e40c6ff9d63_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三条（节选）　县级以上人民政府应当将消防工作纳入国民经济和社会发展规划，保障消防工作与经济社会发展相适应，完善消防工作机制，研究、解决消防工作中的重大问题。
县级以上职责
-/
def check_926a84e4ae54_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将消防工作纳入国民经济和社会发展规划，保障消防工作与经济社会发展相适应，完善消防工作机制，研究、解决消防工作中的重大问题", false⟩
theorem rule_926a84e4ae54_3 (xs : List Entry) :
    review check_926a84e4ae54_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926a84e4ae54_3 x :=
  witness _ _
example : tests check_926a84e4ae54_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第七条（节选）　村民委员会、居民委员会应当组织制定防火安全公约，确定消防安全管理人，进行防火安全检查，协助开展消防宣传教育活动。
村居委员会职责
-/
def check_926a84e4ae54_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织制定防火安全公约，确定消防安全管理人，进行防火安全检查，协助开展消防宣传教育活动", false⟩
theorem rule_926a84e4ae54_7 (xs : List Entry) :
    review check_926a84e4ae54_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926a84e4ae54_7 x :=
  witness _ _
example : tests check_926a84e4ae54_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当督促管理范围内单位落实电动自行车、电动摩托车的消防安全责任。
乡镇和街道职责
-/
def check_926a84e4ae54_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促管理范围内单位落实电动自行车、电动摩托车的消防安全责任", false⟩
theorem rule_926a84e4ae54_29 (xs : List Entry) :
    review check_926a84e4ae54_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926a84e4ae54_29 x :=
  witness _ _
example : tests check_926a84e4ae54_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第四条（节选）　任何组织和个人都应当尊重回族等少数民族的清真饮食习惯。
普遍义务
-/
def check_81b35950058a_4 : Rule := ⟨.publicActors, "任何组织和个人都", "尊重回族等少数民族的清真饮食习惯", false⟩
theorem rule_81b35950058a_4 (xs : List Entry) :
    review check_81b35950058a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81b35950058a_4 x :=
  witness _ _
example : tests check_81b35950058a_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第五条（节选）　县级以上人民政府相关部门应当加强对其主管行业的工业企业自建燃气供气设施使用安全的监督管理。
县级以上职责
-/
def check_4af4c06e380b_5 : Rule := ⟨.countyUp, "县级以上人民政府相关部门", "加强对其主管行业的工业企业自建燃气供气设施使用安全的监督管理", false⟩
theorem rule_4af4c06e380b_5 (xs : List Entry) :
    review check_4af4c06e380b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4af4c06e380b_5 x :=
  witness _ _
example : tests check_4af4c06e380b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十八条（节选）　县级以上人民政府燃气管理部门应当建立举报和投诉制度，公开接受举报和投诉的电话号码、电子邮箱，受理有关燃气安全的举报和投诉。
县级以上职责
-/
def check_4af4c06e380b_48 : Rule := ⟨.countyUp, "县级以上人民政府燃气管理部门", "建立举报和投诉制度，公开接受举报和投诉的电话号码、电子邮箱，受理有关燃气安全的举报和投诉", false⟩
theorem rule_4af4c06e380b_48 (xs : List Entry) :
    review check_4af4c06e380b_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4af4c06e380b_48 x :=
  witness _ _
example : tests check_4af4c06e380b_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第四条（节选）　村（居）民委员会应当协助做好生态环境保护工作，引导村（居）民参与生态环境保护工作。
村居委员会职责
-/
def check_56943767deaf_4 : Rule := ⟨.committees, "村（居）民委员会", "协助做好生态环境保护工作，引导村（居）民参与生态环境保护工作", false⟩
theorem rule_56943767deaf_4 (xs : List Entry) :
    review check_56943767deaf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56943767deaf_4 x :=
  witness _ _
example : tests check_56943767deaf_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当将生态环境分区管控方案作为区域开发建设、环境影响评价和监督管理的重要依据。
县级以上职责
-/
def check_56943767deaf_12 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将生态环境分区管控方案作为区域开发建设、环境影响评价和监督管理的重要依据", false⟩
theorem rule_56943767deaf_12 (xs : List Entry) :
    review check_56943767deaf_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56943767deaf_12 x :=
  witness _ _
example : tests check_56943767deaf_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十二条（节选）　任何单位或者个人不得损毁、擅自移动电力设施安全标志和电力线路保护区标志。
普遍禁止
-/
def check_4992678c1e0e_12 : Rule := ⟨.publicActors, "任何单位或者个人", "损毁、擅自移动电力设施安全标志和电力线路保护区标志", true⟩
theorem rule_4992678c1e0e_12 (xs : List Entry) :
    review check_4992678c1e0e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4992678c1e0e_12 x :=
  witness _ _
example : tests check_4992678c1e0e_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第二十六条（节选）　县级以上人民政府农业农村主管部门应当根据风险监测、评估报告，确定监督管理重点、方式和频次，加强对畜禽定点屠宰厂（场）的监督检查。
县级以上职责
-/
def check_0bf1c96b9d2f_26 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "根据风险监测、评估报告，确定监督管理重点、方式和频次，加强对畜禽定点屠宰厂（场）的监督检查", false⟩
theorem rule_0bf1c96b9d2f_26 (xs : List Entry) :
    review check_0bf1c96b9d2f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bf1c96b9d2f_26 x :=
  witness _ _
example : tests check_0bf1c96b9d2f_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第十九条（节选）　县级以上人民政府商务、市场监督管理等部门应当加强对老字号产品、技艺和服务的保护。
县级以上职责
-/
def check_89a4654f3225_19 : Rule := ⟨.countyUp, "县级以上人民政府商务、市场监督管理等部门", "加强对老字号产品、技艺和服务的保护", false⟩
theorem rule_89a4654f3225_19 (xs : List Entry) :
    review check_89a4654f3225_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89a4654f3225_19 x :=
  witness _ _
example : tests check_89a4654f3225_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十条（节选）　任何单位和个人不得收购非法采出的矿产品。
普遍禁止
-/
def check_d758c040305c_30 : Rule := ⟨.publicActors, "任何单位和个人", "收购非法采出的矿产品", true⟩
theorem rule_d758c040305c_30 (xs : List Entry) :
    review check_d758c040305c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d758c040305c_30 x :=
  witness _ _
example : tests check_d758c040305c_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十条（节选）　乡(镇)人民政府、街道办事处应当拓展社区党群服务中心、社区卫生服务中心和社区服务中心的养老服务空间，引导养老服务机构、物业服务企业等市场主体开展社区老年人用餐、医养结合等养老服务。
乡镇和街道职责
-/
def check_c63211af4537_10 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "拓展社区党群服务中心、社区卫生服务中心和社区服务中心的养老服务空间，引导养老服务机构、物业服务企业等市场主体开展社区老年人用餐、医养结合等养老服务", false⟩
theorem rule_c63211af4537_10 (xs : List Entry) :
    review check_c63211af4537_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63211af4537_10 x :=
  witness _ _
example : tests check_c63211af4537_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十二条（节选）　县级以上人民政府应当在城市更新、城镇老旧小区改造、农村危房改造、农村人居环境整治提升中，统筹推进无障碍环境建设和适老化改造。
县级以上职责
-/
def check_c63211af4537_12 : Rule := ⟨.countyUp, "县级以上人民政府", "在城市更新、城镇老旧小区改造、农村危房改造、农村人居环境整治提升中，统筹推进无障碍环境建设和适老化改造", false⟩
theorem rule_c63211af4537_12 (xs : List Entry) :
    review check_c63211af4537_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63211af4537_12 x :=
  witness _ _
example : tests check_c63211af4537_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十五条（节选）　县级以上人民政府应当为享受最低生活保障的老年人、特困供养的老年人和符合条件的低收入家庭中的老年人，参加城乡居民基本医疗保险所需个人缴费部分提供全额或者定额补贴。
县级以上职责
-/
def check_c63211af4537_15 : Rule := ⟨.countyUp, "县级以上人民政府", "为享受最低生活保障的老年人、特困供养的老年人和符合条件的低收入家庭中的老年人，参加城乡居民基本医疗保险所需个人缴费部分提供全额或者定额补贴", false⟩
theorem rule_c63211af4537_15 (xs : List Entry) :
    review check_c63211af4537_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63211af4537_15 x :=
  witness _ _
example : tests check_c63211af4537_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十条（节选）　县级以上人民政府民政部门应当建立健全养老志愿服务时间储蓄和回馈制度，保障志愿者优先获得志愿服务权益。
县级以上职责
-/
def check_c63211af4537_20 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "建立健全养老志愿服务时间储蓄和回馈制度，保障志愿者优先获得志愿服务权益", false⟩
theorem rule_c63211af4537_20 (xs : List Entry) :
    review check_c63211af4537_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63211af4537_20 x :=
  witness _ _
example : tests check_c63211af4537_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十六条（节选）　县级以上人民政府人力资源和社会保障部门、民政部门应当将养老服务技能培训纳入城乡就业培训计划，开展养老护理员职业技能培训和等级认定，并给予养老护理员适当补贴。
县级以上职责
-/
def check_c63211af4537_26 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障部门、民政部门", "将养老服务技能培训纳入城乡就业培训计划，开展养老护理员职业技能培训和等级认定，并给予养老护理员适当补贴", false⟩
theorem rule_c63211af4537_26 (xs : List Entry) :
    review check_c63211af4537_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c63211af4537_26 x :=
  witness _ _
example : tests check_c63211af4537_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
