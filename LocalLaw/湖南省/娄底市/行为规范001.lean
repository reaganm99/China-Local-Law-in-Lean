import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，注重提高立法质量。 -/
def norm_c7b1e84ae1de_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，注重提高立法质量", .require⟩
theorem cases_c7b1e84ae1de_6 : Cases norm_c7b1e84ae1de_6 .aligned .opposed := obligation _ _

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
-/
/- 原文节选　第三条　娄底市人民政府应当加强对仙女寨区域规划、建设、保护和管理工作的领导。 -/
def norm_4f09f67f024d_3 : Norm := ⟨"娄底市人民政府", "加强对仙女寨区域规划、建设、保护和管理工作的领导", .require⟩
theorem cases_4f09f67f024d_3 : Cases norm_4f09f67f024d_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　娄底市人民政府自然资源和规划部门应当会同娄星区人民政府、仙女寨区域管理机构编制仙女寨区域总体规划和详细规划。 -/
def norm_4f09f67f024d_9 : Norm := ⟨"娄底市人民政府自然资源和规划部门", "会同娄星区人民政府、仙女寨区域管理机构编制仙女寨区域总体规划和详细规划", .require⟩
theorem cases_4f09f67f024d_9 : Cases norm_4f09f67f024d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　仙女寨区域管理机构和有关部门应当做好植树绿化、封山育林、护林防火和森林病虫害防治等工作，保持仙女寨区域良好的生态环境。 -/
def norm_4f09f67f024d_14 : Norm := ⟨"仙女寨区域管理机构和有关部门", "做好植树绿化、封山育林、护林防火和森林病虫害防治等工作，保持仙女寨区域良好的生态环境", .require⟩
theorem cases_4f09f67f024d_14 : Cases norm_4f09f67f024d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　仙女寨区域内的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，达标排放油烟。 -/
def norm_4f09f67f024d_16 : Norm := ⟨"仙女寨区域内的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，达标排放油烟", .require⟩
theorem cases_4f09f67f024d_16 : Cases norm_4f09f67f024d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　仙女寨区域管理机构应当协助宗教事务部门对仙女寨区域内的宗教活动场所加强监督检查。 -/
def norm_4f09f67f024d_18 : Norm := ⟨"仙女寨区域管理机构", "协助宗教事务部门对仙女寨区域内的宗教活动场所加强监督检查", .require⟩
theorem cases_4f09f67f024d_18 : Cases norm_4f09f67f024d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　仙女寨区域管理机构应当协助市场监督管理等部门对仙女寨区域内的经营活动加强监督管理，规范经营行为。 -/
def norm_4f09f67f024d_23 : Norm := ⟨"仙女寨区域管理机构", "协助市场监督管理等部门对仙女寨区域内的经营活动加强监督管理，规范经营行为", .require⟩
theorem cases_4f09f67f024d_23 : Cases norm_4f09f67f024d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　仙女寨区域管理机构应当会同有关乡镇人民政府、街道办事处对生产生活垃圾加强管理，实行垃圾分类投放、分类收运、分类处理。 -/
def norm_4f09f67f024d_24 : Norm := ⟨"仙女寨区域管理机构", "会同有关乡镇人民政府、街道办事处对生产生活垃圾加强管理，实行垃圾分类投放、分类收运、分类处理", .require⟩
theorem cases_4f09f67f024d_24 : Cases norm_4f09f67f024d_24 .aligned .opposed := obligation _ _

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
-/
/- 原文节选　第十八条　乡（镇）人民政府应当公开村民申请建设住房的条件、资料目录、受理机关、审批机关、审批程序、审批时限等信息，并及时公布审批结果。 -/
def norm_a48e59a5e5f7_18 : Norm := ⟨"乡（镇）人民政府", "公开村民申请建设住房的条件、资料目录、受理机关、审批机关、审批程序、审批时限等信息，并及时公布审批结果", .require⟩
theorem cases_a48e59a5e5f7_18 : Cases norm_a48e59a5e5f7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　村民应当选择建筑技能培训合格的农村建筑工匠或者具有资质的建筑施工企业施工，并签订书面施工合同。 -/
def norm_a48e59a5e5f7_21 : Norm := ⟨"村民", "选择建筑技能培训合格的农村建筑工匠或者具有资质的建筑施工企业施工，并签订书面施工合同", .require⟩
theorem cases_a48e59a5e5f7_21 : Cases norm_a48e59a5e5f7_21 .aligned .opposed := obligation _ _

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
-/
/- 原文节选　第四条　娄底市人民政府应当加强对森林公园工作的领导。 -/
def norm_61a10b6a14ea_4 : Norm := ⟨"娄底市人民政府", "加强对森林公园工作的领导", .require⟩
theorem cases_61a10b6a14ea_4 : Cases norm_61a10b6a14ea_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　森林公园生态保育区和核心景观区内的居民应当搬迁。 -/
def norm_61a10b6a14ea_15 : Norm := ⟨"森林公园生态保育区和核心景观区内的居民", "搬迁", .require⟩
theorem cases_61a10b6a14ea_15 : Cases norm_61a10b6a14ea_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　森林公园管理机构应当协助民族宗教部门对森林公园内的宗教活动场所加强监督检查。 -/
def norm_61a10b6a14ea_25 : Norm := ⟨"森林公园管理机构", "协助民族宗教部门对森林公园内的宗教活动场所加强监督检查", .require⟩
theorem cases_61a10b6a14ea_25 : Cases norm_61a10b6a14ea_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　森林公园管理机构应当会同市场监督管理部门对森林公园内的商业经营场所进行统一规划和管理，依法监督管理经营活动，规范经营行为。 -/
def norm_61a10b6a14ea_28 : Norm := ⟨"森林公园管理机构", "会同市场监督管理部门对森林公园内的商业经营场所进行统一规划和管理，依法监督管理经营活动，规范经营行为", .require⟩
theorem cases_61a10b6a14ea_28 : Cases norm_61a10b6a14ea_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　森林公园管理机构应当加强对森林公园内生产生活垃圾的管理，实行分类投放、分类收集、分类运输、分类处理。 -/
def norm_61a10b6a14ea_29 : Norm := ⟨"森林公园管理机构", "加强对森林公园内生产生活垃圾的管理，实行分类投放、分类收集、分类运输、分类处理", .require⟩
theorem cases_61a10b6a14ea_29 : Cases norm_61a10b6a14ea_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　森林公园管理机构应当引导森林公园内及其周边居民利用森林公园的气候条件和生态资源，发展生态农林产业。 -/
def norm_61a10b6a14ea_31 : Norm := ⟨"森林公园管理机构", "引导森林公园内及其周边居民利用森林公园的气候条件和生态资源，发展生态农林产业", .require⟩
theorem cases_61a10b6a14ea_31 : Cases norm_61a10b6a14ea_31 .aligned .opposed := obligation _ _

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
-/
/- 原文节选　第五条　孙水河流域县级以上人民政府应当建立生态补偿机制，对因保护、修复和改善孙水河生态环境系统受到直接利益损失的单位和个人给予补偿。 -/
def norm_eda45f650239_5 : Norm := ⟨"孙水河流域县级以上人民政府", "建立生态补偿机制，对因保护、修复和改善孙水河生态环境系统受到直接利益损失的单位和个人给予补偿", .require⟩
theorem cases_eda45f650239_5 : Cases norm_eda45f650239_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　孙水河流域县级以上人民政府应当对在孙水河保护工作中做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_eda45f650239_7 : Norm := ⟨"孙水河流域县级以上人民政府", "对在孙水河保护工作中做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_eda45f650239_7 : Cases norm_eda45f650239_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　孙水河流域县级以上人民政府应当定期向同级人民代表大会常务委员会报告孙水河保护情况。 -/
def norm_eda45f650239_8 : Norm := ⟨"孙水河流域县级以上人民政府", "定期向同级人民代表大会常务委员会报告孙水河保护情况", .require⟩
theorem cases_eda45f650239_8 : Cases norm_eda45f650239_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　孙水河流域县级以上人民政府应当建立孙水河保护的部门联动和执法协作机制。 -/
def norm_eda45f650239_13 : Norm := ⟨"孙水河流域县级以上人民政府", "建立孙水河保护的部门联动和执法协作机制", .require⟩
theorem cases_eda45f650239_13 : Cases norm_eda45f650239_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　孙水河流域县级人民政府应当建立巡查制度，及时发现和处理妨害孙水河保护的行为。 -/
def norm_eda45f650239_14 : Norm := ⟨"孙水河流域县级人民政府", "建立巡查制度，及时发现和处理妨害孙水河保护的行为", .require⟩
theorem cases_eda45f650239_14 : Cases norm_eda45f650239_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　孙水河流域县级以上人民政府及其有关主管部门应当组织开展有关法律法规和环境保护知识的宣传普及工作，营造孙水河保护的良好社会环境。 -/
def norm_eda45f650239_15 : Norm := ⟨"孙水河流域县级以上人民政府及其有关主管部门", "组织开展有关法律法规和环境保护知识的宣传普及工作，营造孙水河保护的良好社会环境", .require⟩
theorem cases_eda45f650239_15 : Cases norm_eda45f650239_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　孙水河流域县级以上人民政府应当设立孙水河保护专项资金，纳入同级财政预算。 -/
def norm_eda45f650239_16 : Norm := ⟨"孙水河流域县级以上人民政府", "设立孙水河保护专项资金，纳入同级财政预算", .require⟩
theorem cases_eda45f650239_16 : Cases norm_eda45f650239_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　孙水河流域县级以上人民政府应当统筹安排城镇污水集中处理设施及其配套管网的建设，提高本行政区域城镇污水的收集率和处理率。 -/
def norm_eda45f650239_18 : Norm := ⟨"孙水河流域县级以上人民政府", "统筹安排城镇污水集中处理设施及其配套管网的建设，提高本行政区域城镇污水的收集率和处理率", .require⟩
theorem cases_eda45f650239_18 : Cases norm_eda45f650239_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　孙水河流域县级以上人民政府应当加强应急水源和备用水源建设，制定孙水河流域供水安全应急预案。 -/
def norm_eda45f650239_25 : Norm := ⟨"孙水河流域县级以上人民政府", "加强应急水源和备用水源建设，制定孙水河流域供水安全应急预案", .require⟩
theorem cases_eda45f650239_25 : Cases norm_eda45f650239_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　孙水河流域县级以上人民政府应当组织水行政、自然资源等主管部门依法划定孙水河流域河道管理范围。 -/
def norm_eda45f650239_27 : Norm := ⟨"孙水河流域县级以上人民政府", "组织水行政、自然资源等主管部门依法划定孙水河流域河道管理范围", .require⟩
theorem cases_eda45f650239_27 : Cases norm_eda45f650239_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　孙水河流域县级以上人民政府应当组织生态环境、水行政、自然资源等主管部门提出孙水河流域饮用水水源保护区划定方案，报省人民政府批准。 -/
def norm_eda45f650239_29 : Norm := ⟨"孙水河流域县级以上人民政府", "组织生态环境、水行政、自然资源等主管部门提出孙水河流域饮用水水源保护区划定方案，报省人民政府批准", .require⟩
theorem cases_eda45f650239_29 : Cases norm_eda45f650239_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当组织水行政主管部门和其他有关主管部门编制孙水河岸线利用规划。 -/
def norm_eda45f650239_33 : Norm := ⟨"市人民政府", "组织水行政主管部门和其他有关主管部门编制孙水河岸线利用规划", .require⟩
theorem cases_eda45f650239_33 : Cases norm_eda45f650239_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　孙水河流域县级人民政府应当组织孙水河流域乡镇人民政府、街道办事处以及白马水库管理机构做好本辖区内河道、水库的保洁工作。 -/
def norm_eda45f650239_35 : Norm := ⟨"孙水河流域县级人民政府", "组织孙水河流域乡镇人民政府、街道办事处以及白马水库管理机构做好本辖区内河道、水库的保洁工作", .require⟩
theorem cases_eda45f650239_35 : Cases norm_eda45f650239_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　孙水河流域县级以上人民政府应当加强孙水河流域水土保持综合治理，统筹协调辖区内河道清淤疏浚工作。 -/
def norm_eda45f650239_36 : Norm := ⟨"孙水河流域县级以上人民政府", "加强孙水河流域水土保持综合治理，统筹协调辖区内河道清淤疏浚工作", .require⟩
theorem cases_eda45f650239_36 : Cases norm_eda45f650239_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　孙水河流域县级以上人民政府应当加强孙水河流域湿地保护和生态公益林建设。 -/
def norm_eda45f650239_37 : Norm := ⟨"孙水河流域县级以上人民政府", "加强孙水河流域湿地保护和生态公益林建设", .require⟩
theorem cases_eda45f650239_37 : Cases norm_eda45f650239_37 .aligned .opposed := obligation _ _

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
-/
/- 原文节选　第二十条　各级各类学校应当将文明行为培养纳入教育教学，制定校园文明行为规范，引导学生养成文明行为习惯。 -/
def norm_b0d5e4261d63_20 : Norm := ⟨"各级各类学校", "将文明行为培养纳入教育教学，制定校园文明行为规范，引导学生养成文明行为习惯", .require⟩
theorem cases_b0d5e4261d63_20 : Cases norm_b0d5e4261d63_20 .aligned .opposed := obligation _ _

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
-/
/- 原文节选　第三条　自然资源和规划部门应当会同城市管理、公安机关交通管理、住房和城乡建设、交通运输等部门，根据国土空间规划和城市综合交通体系规划，依法编制机动车停车设施专项规划，报本级人民政府批准后纳入控制性详细规划，并监督实施。 -/
def norm_a03aa7bff4ff_3 : Norm := ⟨"自然资源和规划部门", "会同城市管理、公安机关交通管理、住房和城乡建设、交通运输等部门，根据国土空间规划和城市综合交通体系规划，依法编制机动车停车设施专项规划，报本级人民政府批准后纳入控制性详细规划，并监督实施", .require⟩
theorem cases_a03aa7bff4ff_3 : Cases norm_a03aa7bff4ff_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公安机关交通管理部门应当在车站、学校、幼儿园、医院、商场及其他客流集中的公共场所周边道路设置乘客上下临时停靠的专用车位，并明示停靠时长。 -/
def norm_a03aa7bff4ff_7 : Norm := ⟨"公安机关交通管理部门", "在车站、学校、幼儿园、医院、商场及其他客流集中的公共场所周边道路设置乘客上下临时停靠的专用车位，并明示停靠时长", .require⟩
theorem cases_a03aa7bff4ff_7 : Cases norm_a03aa7bff4ff_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市管理部门应当组织建设城市智慧停车公共服务信息系统，实现停车数据采集、车辆号牌智能识别、停车引导等功能，对停车设施实行动态管理，为公众提供停车信息服务，与相关部门共享管理信息。 -/
def norm_a03aa7bff4ff_8 : Norm := ⟨"城市管理部门", "组织建设城市智慧停车公共服务信息系统，实现停车数据采集、车辆号牌智能识别、停车引导等功能，对停车设施实行动态管理，为公众提供停车信息服务，与相关部门共享管理信息", .require⟩
theorem cases_a03aa7bff4ff_8 : Cases norm_a03aa7bff4ff_8 .aligned .opposed := obligation _ _

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
-/
/- 原文节选　第四条　娄底市人民政府应当加强对湄江风景名胜区保护和管理工作的领导。 -/
def norm_b65071f4cc50_4 : Norm := ⟨"娄底市人民政府", "加强对湄江风景名胜区保护和管理工作的领导", .require⟩
theorem cases_b65071f4cc50_4 : Cases norm_b65071f4cc50_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　湄江风景名胜区所在地乡镇人民政府应当支持湄江风景名胜区的建设、保护和管理工作，引导、支持村民因地制宜发展生态农业、生态林业和旅游服务业，推进乡村振兴。 -/
def norm_b65071f4cc50_7 : Norm := ⟨"湄江风景名胜区所在地乡镇人民政府", "支持湄江风景名胜区的建设、保护和管理工作，引导、支持村民因地制宜发展生态农业、生态林业和旅游服务业，推进乡村振兴", .require⟩
theorem cases_b65071f4cc50_7 : Cases norm_b65071f4cc50_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　湄江风景名胜区管理机构应当将批准后的湄江风景名胜区总体规划和详细规划向社会公布，并按照规划设立界碑、界桩，标明各级保护区和外围保护地带的范围。 -/
def norm_b65071f4cc50_11 : Norm := ⟨"湄江风景名胜区管理机构", "将批准后的湄江风景名胜区总体规划和详细规划向社会公布，并按照规划设立界碑、界桩，标明各级保护区和外围保护地带的范围", .require⟩
theorem cases_b65071f4cc50_11 : Cases norm_b65071f4cc50_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　湄江风景名胜区管理机构和有关主管部门应当做好植树绿化、封山育林、护林防火和森林病虫害防治等工作，保持湄江风景名胜区良好的生态环境。 -/
def norm_b65071f4cc50_21 : Norm := ⟨"湄江风景名胜区管理机构和有关主管部门", "做好植树绿化、封山育林、护林防火和森林病虫害防治等工作，保持湄江风景名胜区良好的生态环境", .require⟩
theorem cases_b65071f4cc50_21 : Cases norm_b65071f4cc50_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　湄江风景名胜区管理机构和湿地保护主管部门应当按照各自职责，做好湄峰湖湿地等重要湿地资源的调查、监测和评估，加强保护管理。 -/
def norm_b65071f4cc50_22 : Norm := ⟨"湄江风景名胜区管理机构和湿地保护主管部门", "按照各自职责，做好湄峰湖湿地等重要湿地资源的调查、监测和评估，加强保护管理", .require⟩
theorem cases_b65071f4cc50_22 : Cases norm_b65071f4cc50_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　湄江风景名胜区管理机构应当会同有关主管部门组织开展生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，加强对外来有害物种的防治，维护湄江风景名胜区区域生态系统的完整性和稳定性。 -/
def norm_b65071f4cc50_23 : Norm := ⟨"湄江风景名胜区管理机构", "会同有关主管部门组织开展生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，加强对外来有害物种的防治，维护湄江风景名胜区区域生态系统的完整性和稳定性", .require⟩
theorem cases_b65071f4cc50_23 : Cases norm_b65071f4cc50_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　湄江风景名胜区管理机构和文物保护主管部门应当对紫华庵、仙麓亭、仙麓古墓、海潮墓、应文墓、龙学鉴夫妇合葬墓、让德堂、仝五山墓群等文物保护单位和不可移动文物点进行严格保护，制定具体保护措施，划定保护范围，作出标志说明，建立记录档案。 -/
def norm_b65071f4cc50_24 : Norm := ⟨"湄江风景名胜区管理机构和文物保护主管部门", "对紫华庵、仙麓亭、仙麓古墓、海潮墓、应文墓、龙学鉴夫妇合葬墓、让德堂、仝五山墓群等文物保护单位和不可移动文物点进行严格保护，制定具体保护措施，划定保护范围，作出标志说明，建立记录档案", .require⟩
theorem cases_b65071f4cc50_24 : Cases norm_b65071f4cc50_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　生态环境主管部门应当组织做好湄江风景名胜区内大气环境质量监测工作。 -/
def norm_b65071f4cc50_26 : Norm := ⟨"生态环境主管部门", "组织做好湄江风景名胜区内大气环境质量监测工作", .require⟩
theorem cases_b65071f4cc50_26 : Cases norm_b65071f4cc50_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　涟源市人民政府林业主管部门应当指导、监督湄江风景名胜区管理机构健全和完善湄江风景名胜区生态环境、资源保护、项目建设、经营服务、应急救援等方面的管理制度，对湄江风景名胜区规划实施情况、风景名胜资源保护状况等进行监督检查。 -/
def norm_b65071f4cc50_30 : Norm := ⟨"涟源市人民政府林业主管部门", "指导、监督湄江风景名胜区管理机构健全和完善湄江风景名胜区生态环境、资源保护、项目建设、经营服务、应急救援等方面的管理制度，对湄江风景名胜区规划实施情况、风景名胜资源保护状况等进行监督检查", .require⟩
theorem cases_b65071f4cc50_30 : Cases norm_b65071f4cc50_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　湄江风景名胜区管理机构应当为景区内村民的生产生活提供必要的便利。 -/
def norm_b65071f4cc50_33 : Norm := ⟨"湄江风景名胜区管理机构", "为景区内村民的生产生活提供必要的便利", .require⟩
theorem cases_b65071f4cc50_33 : Cases norm_b65071f4cc50_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　湄江风景名胜区管理机构应当做好湄江风景名胜区监管信息平台建设和管理工作，建立健全信息公开制度，及时向社会公布风景名胜资源、保护管理、旅游线路、游客容量、天气等相关信息。 -/
def norm_b65071f4cc50_36 : Norm := ⟨"湄江风景名胜区管理机构", "做好湄江风景名胜区监管信息平台建设和管理工作，建立健全信息公开制度，及时向社会公布风景名胜资源、保护管理、旅游线路、游客容量、天气等相关信息", .require⟩
theorem cases_b65071f4cc50_36 : Cases norm_b65071f4cc50_36 .aligned .opposed := obligation _ _

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
-/
/- 原文节选　第三条　供电企业应当加强充电设施配套电网建设与改造，满足充电设施电力需求，为充电设施接入电网提供便利条件。 -/
def norm_45a106cf7647_3 : Norm := ⟨"供电企业", "加强充电设施配套电网建设与改造，满足充电设施电力需求，为充电设施接入电网提供便利条件", .require⟩
theorem cases_45a106cf7647_3 : Cases norm_45a106cf7647_3 .aligned .opposed := obligation _ _

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
-/
/- 原文节选　第十条　市人民政府应当按照省人民政府确定的重点污染物排放总量控制指标，落实重点污染物排放总量削减责任。 -/
def norm_38abec50d712_10 : Norm := ⟨"市人民政府", "按照省人民政府确定的重点污染物排放总量控制指标，落实重点污染物排放总量削减责任", .require⟩
theorem cases_38abec50d712_10 : Cases norm_38abec50d712_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府生态环境主管部门应当建立入河排污口的统计制度和档案制度，做好入河排污口登记、编码、标牌等管理工作，加强入河排污口日常监管。 -/
def norm_38abec50d712_12 : Norm := ⟨"市人民政府生态环境主管部门", "建立入河排污口的统计制度和档案制度，做好入河排污口登记、编码、标牌等管理工作，加强入河排污口日常监管", .require⟩
theorem cases_38abec50d712_12 : Cases norm_38abec50d712_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　资江流域县（市）人民政府应当落实河道保洁责任制，保障保洁经费，建立考评制度，组织有关单位对资江干流和支流的漂浮物、有害藻类进行打捞。 -/
def norm_38abec50d712_21 : Norm := ⟨"资江流域县（市）人民政府", "落实河道保洁责任制，保障保洁经费，建立考评制度，组织有关单位对资江干流和支流的漂浮物、有害藻类进行打捞", .require⟩
theorem cases_38abec50d712_21 : Cases norm_38abec50d712_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
