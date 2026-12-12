import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第七条（节选）　省、设区的市人民政府专利行政主管部门应当制定专利项目实施计划，重点支持符合国家产业政策的专利项目。
并列两项任务
-/
def check_917fbf72c0e2_7 : Rule := ⟨"省、设区的市人民政府专利行政主管部门", "制定专利项目实施计划", "重点支持符合国家产业政策的专利项目", []⟩
theorem rule_917fbf72c0e2_7 (x : Record) :
    review check_917fbf72c0e2_7 x = .missing ↔ gap check_917fbf72c0e2_7 x :=
  missing_iff check_917fbf72c0e2_7 x
example : tests check_917fbf72c0e2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十八条（节选）　省、设区的市人民政府专利行政主管部门应当加强对专利中介服务机构的指导与监督，建立专利中介服务机构及专利代理人服务评价体系，引导和支持专利中介服务机构发展。
并列三项任务
-/
def check_917fbf72c0e2_18 : Rule := ⟨"省、设区的市人民政府专利行政主管部门", "加强对专利中介服务机构的指导与监督", "建立专利中介服务机构及专利代理人服务评价体系", ["引导和支持专利中介服务机构发展"]⟩
theorem rule_917fbf72c0e2_18 (x : Record) :
    review check_917fbf72c0e2_18 x = .missing ↔ gap check_917fbf72c0e2_18 x :=
  missing_iff check_917fbf72c0e2_18 x
example : tests check_917fbf72c0e2_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第二十条（节选）　县级以上人民政府应当组织有关部门对道地中药材进行品种选育和产地保护，推进道地中药材种植养殖规模化、规范化、产业化；
并列两项任务
-/
def check_bcead7c4429f_20 : Rule := ⟨"县级以上人民政府", "组织有关部门对道地中药材进行品种选育和产地保护", "推进道地中药材种植养殖规模化、规范化、产业化", []⟩
theorem rule_bcead7c4429f_20 (x : Record) :
    review check_bcead7c4429f_20 x = .missing ↔ gap check_bcead7c4429f_20 x :=
  missing_iff check_bcead7c4429f_20 x
example : tests check_bcead7c4429f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第二十二条（节选）　县级以上人民政府应当建立健全各类人才入乡、返乡激励机制，支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等方面的人才服务乡村振兴事业；
并列两项任务
-/
def check_49e682f66b74_22 : Rule := ⟨"县级以上人民政府", "建立健全各类人才入乡、返乡激励机制", "支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等方面的人才服务乡村振兴事业", []⟩
theorem rule_49e682f66b74_22 (x : Record) :
    review check_49e682f66b74_22 x = .missing ↔ gap check_49e682f66b74_22 x :=
  missing_iff check_49e682f66b74_22 x
example : tests check_49e682f66b74_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十三条（节选）　省人民政府、忻州市人民政府应当组织开展五台山文化景观研究、阐释等活动，传承五台山优秀传统文化。
并列两项任务
-/
def check_92055c2e7f47_23 : Rule := ⟨"省人民政府、忻州市人民政府", "组织开展五台山文化景观研究、阐释等活动", "传承五台山优秀传统文化", []⟩
theorem rule_92055c2e7f47_23 (x : Record) :
    review check_92055c2e7f47_23 x = .missing ↔ gap check_92055c2e7f47_23 x :=
  missing_iff check_92055c2e7f47_23 x
example : tests check_92055c2e7f47_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十六条（节选）　省人民政府文物主管部门、忻州市人民政府应当加强五台山文化景观数字化建设，开展重要文物的数字化保护和利用工作。
并列两项任务
-/
def check_92055c2e7f47_26 : Rule := ⟨"省人民政府文物主管部门、忻州市人民政府", "加强五台山文化景观数字化建设", "开展重要文物的数字化保护和利用工作", []⟩
theorem rule_92055c2e7f47_26 (x : Record) :
    review check_92055c2e7f47_26 x = .missing ↔ gap check_92055c2e7f47_26 x :=
  missing_iff check_92055c2e7f47_26 x
example : tests check_92055c2e7f47_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十七条（节选）　省人民政府、忻州市人民政府、五台县人民政府、繁峙县人民政府应当完善旅游配套设施和服务功能，提升资源环境品质，促进文化景观保护和旅游业发展。
并列三项任务
-/
def check_92055c2e7f47_27 : Rule := ⟨"省人民政府、忻州市人民政府、五台县人民政府、繁峙县人民政府", "完善旅游配套设施和服务功能", "提升资源环境品质", ["促进文化景观保护和旅游业发展"]⟩
theorem rule_92055c2e7f47_27 (x : Record) :
    review check_92055c2e7f47_27 x = .missing ↔ gap check_92055c2e7f47_27 x :=
  missing_iff check_92055c2e7f47_27 x
example : tests check_92055c2e7f47_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第五条（节选）　县级以上人民政府劳动行政部门、工会和企业代表组织应当加强协调劳动关系三方机制建设，建立健全各级劳动关系协调委员会，研究处理工资集体协商中的重大问题，协调解决工资集体协商及工资集体合同履行中的争议。
并列四项任务
-/
def check_fa111cf5f5b2_5 : Rule := ⟨"县级以上人民政府劳动行政部门、工会和企业代表组织", "加强协调劳动关系三方机制建设", "建立健全各级劳动关系协调委员会", ["研究处理工资集体协商中的重大问题", "协调解决工资集体协商及工资集体合同履行中的争议"]⟩
theorem rule_fa111cf5f5b2_5 (x : Record) :
    review check_fa111cf5f5b2_5 x = .missing ↔ gap check_fa111cf5f5b2_5 x :=
  missing_iff check_fa111cf5f5b2_5 x
example : tests check_fa111cf5f5b2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第三十八条（节选）　县级以上人民政府应当加强电子化政府采购平台和电子卖场建设，完善政府采购质疑投诉和行政裁决机制，构建统一开放、竞争有序的政府采购市场体系；
并列三项任务
-/
def check_1d01b2bea735_38 : Rule := ⟨"县级以上人民政府", "加强电子化政府采购平台和电子卖场建设", "完善政府采购质疑投诉和行政裁决机制", ["构建统一开放、竞争有序的政府采购市场体系"]⟩
theorem rule_1d01b2bea735_38 (x : Record) :
    review check_1d01b2bea735_38 x = .missing ↔ gap check_1d01b2bea735_38 x :=
  missing_iff check_1d01b2bea735_38 x
