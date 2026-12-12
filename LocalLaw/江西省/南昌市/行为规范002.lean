import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
-/
/- 原文节选　第五条　市人民政府市场监督管理部门应当建立全市统一的电梯应急处置服务平台，组织协调电梯事故应急处置工作。 -/
def norm_0b990ed5de5e_5 : Norm := ⟨"市人民政府市场监督管理部门", "建立全市统一的电梯应急处置服务平台，组织协调电梯事故应急处置工作", .require⟩
theorem cases_0b990ed5de5e_5 : Cases norm_0b990ed5de5e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯相关行业协会应当加强行业自律，推进行业诚信建设，制定行业服务规范。 -/
def norm_0b990ed5de5e_7 : Norm := ⟨"电梯相关行业协会", "加强行业自律，推进行业诚信建设，制定行业服务规范", .require⟩
theorem cases_0b990ed5de5e_7 : Cases norm_0b990ed5de5e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　项目建设单位应当按照法律、法规和国家安全技术规范组织开展电梯机房、井道、底坑等土建工程施工。 -/
def norm_0b990ed5de5e_10 : Norm := ⟨"项目建设单位", "按照法律、法规和国家安全技术规范组织开展电梯机房、井道、底坑等土建工程施工", .require⟩
theorem cases_0b990ed5de5e_10 : Cases norm_0b990ed5de5e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　电梯制造单位应当保证电梯生产符合法律、法规和国家安全技术规范，对其制造电梯的安全性能负责。 -/
def norm_0b990ed5de5e_11 : Norm := ⟨"电梯制造单位", "保证电梯生产符合法律、法规和国家安全技术规范，对其制造电梯的安全性能负责", .require⟩
theorem cases_0b990ed5de5e_11 : Cases norm_0b990ed5de5e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　电梯使用管理人应当对电梯的使用安全负责。 -/
def norm_0b990ed5de5e_14 : Norm := ⟨"电梯使用管理人", "对电梯的使用安全负责", .require⟩
theorem cases_0b990ed5de5e_14 : Cases norm_0b990ed5de5e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　电梯使用管理人应当落实电梯维护保养、检验、检测、安全评估等电梯日常运行维护费用。 -/
def norm_0b990ed5de5e_17 : Norm := ⟨"电梯使用管理人", "落实电梯维护保养、检验、检测、安全评估等电梯日常运行维护费用", .require⟩
theorem cases_0b990ed5de5e_17 : Cases norm_0b990ed5de5e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公众聚集场所的电梯使用管理人以及新建住宅区的建设单位应当为电梯配备公共安全视频监控设施。 -/
def norm_0b990ed5de5e_19 : Norm := ⟨"公众聚集场所的电梯使用管理人以及新建住宅区的建设单位", "为电梯配备公共安全视频监控设施", .require⟩
theorem cases_0b990ed5de5e_19 : Cases norm_0b990ed5de5e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　电梯使用管理人应当书面委托电梯制造单位或者依法取得相应许可的安装、改造、修理单位进行电梯日常维护保养。 -/
def norm_0b990ed5de5e_24 : Norm := ⟨"电梯使用管理人", "书面委托电梯制造单位或者依法取得相应许可的安装、改造、修理单位进行电梯日常维护保养", .require⟩
theorem cases_0b990ed5de5e_24 : Cases norm_0b990ed5de5e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　电梯使用管理人应当按照国家有关规定对电梯进行自行检测。 -/
def norm_0b990ed5de5e_30 : Norm := ⟨"电梯使用管理人", "按照国家有关规定对电梯进行自行检测", .require⟩
theorem cases_0b990ed5de5e_30 : Cases norm_0b990ed5de5e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府市场监督管理部门和消防救援机构应当加强协作，建立信息共享、协同救援、会议协商、培训演练等联动机制，强化96369电梯应急救援平台和119平台的互联互通，推动电梯救援资源整合、效率提升。 -/
def norm_0b990ed5de5e_38 : Norm := ⟨"市人民政府市场监督管理部门和消防救援机构", "加强协作，建立信息共享、协同救援、会议协商、培训演练等联动机制，强化96369电梯应急救援平台和119平台的互联互通，推动电梯救援资源整合、效率提升", .require⟩
theorem cases_0b990ed5de5e_38 : Cases norm_0b990ed5de5e_38 .aligned .opposed := obligation _ _

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
-/
/- 原文节选　第十条　公安机关应当严格审查焰火晚会或者其他大型焰火燃放活动燃放作业单位资质、作业人员资格，监督、检查、指导主办单位做好安全保卫、消防救援和警戒工作。 -/
def norm_615cfa1435e9_10 : Norm := ⟨"公安机关", "严格审查焰火晚会或者其他大型焰火燃放活动燃放作业单位资质、作业人员资格，监督、检查、指导主办单位做好安全保卫、消防救援和警戒工作", .require⟩
theorem cases_615cfa1435e9_10 : Cases norm_615cfa1435e9_10 .aligned .opposed := obligation _ _

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
-/
/- 原文节选　第七条　粉煤灰排放单位应当按照粉煤灰综合利用规划和计划建立粉煤灰综合利用目标责任制，开展粉煤灰综合利用工作。 -/
def norm_9c8449e245f8_7 : Norm := ⟨"粉煤灰排放单位", "按照粉煤灰综合利用规划和计划建立粉煤灰综合利用目标责任制，开展粉煤灰综合利用工作", .require⟩
theorem cases_9c8449e245f8_7 : Cases norm_9c8449e245f8_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　粉煤灰综合利用管理机构应当根据粉煤灰排放、贮存和综合利用情况，统筹安排供灰量和取灰点。 -/
def norm_9c8449e245f8_19 : Norm := ⟨"粉煤灰综合利用管理机构", "根据粉煤灰排放、贮存和综合利用情况，统筹安排供灰量和取灰点", .require⟩
theorem cases_9c8449e245f8_19 : Cases norm_9c8449e245f8_19 .aligned .opposed := obligation _ _

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
-/
/- 原文节选　第七条　市教育行政部门应当组织和加强职业教育科学研究，促进职业教育健康发展。 -/
def norm_d4e08f31507b_7 : Norm := ⟨"市教育行政部门", "组织和加强职业教育科学研究，促进职业教育健康发展", .require⟩
theorem cases_d4e08f31507b_7 : Cases norm_d4e08f31507b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　职业学校和职业培训机构应当根据经济社会发展和劳动力市场需求设置专业，建立以提高学生职业能力为目标的课程体系。 -/
def norm_d4e08f31507b_27 : Norm := ⟨"职业学校和职业培训机构", "根据经济社会发展和劳动力市场需求设置专业，建立以提高学生职业能力为目标的课程体系", .require⟩
theorem cases_d4e08f31507b_27 : Cases norm_d4e08f31507b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　劳动行政部门和其他有关行政部门应当建立和完善劳动力需求信息数据库，为职业学校和职业培训机构合理设置专业及课程提供服务。 -/
def norm_d4e08f31507b_28 : Norm := ⟨"劳动行政部门和其他有关行政部门", "建立和完善劳动力需求信息数据库，为职业学校和职业培训机构合理设置专业及课程提供服务", .require⟩
theorem cases_d4e08f31507b_28 : Cases norm_d4e08f31507b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　职业学校应当根据不同专业、不同教育培训项目和学生的实际需要，建立弹性学习制度，推行学分制，允许职业学校学生半工半读、工学交替、分阶段完成学业，具体办法由市教育行政部门制定。 -/
def norm_d4e08f31507b_29 : Norm := ⟨"职业学校", "根据不同专业、不同教育培训项目和学生的实际需要，建立弹性学习制度，推行学分制，允许职业学校学生半工半读、工学交替、分阶段完成学业，具体办法由市教育行政部门制定", .require⟩
theorem cases_d4e08f31507b_29 : Cases norm_d4e08f31507b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　职业学校和职业培训机构应当按照国家有关规定和专业教学要求组织学生实训和上岗实习，并配合用人单位做好实习学生管理工作。 -/
def norm_d4e08f31507b_30 : Norm := ⟨"职业学校和职业培训机构", "按照国家有关规定和专业教学要求组织学生实训和上岗实习，并配合用人单位做好实习学生管理工作", .require⟩
theorem cases_d4e08f31507b_30 : Cases norm_d4e08f31507b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　用人单位应当根据本单位的实际，有计划地对本单位的职工和准备录用的人员实施职业教育。 -/
def norm_d4e08f31507b_32 : Norm := ⟨"用人单位", "根据本单位的实际，有计划地对本单位的职工和准备录用的人员实施职业教育", .require⟩
theorem cases_d4e08f31507b_32 : Cases norm_d4e08f31507b_32 .aligned .opposed := obligation _ _

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通工作的领导，建立轨道交通综合协调机制，协调解决轨道交通规划、建设、运营中的重大问题。 -/
def norm_28c96519ed73_4 : Norm := ⟨"市人民政府", "加强对轨道交通工作的领导，建立轨道交通综合协调机制，协调解决轨道交通规划、建设、运营中的重大问题", .require⟩
theorem cases_28c96519ed73_4 : Cases norm_28c96519ed73_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市规划部门应当会同建设、交通运输、国土资源等部门和轨道交通经营单位编制轨道交通线网规划、轨道交通用地控制规划等轨道交通规划。 -/
def norm_28c96519ed73_9 : Norm := ⟨"市规划部门", "会同建设、交通运输、国土资源等部门和轨道交通经营单位编制轨道交通线网规划、轨道交通用地控制规划等轨道交通规划", .require⟩
theorem cases_28c96519ed73_9 : Cases norm_28c96519ed73_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　轨道交通经营单位应当根据轨道交通规划组织编制轨道交通建设规划，并按照规定的审批程序报批。 -/
def norm_28c96519ed73_12 : Norm := ⟨"轨道交通经营单位", "根据轨道交通规划组织编制轨道交通建设规划，并按照规定的审批程序报批", .require⟩
theorem cases_28c96519ed73_12 : Cases norm_28c96519ed73_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市规划部门应当会同国土资源、发展改革等部门根据本市轨道交通规划和建设规划，划定轨道交通规划控制区的范围，并报市人民政府批准。 -/
def norm_28c96519ed73_13 : Norm := ⟨"市规划部门", "会同国土资源、发展改革等部门根据本市轨道交通规划和建设规划，划定轨道交通规划控制区的范围，并报市人民政府批准", .require⟩
theorem cases_28c96519ed73_13 : Cases norm_28c96519ed73_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　轨道交通经营单位应当及时收集、整理轨道交通建设工程档案，在工程竣工验收合格后及时向市档案管理机构移交。 -/
def norm_28c96519ed73_24 : Norm := ⟨"轨道交通经营单位", "及时收集、整理轨道交通建设工程档案，在工程竣工验收合格后及时向市档案管理机构移交", .require⟩
theorem cases_28c96519ed73_24 : Cases norm_28c96519ed73_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市交通运输主管部门应当制定轨道交通服务规范和乘客守则，并向社会公布。 -/
def norm_28c96519ed73_25 : Norm := ⟨"市交通运输主管部门", "制定轨道交通服务规范和乘客守则，并向社会公布", .require⟩
theorem cases_28c96519ed73_25 : Cases norm_28c96519ed73_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　轨道交通经营单位应当根据国家有关标准，在车站周边、车站出入口以及车站内设置轨道交通导向标志、安全标志等运营服务标志，并做好运营服务标志的日常管理和维护工作，保持标志齐全、易识别。 -/
def norm_28c96519ed73_28 : Norm := ⟨"轨道交通经营单位", "根据国家有关标准，在车站周边、车站出入口以及车站内设置轨道交通导向标志、安全标志等运营服务标志，并做好运营服务标志的日常管理和维护工作，保持标志齐全、易识别", .require⟩
theorem cases_28c96519ed73_28 : Cases norm_28c96519ed73_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　轨道交通经营单位的工作人员应当具备与其岗位相适应的专业知识和技能。 -/
def norm_28c96519ed73_29 : Norm := ⟨"轨道交通经营单位的工作人员", "具备与其岗位相适应的专业知识和技能", .require⟩
theorem cases_28c96519ed73_29 : Cases norm_28c96519ed73_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　轨道交通经营单位应当根据运营要求、客流量变化等情况编制和调整运营计划，并报市交通运输主管部门备案。 -/
def norm_28c96519ed73_30 : Norm := ⟨"轨道交通经营单位", "根据运营要求、客流量变化等情况编制和调整运营计划，并报市交通运输主管部门备案", .require⟩
theorem cases_28c96519ed73_30 : Cases norm_28c96519ed73_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　轨道交通经营单位应当配备安全检查设施，对进入车站乘客携带的物品进行安全检查，对拒绝接受安全检查或者携带危害轨道交通安全的物品的乘客，有权阻止其进站或者责令其出站。 -/
def norm_28c96519ed73_35 : Norm := ⟨"轨道交通经营单位", "配备安全检查设施，对进入车站乘客携带的物品进行安全检查，对拒绝接受安全检查或者携带危害轨道交通安全的物品的乘客，有权阻止其进站或者责令其出站", .require⟩
theorem cases_28c96519ed73_35 : Cases norm_28c96519ed73_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　轨道交通经营单位应当设置消防、防爆、防毒、报警、救援、疏散照明、逃生、视频监控等器材和设施设备，并定期检查、维护、更新，保持其完好、有效。 -/
def norm_28c96519ed73_40 : Norm := ⟨"轨道交通经营单位", "设置消防、防爆、防毒、报警、救援、疏散照明、逃生、视频监控等器材和设施设备，并定期检查、维护、更新，保持其完好、有效", .require⟩
theorem cases_28c96519ed73_40 : Cases norm_28c96519ed73_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　轨道交通经营单位应当开展日常安全隐患排查，并定期对轨道交通设施进行安全检查。 -/
def norm_28c96519ed73_46 : Norm := ⟨"轨道交通经营单位", "开展日常安全隐患排查，并定期对轨道交通设施进行安全检查", .require⟩
theorem cases_28c96519ed73_46 : Cases norm_28c96519ed73_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市交通运输主管部门应当会同建设、公安等部门按照有关法律、法规以及本市突发事件总体应急预案的规定，组织编制本市轨道交通突发事件应急预案，报市人民政府批准后实施。 -/
def norm_28c96519ed73_47 : Norm := ⟨"市交通运输主管部门", "会同建设、公安等部门按照有关法律、法规以及本市突发事件总体应急预案的规定，组织编制本市轨道交通突发事件应急预案，报市人民政府批准后实施", .require⟩
theorem cases_28c96519ed73_47 : Cases norm_28c96519ed73_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　轨道交通经营单位应当建立应急救援组织，配备专门的应急抢险车辆等必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转。 -/
def norm_28c96519ed73_48 : Norm := ⟨"轨道交通经营单位", "建立应急救援组织，配备专门的应急抢险车辆等必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转", .require⟩
theorem cases_28c96519ed73_48 : Cases norm_28c96519ed73_48 .aligned .opposed := obligation _ _

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
-/
/- 原文节选　第五条　市城市管理主管部门应当会同市城乡规划主管部门，根据城市总体规划、城市防洪规划组织编制保护区和控制区的详细规划，报市人民政府批准。 -/
def norm_69694ad9599f_5 : Norm := ⟨"市城市管理主管部门", "会同市城乡规划主管部门，根据城市总体规划、城市防洪规划组织编制保护区和控制区的详细规划，报市人民政府批准", .require⟩
theorem cases_69694ad9599f_5 : Cases norm_69694ad9599f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市城市管理主管部门应当设置保护区和控制区的界标，并在明显的位置设置青山湖保护范围示意图。 -/
def norm_69694ad9599f_6 : Norm := ⟨"市城市管理主管部门", "设置保护区和控制区的界标，并在明显的位置设置青山湖保护范围示意图", .require⟩
theorem cases_69694ad9599f_6 : Cases norm_69694ad9599f_6 .aligned .opposed := obligation _ _

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
-/
/- 原文节选　第十七条　生态环境主管部门应当会同水行政、自然资源和规划、交通运输等有关部门，按照国家和省有关技术规范和标准，拟定饮用水水源保护区、准保护区划定方案。 -/
def norm_acf80030145a_17 : Norm := ⟨"生态环境主管部门", "会同水行政、自然资源和规划、交通运输等有关部门，按照国家和省有关技术规范和标准，拟定饮用水水源保护区、准保护区划定方案", .require⟩
theorem cases_acf80030145a_17 : Cases norm_acf80030145a_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府生态环境主管部门应当提出饮用水水源保护区、准保护区规范化建设方案，指导有关单位落实规范化建设要求，并对规范化建设情况定期开展监督检查。 -/
def norm_acf80030145a_30 : Norm := ⟨"市人民政府生态环境主管部门", "提出饮用水水源保护区、准保护区规范化建设方案，指导有关单位落实规范化建设要求，并对规范化建设情况定期开展监督检查", .require⟩
theorem cases_acf80030145a_30 : Cases norm_acf80030145a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　饮用水供水单位应当对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准。 -/
def norm_acf80030145a_33 : Norm := ⟨"饮用水供水单位", "对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准", .require⟩
theorem cases_acf80030145a_33 : Cases norm_acf80030145a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生态环境主管部门应当合理布设饮用水水源监测设施设备，做好饮用水水源水质监测和跨行政区域断面水质监测，至少每季度向社会公开一次饮用水水源水质状况。 -/
def norm_acf80030145a_34 : Norm := ⟨"生态环境主管部门", "合理布设饮用水水源监测设施设备，做好饮用水水源水质监测和跨行政区域断面水质监测，至少每季度向社会公开一次饮用水水源水质状况", .require⟩
theorem cases_acf80030145a_34 : Cases norm_acf80030145a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当建立健全饮用水水源保护区巡查制度。 -/
def norm_acf80030145a_36 : Norm := ⟨"各级人民政府", "建立健全饮用水水源保护区巡查制度", .require⟩
theorem cases_acf80030145a_36 : Cases norm_acf80030145a_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
