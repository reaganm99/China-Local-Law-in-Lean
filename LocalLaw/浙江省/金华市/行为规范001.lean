import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
-/
/- 原文节选　第八条　市人民政府应当建立金华两头乌活体保种和遗传材料保存相结合的保种制度，明确保种类别、保种责任、保护期限、经费保障等内容。 -/
def norm_97f0a9cbc776_8 : Norm := ⟨"市人民政府", "建立金华两头乌活体保种和遗传材料保存相结合的保种制度，明确保种类别、保种责任、保护期限、经费保障等内容", .require⟩
theorem cases_97f0a9cbc776_8 : Cases norm_97f0a9cbc776_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市农业农村主管部门应当建立金华两头乌良种繁育和推广体系，支持科研机构、高等院校和种业企业采用基因测序、编辑等生物育种技术，选育金华两头乌新品种、新品系。 -/
def norm_97f0a9cbc776_10 : Norm := ⟨"市农业农村主管部门", "建立金华两头乌良种繁育和推广体系，支持科研机构、高等院校和种业企业采用基因测序、编辑等生物育种技术，选育金华两头乌新品种、新品系", .require⟩
theorem cases_97f0a9cbc776_10 : Cases norm_97f0a9cbc776_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市农业农村和市市场监督管理部门应当建立金华两头乌和金华火腿地理标志产品保护机制，保证金华两头乌和金华火腿的品质。 -/
def norm_97f0a9cbc776_12 : Norm := ⟨"市农业农村和市市场监督管理部门", "建立金华两头乌和金华火腿地理标志产品保护机制，保证金华两头乌和金华火腿的品质", .require⟩
theorem cases_97f0a9cbc776_12 : Cases norm_97f0a9cbc776_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市农业农村主管部门和市市场监督管理部门应当建立金华两头乌及其二元猪、三元猪分类标识制度，识别信息贯穿养殖、屠宰、加工、运输、销售等全流程。 -/
def norm_97f0a9cbc776_15 : Norm := ⟨"市农业农村主管部门和市市场监督管理部门", "建立金华两头乌及其二元猪、三元猪分类标识制度，识别信息贯穿养殖、屠宰、加工、运输、销售等全流程", .require⟩
theorem cases_97f0a9cbc776_15 : Cases norm_97f0a9cbc776_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农业农村和市场监督管理部门应当依托省畜牧业数字化应用、省食品安全追溯系统，构建金华两头乌全产业链溯源体系，实现从养殖到餐桌全流程信息闭环管理。 -/
def norm_97f0a9cbc776_18 : Norm := ⟨"农业农村和市场监督管理部门", "依托省畜牧业数字化应用、省食品安全追溯系统，构建金华两头乌全产业链溯源体系，实现从养殖到餐桌全流程信息闭环管理", .require⟩
theorem cases_97f0a9cbc776_18 : Cases norm_97f0a9cbc776_18 .aligned .opposed := obligation _ _

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
-/
/- 原文节选　第十条　金华双龙风景名胜区管理机构应当建立健全风景名胜资源保护制度，制定具体保护措施，落实保护责任。 -/
def norm_acbe2022b5f8_10 : Norm := ⟨"金华双龙风景名胜区管理机构", "建立健全风景名胜资源保护制度，制定具体保护措施，落实保护责任", .require⟩
theorem cases_acbe2022b5f8_10 : Cases norm_acbe2022b5f8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　金华双龙风景名胜区管理机构应当建立健全各项管理制度，落实管理责任，加强金华双龙风景名胜区安全、生态环境和服务规范的管理，维护景区秩序，保障景区安全。 -/
def norm_acbe2022b5f8_15 : Norm := ⟨"金华双龙风景名胜区管理机构", "建立健全各项管理制度，落实管理责任，加强金华双龙风景名胜区安全、生态环境和服务规范的管理，维护景区秩序，保障景区安全", .require⟩
theorem cases_acbe2022b5f8_15 : Cases norm_acbe2022b5f8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　金华双龙风景名胜区管理机构应当根据各景区、景点核定的环境容量、游览接待容量，科学布局游览经营项目，合理规划游览线路。 -/
def norm_acbe2022b5f8_16 : Norm := ⟨"金华双龙风景名胜区管理机构", "根据各景区、景点核定的环境容量、游览接待容量，科学布局游览经营项目，合理规划游览线路", .require⟩
theorem cases_acbe2022b5f8_16 : Cases norm_acbe2022b5f8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　金华双龙风景名胜区管理机构应当沿风景区及其外围保护地带的边界线设置永久性界桩、界碑或者其他明显的边界标志，完善风景名胜区内的交通、消防、服务和安全设施，设置规范的指示标志、警示标识，并定期对其进行检查和维护。 -/
def norm_acbe2022b5f8_17 : Norm := ⟨"金华双龙风景名胜区管理机构", "沿风景区及其外围保护地带的边界线设置永久性界桩、界碑或者其他明显的边界标志，完善风景名胜区内的交通、消防、服务和安全设施，设置规范的指示标志、警示标识，并定期对其进行检查和维护", .require⟩
theorem cases_acbe2022b5f8_17 : Cases norm_acbe2022b5f8_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　金华双龙风景名胜区管理机构应当加强数字化智慧景区建设，利用互联网、大数据、人工智能等新技术做好客流疏导、智慧停车等景区管理工作，提高旅游服务智能化水平。 -/
def norm_acbe2022b5f8_21 : Norm := ⟨"金华双龙风景名胜区管理机构", "加强数字化智慧景区建设，利用互联网、大数据、人工智能等新技术做好客流疏导、智慧停车等景区管理工作，提高旅游服务智能化水平", .require⟩
theorem cases_acbe2022b5f8_21 : Cases norm_acbe2022b5f8_21 .aligned .opposed := obligation _ _

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
-/
/- 原文节选　第五条　各级人民政府和有关部门应当支持村务监督委员会健全常态化监督机制，重点对村级重大事项民主决策、村务公开、村级财产管理、工程项目、惠农政策及精神文明建设等进行全过程监督，保障权力规范运行，维护村民合法权益。 -/
def norm_57f679e08763_5 : Norm := ⟨"各级人民政府和有关部门", "支持村务监督委员会健全常态化监督机制，重点对村级重大事项民主决策、村务公开、村级财产管理、工程项目、惠农政策及精神文明建设等进行全过程监督，保障权力规范运行，维护村民合法权益", .require⟩
theorem cases_57f679e08763_5 : Cases norm_57f679e08763_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府和有关部门应当指导村级组织运用村级事务数字化监督系统，实现村务网上办理、信息实时公开可查，构建数据归集、业务集成、监督协同、运行智能的数智监督体系。 -/
def norm_57f679e08763_11 : Norm := ⟨"各级人民政府和有关部门", "指导村级组织运用村级事务数字化监督系统，实现村务网上办理、信息实时公开可查，构建数据归集、业务集成、监督协同、运行智能的数智监督体系", .require⟩
theorem cases_57f679e08763_11 : Cases norm_57f679e08763_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府和有关部门应当支持村务监督委员会与基层社会组织联动，引入专业机构与社会工作人才，增强监督的专业性与公信力。 -/
def norm_57f679e08763_12 : Norm := ⟨"各级人民政府和有关部门", "支持村务监督委员会与基层社会组织联动，引入专业机构与社会工作人才，增强监督的专业性与公信力", .require⟩
theorem cases_57f679e08763_12 : Cases norm_57f679e08763_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当推广“后陈经验”，指导城市社区建立居务监督机构，对社区公共事务实施监督。 -/
def norm_57f679e08763_13 : Norm := ⟨"各级人民政府和有关部门", "推广“后陈经验”，指导城市社区建立居务监督机构，对社区公共事务实施监督", .require⟩
theorem cases_57f679e08763_13 : Cases norm_57f679e08763_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府和有关部门应当加强“后陈经验”的理论研究，培育专业人才，推动优秀成果转化应用，提升“后陈经验”时代价值。 -/
def norm_57f679e08763_14 : Norm := ⟨"各级人民政府和有关部门", "加强“后陈经验”的理论研究，培育专业人才，推动优秀成果转化应用，提升“后陈经验”时代价值", .require⟩
theorem cases_57f679e08763_14 : Cases norm_57f679e08763_14 .aligned .opposed := obligation _ _

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
-/
/- 原文节选　第十一条　饲养犬只的单位应当能够独立承担民事责任，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只。 -/
def norm_4b009fa80391_11 : Norm := ⟨"饲养犬只的单位", "能够独立承担民事责任，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只", .require⟩
theorem cases_4b009fa80391_11 : Cases norm_4b009fa80391_11 .aligned .opposed := obligation _ _

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
-/
/- 原文节选　第七条　单位和个人应当增强生态环境保护意识，减少生活垃圾产生，依法履行生活垃圾产生者的义务，自觉遵守农村生活垃圾分类管理规定，分类投放生活垃圾，共同保护和改善农村环境。 -/
def norm_d597e9f794cd_7 : Norm := ⟨"单位和个人", "增强生态环境保护意识，减少生活垃圾产生，依法履行生活垃圾产生者的义务，自觉遵守农村生活垃圾分类管理规定，分类投放生活垃圾，共同保护和改善农村环境", .require⟩
theorem cases_d597e9f794cd_7 : Cases norm_d597e9f794cd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当统筹规划并组织建设农村生活垃圾集中存放点、转运站等收集设施和农村生活垃圾资源化处理设施。 -/
def norm_d597e9f794cd_19 : Norm := ⟨"县级以上人民政府", "统筹规划并组织建设农村生活垃圾集中存放点、转运站等收集设施和农村生活垃圾资源化处理设施", .require⟩
theorem cases_d597e9f794cd_19 : Cases norm_d597e9f794cd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当制定相关激励措施，引导、鼓励单位和个人积极有效参与生活垃圾分类工作。 -/
def norm_d597e9f794cd_22 : Norm := ⟨"各级人民政府", "制定相关激励措施，引导、鼓励单位和个人积极有效参与生活垃圾分类工作", .require⟩
theorem cases_d597e9f794cd_22 : Cases norm_d597e9f794cd_22 .aligned .opposed := obligation _ _

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_9b09218cc756_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_9b09218cc756_6 : Cases norm_9b09218cc756_6 .aligned .opposed := obligation _ _

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
-/
/- 原文节选　第八条　城市绿化行政主管部门应当会同城乡规划等行政主管部门编制城市绿地系统规划，报本级人民政府批准后向社会公布实施。 -/
def norm_76c62f684cd1_8 : Norm := ⟨"城市绿化行政主管部门", "会同城乡规划等行政主管部门编制城市绿地系统规划，报本级人民政府批准后向社会公布实施", .require⟩
theorem cases_76c62f684cd1_8 : Cases norm_76c62f684cd1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市绿化行政主管部门应当根据城市绿地系统规划，编制年度绿化建设计划，报本级人民政府批准后实施。 -/
def norm_76c62f684cd1_10 : Norm := ⟨"城市绿化行政主管部门", "根据城市绿地系统规划，编制年度绿化建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_76c62f684cd1_10 : Cases norm_76c62f684cd1_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自砍伐城市树木。 -/
def norm_76c62f684cd1_28 : Norm := ⟨"任何单位和个人", "擅自砍伐城市树木", .forbid⟩
theorem cases_76c62f684cd1_28 : Cases norm_76c62f684cd1_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市绿化行政主管部门应当会同自然资源等部门加强对城市绿化植物病虫害的防治指导，推广生物防治技术，建立健全植物疫情监测预警预报网络和控制体系，做好植物检疫和有害生物防治。 -/
def norm_76c62f684cd1_32 : Norm := ⟨"城市绿化行政主管部门", "会同自然资源等部门加强对城市绿化植物病虫害的防治指导，推广生物防治技术，建立健全植物疫情监测预警预报网络和控制体系，做好植物检疫和有害生物防治", .require⟩
theorem cases_76c62f684cd1_32 : Cases norm_76c62f684cd1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当加强对城市绿化资源的调查、监测和监控，健全城市绿化管理信息系统，完善城市绿化信息公开制度，依法及时向社会公布城市绿化规划、建设、养护和管理的相关信息。 -/
def norm_76c62f684cd1_33 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化资源的调查、监测和监控，健全城市绿化管理信息系统，完善城市绿化信息公开制度，依法及时向社会公布城市绿化规划、建设、养护和管理的相关信息", .require⟩
theorem cases_76c62f684cd1_33 : Cases norm_76c62f684cd1_33 .aligned .opposed := obligation _ _

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
-/
/- 原文节选　第六条　市人民政府应当制定大气污染防治重点任务和大气环境质量改善目标考核实施细则，对县（市、区）人民政府和市有关部门及其主要负责人完成大气污染防治重点任务和大气环境质量改善目标情况进行考核评价。 -/
def norm_ff0cf2901f4f_6 : Norm := ⟨"市人民政府", "制定大气污染防治重点任务和大气环境质量改善目标考核实施细则，对县（市、区）人民政府和市有关部门及其主要负责人完成大气污染防治重点任务和大气环境质量改善目标情况进行考核评价", .require⟩
theorem cases_ff0cf2901f4f_6 : Cases norm_ff0cf2901f4f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当加强与周边地区大气污染防治的协调沟通，根据需要协商跨界大气污染防治重大事项。 -/
def norm_ff0cf2901f4f_7 : Norm := ⟨"市人民政府", "加强与周边地区大气污染防治的协调沟通，根据需要协商跨界大气污染防治重大事项", .require⟩
theorem cases_ff0cf2901f4f_7 : Cases norm_ff0cf2901f4f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_ff0cf2901f4f_10 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_ff0cf2901f4f_10 : Cases norm_ff0cf2901f4f_10 .aligned .opposed := obligation _ _

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
-/
/- 原文节选　第十二条　市文化旅游主管部门应当组织开展婺剧资源调查，建立婺剧经典剧目、文献档案等数据库和信息共享平台，提高社会利用水平。 -/
def norm_cf9ac6fcf076_12 : Norm := ⟨"市文化旅游主管部门", "组织开展婺剧资源调查，建立婺剧经典剧目、文献档案等数据库和信息共享平台，提高社会利用水平", .require⟩
theorem cases_cf9ac6fcf076_12 : Cases norm_cf9ac6fcf076_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育主管部门应当会同文化旅游部门编写婺剧地方课程教材，将婺剧文化列入中小学素质教育内容，支持创建婺剧特色学校，定期举办中小学婺剧汇演。 -/
def norm_cf9ac6fcf076_14 : Norm := ⟨"教育主管部门", "会同文化旅游部门编写婺剧地方课程教材，将婺剧文化列入中小学素质教育内容，支持创建婺剧特色学校，定期举办中小学婺剧汇演", .require⟩
theorem cases_cf9ac6fcf076_14 : Cases norm_cf9ac6fcf076_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当制定婺剧专业技术人员职称评价办法。 -/
def norm_cf9ac6fcf076_16 : Norm := ⟨"市人民政府", "制定婺剧专业技术人员职称评价办法", .require⟩
theorem cases_cf9ac6fcf076_16 : Cases norm_cf9ac6fcf076_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市文化旅游主管部门应当会同教育部门依法建立婺剧社会艺术水平考级机制，推动婺剧普及和发展。 -/
def norm_cf9ac6fcf076_18 : Norm := ⟨"市文化旅游主管部门", "会同教育部门依法建立婺剧社会艺术水平考级机制，推动婺剧普及和发展", .require⟩
theorem cases_cf9ac6fcf076_18 : Cases norm_cf9ac6fcf076_18 .aligned .opposed := obligation _ _

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
-/
/- 原文节选　第十条　民政部门应当会同自然资源和规划、卫生健康等部门编制养老服务设施布局专项规划，报本级人民政府批准后公布执行。 -/
def norm_1c4d12b4644d_10 : Norm := ⟨"民政部门", "会同自然资源和规划、卫生健康等部门编制养老服务设施布局专项规划，报本级人民政府批准后公布执行", .require⟩
theorem cases_1c4d12b4644d_10 : Cases norm_1c4d12b4644d_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　卫生健康部门应当完善医疗卫生服务网络，为居家老年人提供健康咨询、疾病预防、慢性病管理、常见病和多发病的医疗、护理、康复以及就诊绿色通道等服务。 -/
def norm_1c4d12b4644d_23 : Norm := ⟨"卫生健康部门", "完善医疗卫生服务网络，为居家老年人提供健康咨询、疾病预防、慢性病管理、常见病和多发病的医疗、护理、康复以及就诊绿色通道等服务", .require⟩
theorem cases_1c4d12b4644d_23 : Cases norm_1c4d12b4644d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　基层医疗卫生机构应当将居家老年人作为家庭医生签约的重点服务人群，提高家庭医生签约服务质量，建立老年人健康档案，提供优先预约就诊、合理用药指导、双向转诊、急诊急救等服务，为患常见病、慢性病等疾病的老年人提供连续的健康管理服务，为行动不便确有需要的老年人提供上门巡诊服务。 -/
def norm_1c4d12b4644d_25 : Norm := ⟨"基层医疗卫生机构", "将居家老年人作为家庭医生签约的重点服务人群，提高家庭医生签约服务质量，建立老年人健康档案，提供优先预约就诊、合理用药指导、双向转诊、急诊急救等服务，为患常见病、慢性病等疾病的老年人提供连续的健康管理服务，为行动不便确有需要的老年人提供上门巡诊服务", .require⟩
theorem cases_1c4d12b4644d_25 : Cases norm_1c4d12b4644d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　居家养老服务机构应当按照居家养老服务规范开展服务，并在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉举报电话等信息，接受社会监督。 -/
def norm_1c4d12b4644d_32 : Norm := ⟨"居家养老服务机构", "按照居家养老服务规范开展服务，并在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉举报电话等信息，接受社会监督", .require⟩
theorem cases_1c4d12b4644d_32 : Cases norm_1c4d12b4644d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政部门应当会同有关部门定期对居家养老服务机构进行综合评估，结果向社会公布，作为政府购买服务、财政补贴的参考依据。 -/
def norm_1c4d12b4644d_34 : Norm := ⟨"民政部门", "会同有关部门定期对居家养老服务机构进行综合评估，结果向社会公布，作为政府购买服务、财政补贴的参考依据", .require⟩
theorem cases_1c4d12b4644d_34 : Cases norm_1c4d12b4644d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　民政部门应当会同相关部门建立居家养老服务机构信用档案，加强动态监管。 -/
def norm_1c4d12b4644d_35 : Norm := ⟨"民政部门", "会同相关部门建立居家养老服务机构信用档案，加强动态监管", .require⟩
theorem cases_1c4d12b4644d_35 : Cases norm_1c4d12b4644d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府和民政等部门应当建立健全养老服务领域应急管理机制，加强居家老年人突发事件的预报、预警和监测，强化居家养老的安全和应急保障。 -/
def norm_1c4d12b4644d_36 : Norm := ⟨"各级人民政府和民政等部门", "建立健全养老服务领域应急管理机制，加强居家老年人突发事件的预报、预警和监测，强化居家养老的安全和应急保障", .require⟩
theorem cases_1c4d12b4644d_36 : Cases norm_1c4d12b4644d_36 .aligned .opposed := obligation _ _

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
-/
/- 原文节选　第八条　公民应当爱国、敬业、诚信、友善，遵纪守法、勤俭自强，遵守市民文明公约、居民公约、村规民约以及其他有关文明行为规范，尊重公序良俗。 -/
def norm_801df106f9dd_8 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵纪守法、勤俭自强，遵守市民文明公约、居民公约、村规民约以及其他有关文明行为规范，尊重公序良俗", .require⟩
theorem cases_801df106f9dd_8 : Cases norm_801df106f9dd_8 .aligned .opposed := obligation _ _

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
-/
/- 原文节选　第七条　排污单位应当承担水环境保护责任，加强污染治理，推行清洁生产，防止、减少水环境污染和生态破坏，对所造成的损害依法承担责任。 -/
def norm_9e23f9250b2d_7 : Norm := ⟨"排污单位", "承担水环境保护责任，加强污染治理，推行清洁生产，防止、减少水环境污染和生态破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_9e23f9250b2d_7 : Cases norm_9e23f9250b2d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府以及有关部门应当加强水环境保护宣传培训和教育引导，鼓励和支持水污染防治公共管理和科学技术研究，推广先进适用的水污染防治技术和装备，健全水质自动监测体系以及长效管理运行机制。 -/
def norm_9e23f9250b2d_9 : Norm := ⟨"各级人民政府以及有关部门", "加强水环境保护宣传培训和教育引导，鼓励和支持水污染防治公共管理和科学技术研究，推广先进适用的水污染防治技术和装备，健全水质自动监测体系以及长效管理运行机制", .require⟩
theorem cases_9e23f9250b2d_9 : Cases norm_9e23f9250b2d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　排污单位应当在排污口设置标志牌，载明责任单位、监管部门和监督举报电话，公示排污信息，接受社会监督。 -/
def norm_9e23f9250b2d_12 : Norm := ⟨"排污单位", "在排污口设置标志牌，载明责任单位、监管部门和监督举报电话，公示排污信息，接受社会监督", .require⟩
theorem cases_9e23f9250b2d_12 : Cases norm_9e23f9250b2d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业农村主管部门和乡（镇）人民政府应当推广测土配方施肥、精准施肥、生物防治病虫害等先进农业生产技术，指导农业生产经营者合理施用化肥、农药，推广施用高效、低毒、低残留农药，削减和控制污染物进入水体。 -/
def norm_9e23f9250b2d_13 : Norm := ⟨"农业农村主管部门和乡（镇）人民政府", "推广测土配方施肥、精准施肥、生物防治病虫害等先进农业生产技术，指导农业生产经营者合理施用化肥、农药，推广施用高效、低毒、低残留农药，削减和控制污染物进入水体", .require⟩
theorem cases_9e23f9250b2d_13 : Cases norm_9e23f9250b2d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　渔业主管部门应当推广使用生态养殖和标准化水产养殖技术，实施循环水、洁水养殖，指导水产养殖业合理确定水产养殖范围、规模、品种、密度和方式，防止和减少水产养殖对水环境造成的污染。 -/
def norm_9e23f9250b2d_15 : Norm := ⟨"渔业主管部门", "推广使用生态养殖和标准化水产养殖技术，实施循环水、洁水养殖，指导水产养殖业合理确定水产养殖范围、规模、品种、密度和方式，防止和减少水产养殖对水环境造成的污染", .require⟩
theorem cases_9e23f9250b2d_15 : Cases norm_9e23f9250b2d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强截污纳管工作，建设城镇污水集中处理设施以及配套管网，提高本行政区域城镇污水的收集率和处理率。 -/
def norm_9e23f9250b2d_18 : Norm := ⟨"各级人民政府", "加强截污纳管工作，建设城镇污水集中处理设施以及配套管网，提高本行政区域城镇污水的收集率和处理率", .require⟩
theorem cases_9e23f9250b2d_18 : Cases norm_9e23f9250b2d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加强农村环境综合治理工作，按照国土空间规划统筹安排项目和资金，推进农村生活垃圾处理设施和生活污水集中处理设施及其配套管网建设，实现农村生活垃圾分类处理、农村生活污水纳管集中处理。 -/
def norm_9e23f9250b2d_20 : Norm := ⟨"各级人民政府", "加强农村环境综合治理工作，按照国土空间规划统筹安排项目和资金，推进农村生活垃圾处理设施和生活污水集中处理设施及其配套管网建设，实现农村生活垃圾分类处理、农村生活污水纳管集中处理", .require⟩
theorem cases_9e23f9250b2d_20 : Cases norm_9e23f9250b2d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水、工业废渣、垃圾和其他废弃物。 -/
def norm_9e23f9250b2d_22 : Norm := ⟨"任何单位和个人", "向雨水收集口、雨水管道排放或者倾倒污水、工业废渣、垃圾和其他废弃物", .forbid⟩
theorem cases_9e23f9250b2d_22 : Cases norm_9e23f9250b2d_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　污水集中处理设施的运营单位应当保障处理设施正常运行，确保出水水质达到国家和省规定的相关排放标准。 -/
def norm_9e23f9250b2d_23 : Norm := ⟨"污水集中处理设施的运营单位", "保障处理设施正常运行，确保出水水质达到国家和省规定的相关排放标准", .require⟩
theorem cases_9e23f9250b2d_23 : Cases norm_9e23f9250b2d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境主管部门应当会同同级水行政主管部门，根据水资源开发项目生态环境影响评价要求，核定最小生态下泄流量。 -/
def norm_9e23f9250b2d_25 : Norm := ⟨"生态环境主管部门", "会同同级水行政主管部门，根据水资源开发项目生态环境影响评价要求，核定最小生态下泄流量", .require⟩
theorem cases_9e23f9250b2d_25 : Cases norm_9e23f9250b2d_25 .aligned .opposed := obligation _ _

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
-/
/- 原文节选　第十二条　建设单位应当按照规划要求和技术标准建设海绵城市设施，海绵城市设施与主体工程同步设计、同步施工、同步验收、同步交付使用。 -/
def norm_bc4afa78558e_12 : Norm := ⟨"建设单位", "按照规划要求和技术标准建设海绵城市设施，海绵城市设施与主体工程同步设计、同步施工、同步验收、同步交付使用", .require⟩
theorem cases_bc4afa78558e_12 : Cases norm_bc4afa78558e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　住房城乡建设主管部门应当会同相关部门依法制定海绵城市建设设计、施工、运维等技术规范，指导海绵城市建设。 -/
def norm_bc4afa78558e_18 : Norm := ⟨"住房城乡建设主管部门", "会同相关部门依法制定海绵城市建设设计、施工、运维等技术规范，指导海绵城市建设", .require⟩
theorem cases_bc4afa78558e_18 : Cases norm_bc4afa78558e_18 .aligned .opposed := obligation _ _

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
-/
/- 原文节选　第四条　市人民政府应当加强对火腿产业发展工作的领导，建立健全联动协调机制，统筹全市火腿产业保护、管理和发展事项，研究解决重大问题。 -/
def norm_35b2ebe6b803_4 : Norm := ⟨"市人民政府", "加强对火腿产业发展工作的领导，建立健全联动协调机制，统筹全市火腿产业保护、管理和发展事项，研究解决重大问题", .require⟩
theorem cases_35b2ebe6b803_4 : Cases norm_35b2ebe6b803_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市场监督管理部门应当加强对火腿产品质量、知识产权等事项的日常监督检查，根据信用评价结果开展差异化监督检查，并依法向社会公布结果。 -/
def norm_35b2ebe6b803_27 : Norm := ⟨"市场监督管理部门", "加强对火腿产品质量、知识产权等事项的日常监督检查，根据信用评价结果开展差异化监督检查，并依法向社会公布结果", .require⟩
theorem cases_35b2ebe6b803_27 : Cases norm_35b2ebe6b803_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当就本条例涉及的鼓励和支持性规定制定配套措施，向社会公布，并向市人民代表大会常务委员会备案。 -/
def norm_35b2ebe6b803_32 : Norm := ⟨"市人民政府", "就本条例涉及的鼓励和支持性规定制定配套措施，向社会公布，并向市人民代表大会常务委员会备案", .require⟩
theorem cases_35b2ebe6b803_32 : Cases norm_35b2ebe6b803_32 .aligned .opposed := obligation _ _

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
-/
/- 原文节选　第七条　物业服务行业协会应当加强物业服务从业人员培训，协助政府和有关部门调处物业管理矛盾纠纷，发布物业服务市场信息，促进物业服务企业诚信经营，加强行业自律管理，推动行业健康发展。 -/
def norm_9d30557dfcb1_7 : Norm := ⟨"物业服务行业协会", "加强物业服务从业人员培训，协助政府和有关部门调处物业管理矛盾纠纷，发布物业服务市场信息，促进物业服务企业诚信经营，加强行业自律管理，推动行业健康发展", .require⟩
theorem cases_9d30557dfcb1_7 : Cases norm_9d30557dfcb1_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　业主应当按照物业服务合同约定按时缴纳物业费。 -/
def norm_9d30557dfcb1_33 : Norm := ⟨"业主", "按照物业服务合同约定按时缴纳物业费", .require⟩
theorem cases_9d30557dfcb1_33 : Cases norm_9d30557dfcb1_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　建设单位应当按照国家和省的规定承担物业的保修责任。 -/
def norm_9d30557dfcb1_40 : Norm := ⟨"建设单位", "按照国家和省的规定承担物业的保修责任", .require⟩
theorem cases_9d30557dfcb1_40 : Cases norm_9d30557dfcb1_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当根据本条例和国家、省有关规定制定物业维修资金管理、物业服务质量评价办法等具体实施细则。 -/
def norm_9d30557dfcb1_51 : Norm := ⟨"市人民政府", "根据本条例和国家、省有关规定制定物业维修资金管理、物业服务质量评价办法等具体实施细则", .require⟩
theorem cases_9d30557dfcb1_51 : Cases norm_9d30557dfcb1_51 .aligned .opposed := obligation _ _

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
-/
/- 原文节选　第五条　特种设备行业协会等社会组织应当加强行业自律，推进行业诚信体系建设;加强行业信息分析研究，收集、发布电梯重要零部件、维护保养工时参考价格等行业信息;组织开展电梯安全咨询、培训和电梯应急互助救援活动，推进电梯安全责任保险，提高行业服务和安全管理水平。 -/
def norm_d935fa7b2b65_5 : Norm := ⟨"特种设备行业协会等社会组织", "加强行业自律，推进行业诚信体系建设;加强行业信息分析研究，收集、发布电梯重要零部件、维护保养工时参考价格等行业信息;组织开展电梯安全咨询、培训和电梯应急互助救援活动，推进电梯安全责任保险，提高行业服务和安全管理水平", .require⟩
theorem cases_d935fa7b2b65_5 : Cases norm_d935fa7b2b65_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　特种设备安全监督管理部门和其他有关单位应当加强电梯安全法律法规和电梯安全知识的宣传，增强公众安全意识和自我保护能力。 -/
def norm_d935fa7b2b65_7 : Norm := ⟨"特种设备安全监督管理部门和其他有关单位", "加强电梯安全法律法规和电梯安全知识的宣传，增强公众安全意识和自我保护能力", .require⟩
theorem cases_d935fa7b2b65_7 : Cases norm_d935fa7b2b65_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设单位应当委托具有相应资质的设计单位对电梯安装、运行所涉及的建筑结构进行合理设计。 -/
def norm_d935fa7b2b65_8 : Norm := ⟨"建设单位", "委托具有相应资质的设计单位对电梯安装、运行所涉及的建筑结构进行合理设计", .require⟩
theorem cases_d935fa7b2b65_8 : Cases norm_d935fa7b2b65_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　特种设备安全监督管理部门应当制定年度监督检查计划，按照有关规定对电梯生产、经营、使用、维护保养单位和检验检测机构实施监督检查。 -/
def norm_d935fa7b2b65_19 : Norm := ⟨"特种设备安全监督管理部门", "制定年度监督检查计划，按照有关规定对电梯生产、经营、使用、维护保养单位和检验检测机构实施监督检查", .require⟩
theorem cases_d935fa7b2b65_19 : Cases norm_d935fa7b2b65_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　特种设备安全监督管理部门应当建立健全有关监督管理制度，联合公安、卫生、住房和城乡建设、安全监督管理等相关部门，组织制定电梯事故应急预案，并纳入本行政区域的应急处置和救援体系。 -/
def norm_d935fa7b2b65_20 : Norm := ⟨"特种设备安全监督管理部门", "建立健全有关监督管理制度，联合公安、卫生、住房和城乡建设、安全监督管理等相关部门，组织制定电梯事故应急预案，并纳入本行政区域的应急处置和救援体系", .require⟩
theorem cases_d935fa7b2b65_20 : Cases norm_d935fa7b2b65_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　特种设备安全监督管理部门应当建立健全电梯应急处置平台，统一报警电话，统一设置电梯识别编码，实现电梯故障快速救援。 -/
def norm_d935fa7b2b65_21 : Norm := ⟨"特种设备安全监督管理部门", "建立健全电梯应急处置平台，统一报警电话，统一设置电梯识别编码，实现电梯故障快速救援", .require⟩
theorem cases_d935fa7b2b65_21 : Cases norm_d935fa7b2b65_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市特种设备安全监督管理部门应当定期分析电梯安全状况、应急处置情况和电梯远程监测系统运行情况，向有关行业主管部门和单位通报，并每半年向社会公布电梯安全相关信息。 -/
def norm_d935fa7b2b65_23 : Norm := ⟨"市特种设备安全监督管理部门", "定期分析电梯安全状况、应急处置情况和电梯远程监测系统运行情况，向有关行业主管部门和单位通报，并每半年向社会公布电梯安全相关信息", .require⟩
theorem cases_d935fa7b2b65_23 : Cases norm_d935fa7b2b65_23 .aligned .opposed := obligation _ _

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
-/
/- 原文节选　第九条　市消防救援机构应当依托一体化智能化公共数据平台，建立租赁厂房消防安全数字化管控系统。 -/
def norm_742a06ddc224_9 : Norm := ⟨"市消防救援机构", "依托一体化智能化公共数据平台，建立租赁厂房消防安全数字化管控系统", .require⟩
theorem cases_742a06ddc224_9 : Cases norm_742a06ddc224_9 .aligned .opposed := obligation _ _

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
-/
/- 原文节选　第十六条　市文化和旅游主管部门应当会同有关部门建立红色资源数据库，运用数字化、网络化、智能化技术，推进数据统一和共享。 -/
def norm_c75a32c3a4b7_16 : Norm := ⟨"市文化和旅游主管部门", "会同有关部门建立红色资源数据库，运用数字化、网络化、智能化技术，推进数据统一和共享", .require⟩
theorem cases_c75a32c3a4b7_16 : Cases norm_c75a32c3a4b7_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育主管部门应当将红色资源保护利用融入教育教学内容。 -/
def norm_c75a32c3a4b7_20 : Norm := ⟨"教育主管部门", "将红色资源保护利用融入教育教学内容", .require⟩
theorem cases_c75a32c3a4b7_20 : Cases norm_c75a32c3a4b7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　文化和旅游主管部门应当加强对红色旅游的统筹规划，培育红色旅游品牌，深化红色旅游区域合作，推进红色旅游与都市旅游、乡村旅游等融合发展。 -/
def norm_c75a32c3a4b7_21 : Norm := ⟨"文化和旅游主管部门", "加强对红色旅游的统筹规划，培育红色旅游品牌，深化红色旅游区域合作，推进红色旅游与都市旅游、乡村旅游等融合发展", .require⟩
theorem cases_c75a32c3a4b7_21 : Cases norm_c75a32c3a4b7_21 .aligned .opposed := obligation _ _

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通运营工作的领导，建立综合协调机制，统筹协调轨道交通运营、安全及其监督管理活动中的重大事项。 -/
def norm_f0df844969d1_4 : Norm := ⟨"市人民政府", "加强对轨道交通运营工作的领导，建立综合协调机制，统筹协调轨道交通运营、安全及其监督管理活动中的重大事项", .require⟩
theorem cases_f0df844969d1_4 : Cases norm_f0df844969d1_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市交通运输主管部门应当依法制定轨道交通运营服务规范，并向社会公布。 -/
def norm_f0df844969d1_10 : Norm := ⟨"市交通运输主管部门", "依法制定轨道交通运营服务规范，并向社会公布", .require⟩
theorem cases_f0df844969d1_10 : Cases norm_f0df844969d1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　轨道交通运营单位应当根据轨道交通沿线乘客出行规律及网络化运输组织要求，合理编制运行图，并报市交通运输主管部门备案。 -/
def norm_f0df844969d1_11 : Norm := ⟨"轨道交通运营单位", "根据轨道交通沿线乘客出行规律及网络化运输组织要求，合理编制运行图，并报市交通运输主管部门备案", .require⟩
theorem cases_f0df844969d1_11 : Cases norm_f0df844969d1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　轨道交通运营单位应当按照相关标准进行安全和技能培训教育，确保从业人员具备与其岗位相适应的专业知识和技能，其中轨道列车司机需取得相关职业资格。 -/
def norm_f0df844969d1_12 : Norm := ⟨"轨道交通运营单位", "按照相关标准进行安全和技能培训教育，确保从业人员具备与其岗位相适应的专业知识和技能，其中轨道列车司机需取得相关职业资格", .require⟩
theorem cases_f0df844969d1_12 : Cases norm_f0df844969d1_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市交通运输主管部门应当对轨道交通运营单位组织与服务工作进行监督检查，每年组织开展服务质量评价，向社会公布服务质量评价结果。 -/
def norm_f0df844969d1_22 : Norm := ⟨"市交通运输主管部门", "对轨道交通运营单位组织与服务工作进行监督检查，每年组织开展服务质量评价，向社会公布服务质量评价结果", .require⟩
theorem cases_f0df844969d1_22 : Cases norm_f0df844969d1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　轨道交通运营单位应当建立安全风险分级管控和隐患排查治理双重预防制度，定期对轨道交通设施设备进行安全检查，并建立风险数据库和隐患排查手册。 -/
def norm_f0df844969d1_25 : Norm := ⟨"轨道交通运营单位", "建立安全风险分级管控和隐患排查治理双重预防制度，定期对轨道交通设施设备进行安全检查，并建立风险数据库和隐患排查手册", .require⟩
theorem cases_f0df844969d1_25 : Cases norm_f0df844969d1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　轨道交通运营单位应当按照有关规定在车站和列车内配备消防、防爆、防毒、报警、救援、逃生、防护监视等安全设施设备。 -/
def norm_f0df844969d1_26 : Norm := ⟨"轨道交通运营单位", "按照有关规定在车站和列车内配备消防、防爆、防毒、报警、救援、逃生、防护监视等安全设施设备", .require⟩
theorem cases_f0df844969d1_26 : Cases norm_f0df844969d1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市交通运输主管部门应当加强对轨道交通运营安全的监督检查，按照国家规定定期组织开展轨道交通运营安全评价，发现问题的，督促轨道交通运营单位及时整改。 -/
def norm_f0df844969d1_27 : Norm := ⟨"市交通运输主管部门", "加强对轨道交通运营安全的监督检查，按照国家规定定期组织开展轨道交通运营安全评价，发现问题的，督促轨道交通运营单位及时整改", .require⟩
theorem cases_f0df844969d1_27 : Cases norm_f0df844969d1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　轨道交通运营单位应当建立日常巡查制度，对轨道交通设施设备和安全保护区进行安全巡查。 -/
def norm_f0df844969d1_32 : Norm := ⟨"轨道交通运营单位", "建立日常巡查制度，对轨道交通设施设备和安全保护区进行安全巡查", .require⟩
theorem cases_f0df844969d1_32 : Cases norm_f0df844969d1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当根据有关法律、法规，组织交通运输、应急管理等部门制定市轨道交通突发事件应急预案，建立应急处置联动机制。 -/
def norm_f0df844969d1_35 : Norm := ⟨"市人民政府", "根据有关法律、法规，组织交通运输、应急管理等部门制定市轨道交通突发事件应急预案，建立应急处置联动机制", .require⟩
theorem cases_f0df844969d1_35 : Cases norm_f0df844969d1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　轨道交通运营单位应当储备必要的应急物资，配备专业应急救援装备，建立应急救援队伍，完善应急值守和报告制度，加强应急培训，提高应急救援能力。 -/
def norm_f0df844969d1_36 : Norm := ⟨"轨道交通运营单位", "储备必要的应急物资，配备专业应急救援装备，建立应急救援队伍，完善应急值守和报告制度，加强应急培训，提高应急救援能力", .require⟩
theorem cases_f0df844969d1_36 : Cases norm_f0df844969d1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　交通运输主管部门应当会同公安、市场监督管理、卫生健康、应急管理、消防救援等部门定期组织开展轨道交通突发事件联动应急演练。 -/
def norm_f0df844969d1_37 : Norm := ⟨"交通运输主管部门", "会同公安、市场监督管理、卫生健康、应急管理、消防救援等部门定期组织开展轨道交通突发事件联动应急演练", .require⟩
theorem cases_f0df844969d1_37 : Cases norm_f0df844969d1_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　轨道交通运营单位应当加强轨道交通客流监测。 -/
def norm_f0df844969d1_39 : Norm := ⟨"轨道交通运营单位", "加强轨道交通客流监测", .require⟩
theorem cases_f0df844969d1_39 : Cases norm_f0df844969d1_39 .aligned .opposed := obligation _ _

end LocalLaw.Duty