example : tests check_1d01b2bea735_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十三条（节选）　省人民政府及其有关部门应当推进全省涉企信息归集公示，完善经营异常名录、严重违法失信企业名单；
并列两项任务
-/
def check_1d01b2bea735_43 : Rule := ⟨"省人民政府及其有关部门", "推进全省涉企信息归集公示", "完善经营异常名录、严重违法失信企业名单", []⟩
theorem rule_1d01b2bea735_43 (x : Record) :
    review check_1d01b2bea735_43 x = .missing ↔ gap check_1d01b2bea735_43 x :=
  missing_iff check_1d01b2bea735_43 x
example : tests check_1d01b2bea735_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十六条（节选）　县（市、区）人民政府应当组织搜集、整理、研究传统村落文化，确定传统村落蕴含的优秀传统文化，促进优秀传统文化传承与创新。
并列三项任务
-/
def check_21c924dc56f4_16 : Rule := ⟨"县（市、区）人民政府", "组织搜集、整理、研究传统村落文化", "确定传统村落蕴含的优秀传统文化", ["促进优秀传统文化传承与创新"]⟩
theorem rule_21c924dc56f4_16 (x : Record) :
    review check_21c924dc56f4_16 x = .missing ↔ gap check_21c924dc56f4_16 x :=
  missing_iff check_21c924dc56f4_16 x
example : tests check_21c924dc56f4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第三十七条（节选）　县（市、区）人民政府应当建立传统村落安全应急管理机制，加强安全应急管理队伍建设。
并列两项任务
-/
def check_21c924dc56f4_37 : Rule := ⟨"县（市、区）人民政府", "建立传统村落安全应急管理机制", "加强安全应急管理队伍建设", []⟩
theorem rule_21c924dc56f4_37 (x : Record) :
    review check_21c924dc56f4_37 x = .missing ↔ gap check_21c924dc56f4_37 x :=
  missing_iff check_21c924dc56f4_37 x
example : tests check_21c924dc56f4_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十四条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当支持以草食畜为主的规模养殖场和家庭牧场标准化建设，鼓励发展肉制品加工企业，建设肉类生产供应和出口基地。
并列三项任务
-/
def check_a060a236c9e1_24 : Rule := ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", "支持以草食畜为主的规模养殖场和家庭牧场标准化建设", "鼓励发展肉制品加工企业", ["建设肉类生产供应和出口基地"]⟩
theorem rule_a060a236c9e1_24 (x : Record) :
    review check_a060a236c9e1_24 x = .missing ↔ gap check_a060a236c9e1_24 x :=
  missing_iff check_a060a236c9e1_24 x
example : tests check_a060a236c9e1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府农业农村主管部门、畜牧兽医部门应当加强农畜产品追溯管理和风险监测，提升农畜产品质量安全水平。
并列两项任务
-/
def check_a060a236c9e1_30 : Rule := ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府农业农村主管部门、畜牧兽医部门", "加强农畜产品追溯管理和风险监测", "提升农畜产品质量安全水平", []⟩
theorem rule_a060a236c9e1_30 (x : Record) :
    review check_a060a236c9e1_30 x = .missing ↔ gap check_a060a236c9e1_30 x :=
  missing_iff check_a060a236c9e1_30 x
example : tests check_a060a236c9e1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十二条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当建立农业科技人才和畜牧专业技术人才培养机制，加强农村实用人才队伍建设。
并列两项任务
-/
def check_a060a236c9e1_32 : Rule := ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", "建立农业科技人才和畜牧专业技术人才培养机制", "加强农村实用人才队伍建设", []⟩
theorem rule_a060a236c9e1_32 (x : Record) :
    review check_a060a236c9e1_32 x = .missing ↔ gap check_a060a236c9e1_32 x :=
  missing_iff check_a060a236c9e1_32 x
example : tests check_a060a236c9e1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十一条（节选）　县（市、区）人民政府应当整合医疗卫生资源和养老服务资源，保障和支持县级医疗集团提高医养结合服务能力，提供健康教育、预防保健、疾病诊治、康复护理、长期照护、安宁疗护等老年健康服务。
并列三项任务
-/
def check_1f56b77b9fd0_21 : Rule := ⟨"县（市、区）人民政府", "整合医疗卫生资源和养老服务资源", "保障和支持县级医疗集团提高医养结合服务能力", ["提供健康教育、预防保健、疾病诊治、康复护理、长期照护、安宁疗护等老年健康服务"]⟩
theorem rule_1f56b77b9fd0_21 (x : Record) :
    review check_1f56b77b9fd0_21 x = .missing ↔ gap check_1f56b77b9fd0_21 x :=
  missing_iff check_1f56b77b9fd0_21 x
example : tests check_1f56b77b9fd0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第四条（节选）　乡（镇）人民政府应当协助上级人民政府及其有关部门做好农产品质量安全监督管理工作，落实农产品质量安全网格化管理职责，组织开展农产品质量安全培训宣传、日常巡查、抽查检测和技术指导服务等工作。
并列三项任务
-/
def check_9d0126ff3feb_4 : Rule := ⟨"乡（镇）人民政府", "协助上级人民政府及其有关部门做好农产品质量安全监督管理工作", "落实农产品质量安全网格化管理职责", ["组织开展农产品质量安全培训宣传、日常巡查、抽查检测和技术指导服务等工作"]⟩
theorem rule_9d0126ff3feb_4 (x : Record) :
    review check_9d0126ff3feb_4 x = .missing ↔ gap check_9d0126ff3feb_4 x :=
  missing_iff check_9d0126ff3feb_4 x
example : tests check_9d0126ff3feb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十八条（节选）　科技中介机构应当建立行业自律制度，健全技术经理人全程参与科技成果转化的工作机制。
并列两项任务
-/
def check_2a89dd8dc4c4_18 : Rule := ⟨"科技中介机构", "建立行业自律制度", "健全技术经理人全程参与科技成果转化的工作机制", []⟩
theorem rule_2a89dd8dc4c4_18 (x : Record) :
    review check_2a89dd8dc4c4_18 x = .missing ↔ gap check_2a89dd8dc4c4_18 x :=
  missing_iff check_2a89dd8dc4c4_18 x
example : tests check_2a89dd8dc4c4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二十六条（节选）　省、设区的市人民政府应当设立技术改造专项资金，支持工业和信息化领域的企业、社会组织加快数字化、网络化、智能化、绿色化的技术改造和技术创新。
并列两项任务
-/
def check_2a89dd8dc4c4_26 : Rule := ⟨"省、设区的市人民政府", "设立技术改造专项资金", "支持工业和信息化领域的企业、社会组织加快数字化、网络化、智能化、绿色化的技术改造和技术创新", []⟩
theorem rule_2a89dd8dc4c4_26 (x : Record) :
    review check_2a89dd8dc4c4_26 x = .missing ↔ gap check_2a89dd8dc4c4_26 x :=
  missing_iff check_2a89dd8dc4c4_26 x
