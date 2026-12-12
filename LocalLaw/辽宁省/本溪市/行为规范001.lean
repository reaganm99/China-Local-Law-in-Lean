import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
-/
/- 原文节选　第四条　市人民政府应当将中心城区山体保护工作，纳入国土空间规划，建立监督考核机制、工作协调机制和市、区政府及相关部门分级监督管理责任制。 -/
def norm_3672ba66ac04_4 : Norm := ⟨"市人民政府", "将中心城区山体保护工作，纳入国土空间规划，建立监督考核机制、工作协调机制和市、区政府及相关部门分级监督管理责任制", .require⟩
theorem cases_3672ba66ac04_4 : Cases norm_3672ba66ac04_4 .aligned .opposed := obligation _ _

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
-/
/- 原文节选　第七条　各级人民政府应当将符合条件的残疾人纳入最低生活保障范围，并给予分类救助。 -/
def norm_c08150552c65_7 : Norm := ⟨"各级人民政府", "将符合条件的残疾人纳入最低生活保障范围，并给予分类救助", .require⟩
theorem cases_c08150552c65_7 : Cases norm_c08150552c65_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当建立健全残疾人辅助器具供应服务机构，开展辅助器具的评估适配、展示、供应、研发、维修、改造和信息咨询等服务。 -/
def norm_c08150552c65_18 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全残疾人辅助器具供应服务机构，开展辅助器具的评估适配、展示、供应、研发、维修、改造和信息咨询等服务", .require⟩
theorem cases_c08150552c65_18 : Cases norm_c08150552c65_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公办学校应当招收能适应学校学习生活的残疾儿童、少年入学。 -/
def norm_c08150552c65_20 : Norm := ⟨"公办学校", "招收能适应学校学习生活的残疾儿童、少年入学", .require⟩
theorem cases_c08150552c65_20 : Cases norm_c08150552c65_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当建立残疾人职业康复劳动服务设施和庇护性劳动场所，安置智力疾病、稳定期精神疾病等残疾人从业。 -/
def norm_c08150552c65_26 : Norm := ⟨"各级人民政府", "建立残疾人职业康复劳动服务设施和庇护性劳动场所，安置智力疾病、稳定期精神疾病等残疾人从业", .require⟩
theorem cases_c08150552c65_26 : Cases norm_c08150552c65_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民政部门应当加强对民政福利企业的政策指导和监管。 -/
def norm_c08150552c65_27 : Norm := ⟨"民政部门", "加强对民政福利企业的政策指导和监管", .require⟩
theorem cases_c08150552c65_27 : Cases norm_c08150552c65_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　有关部门和产权单位应当加强对无障碍设施的管理和维护。 -/
def norm_c08150552c65_33 : Norm := ⟨"有关部门和产权单位", "加强对无障碍设施的管理和维护", .require⟩
theorem cases_c08150552c65_33 : Cases norm_c08150552c65_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当将重度贫困残疾人家庭住宅的无障碍设施改造列入救助项目。 -/
def norm_c08150552c65_35 : Norm := ⟨"各级人民政府", "将重度贫困残疾人家庭住宅的无障碍设施改造列入救助项目", .require⟩
theorem cases_c08150552c65_35 : Cases norm_c08150552c65_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府和有关部门应当将残疾人无障碍信息交流纳入信息化建设规划，创造条件为残疾人提供信息交流服务。 -/
def norm_c08150552c65_36 : Norm := ⟨"各级人民政府和有关部门", "将残疾人无障碍信息交流纳入信息化建设规划，创造条件为残疾人提供信息交流服务", .require⟩
theorem cases_c08150552c65_36 : Cases norm_c08150552c65_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　有关部门应当按照国家规定做好残疾人驾驶代步汽车的相关管理和服务工作。 -/
def norm_c08150552c65_38 : Norm := ⟨"有关部门", "按照国家规定做好残疾人驾驶代步汽车的相关管理和服务工作", .require⟩
theorem cases_c08150552c65_38 : Cases norm_c08150552c65_38 .aligned .opposed := obligation _ _

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
-/
/- 原文节选　第九条　国家机关应当落实国家工作人员学法用法考法制度，健全国家工作人员日常学法、领导干部集体学法、重大决策前学法等制度，通过法治培训、组织年度考法、旁听案件庭审等方式，增强国家工作人员的法治思维，提升法治素养和依法办事能力。 -/
def norm_8e2d0f0f9375_9 : Norm := ⟨"国家机关", "落实国家工作人员学法用法考法制度，健全国家工作人员日常学法、领导干部集体学法、重大决策前学法等制度，通过法治培训、组织年度考法、旁听案件庭审等方式，增强国家工作人员的法治思维，提升法治素养和依法办事能力", .require⟩
theorem cases_8e2d0f0f9375_9 : Cases norm_8e2d0f0f9375_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　教育部门应当贯彻落实青少年法治教育大纲，加强对学校法治教育教学活动的指导和监督，推动青少年法治教育实践基地建设，强化法治教育师资培养和培训，推进依法治教、依法治校。 -/
def norm_8e2d0f0f9375_10 : Norm := ⟨"教育部门", "贯彻落实青少年法治教育大纲，加强对学校法治教育教学活动的指导和监督，推动青少年法治教育实践基地建设，强化法治教育师资培养和培训，推进依法治教、依法治校", .require⟩
theorem cases_8e2d0f0f9375_10 : Cases norm_8e2d0f0f9375_10 .aligned .opposed := obligation _ _

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
-/
/- 原文节选　第五十八条　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。 -/
def norm_bc8565d3c73d_58 : Norm := ⟨"企业事业单位和其他生产经营者", "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_bc8565d3c73d_58 : Cases norm_bc8565d3c73d_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市人民政府应当根据本条例，制定相应的具体实施办法。 -/
def norm_bc8565d3c73d_62 : Norm := ⟨"市人民政府", "根据本条例，制定相应的具体实施办法", .require⟩
theorem cases_bc8565d3c73d_62 : Cases norm_bc8565d3c73d_62 .aligned .opposed := obligation _ _

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
-/
/- 原文节选　第二十五条　政府相关部门应当定期公布政府采购信息，支持中小企业参与政府采购。 -/
def norm_3f46e00aabba_25 : Norm := ⟨"政府相关部门", "定期公布政府采购信息，支持中小企业参与政府采购", .require⟩
theorem cases_3f46e00aabba_25 : Cases norm_3f46e00aabba_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　主管中小企业工作的部门应当依法会同统计部门建立健全中小企业统计体系，及时搜集、汇总、公开相关信息。 -/
def norm_3f46e00aabba_29 : Norm := ⟨"主管中小企业工作的部门", "依法会同统计部门建立健全中小企业统计体系，及时搜集、汇总、公开相关信息", .require⟩
theorem cases_3f46e00aabba_29 : Cases norm_3f46e00aabba_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　主管中小企业工作的部门应当设立法律法规政策咨询服务机构，建立专业信息服务平台，为中小企业生产经营发展提供优质高效的服务。 -/
def norm_3f46e00aabba_31 : Norm := ⟨"主管中小企业工作的部门", "设立法律法规政策咨询服务机构，建立专业信息服务平台，为中小企业生产经营发展提供优质高效的服务", .require⟩
theorem cases_3f46e00aabba_31 : Cases norm_3f46e00aabba_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　相关部门及执法单位不得假借监督、执法检查等名义，干扰中小企业正常的生产经营活动，努力营造中小企业发展的良好外部环境，切实保障中小企业的合法权益。 -/
def norm_3f46e00aabba_33 : Norm := ⟨"相关部门及执法单位", "假借监督、执法检查等名义，干扰中小企业正常的生产经营活动，努力营造中小企业发展的良好外部环境，切实保障中小企业的合法权益", .forbid⟩
theorem cases_3f46e00aabba_33 : Cases norm_3f46e00aabba_33 .opposed .aligned := prohibition _ _

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
-/
/- 原文节选　第二十一条　城市建设行政主管部门应当根据城市建设总体规划，对城市市政消火栓、消防水鹤、消防水池等公共消防设施提出建设、维修、改造计划，并与城市建设改造同步进行，由供水企业负责安装、维修和日常管理，所需费用由财政纳入预算。 -/
def norm_2e50890532d3_21 : Norm := ⟨"城市建设行政主管部门", "根据城市建设总体规划，对城市市政消火栓、消防水鹤、消防水池等公共消防设施提出建设、维修、改造计划，并与城市建设改造同步进行，由供水企业负责安装、维修和日常管理，所需费用由财政纳入预算", .require⟩
theorem cases_2e50890532d3_21 : Cases norm_2e50890532d3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得拒绝、阻碍经批准的城市供水设施的建设。 -/
def norm_2e50890532d3_25 : Norm := ⟨"任何单位和个人", "拒绝、阻碍经批准的城市供水设施的建设", .forbid⟩
theorem cases_2e50890532d3_25 : Cases norm_2e50890532d3_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　供水企业应当保证供水水质，并按照国家标准定期对供水水质实施检测。 -/
def norm_2e50890532d3_29 : Norm := ⟨"供水企业", "保证供水水质，并按照国家标准定期对供水水质实施检测", .require⟩
theorem cases_2e50890532d3_29 : Cases norm_2e50890532d3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供水企业应当按照国家有关规定设置供水管网水压测压点，做好水压监测工作，确保供水管网的压力符合国家规定的标准。 -/
def norm_2e50890532d3_30 : Norm := ⟨"供水企业", "按照国家有关规定设置供水管网水压测压点，做好水压监测工作，确保供水管网的压力符合国家规定的标准", .require⟩
theorem cases_2e50890532d3_30 : Cases norm_2e50890532d3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供水企业应当保持不间断供水。 -/
def norm_2e50890532d3_31 : Norm := ⟨"供水企业", "保持不间断供水", .require⟩
theorem cases_2e50890532d3_31 : Cases norm_2e50890532d3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市供水企业应当接受用户的监督。 -/
def norm_2e50890532d3_32 : Norm := ⟨"城市供水企业", "接受用户的监督", .require⟩
theorem cases_2e50890532d3_32 : Cases norm_2e50890532d3_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供水企业应当按照国家有关规定申领《收费许可证》，并按批准的价格标准和用户的实际用水量收取水费。 -/
def norm_2e50890532d3_40 : Norm := ⟨"供水企业", "按照国家有关规定申领《收费许可证》，并按批准的价格标准和用户的实际用水量收取水费", .require⟩
theorem cases_2e50890532d3_40 : Cases norm_2e50890532d3_40 .aligned .opposed := obligation _ _

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
-/
/- 原文节选　第六条　供热行政主管部门应当根据城市供热专项规划统筹安排热源建设和管网布局，合理确定供热单位供热范围。 -/
def norm_d01c37a854c2_6 : Norm := ⟨"供热行政主管部门", "根据城市供热专项规划统筹安排热源建设和管网布局，合理确定供热单位供热范围", .require⟩
theorem cases_d01c37a854c2_6 : Cases norm_d01c37a854c2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　热源单位应当优先保障城市供热需求，按照合同规定，向供热单位提供热能。 -/
def norm_d01c37a854c2_13 : Norm := ⟨"热源单位", "优先保障城市供热需求，按照合同规定，向供热单位提供热能", .require⟩
theorem cases_d01c37a854c2_13 : Cases norm_d01c37a854c2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供热行政主管部门应当建立城市供热监管平台,实现网络化监督管理。 -/
def norm_d01c37a854c2_16 : Norm := ⟨"供热行政主管部门", "建立城市供热监管平台,实现网络化监督管理", .require⟩
theorem cases_d01c37a854c2_16 : Cases norm_d01c37a854c2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热单位应当按照规定的供热价格和计费办法收取采暖费。 -/
def norm_d01c37a854c2_27 : Norm := ⟨"供热单位", "按照规定的供热价格和计费办法收取采暖费", .require⟩
theorem cases_d01c37a854c2_27 : Cases norm_d01c37a854c2_27 .aligned .opposed := obligation _ _

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
-/
/- 原文节选　第五条　市人民政府应当将公共交通经费纳入财政保障体系。 -/
def norm_85417078c8b3_5 : Norm := ⟨"市人民政府", "将公共交通经费纳入财政保障体系", .require⟩
theorem cases_85417078c8b3_5 : Cases norm_85417078c8b3_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市交通运输行政主管部门应当根据城市总体规划和土地利用规划编制城市公共交通专项规划。 -/
def norm_85417078c8b3_7 : Norm := ⟨"市交通运输行政主管部门", "根据城市总体规划和土地利用规划编制城市公共交通专项规划", .require⟩
theorem cases_85417078c8b3_7 : Cases norm_85417078c8b3_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市土地行政主管部门应当建立公共交通设施用地优先保障制度，将公共交通设施用地纳入土地利用年度计划和建设用地供应计划。 -/
def norm_85417078c8b3_9 : Norm := ⟨"市土地行政主管部门", "建立公共交通设施用地优先保障制度，将公共交通设施用地纳入土地利用年度计划和建设用地供应计划", .require⟩
theorem cases_85417078c8b3_9 : Cases norm_85417078c8b3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市交通运输行政主管部门应当根据公共交通专项规划在城市道路和公路上设置候车亭、站台、站牌。 -/
def norm_85417078c8b3_10 : Norm := ⟨"市交通运输行政主管部门", "根据公共交通专项规划在城市道路和公路上设置候车亭、站台、站牌", .require⟩
theorem cases_85417078c8b3_10 : Cases norm_85417078c8b3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市道路运输管理机构应当根据城市公共交通专项规划和公众基本出行需求，在符合城市公共交通车辆通行条件，广泛征求公众意见后，开辟和设置公共交通线路和站点，并向社会公告。 -/
def norm_85417078c8b3_14 : Norm := ⟨"市道路运输管理机构", "根据城市公共交通专项规划和公众基本出行需求，在符合城市公共交通车辆通行条件，广泛征求公众意见后，开辟和设置公共交通线路和站点，并向社会公告", .require⟩
theorem cases_85417078c8b3_14 : Cases norm_85417078c8b3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当会同交通运输、规划、住建等部门根据本市道路条件、交通状况等实际情况，进行调查和评估后，按照国家和省有关规定，设置公共交通专用车道或公共交通优先车道。 -/
def norm_85417078c8b3_17 : Norm := ⟨"公安机关", "会同交通运输、规划、住建等部门根据本市道路条件、交通状况等实际情况，进行调查和评估后，按照国家和省有关规定，设置公共交通专用车道或公共交通优先车道", .require⟩
theorem cases_85417078c8b3_17 : Cases norm_85417078c8b3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当加强对公交专用车道的管理，制定相应的保障措施，对未设置城市公共交通专用车道的路段，要采取其他措施保障公共交通车辆优先通过。 -/
def norm_85417078c8b3_20 : Norm := ⟨"公安机关", "加强对公交专用车道的管理，制定相应的保障措施，对未设置城市公共交通专用车道的路段，要采取其他措施保障公共交通车辆优先通过", .require⟩
theorem cases_85417078c8b3_20 : Cases norm_85417078c8b3_20 .aligned .opposed := obligation _ _

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
-/
/- 原文节选　第五条　市人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展规划，完善城市市容和环境卫生基础设施，提高城市市容和环境卫生工作管理水平，保障城市市容和环境卫生工作所需经费。 -/
def norm_706c2240a204_5 : Norm := ⟨"市人民政府", "将城市市容和环境卫生事业纳入国民经济和社会发展规划，完善城市市容和环境卫生基础设施，提高城市市容和环境卫生工作管理水平，保障城市市容和环境卫生工作所需经费", .require⟩
theorem cases_706c2240a204_5 : Cases norm_706c2240a204_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市容和环境卫生管理机构应当加强对责任区内市容和环境卫生的管理和监督。 -/
def norm_706c2240a204_9 : Norm := ⟨"市容和环境卫生管理机构", "加强对责任区内市容和环境卫生的管理和监督", .require⟩
theorem cases_706c2240a204_9 : Cases norm_706c2240a204_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据实际需要和条件，合理设置集贸市场、早市、夜市、特色经营街等经营场所。 -/
def norm_706c2240a204_12 : Norm := ⟨"县级以上人民政府", "根据实际需要和条件，合理设置集贸市场、早市、夜市、特色经营街等经营场所", .require⟩
theorem cases_706c2240a204_12 : Cases norm_706c2240a204_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自在城市道路、广场等公共场所及周边停放机动车辆。 -/
def norm_706c2240a204_13 : Norm := ⟨"任何单位和个人", "擅自在城市道路、广场等公共场所及周边停放机动车辆", .forbid⟩
theorem cases_706c2240a204_13 : Cases norm_706c2240a204_13 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　各级人民政府应当及时组织冬季除雪工作，确保道路畅通。 -/
def norm_706c2240a204_27 : Norm := ⟨"各级人民政府", "及时组织冬季除雪工作，确保道路畅通", .require⟩
theorem cases_706c2240a204_27 : Cases norm_706c2240a204_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市市容和环境卫生行政主管部门应当根据环境卫生设施设置规划和标准，组织建设垃圾中转站、垃圾粪便处理厂（场）、公共厕所等环境卫生设施。 -/
def norm_706c2240a204_31 : Norm := ⟨"市市容和环境卫生行政主管部门", "根据环境卫生设施设置规划和标准，组织建设垃圾中转站、垃圾粪便处理厂（场）、公共厕所等环境卫生设施", .require⟩
theorem cases_706c2240a204_31 : Cases norm_706c2240a204_31 .aligned .opposed := obligation _ _

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
-/
/- 原文节选　第五条　房屋登记机构应当建立城市规划区国有土地范围内统一的房屋登记簿。 -/
def norm_20d1ccc376ad_5 : Norm := ⟨"房屋登记机构", "建立城市规划区国有土地范围内统一的房屋登记簿", .require⟩
theorem cases_20d1ccc376ad_5 : Cases norm_20d1ccc376ad_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　房屋使用人不得擅自将代管和拨用的房产转让、转租、抵押和典当。 -/
def norm_20d1ccc376ad_17 : Norm := ⟨"房屋使用人", "擅自将代管和拨用的房产转让、转租、抵押和典当", .forbid⟩
theorem cases_20d1ccc376ad_17 : Cases norm_20d1ccc376ad_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　房产中介服务机构应当向当事人如实告知与房产中介相关的情况，执行价格主管部门确定的中介服务价格，依法签订房产中介合同。 -/
def norm_20d1ccc376ad_26 : Norm := ⟨"房产中介服务机构", "向当事人如实告知与房产中介相关的情况，执行价格主管部门确定的中介服务价格，依法签订房产中介合同", .require⟩
theorem cases_20d1ccc376ad_26 : Cases norm_20d1ccc376ad_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　房产行政主管部门应当按照国家有关规定组织建立房屋共用部位、共用设施设备专项维修资金（简称维修资金）。 -/
def norm_20d1ccc376ad_35 : Norm := ⟨"房产行政主管部门", "按照国家有关规定组织建立房屋共用部位、共用设施设备专项维修资金（简称维修资金）", .require⟩
theorem cases_20d1ccc376ad_35 : Cases norm_20d1ccc376ad_35 .aligned .opposed := obligation _ _

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
-/
/- 原文节选　第十六条　房屋室内装饰装修当事人应当签订装饰装修合同。 -/
def norm_41179af19f2f_16 : Norm := ⟨"房屋室内装饰装修当事人", "签订装饰装修合同", .require⟩
theorem cases_41179af19f2f_16 : Cases norm_41179af19f2f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公共建筑房屋室内装饰装修企业应当在施工现场设立公示牌，公示企业名称、施工负责人姓名、联系方式。 -/
def norm_41179af19f2f_22 : Norm := ⟨"公共建筑房屋室内装饰装修企业", "在施工现场设立公示牌，公示企业名称、施工负责人姓名、联系方式", .require⟩
theorem cases_41179af19f2f_22 : Cases norm_41179af19f2f_22 .aligned .opposed := obligation _ _

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
-/
/- 原文节选　第五条　市人民政府应当将停车场建设纳入经济和社会发展规划，坚持老城区改造与新城区建设并重、政府投入与社会投入相结合，科学规划与严格管理相统一。 -/
def norm_e342a16ff523_5 : Norm := ⟨"市人民政府", "将停车场建设纳入经济和社会发展规划，坚持老城区改造与新城区建设并重、政府投入与社会投入相结合，科学规划与严格管理相统一", .require⟩
theorem cases_e342a16ff523_5 : Cases norm_e342a16ff523_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市规划建设行政主管部门应当会同市公安、消防等有关部门，根据城市总体规划、城市道路交通安全和城市建设发展的需要编制停车场专项规划，报市人民政府批准后实施。 -/
def norm_e342a16ff523_6 : Norm := ⟨"市规划建设行政主管部门", "会同市公安、消防等有关部门，根据城市总体规划、城市道路交通安全和城市建设发展的需要编制停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_e342a16ff523_6 : Cases norm_e342a16ff523_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市规划建设行政主管部门应当根据停车场建设专项规划、国家停车场配建行业标准和市交通状况影响评价，会同市公安机关车辆停放管理机构确定停车场配建方案。 -/
def norm_e342a16ff523_7 : Norm := ⟨"市规划建设行政主管部门", "根据停车场建设专项规划、国家停车场配建行业标准和市交通状况影响评价，会同市公安机关车辆停放管理机构确定停车场配建方案", .require⟩
theorem cases_e342a16ff523_7 : Cases norm_e342a16ff523_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当保障公益性停车设施建设和维护所需资金，纳入财政预算，专款专用。 -/
def norm_e342a16ff523_10 : Norm := ⟨"市人民政府", "保障公益性停车设施建设和维护所需资金，纳入财政预算，专款专用", .require⟩
theorem cases_e342a16ff523_10 : Cases norm_e342a16ff523_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市公安机关车辆停放管理机构应当根据道路临时停放方案并按照国家标准设置停车泊位标志、标线，并保持清晰、醒目、准确、完好。 -/
def norm_e342a16ff523_29 : Norm := ⟨"市公安机关车辆停放管理机构", "根据道路临时停放方案并按照国家标准设置停车泊位标志、标线，并保持清晰、醒目、准确、完好", .require⟩
theorem cases_e342a16ff523_29 : Cases norm_e342a16ff523_29 .aligned .opposed := obligation _ _

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
-/
/- 原文节选　第六条　单位和个人应当爱护城市绿化植物和设施，有权对破坏行为进行劝阻、投诉和举报。 -/
def norm_ccc165c7283c_6 : Norm := ⟨"单位和个人", "爱护城市绿化植物和设施，有权对破坏行为进行劝阻、投诉和举报", .require⟩
theorem cases_ccc165c7283c_6 : Cases norm_ccc165c7283c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市绿化行政主管部门应当依据土地利用总体规划、城市总体规划和国家《城市绿地系统规划编制纲要》的要求，会同有关部门组织编制城市绿地系统规划，明确绿化目标、绿地规划布局、各类绿地的面积和控制原则等内容。 -/
def norm_ccc165c7283c_7 : Norm := ⟨"城市绿化行政主管部门", "依据土地利用总体规划、城市总体规划和国家《城市绿地系统规划编制纲要》的要求，会同有关部门组织编制城市绿地系统规划，明确绿化目标、绿地规划布局、各类绿地的面积和控制原则等内容", .require⟩
theorem cases_ccc165c7283c_7 : Cases norm_ccc165c7283c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市绿化行政主管部门和区人民政府应当加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络。 -/
def norm_ccc165c7283c_25 : Norm := ⟨"城市绿化行政主管部门和区人民政府", "加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络", .require⟩
theorem cases_ccc165c7283c_25 : Cases norm_ccc165c7283c_25 .aligned .opposed := obligation _ _

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
-/
/- 原文节选　第十一条　太子河景区管理机构应当按照景区专项规划确定功能区划。 -/
def norm_a96037fe70b4_11 : Norm := ⟨"太子河景区管理机构", "按照景区专项规划确定功能区划", .require⟩
theorem cases_a96037fe70b4_11 : Cases norm_a96037fe70b4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　景区管理机构应当对园林绿化植物进行养护，对枯死缺株的植物及时补植，对损坏的绿化设施及时维修。 -/
def norm_a96037fe70b4_14 : Norm := ⟨"景区管理机构", "对园林绿化植物进行养护，对枯死缺株的植物及时补植，对损坏的绿化设施及时维修", .require⟩
theorem cases_a96037fe70b4_14 : Cases norm_a96037fe70b4_14 .aligned .opposed := obligation _ _

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
-/
/- 原文节选　第十四条　生产经营单位应当按照有关规定对从业人员进行安全生产教育培训。 -/
def norm_65ffe5cd980a_14 : Norm := ⟨"生产经营单位", "按照有关规定对从业人员进行安全生产教育培训", .require⟩
theorem cases_65ffe5cd980a_14 : Cases norm_65ffe5cd980a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当按照国家有关规定对所生产经营的易燃易爆物品、危险化学品和放射性物品等危险物品进行登记注册，设置中文安全标签，提供安全技术说明书。 -/
def norm_65ffe5cd980a_18 : Norm := ⟨"生产经营单位", "按照国家有关规定对所生产经营的易燃易爆物品、危险化学品和放射性物品等危险物品进行登记注册，设置中文安全标签，提供安全技术说明书", .require⟩
theorem cases_65ffe5cd980a_18 : Cases norm_65ffe5cd980a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　应急管理部门和其他负有安全生产监督管理职责的部门应当对生产经营单位的安全生产工作，以及容易发生事故的生产经营场所、设备、设施进行安全生产检查。 -/
def norm_65ffe5cd980a_22 : Norm := ⟨"应急管理部门和其他负有安全生产监督管理职责的部门", "对生产经营单位的安全生产工作，以及容易发生事故的生产经营场所、设备、设施进行安全生产检查", .require⟩
theorem cases_65ffe5cd980a_22 : Cases norm_65ffe5cd980a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生产经营单位应当组织开展本单位的应急预案、应急知识、自救互救和避险逃生技能的培训活动，使有关人员了解应急预案内容，熟悉应急职责、应急处置程序和岗位应急处置措施。 -/
def norm_65ffe5cd980a_27 : Norm := ⟨"生产经营单位", "组织开展本单位的应急预案、应急知识、自救互救和避险逃生技能的培训活动，使有关人员了解应急预案内容，熟悉应急职责、应急处置程序和岗位应急处置措施", .require⟩
theorem cases_65ffe5cd980a_27 : Cases norm_65ffe5cd980a_27 .aligned .opposed := obligation _ _

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
-/
/- 原文节选　第四条　地方各级人民政府应当实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，以创业带动就业，扶持困难群体就业，多渠道扩大就业。 -/
def norm_95bc22e31300_4 : Norm := ⟨"地方各级人民政府", "实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，以创业带动就业，扶持困难群体就业，多渠道扩大就业", .require⟩
theorem cases_95bc22e31300_4 : Cases norm_95bc22e31300_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　地方各级人民政府应当鼓励用人单位增加就业岗位、吸纳就业，鼓励劳动者自谋职业、自主创业。 -/
def norm_95bc22e31300_13 : Norm := ⟨"地方各级人民政府", "鼓励用人单位增加就业岗位、吸纳就业，鼓励劳动者自谋职业、自主创业", .require⟩
theorem cases_95bc22e31300_13 : Cases norm_95bc22e31300_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共就业服务机构应当加强公共就业服务场所建设，集中为用人单位和劳动者提供一站式就业服务。 -/
def norm_95bc22e31300_21 : Norm := ⟨"公共就业服务机构", "加强公共就业服务场所建设，集中为用人单位和劳动者提供一站式就业服务", .require⟩
theorem cases_95bc22e31300_21 : Cases norm_95bc22e31300_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　人力资源和社会保障部门应当建立健全就业登记和失业登记制度，完善就业管理和失业管理。 -/
def norm_95bc22e31300_24 : Norm := ⟨"人力资源和社会保障部门", "建立健全就业登记和失业登记制度，完善就业管理和失业管理", .require⟩
theorem cases_95bc22e31300_24 : Cases norm_95bc22e31300_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　用人单位招用劳动者应当为其办理就业登记。 -/
def norm_95bc22e31300_25 : Norm := ⟨"用人单位招用劳动者", "为其办理就业登记", .require⟩
theorem cases_95bc22e31300_25 : Cases norm_95bc22e31300_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　职业中介机构应当在服务场所明示营业执照、职业中介许可证、服务项目、收费标准、工作人员信息、监督机关名称和投诉电话等，并接受人力资源和社会保障行政部门及其他有关部门的指导、管理、监督和检查。 -/
def norm_95bc22e31300_28 : Norm := ⟨"职业中介机构", "在服务场所明示营业执照、职业中介许可证、服务项目、收费标准、工作人员信息、监督机关名称和投诉电话等，并接受人力资源和社会保障行政部门及其他有关部门的指导、管理、监督和检查", .require⟩
theorem cases_95bc22e31300_28 : Cases norm_95bc22e31300_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　人力资源和社会保障部门应当建立就业促进服务举报投诉制度，设立举报电话和投诉电子邮箱。 -/
def norm_95bc22e31300_30 : Norm := ⟨"人力资源和社会保障部门", "建立就业促进服务举报投诉制度，设立举报电话和投诉电子邮箱", .require⟩
theorem cases_95bc22e31300_30 : Cases norm_95bc22e31300_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　地方各级人民政府应当依法发展职业教育，开展职业培训，建立健全覆盖城乡劳动者的公共职业教育、培训体系。 -/
def norm_95bc22e31300_32 : Norm := ⟨"地方各级人民政府", "依法发展职业教育，开展职业培训，建立健全覆盖城乡劳动者的公共职业教育、培训体系", .require⟩
theorem cases_95bc22e31300_32 : Cases norm_95bc22e31300_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　地方各级人民政府应当组织和引导失业人员、农村劳动者参加技能培训、创业培训，鼓励各类培训机构为其提供就业技能培训、创业培训，增强就业能力和创业能力。 -/
def norm_95bc22e31300_34 : Norm := ⟨"地方各级人民政府", "组织和引导失业人员、农村劳动者参加技能培训、创业培训，鼓励各类培训机构为其提供就业技能培训、创业培训，增强就业能力和创业能力", .require⟩
theorem cases_95bc22e31300_34 : Cases norm_95bc22e31300_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　地方各级人民政府应当建立健全覆盖城乡的就业援助制度，采取税费优惠和减免、技能培训补贴、创业担保贷款、社会保险补贴、岗位补贴等办法，通过职业介绍、职业指导、定向培训和公益性岗位安置等多种途径，对有就业愿望和就业能力的就业困难人员实行优先扶持和重点帮助。 -/
def norm_95bc22e31300_38 : Norm := ⟨"地方各级人民政府", "建立健全覆盖城乡的就业援助制度，采取税费优惠和减免、技能培训补贴、创业担保贷款、社会保险补贴、岗位补贴等办法，通过职业介绍、职业指导、定向培训和公益性岗位安置等多种途径，对有就业愿望和就业能力的就业困难人员实行优先扶持和重点帮助", .require⟩
theorem cases_95bc22e31300_38 : Cases norm_95bc22e31300_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　地方各级人民政府应当采取多种促进就业措施，拓宽公益性岗位范围，开发公共服务、便民、管理等不同类型的就业岗位。 -/
def norm_95bc22e31300_41 : Norm := ⟨"地方各级人民政府", "采取多种促进就业措施，拓宽公益性岗位范围，开发公共服务、便民、管理等不同类型的就业岗位", .require⟩
theorem cases_95bc22e31300_41 : Cases norm_95bc22e31300_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建立就业与低保联动机制，鼓励和促进就业困难人员积极主动就业。 -/
def norm_95bc22e31300_43 : Norm := ⟨"市人民政府", "建立就业与低保联动机制，鼓励和促进就业困难人员积极主动就业", .require⟩
theorem cases_95bc22e31300_43 : Cases norm_95bc22e31300_43 .aligned .opposed := obligation _ _

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
-/
/- 原文节选　第七条　市人民政府应当根据经济社会发展状况，组织市政设施行政主管部门和有关部门编制市政设施发展规划，并纳入城市总体规划。 -/
def norm_e302e78354fc_7 : Norm := ⟨"市人民政府", "根据经济社会发展状况，组织市政设施行政主管部门和有关部门编制市政设施发展规划，并纳入城市总体规划", .require⟩
theorem cases_e302e78354fc_7 : Cases norm_e302e78354fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当加强市政设施建设、养护、维修的科学规划和管理，建立统筹协调机制。 -/
def norm_e302e78354fc_10 : Norm := ⟨"市人民政府", "加强市政设施建设、养护、维修的科学规划和管理，建立统筹协调机制", .require⟩
theorem cases_e302e78354fc_10 : Cases norm_e302e78354fc_10 .aligned .opposed := obligation _ _

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
-/
/- 原文节选　第七条　公民应当遵守法律法规，尊重公序良俗，积极践行社会公德、职业道德、家庭美德、个人品德，自觉抵制不文明行为。 -/
def norm_757fea11c5aa_7 : Norm := ⟨"公民", "遵守法律法规，尊重公序良俗，积极践行社会公德、职业道德、家庭美德、个人品德，自觉抵制不文明行为", .require⟩
theorem cases_757fea11c5aa_7 : Cases norm_757fea11c5aa_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市精神文明建设指导委员会办事机构应当定期对全市文明促进工作进行评估，必要时提出需要重点治理的不文明行为清单，并向社会公布。 -/
def norm_757fea11c5aa_11 : Norm := ⟨"市精神文明建设指导委员会办事机构", "定期对全市文明促进工作进行评估，必要时提出需要重点治理的不文明行为清单，并向社会公布", .require⟩
theorem cases_757fea11c5aa_11 : Cases norm_757fea11c5aa_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（区）精神文明建设指导委员会应当建立健全道德模范、本溪好人等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制，广泛宣传先进人物的先进事迹和突出贡献，树立鲜明的时代价值取向。 -/
def norm_757fea11c5aa_23 : Norm := ⟨"县（区）精神文明建设指导委员会", "建立健全道德模范、本溪好人等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制，广泛宣传先进人物的先进事迹和突出贡献，树立鲜明的时代价值取向", .require⟩
theorem cases_757fea11c5aa_23 : Cases norm_757fea11c5aa_23 .aligned .opposed := obligation _ _

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
-/
/- 原文节选　第七条　国有林业企业事业单位应当编制森林经营方案，明确森林培育和管护的经营措施，报县级以上人民政府林业主管部门批准后实施。 -/
def norm_fcf47e6b22a1_7 : Norm := ⟨"国有林业企业事业单位", "编制森林经营方案，明确森林培育和管护的经营措施，报县级以上人民政府林业主管部门批准后实施", .require⟩
theorem cases_fcf47e6b22a1_7 : Cases norm_fcf47e6b22a1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　发证部门必须审核发放由省林业主管部门统一印制的林木采伐许可证。 -/
def norm_fcf47e6b22a1_15 : Norm := ⟨"发证部门", "审核发放由省林业主管部门统一印制的林木采伐许可证", .require⟩
theorem cases_fcf47e6b22a1_15 : Cases norm_fcf47e6b22a1_15 .aligned .opposed := obligation _ _

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
-/
/- 原文节选　第三十四条　任何单位和个人不得制造、运输、销售封建迷信殡葬用品。 -/
def norm_8e4aec44149c_34 : Norm := ⟨"任何单位和个人", "制造、运输、销售封建迷信殡葬用品", .forbid⟩
theorem cases_8e4aec44149c_34 : Cases norm_8e4aec44149c_34 .opposed .aligned := prohibition _ _

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
-/
/- 原文节选　第六条　县级以上气象主管机构和其他相关单位应当采取多种形式向社会宣传气象灾害防御法律法规，普及气象灾害防御知识，增强社会公众防御气象灾害意识。 -/
def norm_85c3ef75d930_6 : Norm := ⟨"县级以上气象主管机构和其他相关单位", "采取多种形式向社会宣传气象灾害防御法律法规，普及气象灾害防御知识，增强社会公众防御气象灾害意识", .require⟩
theorem cases_85c3ef75d930_6 : Cases norm_85c3ef75d930_6 .aligned .opposed := obligation _ _

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
-/
/- 原文节选　第七条　市水行政主管部门应当会同环境保护、规划建设、卫生等部门，根据生态环境功能区规划、地面水域状况和使用功能对本市水域进行分类，确定地表水体功能区，报市人民政府批准后实施。 -/
def norm_cc71a3922a2c_7 : Norm := ⟨"市水行政主管部门", "会同环境保护、规划建设、卫生等部门，根据生态环境功能区规划、地面水域状况和使用功能对本市水域进行分类，确定地表水体功能区，报市人民政府批准后实施", .require⟩
theorem cases_cc71a3922a2c_7 : Cases norm_cc71a3922a2c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市环境保护行政主管部门应当会同市水行政、国土资源、规划建设、卫生等部门，根据城市发展要求提出地表水和地下水环境功能区划方案，报市人民政府批准后实施。 -/
def norm_cc71a3922a2c_8 : Norm := ⟨"市环境保护行政主管部门", "会同市水行政、国土资源、规划建设、卫生等部门，根据城市发展要求提出地表水和地下水环境功能区划方案，报市人民政府批准后实施", .require⟩
theorem cases_cc71a3922a2c_8 : Cases norm_cc71a3922a2c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市环境保护行政主管部门应当会同市发展改革、经济和信息化、规划建设、水行政等部门和县（区）人民政府，根据水环境功能区划、省水污染防治规划和省水污染物排放总量控制计划，编制本市水污染防治规划和水污染物排放总量控制计划，报市人民政府批准后执行。 -/
def norm_cc71a3922a2c_9 : Norm := ⟨"市环境保护行政主管部门", "会同市发展改革、经济和信息化、规划建设、水行政等部门和县（区）人民政府，根据水环境功能区划、省水污染防治规划和省水污染物排放总量控制计划，编制本市水污染防治规划和水污染物排放总量控制计划，报市人民政府批准后执行", .require⟩
theorem cases_cc71a3922a2c_9 : Cases norm_cc71a3922a2c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排放水污染物的单位和个人应当按照规定标准，缴纳污水处理费。 -/
def norm_cc71a3922a2c_21 : Norm := ⟨"排放水污染物的单位和个人", "按照规定标准，缴纳污水处理费", .require⟩
theorem cases_cc71a3922a2c_21 : Cases norm_cc71a3922a2c_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市水行政主管部门应当根据流域综合整治规划进行水体生态修复，通过采取生态保护措施，改善水体水质，达到水功能区划水质标准。 -/
def norm_cc71a3922a2c_33 : Norm := ⟨"市水行政主管部门", "根据流域综合整治规划进行水体生态修复，通过采取生态保护措施，改善水体水质，达到水功能区划水质标准", .require⟩
theorem cases_cc71a3922a2c_33 : Cases norm_cc71a3922a2c_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县以上农业主管部门和乡（镇）人民政府应当指导农业生产者科学、合理使用化肥和农药，发展生态农业，控制化肥、农药对水体的污染。 -/
def norm_cc71a3922a2c_43 : Norm := ⟨"县以上农业主管部门和乡（镇）人民政府", "指导农业生产者科学、合理使用化肥和农药，发展生态农业，控制化肥、农药对水体的污染", .require⟩
theorem cases_cc71a3922a2c_43 : Cases norm_cc71a3922a2c_43 .aligned .opposed := obligation _ _

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
-/
/- 原文节选　第十六条　开发建设单位应当在物业交付使用15日前，与选聘的前期物业服务企业按有关规定完成物业共用部位、共用设施设备的承接查验工作。 -/
def norm_aebbb4524b01_16 : Norm := ⟨"开发建设单位", "在物业交付使用15日前，与选聘的前期物业服务企业按有关规定完成物业共用部位、共用设施设备的承接查验工作", .require⟩
theorem cases_aebbb4524b01_16 : Cases norm_aebbb4524b01_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　物业服务企业应当在物业管理区域内的显著位置，公示服务内容、服务标准、收费项目、计费方式和收费标准等有关事项。 -/
def norm_aebbb4524b01_39 : Norm := ⟨"物业服务企业", "在物业管理区域内的显著位置，公示服务内容、服务标准、收费项目、计费方式和收费标准等有关事项", .require⟩
theorem cases_aebbb4524b01_39 : Cases norm_aebbb4524b01_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　开发建设单位应当建立健全物业售后维修服务体系，按照国家和省有关规定的保修期限、范围，承担物业的保修责任，物业保修期自竣工验收合格之日起算起。 -/
def norm_aebbb4524b01_48 : Norm := ⟨"开发建设单位", "建立健全物业售后维修服务体系，按照国家和省有关规定的保修期限、范围，承担物业的保修责任，物业保修期自竣工验收合格之日起算起", .require⟩
theorem cases_aebbb4524b01_48 : Cases norm_aebbb4524b01_48 .aligned .opposed := obligation _ _

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
-/
/- 原文节选　第五条　市人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，建立生活垃圾分类管理工作协调机制，确定生活垃圾分类管理目标，统筹实施规划布局，制定促进生活垃圾减量化、资源化、无害化的政策和措施，保障生活垃圾分类管理工作的资金投入。 -/
def norm_b347e2929cd9_5 : Norm := ⟨"市人民政府", "将生活垃圾分类管理工作纳入国民经济和社会发展规划，建立生活垃圾分类管理工作协调机制，确定生活垃圾分类管理目标，统筹实施规划布局，制定促进生活垃圾减量化、资源化、无害化的政策和措施，保障生活垃圾分类管理工作的资金投入", .require⟩
theorem cases_b347e2929cd9_5 : Cases norm_b347e2929cd9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所。 -/
def norm_b347e2929cd9_10 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处理设施、场所", .forbid⟩
theorem cases_b347e2929cd9_10 : Cases norm_b347e2929cd9_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　市住房和城乡建设部门应当制定本市生活垃圾指导目录，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布。 -/
def norm_b347e2929cd9_12 : Norm := ⟨"市住房和城乡建设部门", "制定本市生活垃圾指导目录，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布", .require⟩
theorem cases_b347e2929cd9_12 : Cases norm_b347e2929cd9_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生态环境主管部门应当按照有关规定对生活垃圾集中转运设施、终端处理设施以及生活垃圾分类处置企业进行监督管理。 -/
def norm_b347e2929cd9_34 : Norm := ⟨"生态环境主管部门", "按照有关规定对生活垃圾集中转运设施、终端处理设施以及生活垃圾分类处置企业进行监督管理", .require⟩
theorem cases_b347e2929cd9_34 : Cases norm_b347e2929cd9_34 .aligned .opposed := obligation _ _

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
-/
/- 原文节选　第九条　市电力管理部门应当会同有关部门制定电力突发事故应急预案，经市人民政府批准后组织实施。 -/
def norm_fd4160b97f50_9 : Norm := ⟨"市电力管理部门", "会同有关部门制定电力突发事故应急预案，经市人民政府批准后组织实施", .require⟩
theorem cases_fd4160b97f50_9 : Cases norm_fd4160b97f50_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　电力企业应当对所管理的电力设施定期进行维护、检修，落实技术防范措施，及时排除隐患，保证电力生产安全运行。 -/
def norm_fd4160b97f50_23 : Norm := ⟨"电力企业", "对所管理的电力设施定期进行维护、检修，落实技术防范措施，及时排除隐患，保证电力生产安全运行", .require⟩
theorem cases_fd4160b97f50_23 : Cases norm_fd4160b97f50_23 .aligned .opposed := obligation _ _

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
-/
/- 原文节选　第八条　矿山企业应当全面履行绿色矿山建设义务，承担绿色矿山建设的主体责任。 -/
def norm_04824f619835_8 : Norm := ⟨"矿山企业", "全面履行绿色矿山建设义务，承担绿色矿山建设的主体责任", .require⟩
theorem cases_04824f619835_8 : Cases norm_04824f619835_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采矿权人应当建立矿山生产全过程能耗核算体系，通过采取节能减排措施，控制并减少单位产品能耗、物耗、水耗，“三废”排放符合生态环境保护部门的有关标准、规定和要求。 -/
def norm_04824f619835_14 : Norm := ⟨"采矿权人", "建立矿山生产全过程能耗核算体系，通过采取节能减排措施，控制并减少单位产品能耗、物耗、水耗，“三废”排放符合生态环境保护部门的有关标准、规定和要求", .require⟩
theorem cases_04824f619835_14 : Cases norm_04824f619835_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　采矿权人应当建立健全科技研发队伍、推广科技成果转化、加大技术改造力度、推动产品深加工、提高资源利用效率，鼓励做长产业链，加快推动产业绿色升级。 -/
def norm_04824f619835_15 : Norm := ⟨"采矿权人", "建立健全科技研发队伍、推广科技成果转化、加大技术改造力度、推动产品深加工、提高资源利用效率，鼓励做长产业链，加快推动产业绿色升级", .require⟩
theorem cases_04824f619835_15 : Cases norm_04824f619835_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　采矿权人应当建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系。 -/
def norm_04824f619835_16 : Norm := ⟨"采矿权人", "建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系", .require⟩
theorem cases_04824f619835_16 : Cases norm_04824f619835_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　采矿权人应当依据国家、省有关规定，提取矿山地质环境治理修复基金，专项用于矿区生态修复，并计入企业成本。 -/
def norm_04824f619835_20 : Norm := ⟨"采矿权人", "依据国家、省有关规定，提取矿山地质环境治理修复基金，专项用于矿区生态修复，并计入企业成本", .require⟩
theorem cases_04824f619835_20 : Cases norm_04824f619835_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　采矿权人应当根据矿山地质环境保护与土地复垦方案编制年度治理计划，明确年度治理内容、范围、基金使用计划。 -/
def norm_04824f619835_21 : Norm := ⟨"采矿权人", "根据矿山地质环境保护与土地复垦方案编制年度治理计划，明确年度治理内容、范围、基金使用计划", .require⟩
theorem cases_04824f619835_21 : Cases norm_04824f619835_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　采矿权人应当开展矿山地质环境监测工作，如实提交监测资料。 -/
def norm_04824f619835_22 : Norm := ⟨"采矿权人", "开展矿山地质环境监测工作，如实提交监测资料", .require⟩
theorem cases_04824f619835_22 : Cases norm_04824f619835_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　矿业权人应当履行生态修复义务，按照矿业权出让合同和矿产资源勘查方案、开采方案开展矿区生态修复工作，边生产、边修复。 -/
def norm_04824f619835_25 : Norm := ⟨"矿业权人", "履行生态修复义务，按照矿业权出让合同和矿产资源勘查方案、开采方案开展矿区生态修复工作，边生产、边修复", .require⟩
theorem cases_04824f619835_25 : Cases norm_04824f619835_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　采矿权人应当在矿山闭坑前或者闭坑后的合理期限内完成矿区生态修复工作，并按照国务院自然资源主管部门规定的标准和程序进行验收。 -/
def norm_04824f619835_26 : Norm := ⟨"采矿权人", "在矿山闭坑前或者闭坑后的合理期限内完成矿区生态修复工作，并按照国务院自然资源主管部门规定的标准和程序进行验收", .require⟩
theorem cases_04824f619835_26 : Cases norm_04824f619835_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　自然资源部门应当会同生态环境等部门依据国家、省有关规定对纳入国家级和省级绿色矿山名录库的矿山企业开展实地抽查。 -/
def norm_04824f619835_27 : Norm := ⟨"自然资源部门", "会同生态环境等部门依据国家、省有关规定对纳入国家级和省级绿色矿山名录库的矿山企业开展实地抽查", .require⟩
theorem cases_04824f619835_27 : Cases norm_04824f619835_27 .aligned .opposed := obligation _ _

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
-/
/- 原文节选　第十五条　市人民政府应当建立水源保护联席会议制度、水源保护管理目标责任制和考核评价制度，加强对饮用水水源保护信息公开、应急处置、行政执法等的监督检查。 -/
def norm_ddc9b75de941_15 : Norm := ⟨"市人民政府", "建立水源保护联席会议制度、水源保护管理目标责任制和考核评价制度，加强对饮用水水源保护信息公开、应急处置、行政执法等的监督检查", .require⟩
theorem cases_ddc9b75de941_15 : Cases norm_ddc9b75de941_15 .aligned .opposed := obligation _ _

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
-/
/- 原文节选　第九条　执收单位应当在规定时间内向本级财政非税收入管理机构编报本部门、本单位非税收入（不含罚没收入）征收计划，经本级财政非税收入管理机构审定后，列入综合财政预算。 -/
def norm_2626df5d829c_9 : Norm := ⟨"执收单位", "在规定时间内向本级财政非税收入管理机构编报本部门、本单位非税收入（不含罚没收入）征收计划，经本级财政非税收入管理机构审定后，列入综合财政预算", .require⟩
theorem cases_2626df5d829c_9 : Cases norm_2626df5d829c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　执收单位应当建立非税收入收缴情况记录、汇总、核对制度，并向本级财政非税收入管理机构定期报告本单位非税收入收缴情况。 -/
def norm_2626df5d829c_11 : Norm := ⟨"执收单位", "建立非税收入收缴情况记录、汇总、核对制度，并向本级财政非税收入管理机构定期报告本单位非税收入收缴情况", .require⟩
theorem cases_2626df5d829c_11 : Cases norm_2626df5d829c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　财政部门应当公开选定非税收入收款代理银行,开设非税收入财政专户,并根据实际需要开设非税收入财政汇缴专户,用于归集、记录、核算非税收入款项。 -/
def norm_2626df5d829c_14 : Norm := ⟨"财政部门", "公开选定非税收入收款代理银行,开设非税收入财政专户,并根据实际需要开设非税收入财政汇缴专户,用于归集、记录、核算非税收入款项", .require⟩
theorem cases_2626df5d829c_14 : Cases norm_2626df5d829c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　非税收入管理机构应当依法建立健全非税收入票据管理制度，统一管理非税收入票据，做好非税收入票据的保管、发放、使用、核销、销毁和稽查等工作。 -/
def norm_2626df5d829c_18 : Norm := ⟨"非税收入管理机构", "依法建立健全非税收入票据管理制度，统一管理非税收入票据，做好非税收入票据的保管、发放、使用、核销、销毁和稽查等工作", .require⟩
theorem cases_2626df5d829c_18 : Cases norm_2626df5d829c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　财政部门应当加强对非税收入征收、汇缴、划解、管理的日常监督和专项检查，及时依法查处非税收入管理中的违法行为。 -/
def norm_2626df5d829c_24 : Norm := ⟨"财政部门", "加强对非税收入征收、汇缴、划解、管理的日常监督和专项检查，及时依法查处非税收入管理中的违法行为", .require⟩
theorem cases_2626df5d829c_24 : Cases norm_2626df5d829c_24 .aligned .opposed := obligation _ _

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
-/
/- 原文节选　第四条　市人民政府应当加强对本溪湖工业遗产群保护利用工作的领导，成立领导机构，建立联席会议制度和专家委员会，统筹协调解决重大事项、重大问题。 -/
def norm_316188302870_4 : Norm := ⟨"市人民政府", "加强对本溪湖工业遗产群保护利用工作的领导，成立领导机构，建立联席会议制度和专家委员会，统筹协调解决重大事项、重大问题", .require⟩
theorem cases_316188302870_4 : Cases norm_316188302870_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府及其有关部门应当加强本溪湖工业遗产群的宣传教育，增强公民的保护意识。 -/
def norm_316188302870_11 : Norm := ⟨"各级人民政府及其有关部门", "加强本溪湖工业遗产群的宣传教育，增强公民的保护意识", .require⟩
theorem cases_316188302870_11 : Cases norm_316188302870_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　本溪湖工业遗产群保护管理机构应当会同相关部门定期征集与本溪湖工业遗产群有关的生产机器和工具、生活用具、音像、图纸、证章以及相关史料和档案资料等，整理口述历史，不断丰富馆藏展品。 -/
def norm_316188302870_17 : Norm := ⟨"本溪湖工业遗产群保护管理机构", "会同相关部门定期征集与本溪湖工业遗产群有关的生产机器和工具、生活用具、音像、图纸、证章以及相关史料和档案资料等，整理口述历史，不断丰富馆藏展品", .require⟩
theorem cases_316188302870_17 : Cases norm_316188302870_17 .aligned .opposed := obligation _ _

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
-/
/- 原文节选　第六条　市人民政府应当将环城森林公园建设纳入国民经济和社会发展规划，建设森林城市、园林城市。 -/
def norm_98ce71ba8d75_6 : Norm := ⟨"市人民政府", "将环城森林公园建设纳入国民经济和社会发展规划，建设森林城市、园林城市", .require⟩
theorem cases_98ce71ba8d75_6 : Cases norm_98ce71ba8d75_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当搞好环城森林公园内道路的建设，加强道路养护，保持路况良好。 -/
def norm_98ce71ba8d75_14 : Norm := ⟨"各级人民政府", "搞好环城森林公园内道路的建设，加强道路养护，保持路况良好", .require⟩
theorem cases_98ce71ba8d75_14 : Cases norm_98ce71ba8d75_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当明确环城森林公园的管理机构，落实管理责任。 -/
def norm_98ce71ba8d75_16 : Norm := ⟨"各级人民政府", "明确环城森林公园的管理机构，落实管理责任", .require⟩
theorem cases_98ce71ba8d75_16 : Cases norm_98ce71ba8d75_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自在环城森林公园内开矿、采石和建筑设施。 -/
def norm_98ce71ba8d75_23 : Norm := ⟨"任何单位和个人", "擅自在环城森林公园内开矿、采石和建筑设施", .forbid⟩
theorem cases_98ce71ba8d75_23 : Cases norm_98ce71ba8d75_23 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
