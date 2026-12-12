import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
-/
/- 原文节选　第十四条　设施管理单位应当建立健全日常管理和维护制度，明确室外公共体育设施管理和维护责任人，公布联系方式。 -/
def norm_bb748823ec89_14 : Norm := ⟨"设施管理单位", "建立健全日常管理和维护制度，明确室外公共体育设施管理和维护责任人，公布联系方式", .require⟩
theorem cases_bb748823ec89_14 : Cases norm_bb748823ec89_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设施管理单位应当在室外公共体育设施醒目位置设置警示标志，标明设施的使用方法和注意事项等设施信息。 -/
def norm_bb748823ec89_15 : Norm := ⟨"设施管理单位", "在室外公共体育设施醒目位置设置警示标志，标明设施的使用方法和注意事项等设施信息", .require⟩
theorem cases_bb748823ec89_15 : Cases norm_bb748823ec89_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　设施管理单位应当加强室外公共体育设施的日常管理工作，定期开展巡查，对损坏设施的行为及时予以劝阻和纠正。 -/
def norm_bb748823ec89_16 : Norm := ⟨"设施管理单位", "加强室外公共体育设施的日常管理工作，定期开展巡查，对损坏设施的行为及时予以劝阻和纠正", .require⟩
theorem cases_bb748823ec89_16 : Cases norm_bb748823ec89_16 .aligned .opposed := obligation _ _

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
-/
/- 原文节选　第六条　公民应当爱国、敬业、诚信、友善，遵纪守法，明礼尚德，遵守文明行为基本规范，践行社会公德、职业道德、家庭美德，提升个人品德。 -/
def norm_4bd7faafca9d_6 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵纪守法，明礼尚德，遵守文明行为基本规范，践行社会公德、职业道德、家庭美德，提升个人品德", .require⟩
theorem cases_4bd7faafca9d_6 : Cases norm_4bd7faafca9d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　单位和个人应当遵守行业文明行为规范，文明服务，爱岗敬业，遵守职业道德、工作制度和操作规范，尊重服务对象，提高服务水平。 -/
def norm_4bd7faafca9d_15 : Norm := ⟨"单位和个人", "遵守行业文明行为规范，文明服务，爱岗敬业，遵守职业道德、工作制度和操作规范，尊重服务对象，提高服务水平", .require⟩
theorem cases_4bd7faafca9d_15 : Cases norm_4bd7faafca9d_15 .aligned .opposed := obligation _ _

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
-/
/- 原文节选　第十六条　公安机关应当建立养犬登记档案。 -/
def norm_3d12b3eb342e_16 : Norm := ⟨"公安机关", "建立养犬登记档案", .require⟩
theorem cases_3d12b3eb342e_16 : Cases norm_3d12b3eb342e_16 .aligned .opposed := obligation _ _

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
-/
/- 原文节选　第六条　村民委员会应当召集村民会议，将农村人居环境治理的有关事项纳入村规民约，并组织实施，引导村民形成文明乡风民风。 -/
def norm_b3804afb5945_6 : Norm := ⟨"村民委员会", "召集村民会议，将农村人居环境治理的有关事项纳入村规民约，并组织实施，引导村民形成文明乡风民风", .require⟩
theorem cases_b3804afb5945_6 : Cases norm_b3804afb5945_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　乡（镇）人民政府应当合理建设和配备垃圾收集和集中转运设施，并加强对各类设施的日常维护管理。 -/
def norm_b3804afb5945_10 : Norm := ⟨"乡（镇）人民政府", "合理建设和配备垃圾收集和集中转运设施，并加强对各类设施的日常维护管理", .require⟩
theorem cases_b3804afb5945_10 : Cases norm_b3804afb5945_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　村民委员会应当组织开展村庄清洁行动，保持和维护农村环境卫生。 -/
def norm_b3804afb5945_27 : Norm := ⟨"村民委员会", "组织开展村庄清洁行动，保持和维护农村环境卫生", .require⟩
theorem cases_b3804afb5945_27 : Cases norm_b3804afb5945_27 .aligned .opposed := obligation _ _

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
-/
/- 原文节选　第十八条　学校应当培养学生对冰雪运动的兴趣爱好，丰富冬季体育教学内容，引导学生参与冰雪运动，组织开展或者参加各类冰雪赛事及研学活动。 -/
def norm_da4e42fac18c_18 : Norm := ⟨"学校", "培养学生对冰雪运动的兴趣爱好，丰富冬季体育教学内容，引导学生参与冰雪运动，组织开展或者参加各类冰雪赛事及研学活动", .require⟩
theorem cases_da4e42fac18c_18 : Cases norm_da4e42fac18c_18 .aligned .opposed := obligation _ _

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
-/
/- 原文节选　第六条　居（村）民委员会应当在基层党组织的领导下，以服务居（村）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，协助人民政府及其派出机关做好与居（村）民利益相关的社区公共服务、公共管理、公共安全等工作。 -/
def norm_81363e7a7b78_6 : Norm := ⟨"居（村）民委员会", "在基层党组织的领导下，以服务居（村）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，协助人民政府及其派出机关做好与居（村）民利益相关的社区公共服务、公共管理、公共安全等工作", .require⟩
theorem cases_81363e7a7b78_6 : Cases norm_81363e7a7b78_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县（区）人民政府应当根据公共资源配置、人口数量、治理能力等情况划定社区。 -/
def norm_81363e7a7b78_9 : Norm := ⟨"县（区）人民政府", "根据公共资源配置、人口数量、治理能力等情况划定社区", .require⟩
theorem cases_81363e7a7b78_9 : Cases norm_81363e7a7b78_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　居（村）民委员会应当组织居（村）民依法制定或者修改居民公约、村规民约、村民自治章程。 -/
def norm_81363e7a7b78_17 : Norm := ⟨"居（村）民委员会", "组织居（村）民依法制定或者修改居民公约、村规民约、村民自治章程", .require⟩
theorem cases_81363e7a7b78_17 : Cases norm_81363e7a7b78_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　居（村）民委员会应当宣传宪法、法律、法规和国家政策，引导居（村）民履行法定义务，维护居（村）民合法权益。 -/
def norm_81363e7a7b78_21 : Norm := ⟨"居（村）民委员会", "宣传宪法、法律、法规和国家政策，引导居（村）民履行法定义务，维护居（村）民合法权益", .require⟩
theorem cases_81363e7a7b78_21 : Cases norm_81363e7a7b78_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　居（村）民委员会应当通过设立宣传栏、电子屏等社区公共文化设施，宣传社会主义核心价值观，弘扬优秀中华传统文化、革命文化和社会主义先进文化，传播身边好人好事，提升公共文化服务水平。 -/
def norm_81363e7a7b78_24 : Norm := ⟨"居（村）民委员会", "通过设立宣传栏、电子屏等社区公共文化设施，宣传社会主义核心价值观，弘扬优秀中华传统文化、革命文化和社会主义先进文化，传播身边好人好事，提升公共文化服务水平", .require⟩
theorem cases_81363e7a7b78_24 : Cases norm_81363e7a7b78_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　居（村）民委员会应当加强对业主委员会和物业服务人的指导和监督，建立健全社区党组织、居（村）民委员会、业主委员会和物业服务人议事协商机制，及时研究解决住宅小区物业管理的重大问题，督促业主委员会和物业服务人履行职责。 -/
def norm_81363e7a7b78_25 : Norm := ⟨"居（村）民委员会", "加强对业主委员会和物业服务人的指导和监督，建立健全社区党组织、居（村）民委员会、业主委员会和物业服务人议事协商机制，及时研究解决住宅小区物业管理的重大问题，督促业主委员会和物业服务人履行职责", .require⟩
theorem cases_81363e7a7b78_25 : Cases norm_81363e7a7b78_25 .aligned .opposed := obligation _ _

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
-/
/- 原文节选　第四条　市人民政府应当加强对城市供热工作的领导，建立工作协调机制，及时处理城市供热管理工作中的重大事项。 -/
def norm_8899824e13c3_4 : Norm := ⟨"市人民政府", "加强对城市供热工作的领导，建立工作协调机制，及时处理城市供热管理工作中的重大事项", .require⟩
theorem cases_8899824e13c3_4 : Cases norm_8899824e13c3_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市城市供热主管部门应当加强城市供热信息化建设，建立城市供热监管和服务信息平台，实现供热信息综合应用和数据共享。 -/
def norm_8899824e13c3_6 : Norm := ⟨"市城市供热主管部门", "加强城市供热信息化建设，建立城市供热监管和服务信息平台，实现供热信息综合应用和数据共享", .require⟩
theorem cases_8899824e13c3_6 : Cases norm_8899824e13c3_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市供热主管部门应当会同有关部门根据城市总体规划，编制城市供热专项规划，报市人民政府批准后组织实施。 -/
def norm_8899824e13c3_9 : Norm := ⟨"市城市供热主管部门", "会同有关部门根据城市总体规划，编制城市供热专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_8899824e13c3_9 : Cases norm_8899824e13c3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市供热主管部门应当根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式。 -/
def norm_8899824e13c3_11 : Norm := ⟨"市城市供热主管部门", "根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式", .require⟩
theorem cases_8899824e13c3_11 : Cases norm_8899824e13c3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采用热电联产热源的供热经营企业应当按照有关规定配套建设调峰锅炉,并保证设施设备完好，正常运转。 -/
def norm_8899824e13c3_14 : Norm := ⟨"采用热电联产热源的供热经营企业", "按照有关规定配套建设调峰锅炉,并保证设施设备完好，正常运转", .require⟩
theorem cases_8899824e13c3_14 : Cases norm_8899824e13c3_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热经营企业应当与热用户签订供用热合同。 -/
def norm_8899824e13c3_28 : Norm := ⟨"供热经营企业", "与热用户签订供用热合同", .require⟩
theorem cases_8899824e13c3_28 : Cases norm_8899824e13c3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热经营企业应当确保供热设施符合环保、节能、安全技术规范和标准要求。 -/
def norm_8899824e13c3_31 : Norm := ⟨"供热经营企业", "确保供热设施符合环保、节能、安全技术规范和标准要求", .require⟩
theorem cases_8899824e13c3_31 : Cases norm_8899824e13c3_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　供热经营企业应当在其供热设施及其安全防护范围内，设置明显、统一的安全警示标志，并采取相应的安全保障措施，及时消除安全隐患，防止事故的发生。 -/
def norm_8899824e13c3_48 : Norm := ⟨"供热经营企业", "在其供热设施及其安全防护范围内，设置明显、统一的安全警示标志，并采取相应的安全保障措施，及时消除安全隐患，防止事故的发生", .require⟩
theorem cases_8899824e13c3_48 : Cases norm_8899824e13c3_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　供热经营企业应当建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行二十四小时应急备勤。 -/
def norm_8899824e13c3_51 : Norm := ⟨"供热经营企业", "建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行二十四小时应急备勤", .require⟩
theorem cases_8899824e13c3_51 : Cases norm_8899824e13c3_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　被接管企业应当与接管企业办理移交供热设施及技术资料、图纸档案、热用户资料、热费等事项。 -/
def norm_8899824e13c3_55 : Norm := ⟨"被接管企业", "与接管企业办理移交供热设施及技术资料、图纸档案、热用户资料、热费等事项", .require⟩
theorem cases_8899824e13c3_55 : Cases norm_8899824e13c3_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市城市供热主管部门应当建立健全供热监督管理制度，加强对供热经营企业经营活动、服务情况以及设施安全的监督检查，设置投诉电话，及时协调处理检查发现的和投诉人反映的问题。 -/
def norm_8899824e13c3_58 : Norm := ⟨"市城市供热主管部门", "建立健全供热监督管理制度，加强对供热经营企业经营活动、服务情况以及设施安全的监督检查，设置投诉电话，及时协调处理检查发现的和投诉人反映的问题", .require⟩
theorem cases_8899824e13c3_58 : Cases norm_8899824e13c3_58 .aligned .opposed := obligation _ _

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
-/
/- 原文节选　第十二条　任何单位和个人不得破坏、阻碍生活垃圾分类设施的正常运行。 -/
def norm_1b2583f55ed4_12 : Norm := ⟨"任何单位和个人", "破坏、阻碍生活垃圾分类设施的正常运行", .forbid⟩
theorem cases_1b2583f55ed4_12 : Cases norm_1b2583f55ed4_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　环境卫生主管部门应当根据经济社会发展水平和生活垃圾分类处理需要，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾。 -/
def norm_1b2583f55ed4_13 : Norm := ⟨"环境卫生主管部门", "根据经济社会发展水平和生活垃圾分类处理需要，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾", .require⟩
theorem cases_1b2583f55ed4_13 : Cases norm_1b2583f55ed4_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府环境卫生主管部门应当会同有关部门建立生活垃圾分类收集、分类运输、分类处理的监督管理机制，实现生活垃圾监督管理信息、数据的及时互通和共享。 -/
def norm_1b2583f55ed4_23 : Norm := ⟨"市人民政府环境卫生主管部门", "会同有关部门建立生活垃圾分类收集、分类运输、分类处理的监督管理机制，实现生活垃圾监督管理信息、数据的及时互通和共享", .require⟩
theorem cases_1b2583f55ed4_23 : Cases norm_1b2583f55ed4_23 .aligned .opposed := obligation _ _

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
-/
/- 原文节选　第六条　城市中的单位和有劳动能力的公民应当依据国家有关规定履行植树和其他绿化义务。 -/
def norm_d5bbabc1c327_6 : Norm := ⟨"城市中的单位和有劳动能力的公民", "依据国家有关规定履行植树和其他绿化义务", .require⟩
theorem cases_d5bbabc1c327_6 : Cases norm_d5bbabc1c327_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织城市规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统规划，并纳入国土空间规划。 -/
def norm_d5bbabc1c327_8 : Norm := ⟨"市人民政府", "组织城市规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统规划，并纳入国土空间规划", .require⟩
theorem cases_d5bbabc1c327_8 : Cases norm_d5bbabc1c327_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　绿化养护责任单位应当建立城市绿化管理档案，制定完善管理制度。 -/
def norm_d5bbabc1c327_23 : Norm := ⟨"绿化养护责任单位", "建立城市绿化管理档案，制定完善管理制度", .require⟩
theorem cases_d5bbabc1c327_23 : Cases norm_d5bbabc1c327_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得侵占城市绿地。 -/
def norm_d5bbabc1c327_24 : Norm := ⟨"任何单位和个人", "侵占城市绿地", .forbid⟩
theorem cases_d5bbabc1c327_24 : Cases norm_d5bbabc1c327_24 .opposed .aligned := prohibition _ _

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
-/
/- 原文节选　第四条　市和柞蚕产区县（区）人民政府应当加强对柞蚕产业发展工作的领导，建立促进柞蚕产业发展的协调机制。 -/
def norm_70e8aa592c56_4 : Norm := ⟨"市和柞蚕产区县（区）人民政府", "加强对柞蚕产业发展工作的领导，建立促进柞蚕产业发展的协调机制", .require⟩
theorem cases_70e8aa592c56_4 : Cases norm_70e8aa592c56_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和柞蚕产区县（区）人民政府应当围绕发挥特色优势和产业发展目标，制定柞蚕产业发展规划，优化和调整柞蚕产业发展布局。 -/
def norm_70e8aa592c56_6 : Norm := ⟨"市和柞蚕产区县（区）人民政府", "围绕发挥特色优势和产业发展目标，制定柞蚕产业发展规划，优化和调整柞蚕产业发展布局", .require⟩
theorem cases_70e8aa592c56_6 : Cases norm_70e8aa592c56_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和柞蚕产区县（区）人民政府应当根据自然资源状况和柞蚕产业发展的重点区域，制定天然蚕场保护、开发和人工蚕场建设方案，有序扩大柞蚕产业发展规模。 -/
def norm_70e8aa592c56_9 : Norm := ⟨"市和柞蚕产区县（区）人民政府", "根据自然资源状况和柞蚕产业发展的重点区域，制定天然蚕场保护、开发和人工蚕场建设方案，有序扩大柞蚕产业发展规模", .require⟩
theorem cases_70e8aa592c56_9 : Cases norm_70e8aa592c56_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和柞蚕产区县（区）人民政府农业主管部门应当根据柞蚕产业发展需求，研究制定柞蚕产业发展扶持政策。 -/
def norm_70e8aa592c56_10 : Norm := ⟨"市和柞蚕产区县（区）人民政府农业主管部门", "根据柞蚕产业发展需求，研究制定柞蚕产业发展扶持政策", .require⟩
theorem cases_70e8aa592c56_10 : Cases norm_70e8aa592c56_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和柞蚕产区县（区）人民政府应当鼓励和支持与食品餐饮、观光旅游和柞蚕文化相融合的柞蚕产品销售模式的建设和发展。 -/
def norm_70e8aa592c56_11 : Norm := ⟨"市和柞蚕产区县（区）人民政府", "鼓励和支持与食品餐饮、观光旅游和柞蚕文化相融合的柞蚕产品销售模式的建设和发展", .require⟩
theorem cases_70e8aa592c56_11 : Cases norm_70e8aa592c56_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　柞蚕产区县（区）人民政府农业主管部门应当健全完善蚕场备案制度，对已经形成的天然蚕场进行备案，载明蚕场区位、四至、规模、权属人和使用人等。 -/
def norm_70e8aa592c56_12 : Norm := ⟨"柞蚕产区县（区）人民政府农业主管部门", "健全完善蚕场备案制度，对已经形成的天然蚕场进行备案，载明蚕场区位、四至、规模、权属人和使用人等", .require⟩
theorem cases_70e8aa592c56_12 : Cases norm_70e8aa592c56_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　柞蚕产区县（区）人民政府农业主管部门应当结合实际，研究制定蚕场建设投入政策，支持养蚕步道、运输索道等蚕场标准化建设，不断提升养蚕机械化作业程度。 -/
def norm_70e8aa592c56_13 : Norm := ⟨"柞蚕产区县（区）人民政府农业主管部门", "结合实际，研究制定蚕场建设投入政策，支持养蚕步道、运输索道等蚕场标准化建设，不断提升养蚕机械化作业程度", .require⟩
theorem cases_70e8aa592c56_13 : Cases norm_70e8aa592c56_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　蚕场权属人和使用人应当采取措施，加强蚕场的管护，防止蚕场水土流失和生态环境的破坏。 -/
def norm_70e8aa592c56_15 : Norm := ⟨"蚕场权属人和使用人", "采取措施，加强蚕场的管护，防止蚕场水土流失和生态环境的破坏", .require⟩
theorem cases_70e8aa592c56_15 : Cases norm_70e8aa592c56_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　蚕场权属人和使用人应当严格履行蚕场防火和林业有害生物防治的义务和责任，维护蚕场安全，防止蚕场火灾和生态环境破坏。 -/
def norm_70e8aa592c56_16 : Norm := ⟨"蚕场权属人和使用人", "严格履行蚕场防火和林业有害生物防治的义务和责任，维护蚕场安全，防止蚕场火灾和生态环境破坏", .require⟩
theorem cases_70e8aa592c56_16 : Cases norm_70e8aa592c56_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　蚕场权属人和使用人不得擅自将蚕场转作非蚕使用或者擅自弃蚕荒场。 -/
def norm_70e8aa592c56_17 : Norm := ⟨"蚕场权属人和使用人", "擅自将蚕场转作非蚕使用或者擅自弃蚕荒场", .forbid⟩
theorem cases_70e8aa592c56_17 : Cases norm_70e8aa592c56_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　柞蚕产区县（区）人民政府农业主管部门应当建立完善柞蚕放养专业技术服务体系，为柞蚕生产提供必要技术指导。 -/
def norm_70e8aa592c56_20 : Norm := ⟨"柞蚕产区县（区）人民政府农业主管部门", "建立完善柞蚕放养专业技术服务体系，为柞蚕生产提供必要技术指导", .require⟩
theorem cases_70e8aa592c56_20 : Cases norm_70e8aa592c56_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　柞蚕产区县（区）人民政府应当加强柞蚕产品销售经营的规范和管理，培育专业合作社等具有龙头带动作用的经营主体，创新营销模式，开发域内外市场，拓宽销售渠道，扩大消费群体。 -/
def norm_70e8aa592c56_26 : Norm := ⟨"柞蚕产区县（区）人民政府", "加强柞蚕产品销售经营的规范和管理，培育专业合作社等具有龙头带动作用的经营主体，创新营销模式，开发域内外市场，拓宽销售渠道，扩大消费群体", .require⟩
theorem cases_70e8aa592c56_26 : Cases norm_70e8aa592c56_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　柞蚕加工企业应当建立柞蚕产品质量安全自检制度，定期对柞蚕加工生产状况进行检查，建立柞蚕产品加工记录档案。 -/
def norm_70e8aa592c56_30 : Norm := ⟨"柞蚕加工企业", "建立柞蚕产品质量安全自检制度，定期对柞蚕加工生产状况进行检查，建立柞蚕产品加工记录档案", .require⟩
theorem cases_70e8aa592c56_30 : Cases norm_70e8aa592c56_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市和柞蚕产区县（区）人民政府应当制定扶持政策，适度扩大柞蚕生产规模，引导和培育柞蚕产品精深加工企业，促进柞蚕产业可持续发展。 -/
def norm_70e8aa592c56_32 : Norm := ⟨"市和柞蚕产区县（区）人民政府", "制定扶持政策，适度扩大柞蚕生产规模，引导和培育柞蚕产品精深加工企业，促进柞蚕产业可持续发展", .require⟩
theorem cases_70e8aa592c56_32 : Cases norm_70e8aa592c56_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　柞蚕产区县（区）人民政府应当鼓励、支持柞蚕产品加工企业与科研机构、高等院校联合研发柞蚕产品精深加工的新方法、新技术，综合开发柞蚕食品、保健品、化妆品、纺织品、生活用品等柞蚕衍生品。 -/
def norm_70e8aa592c56_33 : Norm := ⟨"柞蚕产区县（区）人民政府", "鼓励、支持柞蚕产品加工企业与科研机构、高等院校联合研发柞蚕产品精深加工的新方法、新技术，综合开发柞蚕食品、保健品、化妆品、纺织品、生活用品等柞蚕衍生品", .require⟩
theorem cases_70e8aa592c56_33 : Cases norm_70e8aa592c56_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　柞蚕产区县（区）人民政府应当根据产业发展需求，推动设立产业发展融资平台，支持柞蚕加工企业以物权、知识产权抵押等方式融资，鼓励各类市场主体参与柞蚕产业发展建设。 -/
def norm_70e8aa592c56_34 : Norm := ⟨"柞蚕产区县（区）人民政府", "根据产业发展需求，推动设立产业发展融资平台，支持柞蚕加工企业以物权、知识产权抵押等方式融资，鼓励各类市场主体参与柞蚕产业发展建设", .require⟩
theorem cases_70e8aa592c56_34 : Cases norm_70e8aa592c56_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　柞蚕产区县（区）人民政府农业主管部门应当健全和完善柞蚕产业信息管理，为柞蚕生产提供技术服务和柞蚕产品销售信息服务。 -/
def norm_70e8aa592c56_35 : Norm := ⟨"柞蚕产区县（区）人民政府农业主管部门", "健全和完善柞蚕产业信息管理，为柞蚕生产提供技术服务和柞蚕产品销售信息服务", .require⟩
theorem cases_70e8aa592c56_35 : Cases norm_70e8aa592c56_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　柞蚕产区县（区）人民政府相关部门应当引导柞蚕生产者、经营者和加工企业，通过利用新媒体、设立电商平台等途径，广泛宣传柞蚕文化，推介柞蚕产品，增强柞蚕产品的认知度，促进柞蚕产品交易。 -/
def norm_70e8aa592c56_36 : Norm := ⟨"柞蚕产区县（区）人民政府相关部门", "引导柞蚕生产者、经营者和加工企业，通过利用新媒体、设立电商平台等途径，广泛宣传柞蚕文化，推介柞蚕产品，增强柞蚕产品的认知度，促进柞蚕产品交易", .require⟩
theorem cases_70e8aa592c56_36 : Cases norm_70e8aa592c56_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　柞蚕产区县（区）人民政府应当根据柞蚕产业发展实际，组织申报柞蚕地理标志，培养和发展具有地域优势和地域特色的柞蚕品牌，提升柞蚕产品品牌效应。 -/
def norm_70e8aa592c56_37 : Norm := ⟨"柞蚕产区县（区）人民政府", "根据柞蚕产业发展实际，组织申报柞蚕地理标志，培养和发展具有地域优势和地域特色的柞蚕品牌，提升柞蚕产品品牌效应", .require⟩
theorem cases_70e8aa592c56_37 : Cases norm_70e8aa592c56_37 .aligned .opposed := obligation _ _

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
-/
/- 原文节选　第十五条　市和梅花鹿产业发展重点县（区）人民政府应当完善梅花鹿产业创新研发体系，对梅花鹿科研项目给予重点扶持，鼓励和支持科研机构、院校、企业和个人研发梅花鹿相关新产品、新技术和新工艺。 -/
def norm_4376fc22870e_15 : Norm := ⟨"市和梅花鹿产业发展重点县（区）人民政府", "完善梅花鹿产业创新研发体系，对梅花鹿科研项目给予重点扶持，鼓励和支持科研机构、院校、企业和个人研发梅花鹿相关新产品、新技术和新工艺", .require⟩
theorem cases_4376fc22870e_15 : Cases norm_4376fc22870e_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　梅花鹿产业发展重点县（区）人民政府应当加强梅花鹿及其产品交易平台建设，构建线上线下融合发展的梅花鹿及其产品交易渠道，完善物流基础设施，加强梅花鹿产业经纪人队伍的培育与管理，拓宽产品流通渠道，健全市场体系，促进梅花鹿产品销售。 -/
def norm_4376fc22870e_22 : Norm := ⟨"梅花鹿产业发展重点县（区）人民政府", "加强梅花鹿及其产品交易平台建设，构建线上线下融合发展的梅花鹿及其产品交易渠道，完善物流基础设施，加强梅花鹿产业经纪人队伍的培育与管理，拓宽产品流通渠道，健全市场体系，促进梅花鹿产品销售", .require⟩
theorem cases_4376fc22870e_22 : Cases norm_4376fc22870e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　梅花鹿产业发展重点县（区）人民政府应当鼓励支持建立健全梅花鹿产品质量安全可追溯信息服务平台，构建梅花鹿原产地可追溯体系。 -/
def norm_4376fc22870e_23 : Norm := ⟨"梅花鹿产业发展重点县（区）人民政府", "鼓励支持建立健全梅花鹿产品质量安全可追溯信息服务平台，构建梅花鹿原产地可追溯体系", .require⟩
theorem cases_4376fc22870e_23 : Cases norm_4376fc22870e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　梅花鹿产业发展重点县人民政府应当保护和利用东丰梅花鹿地理标志，培育发展具有地域优势和特色的东丰梅花鹿品牌，提高梅花鹿产业知名度和综合竞争能力。 -/
def norm_4376fc22870e_24 : Norm := ⟨"梅花鹿产业发展重点县人民政府", "保护和利用东丰梅花鹿地理标志，培育发展具有地域优势和特色的东丰梅花鹿品牌，提高梅花鹿产业知名度和综合竞争能力", .require⟩
theorem cases_4376fc22870e_24 : Cases norm_4376fc22870e_24 .aligned .opposed := obligation _ _

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
-/
/- 原文节选　第十条　河道管理相邻区内施工单位应当采取措施，防止污染河道环境。 -/
def norm_5e7102f40bf4_10 : Norm := ⟨"河道管理相邻区内施工单位", "采取措施，防止污染河道环境", .require⟩
theorem cases_5e7102f40bf4_10 : Cases norm_5e7102f40bf4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　河道管理相邻区内的单位和个人应当遵守环境卫生有关法律、法规规定，履行生活垃圾投放、清理等义务。 -/
def norm_5e7102f40bf4_14 : Norm := ⟨"河道管理相邻区内的单位和个人", "遵守环境卫生有关法律、法规规定，履行生活垃圾投放、清理等义务", .require⟩
theorem cases_5e7102f40bf4_14 : Cases norm_5e7102f40bf4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当根据需要，按照相关规定在河道管理相邻区内建设或者改造厕所、设置生活垃圾箱（点）等卫生设施。 -/
def norm_5e7102f40bf4_15 : Norm := ⟨"县（区）人民政府", "根据需要，按照相关规定在河道管理相邻区内建设或者改造厕所、设置生活垃圾箱（点）等卫生设施", .require⟩
theorem cases_5e7102f40bf4_15 : Cases norm_5e7102f40bf4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（区）人民政府应当建立覆盖城乡的河道垃圾日常保洁制度，根据需要配备相应数量的保洁人员，或者依法委托专业保洁单位收集、清理和处置河道垃圾。 -/
def norm_5e7102f40bf4_16 : Norm := ⟨"县（区）人民政府", "建立覆盖城乡的河道垃圾日常保洁制度，根据需要配备相应数量的保洁人员，或者依法委托专业保洁单位收集、清理和处置河道垃圾", .require⟩
theorem cases_5e7102f40bf4_16 : Cases norm_5e7102f40bf4_16 .aligned .opposed := obligation _ _

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
-/
/- 原文节选　第四条　市人民政府应当加强对煤矿文化遗产保护工作的领导，将煤矿文化遗产保护工作纳入国民经济和社会发展规划。 -/
def norm_734a06b70d45_4 : Norm := ⟨"市人民政府", "加强对煤矿文化遗产保护工作的领导，将煤矿文化遗产保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_734a06b70d45_4 : Cases norm_734a06b70d45_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当确定煤矿文化遗产中需要保护的地面和地下建筑物、构筑物、场地及其地理位置，以及附属的设备、设施，并向社会公布。 -/
def norm_734a06b70d45_9 : Norm := ⟨"市人民政府", "确定煤矿文化遗产中需要保护的地面和地下建筑物、构筑物、场地及其地理位置，以及附属的设备、设施，并向社会公布", .require⟩
theorem cases_734a06b70d45_9 : Cases norm_734a06b70d45_9 .aligned .opposed := obligation _ _

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
-/
/- 原文节选　第七条　村（居）民委员会应当制定电动车消防安全公约，开展消防安全检查和日常巡查，及时发现电动车消防安全隐患，劝阻和制止违法违规行为。 -/
def norm_cf05b6d92fd0_7 : Norm := ⟨"村（居）民委员会", "制定电动车消防安全公约，开展消防安全检查和日常巡查，及时发现电动车消防安全隐患，劝阻和制止违法违规行为", .require⟩
theorem cases_cf05b6d92fd0_7 : Cases norm_cf05b6d92fd0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　消防救援机构应当会同公安、应急管理、住房和城乡建设等部门建立数字化、全流程的信息共享和执法协作机制。 -/
def norm_cf05b6d92fd0_17 : Norm := ⟨"消防救援机构", "会同公安、应急管理、住房和城乡建设等部门建立数字化、全流程的信息共享和执法协作机制", .require⟩
theorem cases_cf05b6d92fd0_17 : Cases norm_cf05b6d92fd0_17 .aligned .opposed := obligation _ _

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
-/
/- 原文节选　第四条　市人民政府应当加强对辽河流域保护工作的组织领导，开展协同保护的相关工作，统筹解决流域保护重大问题。 -/
def norm_a357b84ef0d0_4 : Norm := ⟨"市人民政府", "加强对辽河流域保护工作的组织领导，开展协同保护的相关工作，统筹解决流域保护重大问题", .require⟩
theorem cases_a357b84ef0d0_4 : Cases norm_a357b84ef0d0_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上地方人民政府农业农村主管部门应当合理布设县、乡、村农药包装废弃物回收站（点），明确管理责任。 -/
def norm_a357b84ef0d0_12 : Norm := ⟨"县级以上地方人民政府农业农村主管部门", "合理布设县、乡、村农药包装废弃物回收站（点），明确管理责任", .require⟩
theorem cases_a357b84ef0d0_12 : Cases norm_a357b84ef0d0_12 .aligned .opposed := obligation _ _

end LocalLaw.Duty