example : tests check_2a89dd8dc4c4_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第二十四条（节选）　县级以上人民政府有关部门应当推动大宗固体废弃物综合利用，建设资源综合利用产业集聚区，促进再生资源高值化循环利用，推进废钢、废塑料、废旧动力电池等再生资源利用的布局优化与规范化建设；
并列四项任务
-/
def check_f217ee8a4972_24 : Rule := ⟨"县级以上人民政府有关部门", "推动大宗固体废弃物综合利用", "建设资源综合利用产业集聚区", ["促进再生资源高值化循环利用", "推进废钢、废塑料、废旧动力电池等再生资源利用的布局优化与规范化建设"]⟩
theorem rule_f217ee8a4972_24 (x : Record) :
    review check_f217ee8a4972_24 x = .missing ↔ gap check_f217ee8a4972_24 x :=
  missing_iff check_f217ee8a4972_24 x
example : tests check_f217ee8a4972_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第九条（节选）　行业协会、商会等组织应当加强行业自律，引导、规范会员合法竞争，指导会员建立健全反商业贿赂、保护商业秘密等制度，协调处理会员之间的竞争纠纷，配合、协助监督检查部门查处不正当竞争行为。
并列五项任务
-/
def check_a8b22c7b0bf9_9 : Rule := ⟨"行业协会、商会等组织", "加强行业自律", "引导、规范会员合法竞争", ["指导会员建立健全反商业贿赂、保护商业秘密等制度", "协调处理会员之间的竞争纠纷", "配合、协助监督检查部门查处不正当竞争行为"]⟩
theorem rule_a8b22c7b0bf9_9 (x : Record) :
    review check_a8b22c7b0bf9_9 x = .missing ↔ gap check_a8b22c7b0bf9_9 x :=
  missing_iff check_a8b22c7b0bf9_9 x
example : tests check_a8b22c7b0bf9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第六条（节选）　县级以上人大常委会应当加强对备案审查工作的组织领导，加强备案审查制度和能力建设，建立健全备案审查统筹协调、衔接联动等工作机制。
并列三项任务
-/
def check_53cb005f1437_6 : Rule := ⟨"县级以上人大常委会", "加强对备案审查工作的组织领导", "加强备案审查制度和能力建设", ["建立健全备案审查统筹协调、衔接联动等工作机制"]⟩
theorem rule_53cb005f1437_6 (x : Record) :
    review check_53cb005f1437_6 x = .missing ↔ gap check_53cb005f1437_6 x :=
  missing_iff check_53cb005f1437_6 x
example : tests check_53cb005f1437_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第七条（节选）　省人大常委会应当加强备案审查信息化建设，健全备案审查信息平台运行机制，完善在线提出审查建议、电子备案、在线审查等平台功能，拓展信息平台的数据收集和立法服务功能，推进备案审查工作数字化、智能化。
并列五项任务
-/
def check_53cb005f1437_7 : Rule := ⟨"省人大常委会", "加强备案审查信息化建设", "健全备案审查信息平台运行机制", ["完善在线提出审查建议、电子备案、在线审查等平台功能", "拓展信息平台的数据收集和立法服务功能", "推进备案审查工作数字化、智能化"]⟩
theorem rule_53cb005f1437_7 (x : Record) :
    review check_53cb005f1437_7 x = .missing ↔ gap check_53cb005f1437_7 x :=
  missing_iff check_53cb005f1437_7 x
example : tests check_53cb005f1437_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第六条（节选）　各级人民政府及有关机关、团体、企业事业单位、村（居）民委员会应当加强城乡环境综合治理的宣传教育，鼓励和引导公民参与城乡环境综合治理活动。
并列两项任务
-/
def check_6a364033d690_6 : Rule := ⟨"各级人民政府及有关机关、团体、企业事业单位、村（居）民委员会", "加强城乡环境综合治理的宣传教育", "鼓励和引导公民参与城乡环境综合治理活动", []⟩
theorem rule_6a364033d690_6 (x : Record) :
    review check_6a364033d690_6 x = .missing ↔ gap check_6a364033d690_6 x :=
  missing_iff check_6a364033d690_6 x
example : tests check_6a364033d690_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第十八条（节选）　城市供水单位应当指导用水单位和个人对生活、生产、经营等用水，实行分装水表计量。
并列两项任务
-/
def check_30a492a1f802_18 : Rule := ⟨"城市供水单位", "指导用水单位和个人对生活、生产、经营等用水", "实行分装水表计量", []⟩
theorem rule_30a492a1f802_18 (x : Record) :
    review check_30a492a1f802_18 x = .missing ↔ gap check_30a492a1f802_18 x :=
  missing_iff check_30a492a1f802_18 x
example : tests check_30a492a1f802_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十条（节选）　设区的市、县（市）人民政府应当建立健全城市体检评估制度，完善城市体检评估指标体系。
并列两项任务
-/
def check_4f5332f62436_10 : Rule := ⟨"设区的市、县（市）人民政府", "建立健全城市体检评估制度", "完善城市体检评估指标体系", []⟩
theorem rule_4f5332f62436_10 (x : Record) :
    review check_4f5332f62436_10 x = .missing ↔ gap check_4f5332f62436_10 x :=
  missing_iff check_4f5332f62436_10 x
example : tests check_4f5332f62436_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十八条（节选）　设区的市、县级人民政府应当加强对城市内部和周边山体、水体、植被绿化等自然生态景观风貌的规划管控，保护城市山水林田湖草的整体自然格局。
并列两项任务
-/
def check_4f5332f62436_18 : Rule := ⟨"设区的市、县级人民政府", "加强对城市内部和周边山体、水体、植被绿化等自然生态景观风貌的规划管控", "保护城市山水林田湖草的整体自然格局", []⟩
theorem rule_4f5332f62436_18 (x : Record) :
    review check_4f5332f62436_18 x = .missing ↔ gap check_4f5332f62436_18 x :=
  missing_iff check_4f5332f62436_18 x
