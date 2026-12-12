import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
-/
/- 原文节选　第十条　餐饮行业协会应当按照有关法律、法规的规定，发挥行业自律、引导、督促作用，推广实施餐饮业节约型标准，制定行业公约，引导餐饮经营者有效防止餐饮浪费。 -/
def norm_a359bb679691_10 : Norm := ⟨"餐饮行业协会", "按照有关法律、法规的规定，发挥行业自律、引导、督促作用，推广实施餐饮业节约型标准，制定行业公约，引导餐饮经营者有效防止餐饮浪费", .require⟩
theorem cases_a359bb679691_10 : Cases norm_a359bb679691_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　餐饮经营者应当按照法律、法规的有关规定从事餐饮经营活动，执行餐饮业节约型标准。 -/
def norm_a359bb679691_11 : Norm := ⟨"餐饮经营者", "按照法律、法规的有关规定从事餐饮经营活动，执行餐饮业节约型标准", .require⟩
theorem cases_a359bb679691_11 : Cases norm_a359bb679691_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　餐饮经营者应当提供标准化菜品或者套餐，根据消费者需求提供半份菜、小份菜等，并明示相应的份量和价格。 -/
def norm_a359bb679691_12 : Norm := ⟨"餐饮经营者", "提供标准化菜品或者套餐，根据消费者需求提供半份菜、小份菜等，并明示相应的份量和价格", .require⟩
theorem cases_a359bb679691_12 : Cases norm_a359bb679691_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　餐饮经营者应当在经营场所醒目位置设置节约餐饮、光盘行动等标识标牌，提醒消费者节俭用餐。 -/
def norm_a359bb679691_13 : Norm := ⟨"餐饮经营者", "在经营场所醒目位置设置节约餐饮、光盘行动等标识标牌，提醒消费者节俭用餐", .require⟩
theorem cases_a359bb679691_13 : Cases norm_a359bb679691_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　餐饮经营者应当建议消费者合理搭配菜品，提示、劝导消费者以光盘为宜进行点餐。 -/
def norm_a359bb679691_14 : Norm := ⟨"餐饮经营者", "建议消费者合理搭配菜品，提示、劝导消费者以光盘为宜进行点餐", .require⟩
theorem cases_a359bb679691_14 : Cases norm_a359bb679691_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　消费者权益保护委员会应当引导消费者节约饮食、合理膳食，形成理性、文明的消费习惯。 -/
def norm_a359bb679691_17 : Norm := ⟨"消费者权益保护委员会", "引导消费者节约饮食、合理膳食，形成理性、文明的消费习惯", .require⟩
theorem cases_a359bb679691_17 : Cases norm_a359bb679691_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　消费者应当结合就餐人数、饮食偏好按需点餐，践行光盘行动，确有剩余食品的，自觉打包。 -/
def norm_a359bb679691_18 : Norm := ⟨"消费者", "结合就餐人数、饮食偏好按需点餐，践行光盘行动，确有剩余食品的，自觉打包", .require⟩
theorem cases_a359bb679691_18 : Cases norm_a359bb679691_18 .aligned .opposed := obligation _ _

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
-/
/- 原文节选　第四条　各级人民政府应当坚持公园的公益属性，将公园事业纳入国民经济和社会发展规划，保障公园事业发展所需经费。 -/
def norm_ad63e44c3c02_4 : Norm := ⟨"各级人民政府", "坚持公园的公益属性，将公园事业纳入国民经济和社会发展规划，保障公园事业发展所需经费", .require⟩
theorem cases_ad63e44c3c02_4 : Cases norm_ad63e44c3c02_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当根据公园体系建设和保护专项规划，按照规划期满完成建设的要求，制定公园年度建设计划并组织实施。 -/
def norm_ad63e44c3c02_10 : Norm := ⟨"各级人民政府", "根据公园体系建设和保护专项规划，按照规划期满完成建设的要求，制定公园年度建设计划并组织实施", .require⟩
theorem cases_ad63e44c3c02_10 : Cases norm_ad63e44c3c02_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自改变公园的用地性质。 -/
def norm_ad63e44c3c02_17 : Norm := ⟨"任何单位和个人", "擅自改变公园的用地性质", .forbid⟩
theorem cases_ad63e44c3c02_17 : Cases norm_ad63e44c3c02_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　公园管理单位应当按照公园管理相关规范进行日常管理和服务。 -/
def norm_ad63e44c3c02_20 : Norm := ⟨"公园管理单位", "按照公园管理相关规范进行日常管理和服务", .require⟩
theorem cases_ad63e44c3c02_20 : Cases norm_ad63e44c3c02_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得向公园水体倾倒、抛洒废弃物或者排放污水、废水。 -/
def norm_ad63e44c3c02_26 : Norm := ⟨"任何单位和个人", "向公园水体倾倒、抛洒废弃物或者排放污水、废水", .forbid⟩
theorem cases_ad63e44c3c02_26 : Cases norm_ad63e44c3c02_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　生态环境部门应当根据公园所在区域声环境质量标准，确定公园的环境噪声限值并向社会公布。 -/
def norm_ad63e44c3c02_27 : Norm := ⟨"生态环境部门", "根据公园所在区域声环境质量标准，确定公园的环境噪声限值并向社会公布", .require⟩
theorem cases_ad63e44c3c02_27 : Cases norm_ad63e44c3c02_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公园管理单位应当配置噪声监测设备，对公园内的健身娱乐等活动产生的噪声值进行经常性监测。 -/
def norm_ad63e44c3c02_28 : Norm := ⟨"公园管理单位", "配置噪声监测设备，对公园内的健身娱乐等活动产生的噪声值进行经常性监测", .require⟩
theorem cases_ad63e44c3c02_28 : Cases norm_ad63e44c3c02_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公园管理单位应当配备专职或者兼职的安全管理人员，制定安全管理制度和突发事件应急预案，并定期进行应急演练。 -/
def norm_ad63e44c3c02_31 : Norm := ⟨"公园管理单位", "配备专职或者兼职的安全管理人员，制定安全管理制度和突发事件应急预案，并定期进行应急演练", .require⟩
theorem cases_ad63e44c3c02_31 : Cases norm_ad63e44c3c02_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市城市管理部门应当于本条例实施之日起三个月内拟定《宿州市公园管理规范》，明确公园管理单位职责、绿化养护、设施维护、环境卫生、安全管理等管理服务规范，报市人民政府批准后实施。 -/
def norm_ad63e44c3c02_43 : Norm := ⟨"市城市管理部门", "于本条例实施之日起三个月内拟定《宿州市公园管理规范》，明确公园管理单位职责、绿化养护、设施维护、环境卫生、安全管理等管理服务规范，报市人民政府批准后实施", .require⟩
theorem cases_ad63e44c3c02_43 : Cases norm_ad63e44c3c02_43 .aligned .opposed := obligation _ _

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
-/
/- 原文节选　第十二条　县（区）人民政府确定的农村垃圾治理主管部门应当会同县（区）自然资源和规划、城市管理、发展改革、生态环境、农业农村等部门，组织编制农村垃圾治理专项规划，报县（区）人民政府批准后实施。 -/
def norm_224267fe70b0_12 : Norm := ⟨"县（区）人民政府确定的农村垃圾治理主管部门", "会同县（区）自然资源和规划、城市管理、发展改革、生态环境、农业农村等部门，组织编制农村垃圾治理专项规划，报县（区）人民政府批准后实施", .require⟩
theorem cases_224267fe70b0_12 : Cases norm_224267fe70b0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途。 -/
def norm_224267fe70b0_18 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途", .forbid⟩
theorem cases_224267fe70b0_18 : Cases norm_224267fe70b0_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得随意倾倒、丢弃、抛撒、堆放、焚烧垃圾。 -/
def norm_224267fe70b0_19 : Norm := ⟨"任何单位和个人", "随意倾倒、丢弃、抛撒、堆放、焚烧垃圾", .forbid⟩
theorem cases_224267fe70b0_19 : Cases norm_224267fe70b0_19 .opposed .aligned := prohibition _ _

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
-/
/- 原文节选　第三条　各级人民政府应当将城镇绿化建设纳入国民经济和社会发展规划，制定年度建设计划，确定城镇绿化目标，实行绿化目标责任制，将城镇绿化建设和养护经费列入本级财政预算。 -/
def norm_1f22c159645e_3 : Norm := ⟨"各级人民政府", "将城镇绿化建设纳入国民经济和社会发展规划，制定年度建设计划，确定城镇绿化目标，实行绿化目标责任制，将城镇绿化建设和养护经费列入本级财政预算", .require⟩
theorem cases_1f22c159645e_3 : Cases norm_1f22c159645e_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当根据城镇绿化规划，制定和实施城镇绿化建设方案，定期组织检查，督促城镇绿化规划的落实，并接受公众监督。 -/
def norm_1f22c159645e_8 : Norm := ⟨"各级人民政府", "根据城镇绿化规划，制定和实施城镇绿化建设方案，定期组织检查，督促城镇绿化规划的落实，并接受公众监督", .require⟩
theorem cases_1f22c159645e_8 : Cases norm_1f22c159645e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城乡规划行政主管部门应当会同同级城镇绿化行政主管部门，根据城镇绿化规划，确定各类绿地范围的控制线，经同级人民政府批准后，向社会公布。 -/
def norm_1f22c159645e_9 : Norm := ⟨"城乡规划行政主管部门", "会同同级城镇绿化行政主管部门，根据城镇绿化规划，确定各类绿地范围的控制线，经同级人民政府批准后，向社会公布", .require⟩
theorem cases_1f22c159645e_9 : Cases norm_1f22c159645e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自改变城镇绿化规划和绿地的性质、用途。 -/
def norm_1f22c159645e_10 : Norm := ⟨"任何单位和个人", "擅自改变城镇绿化规划和绿地的性质、用途", .forbid⟩
theorem cases_1f22c159645e_10 : Cases norm_1f22c159645e_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　各级人民政府及其城镇绿化行政主管部门应当科学规划种植绿化植物，广泛应用环保、节水技术，培育适合本地生长的乔、灌、花、草等绿化植物品种，提高绿化植物成活率。 -/
def norm_1f22c159645e_21 : Norm := ⟨"各级人民政府及其城镇绿化行政主管部门", "科学规划种植绿化植物，广泛应用环保、节水技术，培育适合本地生长的乔、灌、花、草等绿化植物品种，提高绿化植物成活率", .require⟩
theorem cases_1f22c159645e_21 : Cases norm_1f22c159645e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自占用城镇绿地。 -/
def norm_1f22c159645e_24 : Norm := ⟨"任何单位和个人", "擅自占用城镇绿地", .forbid⟩
theorem cases_1f22c159645e_24 : Cases norm_1f22c159645e_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城镇绿化行政主管部门应当制定城镇绿化养护技术规范和标准，根据社会发展情况进行修订，并对城镇绿化养护工作进行检查、监督和指导。 -/
def norm_1f22c159645e_32 : Norm := ⟨"城镇绿化行政主管部门", "制定城镇绿化养护技术规范和标准，根据社会发展情况进行修订，并对城镇绿化养护工作进行检查、监督和指导", .require⟩
theorem cases_1f22c159645e_32 : Cases norm_1f22c159645e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城镇绿化行政主管部门应当建立植物疫情监测预报网络，编制城镇绿化防灾应急预案，健全有害生物预警预防控制体系，加强城镇绿化资源调查、监测，完善城镇绿化管理信息系统。 -/
def norm_1f22c159645e_33 : Norm := ⟨"城镇绿化行政主管部门", "建立植物疫情监测预报网络，编制城镇绿化防灾应急预案，健全有害生物预警预防控制体系，加强城镇绿化资源调查、监测，完善城镇绿化管理信息系统", .require⟩
theorem cases_1f22c159645e_33 : Cases norm_1f22c159645e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市城镇绿化行政主管部门应当会同市价格主管部门根据市场价格制定城镇绿化树木价值参考标准，并定期公布、调整。 -/
def norm_1f22c159645e_39 : Norm := ⟨"市城镇绿化行政主管部门", "会同市价格主管部门根据市场价格制定城镇绿化树木价值参考标准，并定期公布、调整", .require⟩
theorem cases_1f22c159645e_39 : Cases norm_1f22c159645e_39 .aligned .opposed := obligation _ _

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
-/
/- 原文节选　第四条　埇桥区人民政府应当制定并组织实施夹沟香稻米保护和发展规划。 -/
def norm_5457261f9b26_4 : Norm := ⟨"埇桥区人民政府", "制定并组织实施夹沟香稻米保护和发展规划", .require⟩
theorem cases_5457261f9b26_4 : Cases norm_5457261f9b26_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　埇桥区人民政府应当依法划定夹沟香稻米生产保护区，明确保护单位及其职责，并为保护单位开展工作提供必要的经费支持。 -/
def norm_5457261f9b26_9 : Norm := ⟨"埇桥区人民政府", "依法划定夹沟香稻米生产保护区，明确保护单位及其职责，并为保护单位开展工作提供必要的经费支持", .require⟩
theorem cases_5457261f9b26_9 : Cases norm_5457261f9b26_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　埇桥区人民政府及其有关部门应当加强夹沟香稻米质量安全追溯体系建设。 -/
def norm_5457261f9b26_11 : Norm := ⟨"埇桥区人民政府及其有关部门", "加强夹沟香稻米质量安全追溯体系建设", .require⟩
theorem cases_5457261f9b26_11 : Cases norm_5457261f9b26_11 .aligned .opposed := obligation _ _

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
-/
/- 原文节选　第九条　市人民政府应当根据国家城市容貌标准，结合实际情况，于本条例公布后六个月内制定本市市区建成区、县人民政府所在地镇建成区以及其他实行城市化管理区域的城市容貌标准，并报市人民代表大会常务委员会备案。 -/
def norm_14f988fc7124_9 : Norm := ⟨"市人民政府", "根据国家城市容貌标准，结合实际情况，于本条例公布后六个月内制定本市市区建成区、县人民政府所在地镇建成区以及其他实行城市化管理区域的城市容貌标准，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_14f988fc7124_9 : Cases norm_14f988fc7124_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　负有市容治理职责的行政执法部门应当按照法定程序执法，优先采用教育、劝诫、疏导等方式。 -/
def norm_14f988fc7124_39 : Norm := ⟨"负有市容治理职责的行政执法部门", "按照法定程序执法，优先采用教育、劝诫、疏导等方式", .require⟩
theorem cases_14f988fc7124_39 : Cases norm_14f988fc7124_39 .aligned .opposed := obligation _ _

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
-/
/- 原文节选　第七条　公民应当支持和参与文明行为促进工作，有权劝阻、投诉、举报不文明行为，对文明行为促进工作提出意见和建议。 -/
def norm_144c768c5c3d_7 : Norm := ⟨"公民", "支持和参与文明行为促进工作，有权劝阻、投诉、举报不文明行为，对文明行为促进工作提出意见和建议", .require⟩
theorem cases_144c768c5c3d_7 : Cases norm_144c768c5c3d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当爱护生态环境，珍惜自然资源。 -/
def norm_144c768c5c3d_10 : Norm := ⟨"公民", "爱护生态环境，珍惜自然资源", .require⟩
theorem cases_144c768c5c3d_10 : Cases norm_144c768c5c3d_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市精神文明建设指导委员会应当根据文明行为促进工作实际，适时组织修订完善市民公约。 -/
def norm_144c768c5c3d_30 : Norm := ⟨"市精神文明建设指导委员会", "根据文明行为促进工作实际，适时组织修订完善市民公约", .require⟩
theorem cases_144c768c5c3d_30 : Cases norm_144c768c5c3d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　教育体育部门应当指导、督促教育机构开展文明行为规范、文明礼仪教育，并将其纳入教学内容。 -/
def norm_144c768c5c3d_32 : Norm := ⟨"教育体育部门", "指导、督促教育机构开展文明行为规范、文明礼仪教育，并将其纳入教学内容", .require⟩
theorem cases_144c768c5c3d_32 : Cases norm_144c768c5c3d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生健康部门和医疗卫生机构应当加强医德医风建设，推进文明行医。 -/
def norm_144c768c5c3d_33 : Norm := ⟨"卫生健康部门和医疗卫生机构", "加强医德医风建设，推进文明行医", .require⟩
theorem cases_144c768c5c3d_33 : Cases norm_144c768c5c3d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　网信部门应当倡导文明办网、文明上网，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设。 -/
def norm_144c768c5c3d_34 : Norm := ⟨"网信部门", "倡导文明办网、文明上网，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设", .require⟩
theorem cases_144c768c5c3d_34 : Cases norm_144c768c5c3d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　文化旅游部门应当加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游。 -/
def norm_144c768c5c3d_35 : Norm := ⟨"文化旅游部门", "加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游", .require⟩
theorem cases_144c768c5c3d_35 : Cases norm_144c768c5c3d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监管部门应当会同有关部门加强对市场经营秩序的监管，营造规范有序、公平竞争、诚实守信的市场环境。 -/
def norm_144c768c5c3d_36 : Norm := ⟨"市场监管部门", "会同有关部门加强对市场经营秩序的监管，营造规范有序、公平竞争、诚实守信的市场环境", .require⟩
theorem cases_144c768c5c3d_36 : Cases norm_144c768c5c3d_36 .aligned .opposed := obligation _ _

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
-/
/- 原文节选　第五条　砀山县人民政府应当编制并组织实施砀山酥梨产业发展规划，明确砀山酥梨产业发展所涉及的交通、水利、物流仓储等基础设施建设、砀山酥梨标准化种植示范基地、加工基地布局等内容，并与国土空间规划、生态环境保护规划、乡村振兴战略规划等相衔接。 -/
def norm_e0b3d5aa808d_5 : Norm := ⟨"砀山县人民政府", "编制并组织实施砀山酥梨产业发展规划，明确砀山酥梨产业发展所涉及的交通、水利、物流仓储等基础设施建设、砀山酥梨标准化种植示范基地、加工基地布局等内容，并与国土空间规划、生态环境保护规划、乡村振兴战略规划等相衔接", .require⟩
theorem cases_e0b3d5aa808d_5 : Cases norm_e0b3d5aa808d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　砀山县人民政府农业农村部门应当会同市场监督管理等部门依据有关国家标准、行业标准和砀山酥梨地方标准，组织制定砀山酥梨种植、分等分级、贮存、包装、运输、加工等全产业链生产规程。 -/
def norm_e0b3d5aa808d_6 : Norm := ⟨"砀山县人民政府农业农村部门", "会同市场监督管理等部门依据有关国家标准、行业标准和砀山酥梨地方标准，组织制定砀山酥梨种植、分等分级、贮存、包装、运输、加工等全产业链生产规程", .require⟩
theorem cases_e0b3d5aa808d_6 : Cases norm_e0b3d5aa808d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　砀山县人民政府应当科学划定砀山酥梨核心产区，组织建设砀山酥梨标准化种植示范基地，扩大优质砀山酥梨种植规模。 -/
def norm_e0b3d5aa808d_9 : Norm := ⟨"砀山县人民政府", "科学划定砀山酥梨核心产区，组织建设砀山酥梨标准化种植示范基地，扩大优质砀山酥梨种植规模", .require⟩
theorem cases_e0b3d5aa808d_9 : Cases norm_e0b3d5aa808d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　砀山县人民政府农业农村部门应当按照有关标准推进砀山酥梨分等分级、包装销售，推行优质优价。 -/
def norm_e0b3d5aa808d_14 : Norm := ⟨"砀山县人民政府农业农村部门", "按照有关标准推进砀山酥梨分等分级、包装销售，推行优质优价", .require⟩
theorem cases_e0b3d5aa808d_14 : Cases norm_e0b3d5aa808d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　砀山县人民政府应当加强砀山酥梨赋码溯源体系建设，逐步实现砀山酥梨赋码管理全覆盖。 -/
def norm_e0b3d5aa808d_17 : Norm := ⟨"砀山县人民政府", "加强砀山酥梨赋码溯源体系建设，逐步实现砀山酥梨赋码管理全覆盖", .require⟩
theorem cases_e0b3d5aa808d_17 : Cases norm_e0b3d5aa808d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　砀山县人民政府市场监督管理部门应当会同农业农村等部门建立砀山酥梨品牌培育、保护、运用和推广机制。 -/
def norm_e0b3d5aa808d_18 : Norm := ⟨"砀山县人民政府市场监督管理部门", "会同农业农村等部门建立砀山酥梨品牌培育、保护、运用和推广机制", .require⟩
theorem cases_e0b3d5aa808d_18 : Cases norm_e0b3d5aa808d_18 .aligned .opposed := obligation _ _

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
-/
/- 原文节选　第四条　埇桥区人民政府应当组织编制符离集烧鸡产业发展规划，明确符离集烧鸡产业发展的总体思路、基本原则、发展目标、重点任务、保障措施等，并与国土空间规划、生态环境保护规划、乡村振兴规划等相衔接。 -/
def norm_0f1cb2e3f6ed_4 : Norm := ⟨"埇桥区人民政府", "组织编制符离集烧鸡产业发展规划，明确符离集烧鸡产业发展的总体思路、基本原则、发展目标、重点任务、保障措施等，并与国土空间规划、生态环境保护规划、乡村振兴规划等相衔接", .require⟩
theorem cases_0f1cb2e3f6ed_4 : Cases norm_0f1cb2e3f6ed_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　符离集烧鸡有关行业社会组织应当加强行业自律，建立健全行业规范，引导和督促符离集烧鸡生产经营主体依法、合规、诚信经营。 -/
def norm_0f1cb2e3f6ed_17 : Norm := ⟨"符离集烧鸡有关行业社会组织", "加强行业自律，建立健全行业规范，引导和督促符离集烧鸡生产经营主体依法、合规、诚信经营", .require⟩
theorem cases_0f1cb2e3f6ed_17 : Cases norm_0f1cb2e3f6ed_17 .aligned .opposed := obligation _ _

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
-/
/- 原文节选　第十条　各级人民政府应当建立饮用水水源地保护举报制度，公布举报电话、信箱和电子邮箱地址，及时受理举报并依法调查处理。 -/
def norm_3287b0b949c7_10 : Norm := ⟨"各级人民政府", "建立饮用水水源地保护举报制度，公布举报电话、信箱和电子邮箱地址，及时受理举报并依法调查处理", .require⟩
theorem cases_3287b0b949c7_10 : Cases norm_3287b0b949c7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当建立健全新汴河流域生态环境保护协调机制，制定新汴河生态环境保护方案，实施水源涵养、湿地建设、流域污染源治理等项目，逐步建设新汴河地表水源地。 -/
def norm_3287b0b949c7_13 : Norm := ⟨"市人民政府", "建立健全新汴河流域生态环境保护协调机制，制定新汴河生态环境保护方案，实施水源涵养、湿地建设、流域污染源治理等项目，逐步建设新汴河地表水源地", .require⟩
theorem cases_3287b0b949c7_13 : Cases norm_3287b0b949c7_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当在集中式饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。 -/
def norm_3287b0b949c7_22 : Norm := ⟨"各级人民政府", "在集中式饮用水水源保护区的边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_3287b0b949c7_22 : Cases norm_3287b0b949c7_22 .aligned .opposed := obligation _ _

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
-/
/- 原文节选　第十一条　乡镇人民政府应当建立健全群众监督机制，组织、引导群众对高标准农田建设项目初步设计文件编制、施工、竣工验收等进行监督。 -/
def norm_0245da39adc3_11 : Norm := ⟨"乡镇人民政府", "建立健全群众监督机制，组织、引导群众对高标准农田建设项目初步设计文件编制、施工、竣工验收等进行监督", .require⟩
theorem cases_0245da39adc3_11 : Cases norm_0245da39adc3_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
