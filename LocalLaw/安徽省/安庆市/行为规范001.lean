import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
-/
/- 原文节选　第九条　县级以上人民政府文化主管部门应当组织专家评审小组和专家评审委员会，依法认定黄梅戏代表性传承人。 -/
def norm_73100aae5da5_9 : Norm := ⟨"县级以上人民政府文化主管部门", "组织专家评审小组和专家评审委员会，依法认定黄梅戏代表性传承人", .require⟩
theorem cases_73100aae5da5_9 : Cases norm_73100aae5da5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府文化主管部门应当加强黄梅戏人才保护和培养,设立“黄梅戏英才库”，制定相关政策予以激励和保障。 -/
def norm_73100aae5da5_10 : Norm := ⟨"县级以上人民政府文化主管部门", "加强黄梅戏人才保护和培养,设立“黄梅戏英才库”，制定相关政策予以激励和保障", .require⟩
theorem cases_73100aae5da5_10 : Cases norm_73100aae5da5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　文化主管部门应当与教育主管部门协商配合，组织黄梅戏表演团体进校园演出，组织学生走进剧场现场观看。 -/
def norm_73100aae5da5_14 : Norm := ⟨"文化主管部门", "与教育主管部门协商配合，组织黄梅戏表演团体进校园演出，组织学生走进剧场现场观看", .require⟩
theorem cases_73100aae5da5_14 : Cases norm_73100aae5da5_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当根据本条例制定实施办法。 -/
def norm_73100aae5da5_21 : Norm := ⟨"市人民政府", "根据本条例制定实施办法", .require⟩
theorem cases_73100aae5da5_21 : Cases norm_73100aae5da5_21 .aligned .opposed := obligation _ _

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
-/
/- 原文节选　第二十条　乡村民宿经营者应当诚信守法经营，为消费者提供安全、健康、卫生、方便的服务。 -/
def norm_f379102c28b8_20 : Norm := ⟨"乡村民宿经营者", "诚信守法经营，为消费者提供安全、健康、卫生、方便的服务", .require⟩
theorem cases_f379102c28b8_20 : Cases norm_f379102c28b8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　乡村民宿经营者应当将相关证照、住宿须知等置于经营场所醒目位置，并公示服务项目和收费标准。 -/
def norm_f379102c28b8_22 : Norm := ⟨"乡村民宿经营者", "将相关证照、住宿须知等置于经营场所醒目位置，并公示服务项目和收费标准", .require⟩
theorem cases_f379102c28b8_22 : Cases norm_f379102c28b8_22 .aligned .opposed := obligation _ _

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
-/
/- 原文节选　第三条　各级人民政府应当加强对优化营商环境工作的组织领导，其主要负责人是优化营商环境工作第一责任人。 -/
def norm_7cdc6358b6c6_3 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，其主要负责人是优化营商环境工作第一责任人", .require⟩
theorem cases_7cdc6358b6c6_3 : Cases norm_7cdc6358b6c6_3 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各类金融机构应当提升服务质效，规范服务收费，降低市场主体融资成本。 -/
def norm_7cdc6358b6c6_16 : Norm := ⟨"各类金融机构", "提升服务质效，规范服务收费，降低市场主体融资成本", .require⟩
theorem cases_7cdc6358b6c6_16 : Cases norm_7cdc6358b6c6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府及其有关部门应当制定落实人才落户、住房租购、医疗服务、配偶就业、子女入学、生活补贴等方面的支持政策。 -/
def norm_7cdc6358b6c6_17 : Norm := ⟨"各级人民政府及其有关部门", "制定落实人才落户、住房租购、医疗服务、配偶就业、子女入学、生活补贴等方面的支持政策", .require⟩
theorem cases_7cdc6358b6c6_17 : Cases norm_7cdc6358b6c6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府及有关部门应当优化完善政务服务事项目录清单和最小颗粒化事项实施清单，建立与权责清单和公共服务清单协调联动的动态调整机制，推进同一事项无差别受理、同标准办理。 -/
def norm_7cdc6358b6c6_25 : Norm := ⟨"各级人民政府及有关部门", "优化完善政务服务事项目录清单和最小颗粒化事项实施清单，建立与权责清单和公共服务清单协调联动的动态调整机制，推进同一事项无差别受理、同标准办理", .require⟩
theorem cases_7cdc6358b6c6_25 : Cases norm_7cdc6358b6c6_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级税务机关应当精简办税资料和流程，简并申报缴税次数，公开涉税事项办理时限，压减办税时间，推广使用电子发票，实现全程网上办税，持续优化纳税服务。 -/
def norm_7cdc6358b6c6_30 : Norm := ⟨"各级税务机关", "精简办税资料和流程，简并申报缴税次数，公开涉税事项办理时限，压减办税时间，推广使用电子发票，实现全程网上办税，持续优化纳税服务", .require⟩
theorem cases_7cdc6358b6c6_30 : Cases norm_7cdc6358b6c6_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府及其有关部门应当构建亲清新型政商关系，建立市场主体诉求收集办理、项目和企业帮办代办服务、服务评价反馈等机制，建立专门的企业咨询、投诉、建议渠道，营造重商、亲商、安商良好氛围，依法帮助市场主体协调解决生产经营中遇到的困难和问题。 -/
def norm_7cdc6358b6c6_40 : Norm := ⟨"各级人民政府及其有关部门", "构建亲清新型政商关系，建立市场主体诉求收集办理、项目和企业帮办代办服务、服务评价反馈等机制，建立专门的企业咨询、投诉、建议渠道，营造重商、亲商、安商良好氛围，依法帮助市场主体协调解决生产经营中遇到的困难和问题", .require⟩
theorem cases_7cdc6358b6c6_40 : Cases norm_7cdc6358b6c6_40 .aligned .opposed := obligation _ _

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
-/
/- 原文节选　第二十四条　物业服务企业应当具备提供专业服务的能力，在物业管理区域内提供绿化养护、公益广告宣传、卫生清洁、维护秩序、安全管理等综合物业服务，并组建相应人员团队、提供相应设备。 -/
def norm_469875f9e9c1_24 : Norm := ⟨"物业服务企业", "具备提供专业服务的能力，在物业管理区域内提供绿化养护、公益广告宣传、卫生清洁、维护秩序、安全管理等综合物业服务，并组建相应人员团队、提供相应设备", .require⟩
theorem cases_469875f9e9c1_24 : Cases norm_469875f9e9c1_24 .aligned .opposed := obligation _ _

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
-/
/- 原文节选　第十二条　公安机关应当建立与城市管理、农业农村、市场监督管理、卫生健康等部门信息共享的养犬管理系统。 -/
def norm_0c9fa7fb8606_12 : Norm := ⟨"公安机关", "建立与城市管理、农业农村、市场监督管理、卫生健康等部门信息共享的养犬管理系统", .require⟩
theorem cases_0c9fa7fb8606_12 : Cases norm_0c9fa7fb8606_12 .aligned .opposed := obligation _ _

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
-/
/- 原文节选　第十九条　危险化学品单位应当具备法律、行政法规规定和国家标准、行业标准要求的安全条件，建立、健全安全管理规章制度和岗位安全责任制度，对从业人员进行安全生产教育和培训，为从业人员提供符合国家标准或者行业标准的劳动防护用品，依法参加工伤保险。 -/
def norm_e048c72abd64_19 : Norm := ⟨"危险化学品单位", "具备法律、行政法规规定和国家标准、行业标准要求的安全条件，建立、健全安全管理规章制度和岗位安全责任制度，对从业人员进行安全生产教育和培训，为从业人员提供符合国家标准或者行业标准的劳动防护用品，依法参加工伤保险", .require⟩
theorem cases_e048c72abd64_19 : Cases norm_e048c72abd64_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　使用危险化学品的单位应当将危险化学品储存在专用储存设施或者场所。 -/
def norm_e048c72abd64_24 : Norm := ⟨"使用危险化学品的单位", "将危险化学品储存在专用储存设施或者场所", .require⟩
theorem cases_e048c72abd64_24 : Cases norm_e048c72abd64_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　危险化学品经营许可的发证机关应当及时将本辖区内危险化学品经营企业许可情况向同级有关管理部门以及企业所在地乡、镇人民政府和街道办事处通报。 -/
def norm_e048c72abd64_25 : Norm := ⟨"危险化学品经营许可的发证机关", "及时将本辖区内危险化学品经营企业许可情况向同级有关管理部门以及企业所在地乡、镇人民政府和街道办事处通报", .require⟩
theorem cases_e048c72abd64_25 : Cases norm_e048c72abd64_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　危险化学品经营单位不得超许可范围经营危险化学品。 -/
def norm_e048c72abd64_27 : Norm := ⟨"危险化学品经营单位", "超许可范围经营危险化学品", .forbid⟩
theorem cases_e048c72abd64_27 : Cases norm_e048c72abd64_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　负有危险化学品安全监督管理职责的部门应当建立安全生产违法行为信息库，将危险化学品单位的违法行为依照有关法律、行政法规规定录入国家信用信息服务平台。 -/
def norm_e048c72abd64_37 : Norm := ⟨"负有危险化学品安全监督管理职责的部门", "建立安全生产违法行为信息库，将危险化学品单位的违法行为依照有关法律、行政法规规定录入国家信用信息服务平台", .require⟩
theorem cases_e048c72abd64_37 : Cases norm_e048c72abd64_37 .aligned .opposed := obligation _ _

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
-/
/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_574d7433afa3_21 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_574d7433afa3_21 : Cases norm_574d7433afa3_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　城市管理行政执法人员应当取得行政执法资格，持证上岗，着装和标识统一规范，公正文明执法。 -/
def norm_574d7433afa3_35 : Norm := ⟨"城市管理行政执法人员", "取得行政执法资格，持证上岗，着装和标识统一规范，公正文明执法", .require⟩
theorem cases_574d7433afa3_35 : Cases norm_574d7433afa3_35 .aligned .opposed := obligation _ _

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
-/
/- 原文节选　第七条　风景名胜区和外围保护地带所在地县级人民政府以及乡（镇）人民政府应当按照各自职责做好风景名胜资源的管理和保护工作。 -/
def norm_1477b432ceba_7 : Norm := ⟨"风景名胜区和外围保护地带所在地县级人民政府以及乡（镇）人民政府", "按照各自职责做好风景名胜资源的管理和保护工作", .require⟩
theorem cases_1477b432ceba_7 : Cases norm_1477b432ceba_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　管理机构应当按照风景名胜区规划编制年度建设计划，按照程序审批后组织实施。 -/
def norm_1477b432ceba_13 : Norm := ⟨"管理机构", "按照风景名胜区规划编制年度建设计划，按照程序审批后组织实施", .require⟩
theorem cases_1477b432ceba_13 : Cases norm_1477b432ceba_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　管理机构应当按照风景名胜区规划要求，合理保护和利用风景名胜资源。 -/
def norm_1477b432ceba_22 : Norm := ⟨"管理机构", "按照风景名胜区规划要求，合理保护和利用风景名胜资源", .require⟩
theorem cases_1477b432ceba_22 : Cases norm_1477b432ceba_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　管理机构应当建立健全安全管理制度，完善安全管理设施，保护游客安全和景物完好。 -/
def norm_1477b432ceba_29 : Norm := ⟨"管理机构", "建立健全安全管理制度，完善安全管理设施，保护游客安全和景物完好", .require⟩
theorem cases_1477b432ceba_29 : Cases norm_1477b432ceba_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　管理机构应当科学合理地确定风景名胜区的游客容量和游览路线，制定突发事件应急预案和旅游旺季疏导游客的具体方案。 -/
def norm_1477b432ceba_34 : Norm := ⟨"管理机构", "科学合理地确定风景名胜区的游客容量和游览路线，制定突发事件应急预案和旅游旺季疏导游客的具体方案", .require⟩
theorem cases_1477b432ceba_34 : Cases norm_1477b432ceba_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　管理机构应当采取措施，依法做好风景名胜区内的生态保护和环境卫生工作。 -/
def norm_1477b432ceba_35 : Norm := ⟨"管理机构", "采取措施，依法做好风景名胜区内的生态保护和环境卫生工作", .require⟩
theorem cases_1477b432ceba_35 : Cases norm_1477b432ceba_35 .aligned .opposed := obligation _ _

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
-/
/- 原文节选　第十条　公民应当遵纪守法，明礼尚德，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德。 -/
def norm_85609d084b91_10 : Norm := ⟨"公民", "遵纪守法，明礼尚德，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德", .require⟩
theorem cases_85609d084b91_10 : Cases norm_85609d084b91_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市场监管部门应当会同有关部门加强对市场经营秩序的监管，营造规范有序、公平竞争、诚实守信的市场环境。 -/
def norm_85609d084b91_26 : Norm := ⟨"市场监管部门", "会同有关部门加强对市场经营秩序的监管，营造规范有序、公平竞争、诚实守信的市场环境", .require⟩
theorem cases_85609d084b91_26 : Cases norm_85609d084b91_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　文化旅游部门应当加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游。 -/
def norm_85609d084b91_27 : Norm := ⟨"文化旅游部门", "加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游", .require⟩
theorem cases_85609d084b91_27 : Cases norm_85609d084b91_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　网信部门应当倡导文明办网、文明上网，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设。 -/
def norm_85609d084b91_28 : Norm := ⟨"网信部门", "倡导文明办网、文明上网，完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设", .require⟩
theorem cases_85609d084b91_28 : Cases norm_85609d084b91_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　卫生健康部门和医疗卫生机构应当加强医德医风建设，推进文明行医。 -/
def norm_85609d084b91_29 : Norm := ⟨"卫生健康部门和医疗卫生机构", "加强医德医风建设，推进文明行医", .require⟩
theorem cases_85609d084b91_29 : Cases norm_85609d084b91_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　教育体育部门应当指导、督促教育机构开展文明行为规范、文明礼仪教育，并将其纳入教学内容。 -/
def norm_85609d084b91_30 : Norm := ⟨"教育体育部门", "指导、督促教育机构开展文明行为规范、文明礼仪教育，并将其纳入教学内容", .require⟩
theorem cases_85609d084b91_30 : Cases norm_85609d084b91_30 .aligned .opposed := obligation _ _

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
-/
/- 原文节选　第十二条　住房城乡建设部门应当有序推进绿色建筑和装配式建筑发展。 -/
def norm_2460bbe74fb5_12 : Norm := ⟨"住房城乡建设部门", "有序推进绿色建筑和装配式建筑发展", .require⟩
theorem cases_2460bbe74fb5_12 : Cases norm_2460bbe74fb5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业农村部门应当推动生态循环农业发展，探索构建一二三产业融合、种植养殖结合的发展模式。 -/
def norm_2460bbe74fb5_13 : Norm := ⟨"农业农村部门", "推动生态循环农业发展，探索构建一二三产业融合、种植养殖结合的发展模式", .require⟩
theorem cases_2460bbe74fb5_13 : Cases norm_2460bbe74fb5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　产生一般工业固体废物的单位应当建立健全一般工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，建立工业固体废物管理台账，依法落实固体废物污染防治责任。 -/
def norm_2460bbe74fb5_19 : Norm := ⟨"产生一般工业固体废物的单位", "建立健全一般工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，建立工业固体废物管理台账，依法落实固体废物污染防治责任", .require⟩
theorem cases_2460bbe74fb5_19 : Cases norm_2460bbe74fb5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当统筹建立健全医疗废物应急处置体系，将危险废物焚烧设施、生活垃圾焚烧设施等纳入应急处置资源，确保重大疫情发生期间医疗废物能够安全及时处置。 -/
def norm_2460bbe74fb5_22 : Norm := ⟨"市人民政府", "统筹建立健全医疗废物应急处置体系，将危险废物焚烧设施、生活垃圾焚烧设施等纳入应急处置资源，确保重大疫情发生期间医疗废物能够安全及时处置", .require⟩
theorem cases_2460bbe74fb5_22 : Cases norm_2460bbe74fb5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农业农村部门应当统筹构建秸秆收储体系，培育、引进秸秆肥料化、饲料化、基料化、原料化、能源化利用龙头企业，促进秸秆综合利用。 -/
def norm_2460bbe74fb5_25 : Norm := ⟨"农业农村部门", "统筹构建秸秆收储体系，培育、引进秸秆肥料化、饲料化、基料化、原料化、能源化利用龙头企业，促进秸秆综合利用", .require⟩
theorem cases_2460bbe74fb5_25 : Cases norm_2460bbe74fb5_25 .aligned .opposed := obligation _ _

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
-/
/- 原文节选　第十条　生态环境部门应当会同公安、住房城乡建设、交通运输、农业农村、水利、文化和旅游、应急管理、市场监管、城市管理、重点工程、海事管理机构等部门依托公共数据平台，共享机动车船和非道路移动机械的基础资料、排放检验、维修治理、监督检查等信息。 -/
def norm_610e69c3c7a6_10 : Norm := ⟨"生态环境部门", "会同公安、住房城乡建设、交通运输、农业农村、水利、文化和旅游、应急管理、市场监管、城市管理、重点工程、海事管理机构等部门依托公共数据平台，共享机动车船和非道路移动机械的基础资料、排放检验、维修治理、监督检查等信息", .require⟩
theorem cases_610e69c3c7a6_10 : Cases norm_610e69c3c7a6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　机动车和非道路移动机械排放性能维护（维修）机构应当按照大气污染防治的要求和国家有关技术规范，对送修的机动车和非道路移动机械进行维修保养，使其达到规定的排放标准，并妥善保存维修信息。 -/
def norm_610e69c3c7a6_11 : Norm := ⟨"机动车和非道路移动机械排放性能维护（维修）机构", "按照大气污染防治的要求和国家有关技术规范，对送修的机动车和非道路移动机械进行维修保养，使其达到规定的排放标准，并妥善保存维修信息", .require⟩
theorem cases_610e69c3c7a6_11 : Cases norm_610e69c3c7a6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　机动车排放性能维护（维修）机构应当与交通运输部门联网，如实记录机动车排放系统维修情况，及时将机动车维修电子档案上传至机动车排放检验与维护监管系统。 -/
def norm_610e69c3c7a6_15 : Norm := ⟨"机动车排放性能维护（维修）机构", "与交通运输部门联网，如实记录机动车排放系统维修情况，及时将机动车维修电子档案上传至机动车排放检验与维护监管系统", .require⟩
theorem cases_610e69c3c7a6_15 : Cases norm_610e69c3c7a6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境部门应当会同交通运输、水利、海事管理机构等部门建立机动船废气排放监控平台，完善联合监管机制。 -/
def norm_610e69c3c7a6_17 : Norm := ⟨"生态环境部门", "会同交通运输、水利、海事管理机构等部门建立机动船废气排放监控平台，完善联合监管机制", .require⟩
theorem cases_610e69c3c7a6_17 : Cases norm_610e69c3c7a6_17 .aligned .opposed := obligation _ _

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
-/
/- 原文节选　第七条　风景区所在地的乡（镇）人民政府应当按照各自职责做好风景区风景名胜资源的管理和保护工作。 -/
def norm_d08131d3167d_7 : Norm := ⟨"风景区所在地的乡（镇）人民政府", "按照各自职责做好风景区风景名胜资源的管理和保护工作", .require⟩
theorem cases_d08131d3167d_7 : Cases norm_d08131d3167d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　风景区内现有的污染企业应当依据风景区规划的规定，限期关闭迁出。 -/
def norm_d08131d3167d_14 : Norm := ⟨"风景区内现有的污染企业", "依据风景区规划的规定，限期关闭迁出", .require⟩
theorem cases_d08131d3167d_14 : Cases norm_d08131d3167d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　风景区管理机构应当健全风景名胜资源和设施保护制度，制定保护措施，落实保护责任。 -/
def norm_d08131d3167d_17 : Norm := ⟨"风景区管理机构", "健全风景名胜资源和设施保护制度，制定保护措施，落实保护责任", .require⟩
theorem cases_d08131d3167d_17 : Cases norm_d08131d3167d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　风景区管理机构应当按照风景区规划要求，保护和合理利用风景名胜资源，完善交通、服务设施和游览条件，统一布点风景区内的经营服务网点和公共设施，并与周围景观相协调。 -/
def norm_d08131d3167d_18 : Norm := ⟨"风景区管理机构", "按照风景区规划要求，保护和合理利用风景名胜资源，完善交通、服务设施和游览条件，统一布点风景区内的经营服务网点和公共设施，并与周围景观相协调", .require⟩
theorem cases_d08131d3167d_18 : Cases norm_d08131d3167d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景区内县级以上人民政府有关行政主管部门以及各乡镇人民政府应当依法做好风景区的护林、绿化、防火、防治病虫害以及泥石流、山体滑坡等地质灾害的防治工作，保护野生动植物及其生存的自然环境。 -/
def norm_d08131d3167d_24 : Norm := ⟨"风景区内县级以上人民政府有关行政主管部门以及各乡镇人民政府", "依法做好风景区的护林、绿化、防火、防治病虫害以及泥石流、山体滑坡等地质灾害的防治工作，保护野生动植物及其生存的自然环境", .require⟩
theorem cases_d08131d3167d_24 : Cases norm_d08131d3167d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　太湖县人民政府应当依法建立健全风景区安全制度，确保风景区旅游安全和水上交通运输安全。 -/
def norm_d08131d3167d_25 : Norm := ⟨"太湖县人民政府", "依法建立健全风景区安全制度，确保风景区旅游安全和水上交通运输安全", .require⟩
theorem cases_d08131d3167d_25 : Cases norm_d08131d3167d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　风景区管理机构应当制定游客流量控制具体方案和突发性事件应急预案，并负责组织实施，确保游客和人民群众生命财产安全。 -/
def norm_d08131d3167d_26 : Norm := ⟨"风景区管理机构", "制定游客流量控制具体方案和突发性事件应急预案，并负责组织实施，确保游客和人民群众生命财产安全", .require⟩
theorem cases_d08131d3167d_26 : Cases norm_d08131d3167d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　风景区管理机构应当督促、指导经营者科学规划旅游线路、合理安排旅游活动。 -/
def norm_d08131d3167d_27 : Norm := ⟨"风景区管理机构", "督促、指导经营者科学规划旅游线路、合理安排旅游活动", .require⟩
theorem cases_d08131d3167d_27 : Cases norm_d08131d3167d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　风景区管理机构应当根据风景区规划，制定旅游项目经营方案，报太湖县人民政府核准后组织实施。 -/
def norm_d08131d3167d_29 : Norm := ⟨"风景区管理机构", "根据风景区规划，制定旅游项目经营方案，报太湖县人民政府核准后组织实施", .require⟩
theorem cases_d08131d3167d_29 : Cases norm_d08131d3167d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　风景区管理机构应当与经营者签订合同，依法确定各自的权利义务。 -/
def norm_d08131d3167d_31 : Norm := ⟨"风景区管理机构", "与经营者签订合同，依法确定各自的权利义务", .require⟩
theorem cases_d08131d3167d_31 : Cases norm_d08131d3167d_31 .aligned .opposed := obligation _ _

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
-/
/- 原文节选　第八条　风景区管理机构应当按照风景区规划编制建设计划，报市人民政府批准后组织实施。 -/
def norm_fd76dc0af5b4_8 : Norm := ⟨"风景区管理机构", "按照风景区规划编制建设计划，报市人民政府批准后组织实施", .require⟩
theorem cases_fd76dc0af5b4_8 : Cases norm_fd76dc0af5b4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　风景区管理机构应当建立健全风景区资源和设施保护制度，制定保护措施。 -/
def norm_fd76dc0af5b4_11 : Norm := ⟨"风景区管理机构", "建立健全风景区资源和设施保护制度，制定保护措施", .require⟩
theorem cases_fd76dc0af5b4_11 : Cases norm_fd76dc0af5b4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　风景区管理机构应当在景区、景点设置路标和安全警示等标牌。 -/
def norm_fd76dc0af5b4_18 : Norm := ⟨"风景区管理机构", "在景区、景点设置路标和安全警示等标牌", .require⟩
theorem cases_fd76dc0af5b4_18 : Cases norm_fd76dc0af5b4_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　风景区管理机构应当保持风景区环境的整洁。 -/
def norm_fd76dc0af5b4_19 : Norm := ⟨"风景区管理机构", "保持风景区环境的整洁", .require⟩
theorem cases_fd76dc0af5b4_19 : Cases norm_fd76dc0af5b4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景区管理机构应当制定安全应急预案，在重大活动和旅游旺季期间做好安全保障工作。 -/
def norm_fd76dc0af5b4_24 : Norm := ⟨"风景区管理机构", "制定安全应急预案，在重大活动和旅游旺季期间做好安全保障工作", .require⟩
theorem cases_fd76dc0af5b4_24 : Cases norm_fd76dc0af5b4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境部门应当定期监测风景区环境状况，并向社会公布。 -/
def norm_fd76dc0af5b4_25 : Norm := ⟨"生态环境部门", "定期监测风景区环境状况，并向社会公布", .require⟩
theorem cases_fd76dc0af5b4_25 : Cases norm_fd76dc0af5b4_25 .aligned .opposed := obligation _ _

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
-/
/- 原文节选　第四条　市和临江的县（市）区人民政府应当加强长江江豚及其栖息地的保护管理，制定长江江豚资源保护规划，并纳入本市、县（市）区国民经济和社会发展规划。 -/
def norm_e3b24f71ce2e_4 : Norm := ⟨"市和临江的县（市）区人民政府", "加强长江江豚及其栖息地的保护管理，制定长江江豚资源保护规划，并纳入本市、县（市）区国民经济和社会发展规划", .require⟩
theorem cases_e3b24f71ce2e_4 : Cases norm_e3b24f71ce2e_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市渔业行政主管部门应当组织对长江江豚资源的调查，建立资源档案和救助机制，根据政府规划制定保护发展方案和行动计划，组织科学研究和学术交流等活动，采取有效措施，维护和改善长江江豚的生存环境，保护和增殖长江江豚资源，促进长江江豚自然繁育和种群复壮。 -/
def norm_e3b24f71ce2e_8 : Norm := ⟨"市渔业行政主管部门", "组织对长江江豚资源的调查，建立资源档案和救助机制，根据政府规划制定保护发展方案和行动计划，组织科学研究和学术交流等活动，采取有效措施，维护和改善长江江豚的生存环境，保护和增殖长江江豚资源，促进长江江豚自然繁育和种群复壮", .require⟩
theorem cases_e3b24f71ce2e_8 : Cases norm_e3b24f71ce2e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市渔业行政主管部门应当加强安庆西江长江江豚迁地保护地基础设施建设和规范化管理，建成高标准的长江江豚救护基地、科研基地、生态保护教育基地。 -/
def norm_e3b24f71ce2e_10 : Norm := ⟨"市渔业行政主管部门", "加强安庆西江长江江豚迁地保护地基础设施建设和规范化管理，建成高标准的长江江豚救护基地、科研基地、生态保护教育基地", .require⟩
theorem cases_e3b24f71ce2e_10 : Cases norm_e3b24f71ce2e_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