example : tests check_4f5332f62436_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十六条（节选）　省、设区的市人民政府住房和城乡建设主管部门应当建立城市更新专家委员会，开展城市更新有关活动的评审、论证、咨询等工作。
并列两项任务
-/
def check_4f5332f62436_36 : Rule := ⟨"省、设区的市人民政府住房和城乡建设主管部门", "建立城市更新专家委员会", "开展城市更新有关活动的评审、论证、咨询等工作", []⟩
theorem rule_4f5332f62436_36 (x : Record) :
    review check_4f5332f62436_36 x = .missing ↔ gap check_4f5332f62436_36 x :=
  missing_iff check_4f5332f62436_36 x
example : tests check_4f5332f62436_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当做好信息基础设施建设与保护工作，提高城乡宽带、移动互联网覆盖率和接入能力，引导企业合理布局数据中心。
并列三项任务
-/
def check_353f3def5c6e_19 : Rule := ⟨"设区的市、县（市、区）人民政府", "做好信息基础设施建设与保护工作", "提高城乡宽带、移动互联网覆盖率和接入能力", ["引导企业合理布局数据中心"]⟩
theorem rule_353f3def5c6e_19 (x : Record) :
    review check_353f3def5c6e_19 x = .missing ↔ gap check_353f3def5c6e_19 x :=
  missing_iff check_353f3def5c6e_19 x
example : tests check_353f3def5c6e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十六条（节选）　县（市、区）人民政府教育行政部门和学校应当建立班主任选聘、培训、激励等相关制度，加强班主任队伍建设。
并列两项任务
-/
def check_2a9cad52974b_26 : Rule := ⟨"县（市、区）人民政府教育行政部门和学校", "建立班主任选聘、培训、激励等相关制度", "加强班主任队伍建设", []⟩
theorem rule_2a9cad52974b_26 (x : Record) :
    review check_2a9cad52974b_26 x = .missing ↔ gap check_2a9cad52974b_26 x :=
  missing_iff check_2a9cad52974b_26 x
example : tests check_2a9cad52974b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第十条（节选）　各级国家农业技术推广机构和乡镇人民政府应当加强对村农业技术服务站点指导，培育农民技术人员。
并列两项任务
-/
def check_fee73ff7866d_10 : Rule := ⟨"各级国家农业技术推广机构和乡镇人民政府", "加强对村农业技术服务站点指导", "培育农民技术人员", []⟩
theorem rule_fee73ff7866d_10 (x : Record) :
    review check_fee73ff7866d_10 x = .missing ↔ gap check_fee73ff7866d_10 x :=
  missing_iff check_fee73ff7866d_10 x
example : tests check_fee73ff7866d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第二十六条（节选）　县级以上人民政府农村土地承包主管部门、乡镇人民政府应当完善农村土地承包方案、土地承包经营合同、流转合同等相关文件档案管理制度，加强农村土地承包经营信息化管理。
并列两项任务
-/
def check_75338733373c_26 : Rule := ⟨"县级以上人民政府农村土地承包主管部门、乡镇人民政府", "完善农村土地承包方案、土地承包经营合同、流转合同等相关文件档案管理制度", "加强农村土地承包经营信息化管理", []⟩
theorem rule_75338733373c_26 (x : Record) :
    review check_75338733373c_26 x = .missing ↔ gap check_75338733373c_26 x :=
  missing_iff check_75338733373c_26 x
example : tests check_75338733373c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十一条（节选）　县级以上人民政府及其有关部门、街道办事处、村（居）民委员会应当建立预防和制止家庭暴力综合治理机制，开展婚姻家庭纠纷风险预防、排查化解、依法处理等工作。
并列两项任务
-/
def check_fac3b17b4d69_51 : Rule := ⟨"县级以上人民政府及其有关部门、街道办事处、村（居）民委员会", "建立预防和制止家庭暴力综合治理机制", "开展婚姻家庭纠纷风险预防、排查化解、依法处理等工作", []⟩
theorem rule_fac3b17b4d69_51 (x : Record) :
    review check_fac3b17b4d69_51 x = .missing ↔ gap check_fac3b17b4d69_51 x :=
  missing_iff check_fac3b17b4d69_51 x
example : tests check_fac3b17b4d69_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十九条（节选）　机动车驾驶人行业组织应当加强对个人所有的机动车和个体驾驶人的管理，落实道路交通安全防范责任，并接受公安机关交通管理部门的监督、检查。
并列三项任务
-/
def check_4729a5747ba5_49 : Rule := ⟨"机动车驾驶人行业组织", "加强对个人所有的机动车和个体驾驶人的管理", "落实道路交通安全防范责任", ["并接受公安机关交通管理部门的监督、检查"]⟩
theorem rule_4729a5747ba5_49 (x : Record) :
    review check_4729a5747ba5_49 x = .missing ↔ gap check_4729a5747ba5_49 x :=
  missing_iff check_4729a5747ba5_49 x
example : tests check_4729a5747ba5_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三十七条（节选）　省、设区的市人民政府教育、发展和改革、人力资源和社会保障、工业和信息化等部门应当采取措施，深化产教融合、校企合作，建立和完善高职高专、应用型本科、专业学位研究生教育有效衔接的应用型人才培养体系。
并列三项任务
-/
def check_ebe976809862_37 : Rule := ⟨"省、设区的市人民政府教育、发展和改革、人力资源和社会保障、工业和信息化等部门", "采取措施", "深化产教融合、校企合作", ["建立和完善高职高专、应用型本科、专业学位研究生教育有效衔接的应用型人才培养体系"]⟩
theorem rule_ebe976809862_37 (x : Record) :
    review check_ebe976809862_37 x = .missing ↔ gap check_ebe976809862_37 x :=
  missing_iff check_ebe976809862_37 x
example : tests check_ebe976809862_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三十八条（节选）　省、设区的市人民政府教育、工业和信息化等部门应当推进高等教育信息化建设，促进信息技术与教育教学深度融合，支持高等学校建设智慧校园，建立以现代信息网络技术为支撑的教学、科学研究和管理服务体系。
并列四项任务
-/
def check_ebe976809862_38 : Rule := ⟨"省、设区的市人民政府教育、工业和信息化等部门", "推进高等教育信息化建设", "促进信息技术与教育教学深度融合", ["支持高等学校建设智慧校园", "建立以现代信息网络技术为支撑的教学、科学研究和管理服务体系"]⟩
theorem rule_ebe976809862_38 (x : Record) :
    review check_ebe976809862_38 x = .missing ↔ gap check_ebe976809862_38 x :=
  missing_iff check_ebe976809862_38 x
