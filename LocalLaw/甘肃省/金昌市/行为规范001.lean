import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当加强乡村清洁工作的宣传教育，倡导文明健康、绿色环保生活方式。 -/
def norm_5a0cacbf064b_8 : Norm := ⟨"各级人民政府及其有关部门", "加强乡村清洁工作的宣传教育，倡导文明健康、绿色环保生活方式", .require⟩
theorem cases_5a0cacbf064b_8 : Cases norm_5a0cacbf064b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（区）人民政府应当根据规划和污水水量、经济发展水平等确定农村生活污水处理模式，推进污水处理设施建设。 -/
def norm_5a0cacbf064b_12 : Norm := ⟨"县（区）人民政府", "根据规划和污水水量、经济发展水平等确定农村生活污水处理模式，推进污水处理设施建设", .require⟩
theorem cases_5a0cacbf064b_12 : Cases norm_5a0cacbf064b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县（区）人民政府应当建立和完善农村生产生活垃圾收集、转运、处理机制。 -/
def norm_5a0cacbf064b_14 : Norm := ⟨"县（区）人民政府", "建立和完善农村生产生活垃圾收集、转运、处理机制", .require⟩
theorem cases_5a0cacbf064b_14 : Cases norm_5a0cacbf064b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业生产经营者应当科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，并依照有关法律法规及时清理、回收农用化学物品的包装物以及过期报废农药等。 -/
def norm_5a0cacbf064b_20 : Norm := ⟨"农业生产经营者", "科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，并依照有关法律法规及时清理、回收农用化学物品的包装物以及过期报废农药等", .require⟩
theorem cases_5a0cacbf064b_20 : Cases norm_5a0cacbf064b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　乡（镇）人民政府应当定期组织开展村庄病媒生物的统一消杀，预防各种病媒生物的孳生与繁殖，清除病媒生物孳生地。 -/
def norm_5a0cacbf064b_23 : Norm := ⟨"乡（镇）人民政府", "定期组织开展村庄病媒生物的统一消杀，预防各种病媒生物的孳生与繁殖，清除病媒生物孳生地", .require⟩
theorem cases_5a0cacbf064b_23 : Cases norm_5a0cacbf064b_23 .aligned .opposed := obligation _ _

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调和统筹安排，发挥在地方立法工作中的主导作用。 -/
def norm_a7ab5fc4ae73_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调和统筹安排，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_a7ab5fc4ae73_5 : Cases norm_a7ab5fc4ae73_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会常务委员会法制工作机构应当在常务委员会每届任期最后一年，编制下一届五年立法规划建议草案，由新一届常务委员会主任会议讨论决定。 -/
def norm_a7ab5fc4ae73_11 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "在常务委员会每届任期最后一年，编制下一届五年立法规划建议草案，由新一届常务委员会主任会议讨论决定", .require⟩
theorem cases_a7ab5fc4ae73_11 : Cases norm_a7ab5fc4ae73_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　起草单位应当成立由主要负责人参加的地方性法规草案起草小组，落实领导责任、工作人员和工作经费，按期完成起草任务。 -/
def norm_a7ab5fc4ae73_14 : Norm := ⟨"起草单位", "成立由主要负责人参加的地方性法规草案起草小组，落实领导责任、工作人员和工作经费，按期完成起草任务", .require⟩
theorem cases_a7ab5fc4ae73_14 : Cases norm_a7ab5fc4ae73_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_a7ab5fc4ae73_47 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_a7ab5fc4ae73_47 : Cases norm_a7ab5fc4ae73_47 .aligned .opposed := obligation _ _

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
-/
/- 原文节选　第二十七条　县（区）人民政府应当按照合理布局、规范管理的原则规划犬只收容留检场所。 -/
def norm_2f4a81e183ee_27 : Norm := ⟨"县（区）人民政府", "按照合理布局、规范管理的原则规划犬只收容留检场所", .require⟩
theorem cases_2f4a81e183ee_27 : Cases norm_2f4a81e183ee_27 .aligned .opposed := obligation _ _

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
-/
/- 原文节选　第七条　县（区）市容和环境卫生管理部门应当会同有关部门制定城市市容和环境卫生应急预案，做好在洪涝、大风、沙尘、雨雪等自然灾害和其他特殊情况下的城市市容和环境卫生工作。 -/
def norm_70b5883bd33c_7 : Norm := ⟨"县（区）市容和环境卫生管理部门", "会同有关部门制定城市市容和环境卫生应急预案，做好在洪涝、大风、沙尘、雨雪等自然灾害和其他特殊情况下的城市市容和环境卫生工作", .require⟩
theorem cases_70b5883bd33c_7 : Cases norm_70b5883bd33c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及相关部门应当加强城市市容和环境卫生法律法规及科学知识的宣传。 -/
def norm_70b5883bd33c_8 : Norm := ⟨"各级人民政府及相关部门", "加强城市市容和环境卫生法律法规及科学知识的宣传", .require⟩
theorem cases_70b5883bd33c_8 : Cases norm_70b5883bd33c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县（区）市容和环境卫生管理部门应当建立城市市容和环境卫生投诉受理制度，公开监督举报电话、网站等,及时依法处理投诉、举报事项。 -/
def norm_70b5883bd33c_10 : Norm := ⟨"县（区）市容和环境卫生管理部门", "建立城市市容和环境卫生投诉受理制度，公开监督举报电话、网站等,及时依法处理投诉、举报事项", .require⟩
theorem cases_70b5883bd33c_10 : Cases norm_70b5883bd33c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自占用道路、地下通道、桥梁、人行天桥、广场、各类建筑退让区域等公共场地设摊经营、演出，或者兜售、堆放、晾晒物品等。 -/
def norm_70b5883bd33c_22 : Norm := ⟨"任何单位和个人", "擅自占用道路、地下通道、桥梁、人行天桥、广场、各类建筑退让区域等公共场地设摊经营、演出，或者兜售、堆放、晾晒物品等", .forbid⟩
theorem cases_70b5883bd33c_22 : Cases norm_70b5883bd33c_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自在建（构）筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，悬挂、张贴宣传品。 -/
def norm_70b5883bd33c_31 : Norm := ⟨"任何单位和个人", "擅自在建（构）筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，悬挂、张贴宣传品", .forbid⟩
theorem cases_70b5883bd33c_31 : Cases norm_70b5883bd33c_31 .opposed .aligned := prohibition _ _

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
-/
/- 原文节选　第九条　市人民政府城市市容和环境卫生主管部门应当会同发展改革、自然资源、商务等部门，将生活垃圾分类投放、收集、运输和处理设施纳入环境卫生相关专项规划，统筹安排生活垃圾分类投放、收集、运输和处理基础设施的布局、用地和规模。 -/
def norm_640436e9e365_9 : Norm := ⟨"市人民政府城市市容和环境卫生主管部门", "会同发展改革、自然资源、商务等部门，将生活垃圾分类投放、收集、运输和处理设施纳入环境卫生相关专项规划，统筹安排生活垃圾分类投放、收集、运输和处理基础设施的布局、用地和规模", .require⟩
theorem cases_640436e9e365_9 : Cases norm_640436e9e365_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施。 -/
def norm_640436e9e365_12 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处理设施", .forbid⟩
theorem cases_640436e9e365_12 : Cases norm_640436e9e365_12 .opposed .aligned := prohibition _ _

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
-/
/- 原文节选　第三十六条　市政公用设施行政主管部门应当建立市政公用设施突发事件应急处理机制，并加强对养护、维修和日常巡查制度的监督落实。 -/
def norm_cf855e6c3864_36 : Norm := ⟨"市政公用设施行政主管部门", "建立市政公用设施突发事件应急处理机制，并加强对养护、维修和日常巡查制度的监督落实", .require⟩
theorem cases_cf855e6c3864_36 : Cases norm_cf855e6c3864_36 .aligned .opposed := obligation _ _

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
-/
/- 原文节选　第九条　公民应当热爱祖国，热爱人民，拥护中国共产党，维护国家利益，遵纪守法，诚实守信，举止文明。 -/
def norm_50a9c0b106b1_9 : Norm := ⟨"公民", "热爱祖国，热爱人民，拥护中国共产党，维护国家利益，遵纪守法，诚实守信，举止文明", .require⟩
theorem cases_50a9c0b106b1_9 : Cases norm_50a9c0b106b1_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　执法人员应当坚持严格、规范、公正、文明执法。 -/
def norm_50a9c0b106b1_21 : Norm := ⟨"执法人员", "坚持严格、规范、公正、文明执法", .require⟩
theorem cases_50a9c0b106b1_21 : Cases norm_50a9c0b106b1_21 .aligned .opposed := obligation _ _

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
-/
/- 原文节选　第六条　物业服务管理行业协会应当加强行业自律，规范物业服务行为，组织开展从业人员技能培训，督促物业服务人和从业人员依法经营、诚信服务，提升物业服务水平。 -/
def norm_376494846322_6 : Norm := ⟨"物业服务管理行业协会", "加强行业自律，规范物业服务行为，组织开展从业人员技能培训，督促物业服务人和从业人员依法经营、诚信服务，提升物业服务水平", .require⟩
theorem cases_376494846322_6 : Cases norm_376494846322_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　全市住宅物业的建设单位应当在销售物业前，以公开招投标方式选聘前期物业服务人提供前期物业服务，并签订前期物业服务合同。 -/
def norm_376494846322_31 : Norm := ⟨"全市住宅物业的建设单位", "在销售物业前，以公开招投标方式选聘前期物业服务人提供前期物业服务，并签订前期物业服务合同", .require⟩
theorem cases_376494846322_31 : Cases norm_376494846322_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当在物业交付使用十五日前，在县（区）住房和城乡建设主管部门、乡（镇）人民政府、街道办事处的指导、监督下，与前期物业服务人完成物业共用部位、共用设施设备承接现场查验。 -/
def norm_376494846322_34 : Norm := ⟨"建设单位", "在物业交付使用十五日前，在县（区）住房和城乡建设主管部门、乡（镇）人民政府、街道办事处的指导、监督下，与前期物业服务人完成物业共用部位、共用设施设备承接现场查验", .require⟩
theorem cases_376494846322_34 : Cases norm_376494846322_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　建设单位应当按照规定在物业管理区域内配建独立且相对集中的物业服务用房。 -/
def norm_376494846322_37 : Norm := ⟨"建设单位", "按照规定在物业管理区域内配建独立且相对集中的物业服务用房", .require⟩
theorem cases_376494846322_37 : Cases norm_376494846322_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位应当按照国家规定的保修期限和保修范围承担物业的保修责任。 -/
def norm_376494846322_39 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围承担物业的保修责任", .require⟩
theorem cases_376494846322_39 : Cases norm_376494846322_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　业主应当按照物业服务合同的约定支付物业服务费。 -/
def norm_376494846322_46 : Norm := ⟨"业主", "按照物业服务合同的约定支付物业服务费", .require⟩
theorem cases_376494846322_46 : Cases norm_376494846322_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市住房和城乡建设主管部门应当建立物业服务管理违法违规行为的投诉和举报处理制度，并在物业管理区域内显著位置公布联系单位、投诉和举报电话。 -/
def norm_376494846322_53 : Norm := ⟨"市住房和城乡建设主管部门", "建立物业服务管理违法违规行为的投诉和举报处理制度，并在物业管理区域内显著位置公布联系单位、投诉和举报电话", .require⟩
theorem cases_376494846322_53 : Cases norm_376494846322_53 .aligned .opposed := obligation _ _

end LocalLaw.Duty
