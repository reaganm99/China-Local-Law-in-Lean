import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
-/
/- 原文节选　第五条　县级以上人民政府应当根据本行政区域经济社会发展情况和城乡公交客运状况，编制出租汽车行业发展规划，实施宏观调控，实行总量控制。 -/
def norm_10a1aa0ae19d_5 : Norm := ⟨"县级以上人民政府", "根据本行政区域经济社会发展情况和城乡公交客运状况，编制出租汽车行业发展规划，实施宏观调控，实行总量控制", .require⟩
theorem cases_10a1aa0ae19d_5 : Cases norm_10a1aa0ae19d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当鼓励支持出租汽车经营者通过兼并、重组等方式，组建符合现代企业制度要求的出租汽车经营企业。 -/
def norm_10a1aa0ae19d_8 : Norm := ⟨"县级以上人民政府", "鼓励支持出租汽车经营者通过兼并、重组等方式，组建符合现代企业制度要求的出租汽车经营企业", .require⟩
theorem cases_10a1aa0ae19d_8 : Cases norm_10a1aa0ae19d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当鼓励和支持出租汽车行业的科学管理和技术进步，推广使用环保、节能车辆，建立完善先进的指挥调度和监督管理系统。 -/
def norm_10a1aa0ae19d_9 : Norm := ⟨"县级以上人民政府", "鼓励和支持出租汽车行业的科学管理和技术进步，推广使用环保、节能车辆，建立完善先进的指挥调度和监督管理系统", .require⟩
theorem cases_10a1aa0ae19d_9 : Cases norm_10a1aa0ae19d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　出租汽车经营者应当与员工或者驾驶员依法订立劳动合同，明确双方的权利义务。 -/
def norm_10a1aa0ae19d_23 : Norm := ⟨"出租汽车经营者", "与员工或者驾驶员依法订立劳动合同，明确双方的权利义务", .require⟩
theorem cases_10a1aa0ae19d_23 : Cases norm_10a1aa0ae19d_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　出租汽车行业管理机构应当公开办事程序、举报投诉电话或者电子邮件信箱、办公地址，接受社会公众对出租汽车经营和管理活动的监督。 -/
def norm_10a1aa0ae19d_43 : Norm := ⟨"出租汽车行业管理机构", "公开办事程序、举报投诉电话或者电子邮件信箱、办公地址，接受社会公众对出租汽车经营和管理活动的监督", .require⟩
theorem cases_10a1aa0ae19d_43 : Cases norm_10a1aa0ae19d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　出租汽车行业管理机构应当依据法定的职权和程序，加强对出租汽车行业的监督和管理。 -/
def norm_10a1aa0ae19d_44 : Norm := ⟨"出租汽车行业管理机构", "依据法定的职权和程序，加强对出租汽车行业的监督和管理", .require⟩
theorem cases_10a1aa0ae19d_44 : Cases norm_10a1aa0ae19d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省交通运输行政主管部门应当建立和完善出租汽车服务质量考核监督的综合评价体系，加强对市、县（区）出租汽车行政主管部门、出租汽车行业管理机构及其工作人员执法活动的监督。 -/
def norm_10a1aa0ae19d_46 : Norm := ⟨"省交通运输行政主管部门", "建立和完善出租汽车服务质量考核监督的综合评价体系，加强对市、县（区）出租汽车行政主管部门、出租汽车行业管理机构及其工作人员执法活动的监督", .require⟩
theorem cases_10a1aa0ae19d_46 : Cases norm_10a1aa0ae19d_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府有关部门应当相互配合，加强对出租汽车营运活动的监督，维护出租汽车运输市场秩序。 -/
def norm_10a1aa0ae19d_47 : Norm := ⟨"县级以上人民政府有关部门", "相互配合，加强对出租汽车营运活动的监督，维护出租汽车运输市场秩序", .require⟩
theorem cases_10a1aa0ae19d_47 : Cases norm_10a1aa0ae19d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公安机关应当根据当地实际，建立和完善治安防范制度，指导和监督出租汽车经营者和驾驶员做好安全防范工作。 -/
def norm_10a1aa0ae19d_48 : Norm := ⟨"公安机关", "根据当地实际，建立和完善治安防范制度，指导和监督出租汽车经营者和驾驶员做好安全防范工作", .require⟩
theorem cases_10a1aa0ae19d_48 : Cases norm_10a1aa0ae19d_48 .aligned .opposed := obligation _ _

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
-/
/- 原文节选　第六条　县级以上人民政府应当将劳动监察工作所需经费纳入本级财政预算。 -/
def norm_f5b1dab6d0c9_6 : Norm := ⟨"县级以上人民政府", "将劳动监察工作所需经费纳入本级财政预算", .require⟩
theorem cases_f5b1dab6d0c9_6 : Cases norm_f5b1dab6d0c9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上劳动保障行政部门应当配备劳动监察员。 -/
def norm_f5b1dab6d0c9_10 : Norm := ⟨"县级以上劳动保障行政部门", "配备劳动监察员", .require⟩
theorem cases_f5b1dab6d0c9_10 : Cases norm_f5b1dab6d0c9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上劳动保障行政部门应当在同级工会、共青团、妇联、行业主管部门中聘请劳动法律监督员，协助劳动保障行政部门开展工作。 -/
def norm_f5b1dab6d0c9_13 : Norm := ⟨"县级以上劳动保障行政部门", "在同级工会、共青团、妇联、行业主管部门中聘请劳动法律监督员，协助劳动保障行政部门开展工作", .require⟩
theorem cases_f5b1dab6d0c9_13 : Cases norm_f5b1dab6d0c9_13 .aligned .opposed := obligation _ _

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
-/
/- 原文节选　第三条　县级以上人民政府应当加强对医疗纠纷处理工作的领导、协调，将其纳入社会治理体系，建立部门分工协作、社会力量协同的医疗纠纷多元化解工作机制。 -/
def norm_de60116f8dbe_3 : Norm := ⟨"县级以上人民政府", "加强对医疗纠纷处理工作的领导、协调，将其纳入社会治理体系，建立部门分工协作、社会力量协同的医疗纠纷多元化解工作机制", .require⟩
theorem cases_de60116f8dbe_3 : Cases norm_de60116f8dbe_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上卫生健康主管部门应当履行对医疗机构及其医务人员执业行为的监督管理职责，指导、监督医疗机构做好医疗纠纷处理工作，引导医患双方通过合法途径妥善解决医疗纠纷。 -/
def norm_de60116f8dbe_4 : Norm := ⟨"县级以上卫生健康主管部门", "履行对医疗机构及其医务人员执业行为的监督管理职责，指导、监督医疗机构做好医疗纠纷处理工作，引导医患双方通过合法途径妥善解决医疗纠纷", .require⟩
theorem cases_de60116f8dbe_4 : Cases norm_de60116f8dbe_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　医疗机构应当建立健全医疗纠纷处理机制，制定应急处置预案，组织开展相关培训和演练，提升医疗纠纷处理能力。 -/
def norm_de60116f8dbe_5 : Norm := ⟨"医疗机构", "建立健全医疗纠纷处理机制，制定应急处置预案，组织开展相关培训和演练，提升医疗纠纷处理能力", .require⟩
theorem cases_de60116f8dbe_5 : Cases norm_de60116f8dbe_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上卫生健康主管部门应当推动医疗机构按照规定参加医疗责任保险或者建立、参加医疗风险基金。 -/
def norm_de60116f8dbe_24 : Norm := ⟨"县级以上卫生健康主管部门", "推动医疗机构按照规定参加医疗责任保险或者建立、参加医疗风险基金", .require⟩
theorem cases_de60116f8dbe_24 : Cases norm_de60116f8dbe_24 .aligned .opposed := obligation _ _

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
-/
/- 原文节选　第五条　渭南市人民政府应当加强对华山风景名胜区工作的领导，将华山风景名胜区的保护和管理纳入全市国民经济和社会发展规划。 -/
def norm_c4b4f35d218b_5 : Norm := ⟨"渭南市人民政府", "加强对华山风景名胜区工作的领导，将华山风景名胜区的保护和管理纳入全市国民经济和社会发展规划", .require⟩
theorem cases_c4b4f35d218b_5 : Cases norm_c4b4f35d218b_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　华山风景名胜区管理机构应当会同文物、民族宗教等部门，加强对西岳庙、魏长城、摩崖石刻、道观庙宇和景区内的田野文物等重要景点和文物的保护，制定相应的保护措施。 -/
def norm_c4b4f35d218b_21 : Norm := ⟨"华山风景名胜区管理机构", "会同文物、民族宗教等部门，加强对西岳庙、魏长城、摩崖石刻、道观庙宇和景区内的田野文物等重要景点和文物的保护，制定相应的保护措施", .require⟩
theorem cases_c4b4f35d218b_21 : Cases norm_c4b4f35d218b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　华山风景名胜区管理机构应当根据华山风景名胜区规划，合理利用风景名胜资源，改善交通、服务设施和游览条件，确保游览安全。 -/
def norm_c4b4f35d218b_25 : Norm := ⟨"华山风景名胜区管理机构", "根据华山风景名胜区规划，合理利用风景名胜资源，改善交通、服务设施和游览条件，确保游览安全", .require⟩
theorem cases_c4b4f35d218b_25 : Cases norm_c4b4f35d218b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　华山风景名胜区管理机构应当根据核定的景区、景点的游客容量合理设定游览路线，设置规范的地名标志、路标和说明标识，做好游客的疏导工作，并会同文化和旅游主管部门加强对旅行社、导游的管理。 -/
def norm_c4b4f35d218b_26 : Norm := ⟨"华山风景名胜区管理机构", "根据核定的景区、景点的游客容量合理设定游览路线，设置规范的地名标志、路标和说明标识，做好游客的疏导工作，并会同文化和旅游主管部门加强对旅行社、导游的管理", .require⟩
theorem cases_c4b4f35d218b_26 : Cases norm_c4b4f35d218b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　华山风景名胜区管理机构应当建立健全安全保障制度，制定突发事件应急预案，加强对工作人员、游客的安全教育和管理工作。 -/
def norm_c4b4f35d218b_27 : Norm := ⟨"华山风景名胜区管理机构", "建立健全安全保障制度，制定突发事件应急预案，加强对工作人员、游客的安全教育和管理工作", .require⟩
theorem cases_c4b4f35d218b_27 : Cases norm_c4b4f35d218b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　华山风景名胜区管理机构应当加强治安、消防管理工作，配合公安机关及时制止或者处理破坏风景名胜区资源、危害游客人身财产安全的行为，维护景区的治安秩序。 -/
def norm_c4b4f35d218b_28 : Norm := ⟨"华山风景名胜区管理机构", "加强治安、消防管理工作，配合公安机关及时制止或者处理破坏风景名胜区资源、危害游客人身财产安全的行为，维护景区的治安秩序", .require⟩
theorem cases_c4b4f35d218b_28 : Cases norm_c4b4f35d218b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　华山风景名胜区管理机构应当加强景区内环境卫生的监督管理，设置必要的环卫设施，保持景区良好的卫生环境。 -/
def norm_c4b4f35d218b_31 : Norm := ⟨"华山风景名胜区管理机构", "加强景区内环境卫生的监督管理，设置必要的环卫设施，保持景区良好的卫生环境", .require⟩
theorem cases_c4b4f35d218b_31 : Cases norm_c4b4f35d218b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　华山风景名胜区管理机构应当会同生态环境等主管部门加强对景区内环境污染防治的监督管理，组织对污水、固体废弃物进行无害化处理，对沟峪、水体进行清理，对建筑、生活垃圾进行清运。 -/
def norm_c4b4f35d218b_32 : Norm := ⟨"华山风景名胜区管理机构", "会同生态环境等主管部门加强对景区内环境污染防治的监督管理，组织对污水、固体废弃物进行无害化处理，对沟峪、水体进行清理，对建筑、生活垃圾进行清运", .require⟩
theorem cases_c4b4f35d218b_32 : Cases norm_c4b4f35d218b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省林业主管部门应当对华山风景名胜区的规划实施情况、资源保护状况进行监督检查。 -/
def norm_c4b4f35d218b_37 : Norm := ⟨"省林业主管部门", "对华山风景名胜区的规划实施情况、资源保护状况进行监督检查", .require⟩
theorem cases_c4b4f35d218b_37 : Cases norm_c4b4f35d218b_37 .aligned .opposed := obligation _ _

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
-/
/- 原文节选　第四十九条　各级人民政府和有关部门应当加强历史文化名城、名镇、名村的宣传展示，普及保护知识，发挥历史文化名城、名镇、名村的社会教育功能，挖掘阐释文化价值和精神内涵，弘扬中华优秀历史文化，彰显城市精神和乡风文明。 -/
def norm_d3e0ed22b841_49 : Norm := ⟨"各级人民政府和有关部门", "加强历史文化名城、名镇、名村的宣传展示，普及保护知识，发挥历史文化名城、名镇、名村的社会教育功能，挖掘阐释文化价值和精神内涵，弘扬中华优秀历史文化，彰显城市精神和乡风文明", .require⟩
theorem cases_d3e0ed22b841_49 : Cases norm_d3e0ed22b841_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当建立城乡建设领域历史文化保护传承专家库、历史建筑修缮设计和施工企业名录库，建立健全修缮技艺传承人和工匠的培训、评价机制，公布传统建筑营造技艺代表性传承人。 -/
def norm_d3e0ed22b841_50 : Norm := ⟨"县级以上人民政府", "建立城乡建设领域历史文化保护传承专家库、历史建筑修缮设计和施工企业名录库，建立健全修缮技艺传承人和工匠的培训、评价机制，公布传统建筑营造技艺代表性传承人", .require⟩
theorem cases_d3e0ed22b841_50 : Cases norm_d3e0ed22b841_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当加大政策扶持力度，鼓励和引导在土地利用、产业融合、金融服务、人才引进等方面的创新，支持历史文化名城、名镇、名村的有效利用。 -/
def norm_d3e0ed22b841_53 : Norm := ⟨"县级以上人民政府", "加大政策扶持力度，鼓励和引导在土地利用、产业融合、金融服务、人才引进等方面的创新，支持历史文化名城、名镇、名村的有效利用", .require⟩
theorem cases_d3e0ed22b841_53 : Cases norm_d3e0ed22b841_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当将城乡历史文化遗产信息接入全省统一的大数据共享交换平台，实现信息互通和数据共享，提升动态监测管理水平。 -/
def norm_d3e0ed22b841_58 : Norm := ⟨"县级以上人民政府", "将城乡历史文化遗产信息接入全省统一的大数据共享交换平台，实现信息互通和数据共享，提升动态监测管理水平", .require⟩
theorem cases_d3e0ed22b841_58 : Cases norm_d3e0ed22b841_58 .aligned .opposed := obligation _ _

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
-/
/- 原文节选　第九条　街道办事处和其他县级国家机关派驻街道工作机构应当主动加强与人大街道工委的联系，通报有关工作情况。 -/
def norm_87fbb739f86f_9 : Norm := ⟨"街道办事处和其他县级国家机关派驻街道工作机构", "主动加强与人大街道工委的联系，通报有关工作情况", .require⟩
theorem cases_87fbb739f86f_9 : Cases norm_87fbb739f86f_9 .aligned .opposed := obligation _ _

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
-/
/- 原文节选　第五条　县级以上人民政府应当加强对古树名木保护管理工作的组织领导，将古树名木保护纳入国民经济和社会发展规划，按照财政事权和支出责任划分原则，将古树名木保护所需经费列入本级财政预算。 -/
def norm_b81869629ec6_5 : Norm := ⟨"县级以上人民政府", "加强对古树名木保护管理工作的组织领导，将古树名木保护纳入国民经济和社会发展规划，按照财政事权和支出责任划分原则，将古树名木保护所需经费列入本级财政预算", .require⟩
theorem cases_b81869629ec6_5 : Cases norm_b81869629ec6_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上古树名木主管部门应当加强古树名木保护的科学研究，推广应用先进保护技术和科学研究成果，提高保护管理水平。 -/
def norm_b81869629ec6_8 : Norm := ⟨"县级以上古树名木主管部门", "加强古树名木保护的科学研究，推广应用先进保护技术和科学研究成果，提高保护管理水平", .require⟩
theorem cases_b81869629ec6_8 : Cases norm_b81869629ec6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当采取多种形式，组织开展古树名木保护宣传教育，传承古树名木文化，增强全社会的古树名木保护意识，营造保护古树名木的良好社会氛围。 -/
def norm_b81869629ec6_9 : Norm := ⟨"县级以上人民政府及其有关部门", "采取多种形式，组织开展古树名木保护宣传教育，传承古树名木文化，增强全社会的古树名木保护意识，营造保护古树名木的良好社会氛围", .require⟩
theorem cases_b81869629ec6_9 : Cases norm_b81869629ec6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上古树名木主管部门应当建立完善本行政区域古树名木资源档案和数据库，将古树名木的树种、树龄、位置、保护等级、生长环境、生长状况、权属情况、保护现状等图文数据信息，归集至国家古树名木保护管理信息平台并及时更新。 -/
def norm_b81869629ec6_15 : Norm := ⟨"县级以上古树名木主管部门", "建立完善本行政区域古树名木资源档案和数据库，将古树名木的树种、树龄、位置、保护等级、生长环境、生长状况、权属情况、保护现状等图文数据信息，归集至国家古树名木保护管理信息平台并及时更新", .require⟩
theorem cases_b81869629ec6_15 : Cases norm_b81869629ec6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府应当按照国务院古树名木主管部门的规定，划定古树名木及古树群保护范围，并依法公布。 -/
def norm_b81869629ec6_16 : Norm := ⟨"县级人民政府", "按照国务院古树名木主管部门的规定，划定古树名木及古树群保护范围，并依法公布", .require⟩
theorem cases_b81869629ec6_16 : Cases norm_b81869629ec6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上古树名木主管部门应当按照有关规范和要求，设置古树名木保护标志。 -/
def norm_b81869629ec6_17 : Norm := ⟨"县级以上古树名木主管部门", "按照有关规范和要求，设置古树名木保护标志", .require⟩
theorem cases_b81869629ec6_17 : Cases norm_b81869629ec6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上古树名木主管部门应当根据古树名木保护等级、生长状况等，设置防护栏、支撑架、防火标志、避雷装置等保护设施，采取抢救复壮、树体修复、树冠整理等保护措施。 -/
def norm_b81869629ec6_18 : Norm := ⟨"县级以上古树名木主管部门", "根据古树名木保护等级、生长状况等，设置防护栏、支撑架、防火标志、避雷装置等保护设施，采取抢救复壮、树体修复、树冠整理等保护措施", .require⟩
theorem cases_b81869629ec6_18 : Cases norm_b81869629ec6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上古树名木主管部门应当会同生态环境、自然资源、农业农村等部门，对古树名木生长环境实施综合治理，采取清除污染源、防治水土流失、改善周边土壤环境和水质、拆除或者改造非通透性硬化地面等措施，改善古树名木生存环境。 -/
def norm_b81869629ec6_21 : Norm := ⟨"县级以上古树名木主管部门", "会同生态环境、自然资源、农业农村等部门，对古树名木生长环境实施综合治理，采取清除污染源、防治水土流失、改善周边土壤环境和水质、拆除或者改造非通透性硬化地面等措施，改善古树名木生存环境", .require⟩
theorem cases_b81869629ec6_21 : Cases norm_b81869629ec6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级古树名木主管部门应当与日常养护责任人签订日常养护协议，根据古树名木权属情况、保护等级、养护状况、养护费用等，明确双方权利义务。 -/
def norm_b81869629ec6_28 : Norm := ⟨"县级古树名木主管部门", "与日常养护责任人签订日常养护协议，根据古树名木权属情况、保护等级、养护状况、养护费用等，明确双方权利义务", .require⟩
theorem cases_b81869629ec6_28 : Cases norm_b81869629ec6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省古树名木主管部门应当会同省市场监督管理部门组织制定古树名木养护技术地方标准，规范古树名木日常养护和管理等行为。 -/
def norm_b81869629ec6_29 : Norm := ⟨"省古树名木主管部门", "会同省市场监督管理部门组织制定古树名木养护技术地方标准，规范古树名木日常养护和管理等行为", .require⟩
theorem cases_b81869629ec6_29 : Cases norm_b81869629ec6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当结合历史文化名城名镇名村、历史文化街区、传统村落以及传统节庆、民俗，依托黄帝陵、仓颉庙、周公庙等历史文化遗产，挖掘古树名木的历史和文化价值，并利用现代化数字手段提升宣传展示效果。 -/
def norm_b81869629ec6_34 : Norm := ⟨"县级以上人民政府", "结合历史文化名城名镇名村、历史文化街区、传统村落以及传统节庆、民俗，依托黄帝陵、仓颉庙、周公庙等历史文化遗产，挖掘古树名木的历史和文化价值，并利用现代化数字手段提升宣传展示效果", .require⟩
theorem cases_b81869629ec6_34 : Cases norm_b81869629ec6_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　有关设区的市人民政府应当对实行特殊保护的古树名木分别制定专项保护方案，报省人民政府批准后，由所在地县级人民政府组织实施。 -/
def norm_b81869629ec6_40 : Norm := ⟨"有关设区的市人民政府", "对实行特殊保护的古树名木分别制定专项保护方案，报省人民政府批准后，由所在地县级人民政府组织实施", .require⟩
theorem cases_b81869629ec6_40 : Cases norm_b81869629ec6_40 .aligned .opposed := obligation _ _

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
-/
/- 原文节选　第三十五条　省司法行政部门应当建立司法鉴定机构司法鉴定质量评估、鉴定业务档案管理等制度，规范司法鉴定管理工作。 -/
def norm_081fce7e2528_35 : Norm := ⟨"省司法行政部门", "建立司法鉴定机构司法鉴定质量评估、鉴定业务档案管理等制度，规范司法鉴定管理工作", .require⟩
theorem cases_081fce7e2528_35 : Cases norm_081fce7e2528_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　司法行政部门应当会同侦查机关、审查起诉机关、审判机关以及相关主管部门、司法鉴定协会，建立健全司法鉴定监督管理协调工作机制，及时通报司法鉴定有关情况和问题，研究改进司法鉴定管理工作。 -/
def norm_081fce7e2528_41 : Norm := ⟨"司法行政部门", "会同侦查机关、审查起诉机关、审判机关以及相关主管部门、司法鉴定协会，建立健全司法鉴定监督管理协调工作机制，及时通报司法鉴定有关情况和问题，研究改进司法鉴定管理工作", .require⟩
theorem cases_081fce7e2528_41 : Cases norm_081fce7e2528_41 .aligned .opposed := obligation _ _

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
-/
/- 原文节选　第十一条　备案审查机构应当综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对备案的规范性文件进行审查。 -/
def norm_94ecc577ad9b_11 : Norm := ⟨"备案审查机构", "综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对备案的规范性文件进行审查", .require⟩
theorem cases_94ecc577ad9b_11 : Cases norm_94ecc577ad9b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　备案审查机构应当加强规范性文件主动审查工作，围绕常委会工作重点，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量。 -/
def norm_94ecc577ad9b_12 : Norm := ⟨"备案审查机构", "加强规范性文件主动审查工作，围绕常委会工作重点，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量", .require⟩
theorem cases_94ecc577ad9b_12 : Cases norm_94ecc577ad9b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　法制工作委员会应当每年向本级人大常委会专项报告开展备案审查工作的情况，由常委会会议审议。 -/
def norm_94ecc577ad9b_29 : Norm := ⟨"法制工作委员会", "每年向本级人大常委会专项报告开展备案审查工作的情况，由常委会会议审议", .require⟩
theorem cases_94ecc577ad9b_29 : Cases norm_94ecc577ad9b_29 .aligned .opposed := obligation _ _

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
-/
/- 原文节选　第四条　县级以上人民政府应当将固体废物污染环境防治工作纳入本级国民经济和社会发展规划、生态环境保护规划，统筹规划固体废物收集、贮存、运输、利用、处置基础设施建设，加强执法能力建设，实施宣传引导，完善监督管理体系，所需经费列入财政预算。 -/
def norm_6f3bf14badb0_4 : Norm := ⟨"县级以上人民政府", "将固体废物污染环境防治工作纳入本级国民经济和社会发展规划、生态环境保护规划，统筹规划固体废物收集、贮存、运输、利用、处置基础设施建设，加强执法能力建设，实施宣传引导，完善监督管理体系，所需经费列入财政预算", .require⟩
theorem cases_6f3bf14badb0_4 : Cases norm_6f3bf14badb0_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当建立和完善固体废物污染环境防治目标责任制和考核评价制度，将固体废物污染环境防治工作纳入政府和部门年度目标责任考核，作为考核主要负责人政绩的重要内容。 -/
def norm_6f3bf14badb0_6 : Norm := ⟨"各级人民政府", "建立和完善固体废物污染环境防治目标责任制和考核评价制度，将固体废物污染环境防治工作纳入政府和部门年度目标责任考核，作为考核主要负责人政绩的重要内容", .require⟩
theorem cases_6f3bf14badb0_6 : Cases norm_6f3bf14badb0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当采取有利于保护生态环境的财政、价格、政府采购等政策和措施，调整产业结构，鼓励先进工艺技术的研究开发和推广应用，减少固体废物产生量，提高固体废物回收率和综合利用率。 -/
def norm_6f3bf14badb0_7 : Norm := ⟨"县级以上人民政府", "采取有利于保护生态环境的财政、价格、政府采购等政策和措施，调整产业结构，鼓励先进工艺技术的研究开发和推广应用，减少固体废物产生量，提高固体废物回收率和综合利用率", .require⟩
theorem cases_6f3bf14badb0_7 : Cases norm_6f3bf14badb0_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当鼓励秸秆还田和以秸秆为原料的沼气、燃料乙醇、发电、加工、饲料、食用菌等产业发展，对农业生产过程中产生的固体废物综合利用给予政策和财政支持。 -/
def norm_6f3bf14badb0_21 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励秸秆还田和以秸秆为原料的沼气、燃料乙醇、发电、加工、饲料、食用菌等产业发展，对农业生产过程中产生的固体废物综合利用给予政策和财政支持", .require⟩
theorem cases_6f3bf14badb0_21 : Cases norm_6f3bf14badb0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当对城乡生活垃圾治理负总责。 -/
def norm_6f3bf14badb0_25 : Norm := ⟨"县级以上人民政府", "对城乡生活垃圾治理负总责", .require⟩
theorem cases_6f3bf14badb0_25 : Cases norm_6f3bf14badb0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强建筑垃圾污染的防治，建立健全建筑垃圾分类处理制度，提升建筑垃圾治理水平。 -/
def norm_6f3bf14badb0_27 : Norm := ⟨"县级以上人民政府", "加强建筑垃圾污染的防治，建立健全建筑垃圾分类处理制度，提升建筑垃圾治理水平", .require⟩
theorem cases_6f3bf14badb0_27 : Cases norm_6f3bf14badb0_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　产生危险废物的单位应当建立健全危险废物分类管理规章制度，制定危险废物管理计划，落实管理责任。 -/
def norm_6f3bf14badb0_31 : Norm := ⟨"产生危险废物的单位", "建立健全危险废物分类管理规章制度，制定危险废物管理计划，落实管理责任", .require⟩
theorem cases_6f3bf14badb0_31 : Cases norm_6f3bf14badb0_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　医疗废物产生单位应当与集中处置单位签订医疗废物收运、处置协议，载明收运时间、处置费用、违约责任等内容，明确双方权利义务。 -/
def norm_6f3bf14badb0_41 : Norm := ⟨"医疗废物产生单位", "与集中处置单位签订医疗废物收运、处置协议，载明收运时间、处置费用、违约责任等内容，明确双方权利义务", .require⟩
theorem cases_6f3bf14badb0_41 : Cases norm_6f3bf14badb0_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　医疗废物集中处置单位应当配备使用专用车辆收集、运输医疗废物，复核、查验医疗废物的包装、标识和重量，转移医疗废物实行危险废物转移联单管理制度。 -/
def norm_6f3bf14badb0_42 : Norm := ⟨"医疗废物集中处置单位", "配备使用专用车辆收集、运输医疗废物，复核、查验医疗废物的包装、标识和重量，转移医疗废物实行危险废物转移联单管理制度", .require⟩
theorem cases_6f3bf14badb0_42 : Cases norm_6f3bf14badb0_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　医疗废物集中处置单位应当取得许可证，对覆盖范围内的医疗废物集中收集、分类处置。 -/
def norm_6f3bf14badb0_43 : Norm := ⟨"医疗废物集中处置单位", "取得许可证，对覆盖范围内的医疗废物集中收集、分类处置", .require⟩
theorem cases_6f3bf14badb0_43 : Cases norm_6f3bf14badb0_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　设区的市生态环境主管部门会同其他相关主管部门应当利用门户网站定期发布固体废物的种类、产生量、处置能力、利用处置状况等信息，方便公众查询。 -/
def norm_6f3bf14badb0_51 : Norm := ⟨"设区的市生态环境主管部门会同其他相关主管部门", "利用门户网站定期发布固体废物的种类、产生量、处置能力、利用处置状况等信息，方便公众查询", .require⟩
theorem cases_6f3bf14badb0_51 : Cases norm_6f3bf14badb0_51 .aligned .opposed := obligation _ _

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
-/
/- 原文节选　第五条　审计机关应当会同国家建设项目审批部门、主管部门和有关监督部门建立协作机制，相互通报情况。 -/
def norm_17f1625481ff_5 : Norm := ⟨"审计机关", "会同国家建设项目审批部门、主管部门和有关监督部门建立协作机制，相互通报情况", .require⟩
theorem cases_17f1625481ff_5 : Cases norm_17f1625481ff_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　审计机关应当依法向社会公告国家建设项目审计结果。 -/
def norm_17f1625481ff_6 : Norm := ⟨"审计机关", "依法向社会公告国家建设项目审计结果", .require⟩
theorem cases_17f1625481ff_6 : Cases norm_17f1625481ff_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　审计机关应当遵循公开、公平、公正的原则依法选择参与国家建设项目审计工作的社会中介机构，并加强对其的业务指导和监督。 -/
def norm_17f1625481ff_13 : Norm := ⟨"审计机关", "遵循公开、公平、公正的原则依法选择参与国家建设项目审计工作的社会中介机构，并加强对其的业务指导和监督", .require⟩
theorem cases_17f1625481ff_13 : Cases norm_17f1625481ff_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家建设项目审批部门应当将本年度审批、核准、备案的国家建设项目的批复文件和投资计划及时抄送同级审计机关。 -/
def norm_17f1625481ff_16 : Norm := ⟨"国家建设项目审批部门", "将本年度审批、核准、备案的国家建设项目的批复文件和投资计划及时抄送同级审计机关", .require⟩
theorem cases_17f1625481ff_16 : Cases norm_17f1625481ff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　审计机关应当根据年度审计计划组成审计组，调查了解国家建设项目的有关情况，编制审计方案，并在实施审计三日前送达审计通知书。 -/
def norm_17f1625481ff_18 : Norm := ⟨"审计机关", "根据年度审计计划组成审计组，调查了解国家建设项目的有关情况，编制审计方案，并在实施审计三日前送达审计通知书", .require⟩
theorem cases_17f1625481ff_18 : Cases norm_17f1625481ff_18 .aligned .opposed := obligation _ _

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
-/
/- 原文节选　第七条　县级以上人民政府应当鼓励支持科研教学单位、技术推广机构和其他社会组织、企业事业单位以及个人，开展地下水开发利用、涵养保护、污染防治、节约用水的科学研究和技术推广工作。 -/
def norm_5cbe3c1717c0_7 : Norm := ⟨"县级以上人民政府", "鼓励支持科研教学单位、技术推广机构和其他社会组织、企业事业单位以及个人，开展地下水开发利用、涵养保护、污染防治、节约用水的科学研究和技术推广工作", .require⟩
theorem cases_5cbe3c1717c0_7 : Cases norm_5cbe3c1717c0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当组织水利、自然资源、生态环境等主管部门开展地下水状况调查评价，包括地下水资源调查评价、地下水污染调查评价和水文地质勘查评价等。 -/
def norm_5cbe3c1717c0_10 : Norm := ⟨"县级以上人民政府", "组织水利、自然资源、生态环境等主管部门开展地下水状况调查评价，包括地下水资源调查评价、地下水污染调查评价和水文地质勘查评价等", .require⟩
theorem cases_5cbe3c1717c0_10 : Cases norm_5cbe3c1717c0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当对地下水保护与利用规划、地下水污染防治规划的实施情况，定期组织监督检查和评估。 -/
def norm_5cbe3c1717c0_15 : Norm := ⟨"县级以上人民政府", "对地下水保护与利用规划、地下水污染防治规划的实施情况，定期组织监督检查和评估", .require⟩
theorem cases_5cbe3c1717c0_15 : Cases norm_5cbe3c1717c0_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　取用地下水的单位和个人应当按照国家和本省水资源有偿使用制度规定的范围和程序，依法缴纳水资源税。 -/
def norm_5cbe3c1717c0_21 : Norm := ⟨"取用地下水的单位和个人", "按照国家和本省水资源有偿使用制度规定的范围和程序，依法缴纳水资源税", .require⟩
theorem cases_5cbe3c1717c0_21 : Cases norm_5cbe3c1717c0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当采取价格补贴等措施，鼓励支持农业灌溉优先使用地表水，推广滴灌、喷灌等节水技术，减少农业灌溉对地下水的开采。 -/
def norm_5cbe3c1717c0_26 : Norm := ⟨"县级以上人民政府", "采取价格补贴等措施，鼓励支持农业灌溉优先使用地表水，推广滴灌、喷灌等节水技术，减少农业灌溉对地下水的开采", .require⟩
theorem cases_5cbe3c1717c0_26 : Cases norm_5cbe3c1717c0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当根据地下水水源条件和需要，依法建设应急备用饮用水水源，开展地下水储备。 -/
def norm_5cbe3c1717c0_29 : Norm := ⟨"县级以上人民政府", "根据地下水水源条件和需要，依法建设应急备用饮用水水源，开展地下水储备", .require⟩
theorem cases_5cbe3c1717c0_29 : Cases norm_5cbe3c1717c0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强湿地保护和管理，发挥湿地在净化水质、补给涵养地下水中的功能和作用。 -/
def norm_5cbe3c1717c0_32 : Norm := ⟨"县级以上人民政府", "加强湿地保护和管理，发挥湿地在净化水质、补给涵养地下水中的功能和作用", .require⟩
theorem cases_5cbe3c1717c0_32 : Cases norm_5cbe3c1717c0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省水行政主管部门应当会同有关部门，编制本行政区域地下水超采综合治理方案，经省人民政府批准后，报国务院水行政主管部门备案。 -/
def norm_5cbe3c1717c0_33 : Norm := ⟨"省水行政主管部门", "会同有关部门，编制本行政区域地下水超采综合治理方案，经省人民政府批准后，报国务院水行政主管部门备案", .require⟩
theorem cases_5cbe3c1717c0_33 : Cases norm_5cbe3c1717c0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其生态环境和其他负有环境保护监管职责的主管部门应当按照保护优先、预防为主、防治结合、落实责任、强化监管的原则，加强地下水污染防治工作，确保地下水饮用水水源环境安全，实施重点工业行业和城镇生活污染防治，严格控制农业面源污染，推进地下水生态修复，保障地下水资源可持续利用。 -/
def norm_5cbe3c1717c0_36 : Norm := ⟨"县级以上人民政府及其生态环境和其他负有环境保护监管职责的主管部门", "按照保护优先、预防为主、防治结合、落实责任、强化监管的原则，加强地下水污染防治工作，确保地下水饮用水水源环境安全，实施重点工业行业和城镇生活污染防治，严格控制农业面源污染，推进地下水生态修复，保障地下水资源可持续利用", .require⟩
theorem cases_5cbe3c1717c0_36 : Cases norm_5cbe3c1717c0_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何单位和个人不得侵占、毁坏或者擅自使用、移动地下水监测设施设备和监测标志。 -/
def norm_5cbe3c1717c0_41 : Norm := ⟨"任何单位和个人", "侵占、毁坏或者擅自使用、移动地下水监测设施设备和监测标志", .forbid⟩
theorem cases_5cbe3c1717c0_41 : Cases norm_5cbe3c1717c0_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十九条　县级以上水行政主管部门应当将企业事业单位和其他生产经营者在地下水开发、利用方面的违法信息纳入公共信用信息系统管理，及时向社会公布违法者名单，完善对违法者的惩戒机制。 -/
def norm_5cbe3c1717c0_49 : Norm := ⟨"县级以上水行政主管部门", "将企业事业单位和其他生产经营者在地下水开发、利用方面的违法信息纳入公共信用信息系统管理，及时向社会公布违法者名单，完善对违法者的惩戒机制", .require⟩
theorem cases_5cbe3c1717c0_49 : Cases norm_5cbe3c1717c0_49 .aligned .opposed := obligation _ _

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
-/
/- 原文节选　第五十条　省人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_83bf6fcfef56_50 : Norm := ⟨"省人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_83bf6fcfef56_50 : Cases norm_83bf6fcfef56_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　省人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_83bf6fcfef56_63 : Norm := ⟨"省人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_83bf6fcfef56_63 : Cases norm_83bf6fcfef56_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　省人民代表大会常务委员会应当根据国家立法情况、全国人民代表大会常务委员会要求和本省经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展省地方性法规的清理工作。 -/
def norm_83bf6fcfef56_65 : Norm := ⟨"省人民代表大会常务委员会", "根据国家立法情况、全国人民代表大会常务委员会要求和本省经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展省地方性法规的清理工作", .require⟩
theorem cases_83bf6fcfef56_65 : Cases norm_83bf6fcfef56_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　省人民代表大会常务委员会工作委员会和办事机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切。 -/
def norm_83bf6fcfef56_67 : Norm := ⟨"省人民代表大会常务委员会工作委员会和办事机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_83bf6fcfef56_67 : Cases norm_83bf6fcfef56_67 .aligned .opposed := obligation _ _

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
-/
/- 原文节选　第四条　省人民政府应当加强全省地方金融工作的领导，建立健全地方金融监督管理体系，完善地方金融工作议事协调机制，加强与国家有关地方议事协调机制的协作配合，统筹协调、研究解决地方金融改革发展稳定和监督管理、风险防范处置等重大事项、重大问题。 -/
def norm_7c3dff007c0a_4 : Norm := ⟨"省人民政府", "加强全省地方金融工作的领导，建立健全地方金融监督管理体系，完善地方金融工作议事协调机制，加强与国家有关地方议事协调机制的协作配合，统筹协调、研究解决地方金融改革发展稳定和监督管理、风险防范处置等重大事项、重大问题", .require⟩
theorem cases_7c3dff007c0a_4 : Cases norm_7c3dff007c0a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当通过广播、电视、报刊、网络等媒体，加强对金融法律、法规及其相关知识的宣传教育，提高社会公众金融知识水平和风险防范意识。 -/
def norm_7c3dff007c0a_6 : Norm := ⟨"县级以上人民政府及其有关部门", "通过广播、电视、报刊、网络等媒体，加强对金融法律、法规及其相关知识的宣传教育，提高社会公众金融知识水平和风险防范意识", .require⟩
theorem cases_7c3dff007c0a_6 : Cases norm_7c3dff007c0a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方金融组织应当建立健全并遵守法人治理、风险管理、内部控制、信息披露、资产质量、关联交易、营销宣传、反洗钱和反恐怖融资等方面的管理制度和业务规则。 -/
def norm_7c3dff007c0a_11 : Norm := ⟨"地方金融组织", "建立健全并遵守法人治理、风险管理、内部控制、信息披露、资产质量、关联交易、营销宣传、反洗钱和反恐怖融资等方面的管理制度和业务规则", .require⟩
theorem cases_7c3dff007c0a_11 : Cases norm_7c3dff007c0a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方金融组织应当建立健全金融消费者、投资者适当性制度，如实、充分揭示金融产品和服务的风险。 -/
def norm_7c3dff007c0a_15 : Norm := ⟨"地方金融组织", "建立健全金融消费者、投资者适当性制度，如实、充分揭示金融产品和服务的风险", .require⟩
theorem cases_7c3dff007c0a_15 : Cases norm_7c3dff007c0a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地方金融组织行业协会应当依照法律、法规和章程，发挥行业自律作用，引导会员规范经营，开展行业宣传教育活动，提升从业人员业务能力和职业道德水平，加强行业金融风险监测预警，建立健全行业纠纷调解机制，维护会员合法权益。 -/
def norm_7c3dff007c0a_17 : Norm := ⟨"地方金融组织行业协会", "依照法律、法规和章程，发挥行业自律作用，引导会员规范经营，开展行业宣传教育活动，提升从业人员业务能力和职业道德水平，加强行业金融风险监测预警，建立健全行业纠纷调解机制，维护会员合法权益", .require⟩
theorem cases_7c3dff007c0a_17 : Cases norm_7c3dff007c0a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当制定本行政区域的金融业发展规划，完善金融基础设施，优化金融生态环境，培养金融人才，推动金融科技发展，促进地方金融治理体系和治理能力现代化。 -/
def norm_7c3dff007c0a_19 : Norm := ⟨"县级以上人民政府", "制定本行政区域的金融业发展规划，完善金融基础设施，优化金融生态环境，培养金融人才，推动金融科技发展，促进地方金融治理体系和治理能力现代化", .require⟩
theorem cases_7c3dff007c0a_19 : Cases norm_7c3dff007c0a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当完善普惠金融政策制定和执行机制，加快补齐县域、中小微企业、新型农业经营主体等金融服务短板。 -/
def norm_7c3dff007c0a_20 : Norm := ⟨"县级以上人民政府及其有关部门", "完善普惠金融政策制定和执行机制，加快补齐县域、中小微企业、新型农业经营主体等金融服务短板", .require⟩
theorem cases_7c3dff007c0a_20 : Cases norm_7c3dff007c0a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当落实国家和本省有关碳达峰、碳中和工作部署，引导和支持金融机构、地方金融组织加大绿色金融产品和服务创新，为新技术、新能源、新材料、新业态等绿色产业提供金融产品和服务，促进绿色发展、低碳发展和循环发展。 -/
def norm_7c3dff007c0a_21 : Norm := ⟨"县级以上人民政府及其有关部门", "落实国家和本省有关碳达峰、碳中和工作部署，引导和支持金融机构、地方金融组织加大绿色金融产品和服务创新，为新技术、新能源、新材料、新业态等绿色产业提供金融产品和服务，促进绿色发展、低碳发展和循环发展", .require⟩
theorem cases_7c3dff007c0a_21 : Cases norm_7c3dff007c0a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当建立健全金融人才队伍建设长效机制，制定金融人才培养和引进计划，对符合条件的金融人才按照规定给予奖励，并在人才落户、住房、子女教育、社会保障等方面提供便利。 -/
def norm_7c3dff007c0a_25 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全金融人才队伍建设长效机制，制定金融人才培养和引进计划，对符合条件的金融人才按照规定给予奖励，并在人才落户、住房、子女教育、社会保障等方面提供便利", .require⟩
theorem cases_7c3dff007c0a_25 : Cases norm_7c3dff007c0a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当为地方金融组织依法开展融资抵押、质押等金融业务活动提供便利。 -/
def norm_7c3dff007c0a_26 : Norm := ⟨"县级以上人民政府及其有关部门", "为地方金融组织依法开展融资抵押、质押等金融业务活动提供便利", .require⟩
theorem cases_7c3dff007c0a_26 : Cases norm_7c3dff007c0a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当支持多层次资本市场发展，拓宽市场主体融资渠道，改善融资结构。 -/
def norm_7c3dff007c0a_27 : Norm := ⟨"县级以上人民政府及其有关部门", "支持多层次资本市场发展，拓宽市场主体融资渠道，改善融资结构", .require⟩
theorem cases_7c3dff007c0a_27 : Cases norm_7c3dff007c0a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当会同国务院金融管理部门分支机构、派出机构推动金融市场诚信建设。 -/
def norm_7c3dff007c0a_29 : Norm := ⟨"县级以上人民政府及其有关部门", "会同国务院金融管理部门分支机构、派出机构推动金融市场诚信建设", .require⟩
theorem cases_7c3dff007c0a_29 : Cases norm_7c3dff007c0a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　地方金融监督管理部门应当按照国家有关规定加强对地方金融组织业务活动的非现场监督管理，运用金融科技手段收集地方金融组织的报表数据、经营管理情况等信息，对地方金融组织的业务活动及其风险状况进行监测分析和风险评估，并按照有关规定报送相关数据信息。 -/
def norm_7c3dff007c0a_34 : Norm := ⟨"地方金融监督管理部门", "按照国家有关规定加强对地方金融组织业务活动的非现场监督管理，运用金融科技手段收集地方金融组织的报表数据、经营管理情况等信息，对地方金融组织的业务活动及其风险状况进行监测分析和风险评估，并按照有关规定报送相关数据信息", .require⟩
theorem cases_7c3dff007c0a_34 : Cases norm_7c3dff007c0a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立地方金融信息报送制度，统计金融业务数据。 -/
def norm_7c3dff007c0a_36 : Norm := ⟨"县级以上人民政府", "建立地方金融信息报送制度，统计金融业务数据", .require⟩
theorem cases_7c3dff007c0a_36 : Cases norm_7c3dff007c0a_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当编制本行政区域内金融风险应急预案，明确金融风险种类、等级、组织指挥体系、处置机构及其职责、处置程序和应急措施等内容。 -/
def norm_7c3dff007c0a_42 : Norm := ⟨"县级以上人民政府", "编制本行政区域内金融风险应急预案，明确金融风险种类、等级、组织指挥体系、处置机构及其职责、处置程序和应急措施等内容", .require⟩
theorem cases_7c3dff007c0a_42 : Cases norm_7c3dff007c0a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当建立金融风险监测预警平台，整合各类金融监测数据信息以及政府部门监督管理数据信息，运用信息技术手段，对金融风险进行监测、识别、评价、预警和防范。 -/
def norm_7c3dff007c0a_43 : Norm := ⟨"省人民政府", "建立金融风险监测预警平台，整合各类金融监测数据信息以及政府部门监督管理数据信息，运用信息技术手段，对金融风险进行监测、识别、评价、预警和防范", .require⟩
theorem cases_7c3dff007c0a_43 : Cases norm_7c3dff007c0a_43 .aligned .opposed := obligation _ _

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
-/
/- 原文节选　第四条　县级以上人民政府应当加强地质灾害防治工作的领导，将地质灾害防治工作纳入本级国民经济和社会发展规划，组织开展调查评价、监测预警、综合治理、应急防治体系建设，并将地质灾害防治工作作为有关部门和下一级人民政府目标责任考核的内容。 -/
def norm_370b732889c7_4 : Norm := ⟨"县级以上人民政府", "加强地质灾害防治工作的领导，将地质灾害防治工作纳入本级国民经济和社会发展规划，组织开展调查评价、监测预警、综合治理、应急防治体系建设，并将地质灾害防治工作作为有关部门和下一级人民政府目标责任考核的内容", .require⟩
theorem cases_370b732889c7_4 : Cases norm_370b732889c7_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当将地质灾害防治工作经费纳入本级财政年度预算，予以保障。 -/
def norm_370b732889c7_6 : Norm := ⟨"县级以上人民政府", "将地质灾害防治工作经费纳入本级财政年度预算，予以保障", .require⟩
theorem cases_370b732889c7_6 : Cases norm_370b732889c7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当鼓励、支持地质灾害防治的科学技术研究，推广地质灾害监测、预报预警、治理等防治先进技术，加强地质灾害防治装备建设，运用现代科技成果和网络信息技术，提高地质灾害防治科技化水平。 -/
def norm_370b732889c7_7 : Norm := ⟨"县级以上人民政府", "鼓励、支持地质灾害防治的科学技术研究，推广地质灾害监测、预报预警、治理等防治先进技术，加强地质灾害防治装备建设，运用现代科技成果和网络信息技术，提高地质灾害防治科技化水平", .require⟩
theorem cases_370b732889c7_7 : Cases norm_370b732889c7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上自然资源主管部门应当会同同级住房和城乡建设、水利、交通运输、教育、文化和旅游、应急管理、气象、地震、测绘等部门，定期组织开展本行政区域的地质灾害调查，并根据地质环境变化情况，适时组织开展重点区域地质灾害补充调查。 -/
def norm_370b732889c7_10 : Norm := ⟨"县级以上自然资源主管部门", "会同同级住房和城乡建设、水利、交通运输、教育、文化和旅游、应急管理、气象、地震、测绘等部门，定期组织开展本行政区域的地质灾害调查，并根据地质环境变化情况，适时组织开展重点区域地质灾害补充调查", .require⟩
theorem cases_370b732889c7_10 : Cases norm_370b732889c7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上自然资源主管部门应当依据地质灾害防治规划，编制年度地质灾害防治方案，报本级人民政府批准后公布，并组织实施。 -/
def norm_370b732889c7_15 : Norm := ⟨"县级以上自然资源主管部门", "依据地质灾害防治规划，编制年度地质灾害防治方案，报本级人民政府批准后公布，并组织实施", .require⟩
theorem cases_370b732889c7_15 : Cases norm_370b732889c7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当加强地质灾害专业监测能力建设，建立地质灾害监测网络和预警信息系统，构建自然资源、水利、气象、地震、测绘等部门监测信息共享平台，实现监测数据互联互通、信息共享。 -/
def norm_370b732889c7_16 : Norm := ⟨"县级以上人民政府", "加强地质灾害专业监测能力建设，建立地质灾害监测网络和预警信息系统，构建自然资源、水利、气象、地震、测绘等部门监测信息共享平台，实现监测数据互联互通、信息共享", .require⟩
theorem cases_370b732889c7_16 : Cases norm_370b732889c7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级自然资源主管部门应当根据地质灾害调查认定结果，对确定的地质灾害隐患点登记造册并依法予以公布。 -/
def norm_370b732889c7_17 : Norm := ⟨"县级自然资源主管部门", "根据地质灾害调查认定结果，对确定的地质灾害隐患点登记造册并依法予以公布", .require⟩
theorem cases_370b732889c7_17 : Cases norm_370b732889c7_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上自然资源主管部门应当与应急管理、水利、气象、地震、测绘等部门建立地质灾害预报会商和预警联动机制，及时发布地质灾害预报预警信息。 -/
def norm_370b732889c7_20 : Norm := ⟨"县级以上自然资源主管部门", "与应急管理、水利、气象、地震、测绘等部门建立地质灾害预报会商和预警联动机制，及时发布地质灾害预报预警信息", .require⟩
theorem cases_370b732889c7_20 : Cases norm_370b732889c7_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当及时、准确、客观、全面向社会公布地质灾害灾情和抢险救援信息。 -/
def norm_370b732889c7_32 : Norm := ⟨"县级以上人民政府", "及时、准确、客观、全面向社会公布地质灾害灾情和抢险救援信息", .require⟩
theorem cases_370b732889c7_32 : Cases norm_370b732889c7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当妥善安置受灾群众，做好社会稳定工作。 -/
def norm_370b732889c7_33 : Norm := ⟨"各级人民政府", "妥善安置受灾群众，做好社会稳定工作", .require⟩
theorem cases_370b732889c7_33 : Cases norm_370b732889c7_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当统筹整合地质灾害防治、易地扶贫搬迁、生态移民、土地整治等专项资金，有计划、有步骤地组织实施避灾搬迁工作。 -/
def norm_370b732889c7_40 : Norm := ⟨"县级以上人民政府", "统筹整合地质灾害防治、易地扶贫搬迁、生态移民、土地整治等专项资金，有计划、有步骤地组织实施避灾搬迁工作", .require⟩
theorem cases_370b732889c7_40 : Cases norm_370b732889c7_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当对搬迁安置用地依法予以保障。 -/
def norm_370b732889c7_42 : Norm := ⟨"县级以上人民政府", "对搬迁安置用地依法予以保障", .require⟩
theorem cases_370b732889c7_42 : Cases norm_370b732889c7_42 .aligned .opposed := obligation _ _

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
-/
/- 原文节选　第三条　县级以上人民政府应当将城乡供水事业纳入国民经济和社会发展规划，保障城乡生活、生产用水的需要。 -/
def norm_d676c5667999_3 : Norm := ⟨"县级以上人民政府", "将城乡供水事业纳入国民经济和社会发展规划，保障城乡生活、生产用水的需要", .require⟩
theorem cases_d676c5667999_3 : Cases norm_d676c5667999_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府供水行政主管部门应当会同有关部门编制城乡供水发展规划，经上级供水行政主管部门同意后，由本级人民政府批准实施。 -/
def norm_d676c5667999_8 : Norm := ⟨"县级以上人民政府供水行政主管部门", "会同有关部门编制城乡供水发展规划，经上级供水行政主管部门同意后，由本级人民政府批准实施", .require⟩
theorem cases_d676c5667999_8 : Cases norm_d676c5667999_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上供水行政主管部门应当建立健全水质监测网络，加强对城乡供水水质的日常监测，切实保证供水水质安全。 -/
def norm_d676c5667999_18 : Norm := ⟨"县级以上供水行政主管部门", "建立健全水质监测网络，加强对城乡供水水质的日常监测，切实保证供水水质安全", .require⟩
theorem cases_d676c5667999_18 : Cases norm_d676c5667999_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当建立健全供水设施维护制度，定期巡查供水设施，确保供水设施安全运行。 -/
def norm_d676c5667999_21 : Norm := ⟨"供水单位", "建立健全供水设施维护制度，定期巡查供水设施，确保供水设施安全运行", .require⟩
theorem cases_d676c5667999_21 : Cases norm_d676c5667999_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　单位和个人不得擅自改装、迁移、拆除或者终止运行城镇公共供水、乡村集中供水设施。 -/
def norm_d676c5667999_25 : Norm := ⟨"单位和个人", "擅自改装、迁移、拆除或者终止运行城镇公共供水、乡村集中供水设施", .forbid⟩
theorem cases_d676c5667999_25 : Cases norm_d676c5667999_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　单位和个人不得擅自拆卸、启封、围压、堆占用于结算的水表。 -/
def norm_d676c5667999_26 : Norm := ⟨"单位和个人", "擅自拆卸、启封、围压、堆占用于结算的水表", .forbid⟩
theorem cases_d676c5667999_26 : Cases norm_d676c5667999_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　供水单位应当与用水户签订供水用水合同，明确双方权利义务。 -/
def norm_d676c5667999_31 : Norm := ⟨"供水单位", "与用水户签订供水用水合同，明确双方权利义务", .require⟩
theorem cases_d676c5667999_31 : Cases norm_d676c5667999_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上供水行政主管部门应当组织编制供水应急预案，预防和减少突发供水事件造成的损害，保证供水安全。 -/
def norm_d676c5667999_40 : Norm := ⟨"县级以上供水行政主管部门", "组织编制供水应急预案，预防和减少突发供水事件造成的损害，保证供水安全", .require⟩
theorem cases_d676c5667999_40 : Cases norm_d676c5667999_40 .aligned .opposed := obligation _ _

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
-/
/- 原文节选　第六条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_ec7ce2025d74_6 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_ec7ce2025d74_6 : Cases norm_ec7ce2025d74_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　设区的市和县（市）人民政府应当确定编制乡规划、村庄规划的区域。 -/
def norm_ec7ce2025d74_16 : Norm := ⟨"设区的市和县（市）人民政府", "确定编制乡规划、村庄规划的区域", .require⟩
theorem cases_ec7ce2025d74_16 : Cases norm_ec7ce2025d74_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城乡规划组织编制机关应当委托具有相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_ec7ce2025d74_19 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_ec7ce2025d74_19 : Cases norm_ec7ce2025d74_19 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_ec7ce2025d74_53 : Norm := ⟨"各级人民政府", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_ec7ce2025d74_53 : Cases norm_ec7ce2025d74_53 .aligned .opposed := obligation _ _

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
-/
/- 原文节选　第五条　城市人民政府应当加强对城市公共空间规划、建设、使用和管理工作的领导，保障社会公共利益，提升城市品质。 -/
def norm_36bb073df22f_5 : Norm := ⟨"城市人民政府", "加强对城市公共空间规划、建设、使用和管理工作的领导，保障社会公共利益，提升城市品质", .require⟩
theorem cases_36bb073df22f_5 : Cases norm_36bb073df22f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　单位和个人不得擅自占用城市道路。 -/
def norm_36bb073df22f_15 : Norm := ⟨"单位和个人", "擅自占用城市道路", .forbid⟩
theorem cases_36bb073df22f_15 : Cases norm_36bb073df22f_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　单位和个人不得擅自在城市道路范围内设置道路停车泊位。 -/
def norm_36bb073df22f_21 : Norm := ⟨"单位和个人", "擅自在城市道路范围内设置道路停车泊位", .forbid⟩
theorem cases_36bb073df22f_21 : Cases norm_36bb073df22f_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　单位和个人不得擅自占用公园、广场。 -/
def norm_36bb073df22f_39 : Norm := ⟨"单位和个人", "擅自占用公园、广场", .forbid⟩
theorem cases_36bb073df22f_39 : Cases norm_36bb073df22f_39 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　单位和个人不得擅自占用城市公共绿地。 -/
def norm_36bb073df22f_40 : Norm := ⟨"单位和个人", "擅自占用城市公共绿地", .forbid⟩
theorem cases_36bb073df22f_40 : Cases norm_36bb073df22f_40 .opposed .aligned := prohibition _ _

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
-/
/- 原文节选　第八条　单位和个人不得损毁、侵占、破坏地下管线，并有权制止和举报损毁、侵占、破坏地下管线的行为。 -/
def norm_9243aba48f93_8 : Norm := ⟨"单位和个人", "损毁、侵占、破坏地下管线，并有权制止和举报损毁、侵占、破坏地下管线的行为", .forbid⟩
theorem cases_9243aba48f93_8 : Cases norm_9243aba48f93_8 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　城市人民政府应当鼓励引导企业等社会力量投资建设地下管线综合管廊等设施。 -/
def norm_9243aba48f93_11 : Norm := ⟨"城市人民政府", "鼓励引导企业等社会力量投资建设地下管线综合管廊等设施", .require⟩
theorem cases_9243aba48f93_11 : Cases norm_9243aba48f93_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地下管线建设单位应当向设计、施工单位提供真实、准确、完整的地下管线现状资料，督促和检查测绘单位在地下管线覆土前完成测量工作，做好地下管线工程资料的收集和归档。 -/
def norm_9243aba48f93_26 : Norm := ⟨"地下管线建设单位", "向设计、施工单位提供真实、准确、完整的地下管线现状资料，督促和检查测绘单位在地下管线覆土前完成测量工作，做好地下管线工程资料的收集和归档", .require⟩
theorem cases_9243aba48f93_26 : Cases norm_9243aba48f93_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省建设行政主管部门应当会同有关部门制定地下管线信息数据的交互格式、标准及信息共享目录清单。 -/
def norm_9243aba48f93_45 : Norm := ⟨"省建设行政主管部门", "会同有关部门制定地下管线信息数据的交互格式、标准及信息共享目录清单", .require⟩
theorem cases_9243aba48f93_45 : Cases norm_9243aba48f93_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　住房城乡建设主管部门应当定期组织开展地下管线普查，并形成地下管线数据成果。 -/
def norm_9243aba48f93_54 : Norm := ⟨"住房城乡建设主管部门", "定期组织开展地下管线普查，并形成地下管线数据成果", .require⟩
theorem cases_9243aba48f93_54 : Cases norm_9243aba48f93_54 .aligned .opposed := obligation _ _

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
-/
/- 原文节选　第四条　县级以上人民政府应当加强对市容环境卫生工作的领导、组织和协调。 -/
def norm_2e08932e9c88_4 : Norm := ⟨"县级以上人民政府", "加强对市容环境卫生工作的领导、组织和协调", .require⟩
theorem cases_2e08932e9c88_4 : Cases norm_2e08932e9c88_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其市容环境卫生行政主管部门应当加强市容环境卫生法律、法规和科学知识的宣传，提高公民的市容环境卫生意识，养成良好的文明卫生习惯。 -/
def norm_2e08932e9c88_6 : Norm := ⟨"县级以上人民政府及其市容环境卫生行政主管部门", "加强市容环境卫生法律、法规和科学知识的宣传，提高公民的市容环境卫生意识，养成良好的文明卫生习惯", .require⟩
theorem cases_2e08932e9c88_6 : Cases norm_2e08932e9c88_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其市容环境卫生行政主管部门应当开展市容环境卫生事业的科学技术研究，鼓励推广、应用先进的科学技术和管理经验，改善市容环境卫生劳动作业条件，提高市容环境卫生水平。 -/
def norm_2e08932e9c88_10 : Norm := ⟨"县级以上人民政府及其市容环境卫生行政主管部门", "开展市容环境卫生事业的科学技术研究，鼓励推广、应用先进的科学技术和管理经验，改善市容环境卫生劳动作业条件，提高市容环境卫生水平", .require⟩
theorem cases_2e08932e9c88_10 : Cases norm_2e08932e9c88_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市容环境卫生行政主管部门应当建立市容环境卫生责任的问责制度，并定期组织检查评比，对不按责任区要求履行责任的，给予通报批评，并责令改正。 -/
def norm_2e08932e9c88_16 : Norm := ⟨"市容环境卫生行政主管部门", "建立市容环境卫生责任的问责制度，并定期组织检查评比，对不按责任区要求履行责任的，给予通报批评，并责令改正", .require⟩
theorem cases_2e08932e9c88_16 : Cases norm_2e08932e9c88_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　环境卫生作业单位应当为专业清扫保洁人员提供劳动作业休息场所和劳动保护用品，改善环境卫生作业的工作条件。 -/
def norm_2e08932e9c88_40 : Norm := ⟨"环境卫生作业单位", "为专业清扫保洁人员提供劳动作业休息场所和劳动保护用品，改善环境卫生作业的工作条件", .require⟩
theorem cases_2e08932e9c88_40 : Cases norm_2e08932e9c88_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　单位和个人应当缴纳城市生活垃圾处理费，具体收费标准由设区的市的市容环境卫生行政主管部门会同价格行政主管部门制定，报本级人民政府批准后执行。 -/
def norm_2e08932e9c88_48 : Norm := ⟨"单位和个人", "缴纳城市生活垃圾处理费，具体收费标准由设区的市的市容环境卫生行政主管部门会同价格行政主管部门制定，报本级人民政府批准后执行", .require⟩
theorem cases_2e08932e9c88_48 : Cases norm_2e08932e9c88_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市容环境卫生行政主管部门应当加强对市容环境卫生设施管护工作和环境卫生清扫保洁工作的监督，定期公布市容环境卫生状况。 -/
def norm_2e08932e9c88_55 : Norm := ⟨"市容环境卫生行政主管部门", "加强对市容环境卫生设施管护工作和环境卫生清扫保洁工作的监督，定期公布市容环境卫生状况", .require⟩
theorem cases_2e08932e9c88_55 : Cases norm_2e08932e9c88_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市容环境卫生行政主管部门应当加强行政执法队伍建设，对执法人员加强教育、培训、监督，提高执法人员素质，规范行政执法行为，提高执法水平和效率。 -/
def norm_2e08932e9c88_56 : Norm := ⟨"市容环境卫生行政主管部门", "加强行政执法队伍建设，对执法人员加强教育、培训、监督，提高执法人员素质，规范行政执法行为，提高执法水平和效率", .require⟩
theorem cases_2e08932e9c88_56 : Cases norm_2e08932e9c88_56 .aligned .opposed := obligation _ _

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
-/
/- 原文节选　第三条　各级人民政府应当加强城市市政公用设施的建设、管理和科学研究工作，提高城市市政公用设施水平。 -/
def norm_791e915abcf8_3 : Norm := ⟨"各级人民政府", "加强城市市政公用设施的建设、管理和科学研究工作，提高城市市政公用设施水平", .require⟩
theorem cases_791e915abcf8_3 : Cases norm_791e915abcf8_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市政公用设施主管部门及其设施管理机构应当建立市政公用设施的养护、维修制度，推广、使用新技术、新设备，保障设施的完好和安全运行。 -/
def norm_791e915abcf8_37 : Norm := ⟨"市政公用设施主管部门及其设施管理机构", "建立市政公用设施的养护、维修制度，推广、使用新技术、新设备，保障设施的完好和安全运行", .require⟩
theorem cases_791e915abcf8_37 : Cases norm_791e915abcf8_37 .aligned .opposed := obligation _ _

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
-/
/- 原文节选　第三十八条　设立房地产中介服务机构应当符合《中华人民共和国城市房地产管理法》第五十八条规定的条件，并向工商行政管理部门申请设立登记，领取营业执照后，方可开业。 -/
def norm_08a127f5685d_38 : Norm := ⟨"设立房地产中介服务机构", "符合《中华人民共和国城市房地产管理法》第五十八条规定的条件，并向工商行政管理部门申请设立登记，领取营业执照后，方可开业", .require⟩
theorem cases_08a127f5685d_38 : Cases norm_08a127f5685d_38 .aligned .opposed := obligation _ _

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
-/
/- 原文节选　第六条　县级以上人民政府应当将城市管理综合执法工作经费列入同级财政预算，并予以保障。 -/
def norm_472d861e4bd9_6 : Norm := ⟨"县级以上人民政府", "将城市管理综合执法工作经费列入同级财政预算，并予以保障", .require⟩
theorem cases_472d861e4bd9_6 : Cases norm_472d861e4bd9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市管理综合执法主管部门应当建立健全城市管理综合执法数据库，并将其纳入数字化城市管理平台，加快城市管理的智慧化升级。 -/
def norm_472d861e4bd9_7 : Norm := ⟨"城市管理综合执法主管部门", "建立健全城市管理综合执法数据库，并将其纳入数字化城市管理平台，加快城市管理的智慧化升级", .require⟩
theorem cases_472d861e4bd9_7 : Cases norm_472d861e4bd9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上城市管理综合执法主管部门应当划定城市管理综合执法网格单元区域、明确区域责任单位和责任人，并在政府网站、责任区范围内明显位置公示。 -/
def norm_472d861e4bd9_15 : Norm := ⟨"县级以上城市管理综合执法主管部门", "划定城市管理综合执法网格单元区域、明确区域责任单位和责任人，并在政府网站、责任区范围内明显位置公示", .require⟩
theorem cases_472d861e4bd9_15 : Cases norm_472d861e4bd9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市管理综合执法主管部门应当将职能职责、执法依据、处罚标准、执行程序、监督方式等信息向社会公开。 -/
def norm_472d861e4bd9_17 : Norm := ⟨"城市管理综合执法主管部门", "将职能职责、执法依据、处罚标准、执行程序、监督方式等信息向社会公开", .require⟩
theorem cases_472d861e4bd9_17 : Cases norm_472d861e4bd9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理综合执法人员应当经过业务和法律培训，并经考试合格后，取得《陕西省行政执法证》。 -/
def norm_472d861e4bd9_19 : Norm := ⟨"城市管理综合执法人员", "经过业务和法律培训，并经考试合格后，取得《陕西省行政执法证》", .require⟩
theorem cases_472d861e4bd9_19 : Cases norm_472d861e4bd9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理综合执法主管部门不得以罚没收入作为经费来源。 -/
def norm_472d861e4bd9_26 : Norm := ⟨"城市管理综合执法主管部门", "以罚没收入作为经费来源", .forbid⟩
theorem cases_472d861e4bd9_26 : Cases norm_472d861e4bd9_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市管理综合执法主管部门应当与司法机关及政府有关部门进行执法信息共享、案情通报、案件移送和执法联动协作。 -/
def norm_472d861e4bd9_33 : Norm := ⟨"城市管理综合执法主管部门", "与司法机关及政府有关部门进行执法信息共享、案情通报、案件移送和执法联动协作", .require⟩
theorem cases_472d861e4bd9_33 : Cases norm_472d861e4bd9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当加强对城市管理综合执法工作的支持和保障，建立城市管理综合执法的有效保障机制。 -/
def norm_472d861e4bd9_34 : Norm := ⟨"公安机关", "加强对城市管理综合执法工作的支持和保障，建立城市管理综合执法的有效保障机制", .require⟩
theorem cases_472d861e4bd9_34 : Cases norm_472d861e4bd9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理综合执法主管部门应当及时将行政处罚信息通报有关行政主管部门。 -/
def norm_472d861e4bd9_37 : Norm := ⟨"城市管理综合执法主管部门", "及时将行政处罚信息通报有关行政主管部门", .require⟩
theorem cases_472d861e4bd9_37 : Cases norm_472d861e4bd9_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市管理综合执法主管部门应当建立健全执法公示制度、行政处罚裁量基准制度和重大执法决定法制审核制度。 -/
def norm_472d861e4bd9_38 : Norm := ⟨"城市管理综合执法主管部门", "建立健全执法公示制度、行政处罚裁量基准制度和重大执法决定法制审核制度", .require⟩
theorem cases_472d861e4bd9_38 : Cases norm_472d861e4bd9_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市管理综合执法主管部门应当建立举报投诉制度，向社会公布举报投诉联系方式及其他监督方式，畅通社会监督渠道。 -/
def norm_472d861e4bd9_39 : Norm := ⟨"城市管理综合执法主管部门", "建立举报投诉制度，向社会公布举报投诉联系方式及其他监督方式，畅通社会监督渠道", .require⟩
theorem cases_472d861e4bd9_39 : Cases norm_472d861e4bd9_39 .aligned .opposed := obligation _ _

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
-/
/- 原文节选　第六条　各级人民政府应当把社会养老保险事业纳入本地区国民经济与社会发展计划，保证基本养老保险工作的实施。 -/
def norm_2445d4f8a228_6 : Norm := ⟨"各级人民政府", "把社会养老保险事业纳入本地区国民经济与社会发展计划，保证基本养老保险工作的实施", .require⟩
theorem cases_2445d4f8a228_6 : Cases norm_2445d4f8a228_6 .aligned .opposed := obligation _ _

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
-/
/- 原文节选　第三条　各级人民政府应当加强对城镇绿化工作的领导，将城镇绿化事业纳入国民经济和社会发展规划，城镇绿化建设和养护经费列入本级财政预算。 -/
def norm_71781dd3b785_3 : Norm := ⟨"各级人民政府", "加强对城镇绿化工作的领导，将城镇绿化事业纳入国民经济和社会发展规划，城镇绿化建设和养护经费列入本级财政预算", .require⟩
theorem cases_71781dd3b785_3 : Cases norm_71781dd3b785_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当爱护城镇绿化的植物和设施，有权对破坏行为进行劝阻、投诉和举报。 -/
def norm_71781dd3b785_9 : Norm := ⟨"单位和个人", "爱护城镇绿化的植物和设施，有权对破坏行为进行劝阻、投诉和举报", .require⟩
theorem cases_71781dd3b785_9 : Cases norm_71781dd3b785_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城镇绿化主管部门应当建立城镇绿地和规划绿地的数据库，实施绿地数据的动态管理。 -/
def norm_71781dd3b785_13 : Norm := ⟨"城镇绿化主管部门", "建立城镇绿地和规划绿地的数据库，实施绿地数据的动态管理", .require⟩
theorem cases_71781dd3b785_13 : Cases norm_71781dd3b785_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　园林绿化工程的施工企业应当具备与从事工程建设活动相匹配的专业技术管理人员、技术工人、资金、设备等条件，并遵守工程建设相关法律法规。 -/
def norm_71781dd3b785_20 : Norm := ⟨"园林绿化工程的施工企业", "具备与从事工程建设活动相匹配的专业技术管理人员、技术工人、资金、设备等条件，并遵守工程建设相关法律法规", .require⟩
theorem cases_71781dd3b785_20 : Cases norm_71781dd3b785_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　单位和个人不得擅自改变城镇绿地的性质、用途。 -/
def norm_71781dd3b785_24 : Norm := ⟨"单位和个人", "擅自改变城镇绿地的性质、用途", .forbid⟩
theorem cases_71781dd3b785_24 : Cases norm_71781dd3b785_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　单位和个人不得擅自占用绿化用地。 -/
def norm_71781dd3b785_25 : Norm := ⟨"单位和个人", "擅自占用绿化用地", .forbid⟩
theorem cases_71781dd3b785_25 : Cases norm_71781dd3b785_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　单位和个人不得擅自砍伐树木。 -/
def norm_71781dd3b785_30 : Norm := ⟨"单位和个人", "擅自砍伐树木", .forbid⟩
theorem cases_71781dd3b785_30 : Cases norm_71781dd3b785_30 .opposed .aligned := prohibition _ _

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
-/
/- 原文节选　第六条　县级以上人民政府应当按照国家有关规定，制定土地、电价、税费减免等相关优惠扶持政策措施，支持大数据基础设施建设和产业发展。 -/
def norm_81c10b79a073_6 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，制定土地、电价、税费减免等相关优惠扶持政策措施，支持大数据基础设施建设和产业发展", .require⟩
theorem cases_81c10b79a073_6 : Cases norm_81c10b79a073_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当设立专项资金，用于支持大数据关键技术攻关、科技成果转化、重大创新平台和产业载体建设、典型示范应用和重大项目建设等。 -/
def norm_81c10b79a073_7 : Norm := ⟨"省人民政府", "设立专项资金，用于支持大数据关键技术攻关、科技成果转化、重大创新平台和产业载体建设、典型示范应用和重大项目建设等", .require⟩
theorem cases_81c10b79a073_7 : Cases norm_81c10b79a073_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府及其有关部门应当加强与“一带一路”沿线国家和地区、省际间在大数据领域的交流合作，促进人才、技术、资本、数据等市场要素相互融通，有序流动，高效配置。 -/
def norm_81c10b79a073_10 : Norm := ⟨"省人民政府及其有关部门", "加强与“一带一路”沿线国家和地区、省际间在大数据领域的交流合作，促进人才、技术、资本、数据等市场要素相互融通，有序流动，高效配置", .require⟩
theorem cases_81c10b79a073_10 : Cases norm_81c10b79a073_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当统筹部署数字基础设施建设工作，组织有关部门编制数字基础设施建设规划并组织实施，推动构建政府社会协同投资、科技产业协同创新、经济社会融合发展的新型基础设施体系。 -/
def norm_81c10b79a073_12 : Norm := ⟨"省人民政府", "统筹部署数字基础设施建设工作，组织有关部门编制数字基础设施建设规划并组织实施，推动构建政府社会协同投资、科技产业协同创新、经济社会融合发展的新型基础设施体系", .require⟩
theorem cases_81c10b79a073_12 : Cases norm_81c10b79a073_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当统筹推进信息基础设施建设，完善基础通信网络，加快推进大数据、云计算、区块链等信息基础设施建设，统筹布局新一代移动通信技术、人工智能等信息基础设施建设，推动信息基础设施共建共享、互联互通。 -/
def norm_81c10b79a073_13 : Norm := ⟨"县级以上人民政府", "统筹推进信息基础设施建设，完善基础通信网络，加快推进大数据、云计算、区块链等信息基础设施建设，统筹布局新一代移动通信技术、人工智能等信息基础设施建设，推动信息基础设施共建共享、互联互通", .require⟩
theorem cases_81c10b79a073_13 : Cases norm_81c10b79a073_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府及其有关部门应当统筹推进数据中心、智能计算中心、超级计算中心等存储和计算基础设施建设，支持优化升级改造，提升计算能力，推动多元计算协同发展，构建高效协同的数据处理体系。 -/
def norm_81c10b79a073_14 : Norm := ⟨"省人民政府及其有关部门", "统筹推进数据中心、智能计算中心、超级计算中心等存储和计算基础设施建设，支持优化升级改造，提升计算能力，推动多元计算协同发展，构建高效协同的数据处理体系", .require⟩
theorem cases_81c10b79a073_14 : Cases norm_81c10b79a073_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当加强物联网建设，支持基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设应用智能感知系统，推动各类感知系统互联互通和数据共享。 -/
def norm_81c10b79a073_15 : Norm := ⟨"县级以上人民政府及其有关部门", "加强物联网建设，支持基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设应用智能感知系统，推动各类感知系统互联互通和数据共享", .require⟩
theorem cases_81c10b79a073_15 : Cases norm_81c10b79a073_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当加强乡村数字基础设施建设，推动乡村信息服务供给和基础设施数字化转型，完善农村电商基础设施，建立健全农产品网络销售的物流设施、供应链设施和支撑保障设施，促进乡村振兴。 -/
def norm_81c10b79a073_16 : Norm := ⟨"县级以上人民政府及其有关部门", "加强乡村数字基础设施建设，推动乡村信息服务供给和基础设施数字化转型，完善农村电商基础设施，建立健全农产品网络销售的物流设施、供应链设施和支撑保障设施，促进乡村振兴", .require⟩
theorem cases_81c10b79a073_16 : Cases norm_81c10b79a073_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当推动制造、交通、能源、水利、市政等各领域传统基础设施的优化改造，实现数字化、网络化、智能化升级，加快融入新型基础设施体系。 -/
def norm_81c10b79a073_17 : Norm := ⟨"县级以上人民政府及其有关部门", "推动制造、交通、能源、水利、市政等各领域传统基础设施的优化改造，实现数字化、网络化、智能化升级，加快融入新型基础设施体系", .require⟩
theorem cases_81c10b79a073_17 : Cases norm_81c10b79a073_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当建设全省统一的大数据平台，建立全省重点领域数字化统计、分析、监测、评估等系统，健全大数据平台辅助决策机制，提升宏观决策和调控水平。 -/
def norm_81c10b79a073_18 : Norm := ⟨"省人民政府", "建设全省统一的大数据平台，建立全省重点领域数字化统计、分析、监测、评估等系统，健全大数据平台辅助决策机制，提升宏观决策和调控水平", .require⟩
theorem cases_81c10b79a073_18 : Cases norm_81c10b79a073_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当统筹协调、督促指导本行政区域内数据资源管理工作，推进数据资源汇聚融合、共享开放、有序流动和开发应用。 -/
def norm_81c10b79a073_20 : Norm := ⟨"县级以上人民政府及其有关部门", "统筹协调、督促指导本行政区域内数据资源管理工作，推进数据资源汇聚融合、共享开放、有序流动和开发应用", .require⟩
theorem cases_81c10b79a073_20 : Cases norm_81c10b79a073_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当培育数据要素市场，规范数据交易行为，鼓励和引导市场主体在依法设立的数据交易平台进行数据交易。 -/
def norm_81c10b79a073_35 : Norm := ⟨"省人民政府", "培育数据要素市场，规范数据交易行为，鼓励和引导市场主体在依法设立的数据交易平台进行数据交易", .require⟩
theorem cases_81c10b79a073_35 : Cases norm_81c10b79a073_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府应当统筹部署大数据开发应用工作，发挥大数据在经济调节、市场监管、社会管理、公共服务、生态环境保护等方面的支撑作用，以数字化转型驱动生产方式、生活方式和治理方式创新，助推陕西高质量发展。 -/
def norm_81c10b79a073_38 : Norm := ⟨"省人民政府", "统筹部署大数据开发应用工作，发挥大数据在经济调节、市场监管、社会管理、公共服务、生态环境保护等方面的支撑作用，以数字化转型驱动生产方式、生活方式和治理方式创新，助推陕西高质量发展", .require⟩
theorem cases_81c10b79a073_38 : Cases norm_81c10b79a073_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及其有关部门应当加强数字政府建设，充分发挥一体化政务服务平台支撑作用，按照统一标准规范、统一清单管理、统一身份认证、统一数据共享开放、统一应用管理的要求，依托省级政务服务平台对外提供移动政务服务，优化移动政务服务办事流程，精简办事材料，提升移动政务服务便利化水平。 -/
def norm_81c10b79a073_39 : Norm := ⟨"县级以上人民政府及其有关部门", "加强数字政府建设，充分发挥一体化政务服务平台支撑作用，按照统一标准规范、统一清单管理、统一身份认证、统一数据共享开放、统一应用管理的要求，依托省级政务服务平台对外提供移动政务服务，优化移动政务服务办事流程，精简办事材料，提升移动政务服务便利化水平", .require⟩
theorem cases_81c10b79a073_39 : Cases norm_81c10b79a073_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府及其有关部门应当运用大数据提高经济领域宏观调节和监测能力，构建经济运行调控与决策的大数据监测体系，提升监测评估、风险预警、智能决策、仿真运行等数字化水平。 -/
def norm_81c10b79a073_40 : Norm := ⟨"县级以上人民政府及其有关部门", "运用大数据提高经济领域宏观调节和监测能力，构建经济运行调控与决策的大数据监测体系，提升监测评估、风险预警、智能决策、仿真运行等数字化水平", .require⟩
theorem cases_81c10b79a073_40 : Cases norm_81c10b79a073_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及其有关部门应当加强对政务数据的分析、挖掘、处理和应用，将市场监管、消费维权、检验检测、违法失信等数据进行汇聚整合和关联分析，在注册登记、市场准入等商事服务中实施项目并联审批，推行非现场监管、风险预警等新型监管模式，优化营商环境，提高行政效能。 -/
def norm_81c10b79a073_41 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对政务数据的分析、挖掘、处理和应用，将市场监管、消费维权、检验检测、违法失信等数据进行汇聚整合和关联分析，在注册登记、市场准入等商事服务中实施项目并联审批，推行非现场监管、风险预警等新型监管模式，优化营商环境，提高行政效能", .require⟩
theorem cases_81c10b79a073_41 : Cases norm_81c10b79a073_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及其有关部门应当深化大数据在国土空间规划、自然资源管理、生态环境保护等领域的应用，加强自然资源和生态环境监测预警，提高自然资源和生态环境保护监督管理的能力水平，促进绿色、低碳、循环发展。 -/
def norm_81c10b79a073_42 : Norm := ⟨"县级以上人民政府及其有关部门", "深化大数据在国土空间规划、自然资源管理、生态环境保护等领域的应用，加强自然资源和生态环境监测预警，提高自然资源和生态环境保护监督管理的能力水平，促进绿色、低碳、循环发展", .require⟩
theorem cases_81c10b79a073_42 : Cases norm_81c10b79a073_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及其有关部门应当加强大数据在国家安全、公共安全、安全生产、疫情防控、食品安全、防灾减灾等领域的创新应用，预防和减少突发事件的发生，控制、减轻和消除突发事件引发的社会影响和危害，增强救援处置效率和避险救助能力，提升应急管理水平。 -/
def norm_81c10b79a073_43 : Norm := ⟨"县级以上人民政府及其有关部门", "加强大数据在国家安全、公共安全、安全生产、疫情防控、食品安全、防灾减灾等领域的创新应用，预防和减少突发事件的发生，控制、减轻和消除突发事件引发的社会影响和危害，增强救援处置效率和避险救助能力，提升应急管理水平", .require⟩
theorem cases_81c10b79a073_43 : Cases norm_81c10b79a073_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府及其有关部门应当运用大数据，监测人力资源市场变化趋势，及时掌握企业用工和劳动者就业、失业状况变化，分析研判就业趋势，加强就业科学精准指导服务。 -/
def norm_81c10b79a073_44 : Norm := ⟨"县级以上人民政府及其有关部门", "运用大数据，监测人力资源市场变化趋势，及时掌握企业用工和劳动者就业、失业状况变化，分析研判就业趋势，加强就业科学精准指导服务", .require⟩
theorem cases_81c10b79a073_44 : Cases norm_81c10b79a073_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　教育主管部门应当加强大数据在教育教学管理、教育资源配置中的发展应用，推进各类优质教育资源跨层级、跨地区在线共享，培育互动教学、个性定制、智慧课堂等新模式，全面提高教育数字化水平。 -/
def norm_81c10b79a073_45 : Norm := ⟨"教育主管部门", "加强大数据在教育教学管理、教育资源配置中的发展应用，推进各类优质教育资源跨层级、跨地区在线共享，培育互动教学、个性定制、智慧课堂等新模式，全面提高教育数字化水平", .require⟩
theorem cases_81c10b79a073_45 : Cases norm_81c10b79a073_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府及其有关部门应当完善智能交通体系建设，促进智能交通基础设施与运输服务、能源及通信网络融合发展。 -/
def norm_81c10b79a073_47 : Norm := ⟨"县级以上人民政府及其有关部门", "完善智能交通体系建设，促进智能交通基础设施与运输服务、能源及通信网络融合发展", .require⟩
theorem cases_81c10b79a073_47 : Cases norm_81c10b79a073_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其有关部门应当推动大数据在文化旅游领域的发展应用，建设文旅数字资源体系，推进数字技术和文化旅游产业融合发展，加强数字文化创意产业发展，培育文化旅游产业发展新业态新模式。 -/
def norm_81c10b79a073_48 : Norm := ⟨"县级以上人民政府及其有关部门", "推动大数据在文化旅游领域的发展应用，建设文旅数字资源体系，推进数字技术和文化旅游产业融合发展，加强数字文化创意产业发展，培育文化旅游产业发展新业态新模式", .require⟩
theorem cases_81c10b79a073_48 : Cases norm_81c10b79a073_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府及其有关部门应当推动跨境电子商务综合试验区、数字服务出口基地建设，培育推广云服务、数字内容、数字服务、跨境电子商务等新业态、新模式，支持数字化商贸平台建设，发展社交电子商务、直播电子商务等，建设高水平服务贸易和数字贸易开放体系，提升数字商贸水平。 -/
def norm_81c10b79a073_49 : Norm := ⟨"县级以上人民政府及其有关部门", "推动跨境电子商务综合试验区、数字服务出口基地建设，培育推广云服务、数字内容、数字服务、跨境电子商务等新业态、新模式，支持数字化商贸平台建设，发展社交电子商务、直播电子商务等，建设高水平服务贸易和数字贸易开放体系，提升数字商贸水平", .require⟩
theorem cases_81c10b79a073_49 : Cases norm_81c10b79a073_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及其有关部门应当加快金融领域数字化转型，推动大数据、人工智能、区块链等技术在银行、证券、保险等领域的深化应用，发展智能支付、智慧网点、智能投顾、数字化融资等新模式。 -/
def norm_81c10b79a073_50 : Norm := ⟨"县级以上人民政府及其有关部门", "加快金融领域数字化转型，推动大数据、人工智能、区块链等技术在银行、证券、保险等领域的深化应用，发展智能支付、智慧网点、智能投顾、数字化融资等新模式", .require⟩
theorem cases_81c10b79a073_50 : Cases norm_81c10b79a073_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当推动大数据在城市规划、建设、管理和服务等领域的应用，加强智慧城市建设和区域一体化协同发展，推进城市运行态势监测、公共资源配置、宏观决策、统一指挥调度和事件分拨处置数字化，提升城市治理水平。 -/
def norm_81c10b79a073_51 : Norm := ⟨"县级以上人民政府", "推动大数据在城市规划、建设、管理和服务等领域的应用，加强智慧城市建设和区域一体化协同发展，推进城市运行态势监测、公共资源配置、宏观决策、统一指挥调度和事件分拨处置数字化，提升城市治理水平", .require⟩
theorem cases_81c10b79a073_51 : Cases norm_81c10b79a073_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当加快数字乡村建设，推进数字乡村标准化工作，建立健全数字乡村相关信息系统共建和数据共享规则，构建面向农业农村的综合信息服务体系，建立涉农信息普惠服务机制，引领数字乡村高质量发展。 -/
def norm_81c10b79a073_52 : Norm := ⟨"县级以上人民政府", "加快数字乡村建设，推进数字乡村标准化工作，建立健全数字乡村相关信息系统共建和数据共享规则，构建面向农业农村的综合信息服务体系，建立涉农信息普惠服务机制，引领数字乡村高质量发展", .require⟩
theorem cases_81c10b79a073_52 : Cases norm_81c10b79a073_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府应当统筹大数据产业发展，协同推进数字产业化和产业数字化，完善数字技术创新体系，促进经济体系优化升级，培育新产业新业态新模式，加快推动数字技术和实体经济深度融合。 -/
def norm_81c10b79a073_53 : Norm := ⟨"省人民政府", "统筹大数据产业发展，协同推进数字产业化和产业数字化，完善数字技术创新体系，促进经济体系优化升级，培育新产业新业态新模式，加快推动数字技术和实体经济深度融合", .require⟩
theorem cases_81c10b79a073_53 : Cases norm_81c10b79a073_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省人民政府及其有关部门应当推进大数据产业基地建设，促进大数据产业链上下游聚集。 -/
def norm_81c10b79a073_56 : Norm := ⟨"省人民政府及其有关部门", "推进大数据产业基地建设，促进大数据产业链上下游聚集", .require⟩
theorem cases_81c10b79a073_56 : Cases norm_81c10b79a073_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府及其有关部门应当通过政策支持、市场主体培育等方式，促进互联网平台经济发展，推动建设产业互联网平台，完善工业、农业、服务业等互联网平台经济支撑体系，促进产业优化升级。 -/
def norm_81c10b79a073_57 : Norm := ⟨"县级以上人民政府及其有关部门", "通过政策支持、市场主体培育等方式，促进互联网平台经济发展，推动建设产业互联网平台，完善工业、农业、服务业等互联网平台经济支撑体系，促进产业优化升级", .require⟩
theorem cases_81c10b79a073_57 : Cases norm_81c10b79a073_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府及其有关部门应当推动大数据在工业领域的应用，支持工业企业实施数字化改造，加强工业数字化创新应用，推进工业设备和业务系统上云上平台，建设智能工厂、智能车间，培育推广智能化生产、网络化协同、个性化定制、服务化延伸、数字化管理等新模式。 -/
def norm_81c10b79a073_58 : Norm := ⟨"县级以上人民政府及其有关部门", "推动大数据在工业领域的应用，支持工业企业实施数字化改造，加强工业数字化创新应用，推进工业设备和业务系统上云上平台，建设智能工厂、智能车间，培育推广智能化生产、网络化协同、个性化定制、服务化延伸、数字化管理等新模式", .require⟩
theorem cases_81c10b79a073_58 : Cases norm_81c10b79a073_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府及其有关部门应当推动大数据在服务业领域的应用，积极培育和发展数据收集、分析、运营领域的新产业、新业态和新模式，加快发展信息服务业。 -/
def norm_81c10b79a073_60 : Norm := ⟨"县级以上人民政府及其有关部门", "推动大数据在服务业领域的应用，积极培育和发展数据收集、分析、运营领域的新产业、新业态和新模式，加快发展信息服务业", .require⟩
theorem cases_81c10b79a073_60 : Cases norm_81c10b79a073_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府及其有关部门应当推动大数据与人工智能、区块链、云计算、物联网、卫星互联网等新兴数字产业集成创新，提升通信设备、核心电子元器件、关键软件等产业水平，构建基于新一代移动通信技术的应用场景和产业生态，推动新兴数字产业创新发展。 -/
def norm_81c10b79a073_61 : Norm := ⟨"县级以上人民政府及其有关部门", "推动大数据与人工智能、区块链、云计算、物联网、卫星互联网等新兴数字产业集成创新，提升通信设备、核心电子元器件、关键软件等产业水平，构建基于新一代移动通信技术的应用场景和产业生态，推动新兴数字产业创新发展", .require⟩
theorem cases_81c10b79a073_61 : Cases norm_81c10b79a073_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府及其有关部门应当积极发展数字新产业、新业态、新模式，推动传统龙头企业、互联网企业建设跨产业信息融通平台，培育平台化产业生态，培养发展共享经济。 -/
def norm_81c10b79a073_62 : Norm := ⟨"县级以上人民政府及其有关部门", "积极发展数字新产业、新业态、新模式，推动传统龙头企业、互联网企业建设跨产业信息融通平台，培育平台化产业生态，培养发展共享经济", .require⟩
theorem cases_81c10b79a073_62 : Cases norm_81c10b79a073_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府及其有关部门应当加强大数据安全的教育和培训，提高全社会大数据安全意识和保护能力，维护大数据安全。 -/
def norm_81c10b79a073_63 : Norm := ⟨"县级以上人民政府及其有关部门", "加强大数据安全的教育和培训，提高全社会大数据安全意识和保护能力，维护大数据安全", .require⟩
theorem cases_81c10b79a073_63 : Cases norm_81c10b79a073_63 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　大数据主管部门和大数据生产运营单位应当制定数据安全应急预案，定期开展安全评测、风险评估和应急演练。 -/
def norm_81c10b79a073_70 : Norm := ⟨"大数据主管部门和大数据生产运营单位", "制定数据安全应急预案，定期开展安全评测、风险评估和应急演练", .require⟩
theorem cases_81c10b79a073_70 : Cases norm_81c10b79a073_70 .aligned .opposed := obligation _ _

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
-/
/- 原文节选　第七条　县级以上人民政府及其有关部门应当采取措施，鼓励和支持大气污染防治科学技术研究，培养环保专业人才，推广先进适用技术，发展环保产业。 -/
def norm_580eaeaf8397_7 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施，鼓励和支持大气污染防治科学技术研究，培养环保专业人才，推广先进适用技术，发展环保产业", .require⟩
theorem cases_580eaeaf8397_7 : Cases norm_580eaeaf8397_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　实行排污许可管理的企业事业单位和其他生产经营者应当对其所排放的大气污染物进行自行监测或者委托有环境监测资质的单位监测，建立管理台账，监测结果由单位主管环境工作的负责人审核签字，原始监测记录和管理台账至少保存五年。 -/
def norm_580eaeaf8397_19 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "对其所排放的大气污染物进行自行监测或者委托有环境监测资质的单位监测，建立管理台账，监测结果由单位主管环境工作的负责人审核签字，原始监测记录和管理台账至少保存五年", .require⟩
theorem cases_580eaeaf8397_19 : Cases norm_580eaeaf8397_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当保护天然植被，加强植树种草、城乡绿化、治沙防尘工作，增加绿地和水域面积，改善大气环境质量。 -/
def norm_580eaeaf8397_31 : Norm := ⟨"各级人民政府", "保护天然植被，加强植树种草、城乡绿化、治沙防尘工作，增加绿地和水域面积，改善大气环境质量", .require⟩
theorem cases_580eaeaf8397_31 : Cases norm_580eaeaf8397_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。 -/
def norm_580eaeaf8397_32 : Norm := ⟨"各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .require⟩
theorem cases_580eaeaf8397_32 : Cases norm_580eaeaf8397_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当制定扶持优惠政策，鼓励支持地热能、风能、太阳能和生物质能等清洁低碳能源的开发利用，逐步削减燃煤总量。 -/
def norm_580eaeaf8397_33 : Norm := ⟨"县级以上人民政府", "制定扶持优惠政策，鼓励支持地热能、风能、太阳能和生物质能等清洁低碳能源的开发利用，逐步削减燃煤总量", .require⟩
theorem cases_580eaeaf8397_33 : Cases norm_580eaeaf8397_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　企业应当优先采用能源和原材料利用效率高、污染物排放量少的清洁生产技术、工艺和装备，减少大气污染物的产生和排放。 -/
def norm_580eaeaf8397_34 : Norm := ⟨"企业", "优先采用能源和原材料利用效率高、污染物排放量少的清洁生产技术、工艺和装备，减少大气污染物的产生和排放", .require⟩
theorem cases_580eaeaf8397_34 : Cases norm_580eaeaf8397_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　企业应当通过技术创新、产业转型升级等方式改进生产工艺设备，减少大气污染物的产生和排放。 -/
def norm_580eaeaf8397_38 : Norm := ⟨"企业", "通过技术创新、产业转型升级等方式改进生产工艺设备，减少大气污染物的产生和排放", .require⟩
theorem cases_580eaeaf8397_38 : Cases norm_580eaeaf8397_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当鼓励支持大气环境高污染企业实施技术改造、技术升级或者自愿关闭、搬迁、转产，依法采取有利于大气污染防治的财政、价格、采购等政策和措施，落实国家相关税收优惠政策，并在土地、信贷等方面给予优惠。 -/
def norm_580eaeaf8397_40 : Norm := ⟨"县级以上人民政府", "鼓励支持大气环境高污染企业实施技术改造、技术升级或者自愿关闭、搬迁、转产，依法采取有利于大气污染防治的财政、价格、采购等政策和措施，落实国家相关税收优惠政策，并在土地、信贷等方面给予优惠", .require⟩
theorem cases_580eaeaf8397_40 : Cases norm_580eaeaf8397_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当优先发展公共汽车、轨道交通等公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务、充电加气等基础设施，实施公共交通财政补贴，合理控制燃油机动车保有量，降低机动车出行量和使用强度。 -/
def norm_580eaeaf8397_41 : Norm := ⟨"县级以上人民政府", "优先发展公共汽车、轨道交通等公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务、充电加气等基础设施，实施公共交通财政补贴，合理控制燃油机动车保有量，降低机动车出行量和使用强度", .require⟩
theorem cases_580eaeaf8397_41 : Cases norm_580eaeaf8397_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当采取措施，鼓励发展新能源汽车，加快充换电基础设施建设，鼓励柴油车、出租车及时更换高效尾气净化装置，完善柴油车车用尿素供应体系，减少机动车污染物排放。 -/
def norm_580eaeaf8397_43 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励发展新能源汽车，加快充换电基础设施建设，鼓励柴油车、出租车及时更换高效尾气净化装置，完善柴油车车用尿素供应体系，减少机动车污染物排放", .require⟩
theorem cases_580eaeaf8397_43 : Cases norm_580eaeaf8397_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　建设单位应当将扬尘污染防治纳入工程监理范围，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_580eaeaf8397_57 : Norm := ⟨"建设单位", "将扬尘污染防治纳入工程监理范围，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_580eaeaf8397_57 : Cases norm_580eaeaf8397_57 .aligned .opposed := obligation _ _

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
-/
/- 原文节选　第四条　县级以上人民政府应当将天然林保护修复工作纳入国民经济和社会发展规划，加大天然林保护修复投入，并将所需经费纳入本级财政预算。 -/
def norm_06f6b2a2872b_4 : Norm := ⟨"县级以上人民政府", "将天然林保护修复工作纳入国民经济和社会发展规划，加大天然林保护修复投入，并将所需经费纳入本级财政预算", .require⟩
theorem cases_06f6b2a2872b_4 : Cases norm_06f6b2a2872b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村（居）民委员会应当协助当地人民政府组织村（居）民开展天然林保护修复工作。 -/
def norm_06f6b2a2872b_6 : Norm := ⟨"村（居）民委员会", "协助当地人民政府组织村（居）民开展天然林保护修复工作", .require⟩
theorem cases_06f6b2a2872b_6 : Cases norm_06f6b2a2872b_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当组织林业、自然资源、生态环境、农业农村等行政主管部门，按照国家有关规定定期开展全省天然林资源状况普查，掌握全省天然林的面积分布、质量结构、生态服务功能及其动态变化，结合全省生态空间信息平台建设，建立天然林保护修复管理平台，推进天然林保护修复信息化管理。 -/
def norm_06f6b2a2872b_9 : Norm := ⟨"省人民政府", "组织林业、自然资源、生态环境、农业农村等行政主管部门，按照国家有关规定定期开展全省天然林资源状况普查，掌握全省天然林的面积分布、质量结构、生态服务功能及其动态变化，结合全省生态空间信息平台建设，建立天然林保护修复管理平台，推进天然林保护修复信息化管理", .require⟩
theorem cases_06f6b2a2872b_9 : Cases norm_06f6b2a2872b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省林业行政主管部门应当依法编制全省天然林保护修复规划，规划天然林保护修复结构和布局，制定天然林保护修复工作发展目标，报省人民政府批准后公布实施。 -/
def norm_06f6b2a2872b_10 : Norm := ⟨"省林业行政主管部门", "依法编制全省天然林保护修复规划，规划天然林保护修复结构和布局，制定天然林保护修复工作发展目标，报省人民政府批准后公布实施", .require⟩
theorem cases_06f6b2a2872b_10 : Cases norm_06f6b2a2872b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设区的市人民政府应当在天然林保护修复规划和实施方案确定的范围内设立界桩和标牌。 -/
def norm_06f6b2a2872b_15 : Norm := ⟨"设区的市人民政府", "在天然林保护修复规划和实施方案确定的范围内设立界桩和标牌", .require⟩
theorem cases_06f6b2a2872b_15 : Cases norm_06f6b2a2872b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上林业行政主管部门应当组织对生态功能退化并且难以自然恢复的天然林，采取封育和补植为主的修复方式，逐步恢复其生长趋势，提高生态功能。 -/
def norm_06f6b2a2872b_23 : Norm := ⟨"县级以上林业行政主管部门", "组织对生态功能退化并且难以自然恢复的天然林，采取封育和补植为主的修复方式，逐步恢复其生长趋势，提高生态功能", .require⟩
theorem cases_06f6b2a2872b_23 : Cases norm_06f6b2a2872b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上林业行政主管部门应当对林分密度过大、目的树种不明确的天然幼中龄林，有计划地组织开展森林抚育，采取抚育采伐、补植、修枝、浇水、施肥、人工促进天然更新等措施，改善林分结构和生长条件。 -/
def norm_06f6b2a2872b_24 : Norm := ⟨"县级以上林业行政主管部门", "对林分密度过大、目的树种不明确的天然幼中龄林，有计划地组织开展森林抚育，采取抚育采伐、补植、修枝、浇水、施肥、人工促进天然更新等措施，改善林分结构和生长条件", .require⟩
theorem cases_06f6b2a2872b_24 : Cases norm_06f6b2a2872b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上林业行政主管部门应当组织对具备天然下种或者有萌蘖能力的疏林地、采伐迹地、火烧迹地、灌木林地以及乔木林、竹林，通过封育措施，保护并促进幼苗幼树、林木的自然生长发育。 -/
def norm_06f6b2a2872b_26 : Norm := ⟨"县级以上林业行政主管部门", "组织对具备天然下种或者有萌蘖能力的疏林地、采伐迹地、火烧迹地、灌木林地以及乔木林、竹林，通过封育措施，保护并促进幼苗幼树、林木的自然生长发育", .require⟩
theorem cases_06f6b2a2872b_26 : Cases norm_06f6b2a2872b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上林业行政主管部门应当组织对天然林保护范围内的宜林荒山、林中空地、疏林地、灌木林地、采伐迹地、火烧迹地、林冠下等区域，采取播种、植苗、扦插等补植补造的方式，逐步恢复林草植被。 -/
def norm_06f6b2a2872b_27 : Norm := ⟨"县级以上林业行政主管部门", "组织对天然林保护范围内的宜林荒山、林中空地、疏林地、灌木林地、采伐迹地、火烧迹地、林冠下等区域，采取播种、植苗、扦插等补植补造的方式，逐步恢复林草植被", .require⟩
theorem cases_06f6b2a2872b_27 : Cases norm_06f6b2a2872b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上林业行政主管部门应当组织开展天然林保护修复的基础理论和关键技术科学研究，促进科技成果转化，加强对更替、择伐、渐进、封育、促进复壮等天然林修复方式的研究和示范。 -/
def norm_06f6b2a2872b_28 : Norm := ⟨"县级以上林业行政主管部门", "组织开展天然林保护修复的基础理论和关键技术科学研究，促进科技成果转化，加强对更替、择伐、渐进、封育、促进复壮等天然林修复方式的研究和示范", .require⟩
theorem cases_06f6b2a2872b_28 : Cases norm_06f6b2a2872b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当加强组织领导，建立健全并落实天然林管护、用途管制、修复等制度，强化执法队伍建设，对天然林进行全面保护。 -/
def norm_06f6b2a2872b_36 : Norm := ⟨"各级人民政府", "加强组织领导，建立健全并落实天然林管护、用途管制、修复等制度，强化执法队伍建设，对天然林进行全面保护", .require⟩
theorem cases_06f6b2a2872b_36 : Cases norm_06f6b2a2872b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省林业行政主管部门应当建立天然林保护修复效益评估制度，制定天然林保护修复效益评估技术规程，定期向社会发布天然林保护修复效益评估报告。 -/
def norm_06f6b2a2872b_37 : Norm := ⟨"省林业行政主管部门", "建立天然林保护修复效益评估制度，制定天然林保护修复效益评估技术规程，定期向社会发布天然林保护修复效益评估报告", .require⟩
theorem cases_06f6b2a2872b_37 : Cases norm_06f6b2a2872b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当组织林业、生态环境、水利、气象等部门及其有关机构依法做好天然林防火、林业有害生物、自然灾害监测预警工作，建立健全监测预警体系，加强灾害监测、预报和综合防治。 -/
def norm_06f6b2a2872b_38 : Norm := ⟨"县级以上人民政府", "组织林业、生态环境、水利、气象等部门及其有关机构依法做好天然林防火、林业有害生物、自然灾害监测预警工作，建立健全监测预警体系，加强灾害监测、预报和综合防治", .require⟩
theorem cases_06f6b2a2872b_38 : Cases norm_06f6b2a2872b_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当加大天然林防火基础设施建设投入，建立天然林防灭火应急救援协同机制，组织应急管理、林业、公安等部门按照职责分工，密切配合做好森林火灾的科学预防、扑救和处置工作。 -/
def norm_06f6b2a2872b_39 : Norm := ⟨"县级以上人民政府", "加大天然林防火基础设施建设投入，建立天然林防灭火应急救援协同机制，组织应急管理、林业、公安等部门按照职责分工，密切配合做好森林火灾的科学预防、扑救和处置工作", .require⟩
theorem cases_06f6b2a2872b_39 : Cases norm_06f6b2a2872b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当建立天然林生态效益补偿制度，实行公益林差异化补偿和补偿标准动态调整机制，加大天然林保护修复支持力度，完善转移支付政策，指导受益地区和天然林保护修复地区人民政府通过协商等方式进行生态效益补偿。 -/
def norm_06f6b2a2872b_45 : Norm := ⟨"省人民政府", "建立天然林生态效益补偿制度，实行公益林差异化补偿和补偿标准动态调整机制，加大天然林保护修复支持力度，完善转移支付政策，指导受益地区和天然林保护修复地区人民政府通过协商等方式进行生态效益补偿", .require⟩
theorem cases_06f6b2a2872b_45 : Cases norm_06f6b2a2872b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当制定优惠政策和扶持措施，鼓励、引导天然林保护修复地区调整和优化产业结构，加强林业职工和林农劳动技能培训，提高管护能力。 -/
def norm_06f6b2a2872b_46 : Norm := ⟨"县级以上人民政府", "制定优惠政策和扶持措施，鼓励、引导天然林保护修复地区调整和优化产业结构，加强林业职工和林农劳动技能培训，提高管护能力", .require⟩
theorem cases_06f6b2a2872b_46 : Cases norm_06f6b2a2872b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上林业行政主管部门应当建立健全天然林保护修复信息公开制度，通过政府网站、政务新媒体、公报、新闻发布会等方式依法公开天然林保护修复相关信息，完善公众参与程序，为公民、法人和其他组织参与天然林保护修复提供便利。 -/
def norm_06f6b2a2872b_48 : Norm := ⟨"县级以上林业行政主管部门", "建立健全天然林保护修复信息公开制度，通过政府网站、政务新媒体、公报、新闻发布会等方式依法公开天然林保护修复相关信息，完善公众参与程序，为公民、法人和其他组织参与天然林保护修复提供便利", .require⟩
theorem cases_06f6b2a2872b_48 : Cases norm_06f6b2a2872b_48 .aligned .opposed := obligation _ _

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
-/
/- 原文节选　第二十七条　见义勇为工作机构应当建立健全见义勇为人员信息采集存档制度，做好相关档案管理工作，指导并促进见义勇为人员的权益保障工作。 -/
def norm_4ca281ff9f8d_27 : Norm := ⟨"见义勇为工作机构", "建立健全见义勇为人员信息采集存档制度，做好相关档案管理工作，指导并促进见义勇为人员的权益保障工作", .require⟩
theorem cases_4ca281ff9f8d_27 : Cases norm_4ca281ff9f8d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将见义勇为奖励和保护资金纳入本级财政预算。 -/
def norm_4ca281ff9f8d_28 : Norm := ⟨"县级以上人民政府", "将见义勇为奖励和保护资金纳入本级财政预算", .require⟩
theorem cases_4ca281ff9f8d_28 : Cases norm_4ca281ff9f8d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府有关部门应当依据本条例的规定，结合工作职责，制定相应的奖励、抚恤优待和保障见义勇为人员的具体办法。 -/
def norm_4ca281ff9f8d_37 : Norm := ⟨"省人民政府有关部门", "依据本条例的规定，结合工作职责，制定相应的奖励、抚恤优待和保障见义勇为人员的具体办法", .require⟩
theorem cases_4ca281ff9f8d_37 : Cases norm_4ca281ff9f8d_37 .aligned .opposed := obligation _ _

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
-/
/- 原文节选　第五条　县级以上人民政府应当加强对安全生产工作的领导，将安全生产工作纳入国民经济和社会发展规划，组织制定和实施安全生产专项规划，加强安全生产基础设施建设和安全生产监管能力建设，将安全生产监督管理工作纳入政府和部门绩效考评指标体系，支持、督促有关部门履行安全生产监督管理职责。 -/
def norm_a97f9804cb12_5 : Norm := ⟨"县级以上人民政府", "加强对安全生产工作的领导，将安全生产工作纳入国民经济和社会发展规划，组织制定和实施安全生产专项规划，加强安全生产基础设施建设和安全生产监管能力建设，将安全生产监督管理工作纳入政府和部门绩效考评指标体系，支持、督促有关部门履行安全生产监督管理职责", .require⟩
theorem cases_a97f9804cb12_5 : Cases norm_a97f9804cb12_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立安全生产协调机制，负责研究部署、统筹协调本地区安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，及时协调、解决安全生产监督管理中的重大问题。 -/
def norm_a97f9804cb12_6 : Norm := ⟨"县级以上人民政府", "建立安全生产协调机制，负责研究部署、统筹协调本地区安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，及时协调、解决安全生产监督管理中的重大问题", .require⟩
theorem cases_a97f9804cb12_6 : Cases norm_a97f9804cb12_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当采取有效措施，鼓励和支持安全生产科学技术研究、专业技术技能人才培养，推广应用先进的安全生产技术、管理经验和科技成果，增强事故预防能力，提升本质安全水平。 -/
def norm_a97f9804cb12_9 : Norm := ⟨"县级以上人民政府及其有关部门", "采取有效措施，鼓励和支持安全生产科学技术研究、专业技术技能人才培养，推广应用先进的安全生产技术、管理经验和科技成果，增强事故预防能力，提升本质安全水平", .require⟩
theorem cases_a97f9804cb12_9 : Cases norm_a97f9804cb12_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产经营单位应当制定本单位安全生产规章制度，并负责组织实施。 -/
def norm_a97f9804cb12_12 : Norm := ⟨"生产经营单位", "制定本单位安全生产规章制度，并负责组织实施", .require⟩
theorem cases_a97f9804cb12_12 : Cases norm_a97f9804cb12_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位应当建立健全全员安全生产责任制，明确生产经营单位主要负责人、其他负责人、职能部门负责人、生产车间（区队）负责人、生产班组负责人、岗位从业人员等全体人员的安全生产责任范围和考核标准等内容，编制全员安全生产责任清单，并严格落实和考核。 -/
def norm_a97f9804cb12_13 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确生产经营单位主要负责人、其他负责人、职能部门负责人、生产车间（区队）负责人、生产班组负责人、岗位从业人员等全体人员的安全生产责任范围和考核标准等内容，编制全员安全生产责任清单，并严格落实和考核", .require⟩
theorem cases_a97f9804cb12_13 : Cases norm_a97f9804cb12_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生产经营单位应当具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人予以保证，并对由于安全生产所必需的资金投入不足导致的后果承担责任。 -/
def norm_a97f9804cb12_14 : Norm := ⟨"生产经营单位", "具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人予以保证，并对由于安全生产所必需的资金投入不足导致的后果承担责任", .require⟩
theorem cases_a97f9804cb12_14 : Cases norm_a97f9804cb12_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位应当对从业人员进行安全生产教育和培训，并做好记录考核。 -/
def norm_a97f9804cb12_17 : Norm := ⟨"生产经营单位", "对从业人员进行安全生产教育和培训，并做好记录考核", .require⟩
theorem cases_a97f9804cb12_17 : Cases norm_a97f9804cb12_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当建立健全安全风险分级管控制度，明确风险点排查、风险评价、风险等级评定的程序、方法和标准，编制风险分级管控清单，列明管控重点、管控机构、责任人员、监督管理、安全防护和应急处置等安全风险管控措施。 -/
def norm_a97f9804cb12_18 : Norm := ⟨"生产经营单位", "建立健全安全风险分级管控制度，明确风险点排查、风险评价、风险等级评定的程序、方法和标准，编制风险分级管控清单，列明管控重点、管控机构、责任人员、监督管理、安全防护和应急处置等安全风险管控措施", .require⟩
theorem cases_a97f9804cb12_18 : Cases norm_a97f9804cb12_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　煤矿企业应当加强煤矿安全基础设施建设，建立和完善灾害综合治理体系。 -/
def norm_a97f9804cb12_28 : Norm := ⟨"煤矿企业", "加强煤矿安全基础设施建设，建立和完善灾害综合治理体系", .require⟩
theorem cases_a97f9804cb12_28 : Cases norm_a97f9804cb12_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　生产经营单位应当加强安全生产标准化、信息化建设，结合本单位生产经营活动特点推动机械化、自动化、智能化改造，提高安全生产水平。 -/
def norm_a97f9804cb12_36 : Norm := ⟨"生产经营单位", "加强安全生产标准化、信息化建设，结合本单位生产经营活动特点推动机械化、自动化、智能化改造，提高安全生产水平", .require⟩
theorem cases_a97f9804cb12_36 : Cases norm_a97f9804cb12_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，并实行动态管理。 -/
def norm_a97f9804cb12_41 : Norm := ⟨"县级以上人民政府", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，并实行动态管理", .require⟩
theorem cases_a97f9804cb12_41 : Cases norm_a97f9804cb12_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当根据本行政区域内的安全生产状况，组织有关部门按照职责分工，对本行政区域内容易发生重大生产安全事故的生产经营单位进行严格检查。 -/
def norm_a97f9804cb12_42 : Norm := ⟨"县级以上人民政府", "根据本行政区域内的安全生产状况，组织有关部门按照职责分工，对本行政区域内容易发生重大生产安全事故的生产经营单位进行严格检查", .require⟩
theorem cases_a97f9804cb12_42 : Cases norm_a97f9804cb12_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及其有关部门应当加强安全生产信息化建设，完善安全生产信息基础设施，合理规划信息资源，建设相关信息系统，综合运用大数据、云计算等信息化手段，实现互联互通、信息共享。 -/
def norm_a97f9804cb12_43 : Norm := ⟨"县级以上人民政府及其有关部门", "加强安全生产信息化建设，完善安全生产信息基础设施，合理规划信息资源，建设相关信息系统，综合运用大数据、云计算等信息化手段，实现互联互通、信息共享", .require⟩
theorem cases_a97f9804cb12_43 : Cases norm_a97f9804cb12_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　负有安全生产监督管理职责的部门应当建立完善安全生产举报的接收、核查、处理、移送、回复等处置流程，及时处理举报并保护举报人的合法权益和个人信息。 -/
def norm_a97f9804cb12_49 : Norm := ⟨"负有安全生产监督管理职责的部门", "建立完善安全生产举报的接收、核查、处理、移送、回复等处置流程，及时处理举报并保护举报人的合法权益和个人信息", .require⟩
theorem cases_a97f9804cb12_49 : Cases norm_a97f9804cb12_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当加强生产安全事故应急能力建设，建立应急救援体系，健全应急救援工作机制，建立应急救援队伍，储备应急救援物资装备。 -/
def norm_a97f9804cb12_51 : Norm := ⟨"县级以上人民政府", "加强生产安全事故应急能力建设，建立应急救援体系，健全应急救援工作机制，建立应急救援队伍，储备应急救援物资装备", .require⟩
theorem cases_a97f9804cb12_51 : Cases norm_a97f9804cb12_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　生产经营单位应当制定本单位的应急预案演练计划，根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。 -/
def norm_a97f9804cb12_53 : Norm := ⟨"生产经营单位", "制定本单位的应急预案演练计划，根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练", .require⟩
theorem cases_a97f9804cb12_53 : Cases norm_a97f9804cb12_53 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　事故发生单位应当自接到事故调查报告批复之日起两个月内，将有关单位和人员的处理情况、事故防范和整改措施的落实情况，书面报送所在地县级以上应急管理部门和其他负有安全生产监督管理职责的有关部门。 -/
def norm_a97f9804cb12_60 : Norm := ⟨"事故发生单位", "自接到事故调查报告批复之日起两个月内，将有关单位和人员的处理情况、事故防范和整改措施的落实情况，书面报送所在地县级以上应急管理部门和其他负有安全生产监督管理职责的有关部门", .require⟩
theorem cases_a97f9804cb12_60 : Cases norm_a97f9804cb12_60 .aligned .opposed := obligation _ _

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
-/
/- 原文节选　第六条　县级以上人民政府应当依法维护宗教团体、宗教活动场所、宗教教职人员和信教公民的合法权益，听取宗教团体、宗教活动场所、宗教教职人员和信教公民的意见，协调宗教事务管理工作，引导宗教与社会主义社会相适应。 -/
def norm_c35710361adb_6 : Norm := ⟨"县级以上人民政府", "依法维护宗教团体、宗教活动场所、宗教教职人员和信教公民的合法权益，听取宗教团体、宗教活动场所、宗教教职人员和信教公民的意见，协调宗教事务管理工作，引导宗教与社会主义社会相适应", .require⟩
theorem cases_c35710361adb_6 : Cases norm_c35710361adb_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当协调处理位于风景名胜区、森林公园等游览区的宗教活动场所与有关方面的利益关系，在制定或者调整游览参观门票价格时，充分听取宗教事务行政管理部门、宗教活动场所的意见。 -/
def norm_c35710361adb_20 : Norm := ⟨"县级以上人民政府", "协调处理位于风景名胜区、森林公园等游览区的宗教活动场所与有关方面的利益关系，在制定或者调整游览参观门票价格时，充分听取宗教事务行政管理部门、宗教活动场所的意见", .require⟩
theorem cases_c35710361adb_20 : Cases norm_c35710361adb_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