example : tests check_ebe976809862_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第二十八条（节选）　网信、公安、工业和信息化、通信管理等部门应当依法履行网络安全监督管理责任，落实安全等级保护制度，制定应急预案，保障网络数据安全和用户信息安全。
并列四项任务
-/
def check_2398f0b83a2f_28 : Rule := ⟨"网信、公安、工业和信息化、通信管理等部门", "依法履行网络安全监督管理责任", "落实安全等级保护制度", ["制定应急预案", "保障网络数据安全和用户信息安全"]⟩
theorem rule_2398f0b83a2f_28 (x : Record) :
    review check_2398f0b83a2f_28 x = .missing ↔ gap check_2398f0b83a2f_28 x :=
  missing_iff check_2398f0b83a2f_28 x
example : tests check_2398f0b83a2f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十二条（节选）　建设控制区内县人民政府及其有关部门应当采取措施，加强对古城周边历史人文环境、田园风貌、生态环境和视线通廊等的保护；
并列两项任务
-/
def check_5b7b12dccc7e_22 : Rule := ⟨"建设控制区内县人民政府及其有关部门", "采取措施", "加强对古城周边历史人文环境、田园风貌、生态环境和视线通廊等的保护", []⟩
theorem rule_5b7b12dccc7e_22 (x : Record) :
    review check_5b7b12dccc7e_22 x = .missing ↔ gap check_5b7b12dccc7e_22 x :=
  missing_iff check_5b7b12dccc7e_22 x
example : tests check_5b7b12dccc7e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第八条（节选）　县级以上人民政府应当整合康养产业专项资金，支持康养产业基础设施建设、品牌推广、科技研发和人才培养；
并列两项任务
-/
def check_d7c93ab30446_8 : Rule := ⟨"县级以上人民政府", "整合康养产业专项资金", "支持康养产业基础设施建设、品牌推广、科技研发和人才培养", []⟩
theorem rule_d7c93ab30446_8 (x : Record) :
    review check_d7c93ab30446_8 x = .missing ↔ gap check_d7c93ab30446_8 x :=
  missing_iff check_d7c93ab30446_8 x
example : tests check_d7c93ab30446_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十七条（节选）　村民委员会应当配合住房和城乡建设、地震等有关部门，做好农村住宅的抗震设防工作。
并列两项任务
-/
def check_638e27c35494_27 : Rule := ⟨"村民委员会", "配合住房和城乡建设、地震等有关部门", "做好农村住宅的抗震设防工作", []⟩
theorem rule_638e27c35494_27 (x : Record) :
    review check_638e27c35494_27 x = .missing ↔ gap check_638e27c35494_27 x :=
  missing_iff check_638e27c35494_27 x
example : tests check_638e27c35494_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第二十四条（节选）　县级以上人民政府应当加强数字技术在园区的融合应用，支持园区内企业数字化转型；
并列两项任务
-/
def check_a5742c337488_24 : Rule := ⟨"县级以上人民政府", "加强数字技术在园区的融合应用", "支持园区内企业数字化转型", []⟩
theorem rule_a5742c337488_24 (x : Record) :
    review check_a5742c337488_24 x = .missing ↔ gap check_a5742c337488_24 x :=
  missing_iff check_a5742c337488_24 x
example : tests check_a5742c337488_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第二十九条（节选）　县级以上人民政府应当加强工业互联网建设，推动重点工业企业对内部网络进行改造升级，提升生产各环节网络化水平；
并列三项任务
-/
def check_a5742c337488_29 : Rule := ⟨"县级以上人民政府", "加强工业互联网建设", "推动重点工业企业对内部网络进行改造升级", ["提升生产各环节网络化水平"]⟩
theorem rule_a5742c337488_29 (x : Record) :
    review check_a5742c337488_29 x = .missing ↔ gap check_a5742c337488_29 x :=
  missing_iff check_a5742c337488_29 x
example : tests check_a5742c337488_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第四十四条（节选）　县级以上人民政府应当支持石质、土质、木质、泥质、金属等文物的保护和研究，开展技术攻关；
并列两项任务
-/
def check_b8ccdbd0218a_44 : Rule := ⟨"县级以上人民政府", "支持石质、土质、木质、泥质、金属等文物的保护和研究", "开展技术攻关", []⟩
theorem rule_b8ccdbd0218a_44 (x : Record) :
    review check_b8ccdbd0218a_44 x = .missing ↔ gap check_b8ccdbd0218a_44 x :=
  missing_iff check_b8ccdbd0218a_44 x
example : tests check_b8ccdbd0218a_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第十七条（节选）　设区的市、县（市、区）人民政府应当发挥城市绿地、绿道、特色街区等公共空间的休闲功能，推进建设骑行专线、登山步道、慢行系统、交通驿站、露营基地等旅游休闲设施。
并列两项任务
-/
def check_42fac611b41c_17 : Rule := ⟨"设区的市、县（市、区）人民政府", "发挥城市绿地、绿道、特色街区等公共空间的休闲功能", "推进建设骑行专线、登山步道、慢行系统、交通驿站、露营基地等旅游休闲设施", []⟩
theorem rule_42fac611b41c_17 (x : Record) :
    review check_42fac611b41c_17 x = .missing ↔ gap check_42fac611b41c_17 x :=
  missing_iff check_42fac611b41c_17 x
example : tests check_42fac611b41c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十八条（节选）　大型的商场、超市、医院、图书馆、博物馆、科技馆、游乐场、车站、码头、机场、旅游景区景点等场所运营单位应当设置搜寻走失未成年人的安全警报系统，并定期组织演练。
并列两项任务
-/
def check_cb49d8ffcad8_28 : Rule := ⟨"大型的商场、超市、医院、图书馆、博物馆、科技馆、游乐场、车站、码头、机场、旅游景区景点等场所运营单位", "设置搜寻走失未成年人的安全警报系统", "并定期组织演练", []⟩
theorem rule_cb49d8ffcad8_28 (x : Record) :
    review check_cb49d8ffcad8_28 x = .missing ↔ gap check_cb49d8ffcad8_28 x :=
  missing_iff check_cb49d8ffcad8_28 x
example : tests check_cb49d8ffcad8_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第四十条（节选）　县级以上人民政府教育行政部门应当建立科学的教育评价制度，采取措施督促学校减轻未成年学生过重的学习负担；
并列两项任务
-/
def check_cb49d8ffcad8_40 : Rule := ⟨"县级以上人民政府教育行政部门", "建立科学的教育评价制度", "采取措施督促学校减轻未成年学生过重的学习负担", []⟩
theorem rule_cb49d8ffcad8_40 (x : Record) :
    review check_cb49d8ffcad8_40 x = .missing ↔ gap check_cb49d8ffcad8_40 x :=
  missing_iff check_cb49d8ffcad8_40 x
example : tests check_cb49d8ffcad8_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十八条（节选）　县级以上人民政府教育、民政等部门及有关人民团体应当鼓励和支持特殊教育学校、儿童福利机构、残疾儿童康复机构开展学前教育、特殊教育，鼓励和支持社会力量为残疾未成年人提供教育服务。
并列两项任务
-/
def check_cb49d8ffcad8_58 : Rule := ⟨"县级以上人民政府教育、民政等部门及有关人民团体", "鼓励和支持特殊教育学校、儿童福利机构、残疾儿童康复机构开展学前教育、特殊教育", "鼓励和支持社会力量为残疾未成年人提供教育服务", []⟩
theorem rule_cb49d8ffcad8_58 (x : Record) :
    review check_cb49d8ffcad8_58 x = .missing ↔ gap check_cb49d8ffcad8_58 x :=
  missing_iff check_cb49d8ffcad8_58 x
example : tests check_cb49d8ffcad8_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十八条（节选）　县级以上机关事务管理部门应当制定本级机关办公用房使用管理规划，推进集中办公。
并列两项任务
-/
def check_4f43aa8b1966_18 : Rule := ⟨"县级以上机关事务管理部门", "制定本级机关办公用房使用管理规划", "推进集中办公", []⟩
theorem rule_4f43aa8b1966_18 (x : Record) :
    review check_4f43aa8b1966_18 x = .missing ↔ gap check_4f43aa8b1966_18 x :=
  missing_iff check_4f43aa8b1966_18 x
example : tests check_4f43aa8b1966_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十一条（节选）　省、设区的市人民政府标准化行政主管部门应当汇总研究立项申请，编制地方标准制定项目计划，明确项目名称、提出立项申请的行政主管部门、起草单位以及完成时限等。
并列三项任务
-/
def check_53ed42c2849c_11 : Rule := ⟨"省、设区的市人民政府标准化行政主管部门", "汇总研究立项申请", "编制地方标准制定项目计划", ["明确项目名称、提出立项申请的行政主管部门、起草单位以及完成时限等"]⟩
theorem rule_53ed42c2849c_11 (x : Record) :
    review check_53ed42c2849c_11 x = .missing ↔ gap check_53ed42c2849c_11 x :=
  missing_iff check_53ed42c2849c_11 x
example : tests check_53ed42c2849c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第五条（节选）　行业组织应当加强行业自律和信用体系建设，制定行业标准，规范开展档案服务。
并列三项任务
-/
def check_41982529919a_5 : Rule := ⟨"行业组织", "加强行业自律和信用体系建设", "制定行业标准", ["规范开展档案服务"]⟩
theorem rule_41982529919a_5 (x : Record) :
    review check_41982529919a_5 x = .missing ↔ gap check_41982529919a_5 x :=
  missing_iff check_41982529919a_5 x
example : tests check_41982529919a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立本单位档案、文秘、信息技术、安全保密等部门工作协同机制，健全档案信息化管理制度，完善档案信息化基础设施和条件。
并列三项任务
-/
def check_41982529919a_26 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立本单位档案、文秘、信息技术、安全保密等部门工作协同机制", "健全档案信息化管理制度", ["完善档案信息化基础设施和条件"]⟩
theorem rule_41982529919a_26 (x : Record) :
    review check_41982529919a_26 x = .missing ↔ gap check_41982529919a_26 x :=
  missing_iff check_41982529919a_26 x
example : tests check_41982529919a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第十条（节选）　残疾人的监护人必须履行监护职责，维护残疾人的合法权益。
并列两项任务
-/
def check_1f7b732711b3_10 : Rule := ⟨"残疾人的监护人", "履行监护职责", "维护残疾人的合法权益", []⟩
theorem rule_1f7b732711b3_10 (x : Record) :
    review check_1f7b732711b3_10 x = .missing ↔ gap check_1f7b732711b3_10 x :=
  missing_iff check_1f7b732711b3_10 x
example : tests check_1f7b732711b3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第二十九条（节选）　县级以上人民政府农业农村部门、其他有关部门及乡（镇）人民政府应当采取措施，指导农业生产者科学、合理地使用化肥和农药；
并列两项任务
-/
def check_13905b1b4cad_29 : Rule := ⟨"县级以上人民政府农业农村部门、其他有关部门及乡（镇）人民政府", "采取措施", "指导农业生产者科学、合理地使用化肥和农药", []⟩
theorem rule_13905b1b4cad_29 (x : Record) :
    review check_13905b1b4cad_29 x = .missing ↔ gap check_13905b1b4cad_29 x :=
  missing_iff check_13905b1b4cad_29 x
example : tests check_13905b1b4cad_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十五条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府应当组织编制本行政区域的城市污水处理设施建设规划，建设城市污水集中处理设施。
并列两项任务
-/
def check_e47aae4d68ce_15 : Rule := ⟨"省人民政府和流域内设区的市、县（市、区）人民政府", "组织编制本行政区域的城市污水处理设施建设规划", "建设城市污水集中处理设施", []⟩
theorem rule_e47aae4d68ce_15 (x : Record) :
    review check_e47aae4d68ce_15 x = .missing ↔ gap check_e47aae4d68ce_15 x :=
  missing_iff check_e47aae4d68ce_15 x
example : tests check_e47aae4d68ce_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十七条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府应当设立供水补贴和水环境保护专项资金，建立流域供水和水环境保护资金保障体系。
并列两项任务
-/
def check_e47aae4d68ce_17 : Rule := ⟨"省人民政府和流域内设区的市、县（市、区）人民政府", "设立供水补贴和水环境保护专项资金", "建立流域供水和水环境保护资金保障体系", []⟩
theorem rule_e47aae4d68ce_17 (x : Record) :
    review check_e47aae4d68ce_17 x = .missing ↔ gap check_e47aae4d68ce_17 x :=
  missing_iff check_e47aae4d68ce_17 x
example : tests check_e47aae4d68ce_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十五条（节选）　县级以上人民政府应当鼓励企业使用新材料、新工艺、新技术，改造和提升传统产业，开展废弃物处理与再生资源综合利用，发展循环经济；
并列四项任务
-/
def check_900383ee45fc_15 : Rule := ⟨"县级以上人民政府", "鼓励企业使用新材料、新工艺、新技术", "改造和提升传统产业", ["开展废弃物处理与再生资源综合利用", "发展循环经济"]⟩
theorem rule_900383ee45fc_15 (x : Record) :
    review check_900383ee45fc_15 x = .missing ↔ gap check_900383ee45fc_15 x :=
  missing_iff check_900383ee45fc_15 x
example : tests check_900383ee45fc_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十八条（节选）　应急管理部门、消防救援机构应当加强消防法律、法规的宣传教育，督促、指导、协助有关单位做好消防宣传教育工作。
并列两项任务
-/
def check_926a84e4ae54_38 : Rule := ⟨"应急管理部门、消防救援机构", "加强消防法律、法规的宣传教育", "督促、指导、协助有关单位做好消防宣传教育工作", []⟩
theorem rule_926a84e4ae54_38 (x : Record) :
    review check_926a84e4ae54_38 x = .missing ↔ gap check_926a84e4ae54_38 x :=
  missing_iff check_926a84e4ae54_38 x
example : tests check_926a84e4ae54_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十九条（节选）　村民委员会、居民委员会应当协助人民政府以及有关部门开展群众性消防安全宣传教育工作，普及家庭防火知识；
并列两项任务
-/
def check_926a84e4ae54_39 : Rule := ⟨"村民委员会、居民委员会", "协助人民政府以及有关部门开展群众性消防安全宣传教育工作", "普及家庭防火知识", []⟩
theorem rule_926a84e4ae54_39 (x : Record) :
    review check_926a84e4ae54_39 x = .missing ↔ gap check_926a84e4ae54_39 x :=
  missing_iff check_926a84e4ae54_39 x
example : tests check_926a84e4ae54_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第六十条（节选）　省人民政府物业管理主管部门应当建立健全物业服务等级标准，完善物业服务质量星级评价体系，提高物业服务满意度；
并列三项任务
-/
def check_17b1f4937134_60 : Rule := ⟨"省人民政府物业管理主管部门", "建立健全物业服务等级标准", "完善物业服务质量星级评价体系", ["提高物业服务满意度"]⟩
theorem rule_17b1f4937134_60 (x : Record) :
    review check_17b1f4937134_60 x = .missing ↔ gap check_17b1f4937134_60 x :=
  missing_iff check_17b1f4937134_60 x
example : tests check_17b1f4937134_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第十四条（节选）　实施联合防治的人民政府应当建立相关生态环境信息实时共享机制，制定共同实施的生态环境保护计划和措施，开展联合检查和执法活动，处理重大生态环境问题。
并列四项任务
-/
def check_56943767deaf_14 : Rule := ⟨"实施联合防治的人民政府", "建立相关生态环境信息实时共享机制", "制定共同实施的生态环境保护计划和措施", ["开展联合检查和执法活动", "处理重大生态环境问题"]⟩
theorem rule_56943767deaf_14 (x : Record) :
    review check_56943767deaf_14 x = .missing ↔ gap check_56943767deaf_14 x :=
  missing_iff check_56943767deaf_14 x
example : tests check_56943767deaf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第十八条（节选）　省、设区的市人民政府生态环境主管部门所属生态环境监测机构应当组织开展生态环境质量监测、污染源执法监测、应急监测，组织实施生态环境质量预报，开展生态环境监测科学技术研究。
并列三项任务
-/
def check_56943767deaf_18 : Rule := ⟨"省、设区的市人民政府生态环境主管部门所属生态环境监测机构", "组织开展生态环境质量监测、污染源执法监测、应急监测", "组织实施生态环境质量预报", ["开展生态环境监测科学技术研究"]⟩
theorem rule_56943767deaf_18 (x : Record) :
    review check_56943767deaf_18 x = .missing ↔ gap check_56943767deaf_18 x :=
  missing_iff check_56943767deaf_18 x
example : tests check_56943767deaf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第六十三条（节选）　省、设区的市人民政府及其有关部门应当加强应对气候变化工作，建立健全工作推进机制，加强重点领域、重点行业温室气体排放控制。
并列三项任务
-/
def check_56943767deaf_63 : Rule := ⟨"省、设区的市人民政府及其有关部门", "加强应对气候变化工作", "建立健全工作推进机制", ["加强重点领域、重点行业温室气体排放控制"]⟩
theorem rule_56943767deaf_63 (x : Record) :
    review check_56943767deaf_63 x = .missing ↔ gap check_56943767deaf_63 x :=
  missing_iff check_56943767deaf_63 x
example : tests check_56943767deaf_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第六十四条（节选）　省、设区的市人民政府及其有关部门应当推进新型能源体系建设，加强煤炭清洁高效利用，加大非常规天然气开发力度，促进太阳能、风能、生物质能、氢能、地热能、合成燃料等绿色清洁能源发展和利用规模。
并列四项任务
-/
def check_56943767deaf_64 : Rule := ⟨"省、设区的市人民政府及其有关部门", "推进新型能源体系建设", "加强煤炭清洁高效利用", ["加大非常规天然气开发力度", "促进太阳能、风能、生物质能、氢能、地热能、合成燃料等绿色清洁能源发展和利用规模"]⟩
theorem rule_56943767deaf_64 (x : Record) :
    review check_56943767deaf_64 x = .missing ↔ gap check_56943767deaf_64 x :=
  missing_iff check_56943767deaf_64 x
example : tests check_56943767deaf_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三条（节选）　县级以上人民政府应当加强本行政区域内电力设施保护工作的领导，协调解决电力设施保护的重大问题；
并列两项任务
-/
def check_4992678c1e0e_3 : Rule := ⟨"县级以上人民政府", "加强本行政区域内电力设施保护工作的领导", "协调解决电力设施保护的重大问题", []⟩
theorem rule_4992678c1e0e_3 (x : Record) :
    review check_4992678c1e0e_3 x = .missing ↔ gap check_4992678c1e0e_3 x :=
  missing_iff check_4992678c1e0e_3 x
example : tests check_4992678c1e0e_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第四十三条（节选）　县级以上人民政府应当加强禁毒队伍建设，保障禁毒工作需要；
并列两项任务
-/
def check_71629d58bdc4_43 : Rule := ⟨"县级以上人民政府", "加强禁毒队伍建设", "保障禁毒工作需要", []⟩
theorem rule_71629d58bdc4_43 (x : Record) :
    review check_71629d58bdc4_43 x = .missing ↔ gap check_71629d58bdc4_43 x :=
  missing_iff check_71629d58bdc4_43 x
example : tests check_71629d58bdc4_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第二十一条（节选）　省、设区的市人民政府应当建立技术交易市场，加强技术经理人队伍建设，开展技术转移转化人才专业技术资格评聘和职业能力评定工作，建立市场化薪酬和用人机制。
并列四项任务
-/
def check_ffcac9ec235b_21 : Rule := ⟨"省、设区的市人民政府", "建立技术交易市场", "加强技术经理人队伍建设", ["开展技术转移转化人才专业技术资格评聘和职业能力评定工作", "建立市场化薪酬和用人机制"]⟩
theorem rule_ffcac9ec235b_21 (x : Record) :
    review check_ffcac9ec235b_21 x = .missing ↔ gap check_ffcac9ec235b_21 x :=
  missing_iff check_ffcac9ec235b_21 x
example : tests check_ffcac9ec235b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第六条（节选）　各级人民政府及有关部门应当鼓励节约粮食，推广节粮减损的新技术、新装备；
并列两项任务
-/
def check_1921ee1cca1e_6 : Rule := ⟨"各级人民政府及有关部门", "鼓励节约粮食", "推广节粮减损的新技术、新装备", []⟩
theorem rule_1921ee1cca1e_6 (x : Record) :
    review check_1921ee1cca1e_6 x = .missing ↔ gap check_1921ee1cca1e_6 x :=
  missing_iff check_1921ee1cca1e_6 x
example : tests check_1921ee1cca1e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十九条（节选）　省人民政府文物、退役军人事务行政主管部门应当组织制定全省红色文化遗址日常保养、维护办法，指导红色文化遗址的日常保养、维护工作。
并列两项任务
-/
def check_22c37e5f6dd7_19 : Rule := ⟨"省人民政府文物、退役军人事务行政主管部门", "组织制定全省红色文化遗址日常保养、维护办法", "指导红色文化遗址的日常保养、维护工作", []⟩
theorem rule_22c37e5f6dd7_19 (x : Record) :
    review check_22c37e5f6dd7_19 x = .missing ↔ gap check_22c37e5f6dd7_19 x :=
  missing_iff check_22c37e5f6dd7_19 x
example : tests check_22c37e5f6dd7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第七条（节选）　省人民政府应当制定果品出口平台建设规划，并组织实施；
并列两项任务
-/
def check_9ec36233b1da_7 : Rule := ⟨"省人民政府", "制定果品出口平台建设规划", "并组织实施", []⟩
theorem rule_9ec36233b1da_7 (x : Record) :
    review check_9ec36233b1da_7 x = .missing ↔ gap check_9ec36233b1da_7 x :=
  missing_iff check_9ec36233b1da_7 x
example : tests check_9ec36233b1da_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第七条（节选）　各级人民政府及有关部门、学校应当加强节能宣传教育，普及节能科学知识，倡导节能环保的生产方式和生活方式。
并列三项任务
-/
def check_97994a3462b1_7 : Rule := ⟨"各级人民政府及有关部门、学校", "加强节能宣传教育", "普及节能科学知识", ["倡导节能环保的生产方式和生活方式"]⟩
theorem rule_97994a3462b1_7 (x : Record) :
    review check_97994a3462b1_7 x = .missing ↔ gap check_97994a3462b1_7 x :=
  missing_iff check_97994a3462b1_7 x
example : tests check_97994a3462b1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十五条（节选）　计算机信息系统运营、使用单位应当设立信息系统安全保护组织，建立健全安全管理制度，制定信息系统安全事件应急预案。
并列三项任务
-/
def check_8412fa87a1a9_15 : Rule := ⟨"计算机信息系统运营、使用单位", "设立信息系统安全保护组织", "建立健全安全管理制度", ["制定信息系统安全事件应急预案"]⟩
theorem rule_8412fa87a1a9_15 (x : Record) :
    review check_8412fa87a1a9_15 x = .missing ↔ gap check_8412fa87a1a9_15 x :=
  missing_iff check_8412fa87a1a9_15 x
example : tests check_8412fa87a1a9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十八条（节选）　主办单位应当制定安全预案，采取必要的措施。
并列两项任务
-/
def check_3b799e172a21_28 : Rule := ⟨"主办单位", "制定安全预案", "采取必要的措施", []⟩
theorem rule_3b799e172a21_28 (x : Record) :
    review check_3b799e172a21_28 x = .missing ↔ gap check_3b799e172a21_28 x :=
  missing_iff check_3b799e172a21_28 x
example : tests check_3b799e172a21_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第十四条（节选）　高速公路养护作业单位应当建立质量、安全责任制，确定工程的项目经理、技术负责人、施工和安全管理负责人。
并列两项任务
-/
def check_bc3d1024eb4a_14 : Rule := ⟨"高速公路养护作业单位", "建立质量、安全责任制", "确定工程的项目经理、技术负责人、施工和安全管理负责人", []⟩
theorem rule_bc3d1024eb4a_14 (x : Record) :
    review check_bc3d1024eb4a_14 x = .missing ↔ gap check_bc3d1024eb4a_14 x :=
  missing_iff check_bc3d1024eb4a_14 x
example : tests check_bc3d1024eb4a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第四十三条（节选）　省人民政府发展改革、农业农村、生态环境、水行政等有关部门应当加强农业面源污染治理，制定农村生活污水、畜禽养殖粪污、农田残留地膜等资源化利用技术规程和管理规范，推进农业废弃物综合利用和无害化处理。
并列三项任务
-/
def check_e0ce3311300c_43 : Rule := ⟨"省人民政府发展改革、农业农村、生态环境、水行政等有关部门", "加强农业面源污染治理", "制定农村生活污水、畜禽养殖粪污、农田残留地膜等资源化利用技术规程和管理规范", ["推进农业废弃物综合利用和无害化处理"]⟩
theorem rule_e0ce3311300c_43 (x : Record) :
    review check_e0ce3311300c_43 x = .missing ↔ gap check_e0ce3311300c_43 x :=
  missing_iff check_e0ce3311300c_43 x
example : tests check_e0ce3311300c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第五十五条（节选）　县（市、区）人民政府应当推进以县城为重要载体的新型城镇化建设，开展公共基础设施、公共服务能力提升工程。
并列两项任务
-/
def check_e0ce3311300c_55 : Rule := ⟨"县（市、区）人民政府", "推进以县城为重要载体的新型城镇化建设", "开展公共基础设施、公共服务能力提升工程", []⟩
theorem rule_e0ce3311300c_55 (x : Record) :
    review check_e0ce3311300c_55 x = .missing ↔ gap check_e0ce3311300c_55 x :=
  missing_iff check_e0ce3311300c_55 x
example : tests check_e0ce3311300c_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
