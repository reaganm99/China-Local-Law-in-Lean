import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
-/
/- 原文节选　第三条　有血防任务的地区（以下简称血防区）县级以上人民政府应当加强对血防工作的领导，将血防工作纳入国民经济和社会发展规划。 -/
def norm_aa4bd11ffd86_3 : Norm := ⟨"有血防任务的地区（以下简称血防区）县级以上人民政府", "加强对血防工作的领导，将血防工作纳入国民经济和社会发展规划", .require⟩
theorem cases_aa4bd11ffd86_3 : Cases norm_aa4bd11ffd86_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　血防区县级以上人民政府应当制定血防规划并组织实施。 -/
def norm_aa4bd11ffd86_10 : Norm := ⟨"血防区县级以上人民政府", "制定血防规划并组织实施", .require⟩
theorem cases_aa4bd11ffd86_10 : Cases norm_aa4bd11ffd86_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　血防区县级以上人民政府应当制定血吸虫病应急预案。 -/
def norm_aa4bd11ffd86_12 : Norm := ⟨"血防区县级以上人民政府", "制定血吸虫病应急预案", .require⟩
theorem cases_aa4bd11ffd86_12 : Cases norm_aa4bd11ffd86_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　血防区县级人民政府应当制定本行政区域的血吸虫病联防联控方案，组织乡镇人民政府、街道办事处同步实施。 -/
def norm_aa4bd11ffd86_14 : Norm := ⟨"血防区县级人民政府", "制定本行政区域的血吸虫病联防联控方案，组织乡镇人民政府、街道办事处同步实施", .require⟩
theorem cases_aa4bd11ffd86_14 : Cases norm_aa4bd11ffd86_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　鄱阳湖生态经济区的血防区各级人民政府应当结合鄱阳湖生态经济区建设，开展血吸虫病综合防治工作并结合血防工作特点，积极引进和推广符合国家和本省产业政策的建设项目，不断改善生态环境和提高居民生活质量。 -/
def norm_aa4bd11ffd86_15 : Norm := ⟨"鄱阳湖生态经济区的血防区各级人民政府", "结合鄱阳湖生态经济区建设，开展血吸虫病综合防治工作并结合血防工作特点，积极引进和推广符合国家和本省产业政策的建设项目，不断改善生态环境和提高居民生活质量", .require⟩
theorem cases_aa4bd11ffd86_15 : Cases norm_aa4bd11ffd86_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　血防区县级以上人民政府应当在有钉螺地带的渔民、船民集中的码头和集散地，按照无害化要求和血防技术规范修建公共厕所。 -/
def norm_aa4bd11ffd86_17 : Norm := ⟨"血防区县级以上人民政府", "在有钉螺地带的渔民、船民集中的码头和集散地，按照无害化要求和血防技术规范修建公共厕所", .require⟩
theorem cases_aa4bd11ffd86_17 : Cases norm_aa4bd11ffd86_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　血防区各级人民政府应当采取各种防范措施，加强生活用水管理。 -/
def norm_aa4bd11ffd86_19 : Norm := ⟨"血防区各级人民政府", "采取各种防范措施，加强生活用水管理", .require⟩
theorem cases_aa4bd11ffd86_19 : Cases norm_aa4bd11ffd86_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　封洲禁牧所在地县级人民政府应当积极探索草洲利用模式，发展绿色经济，引导和扶持当地农民产业转移，增加农民收入。 -/
def norm_aa4bd11ffd86_22 : Norm := ⟨"封洲禁牧所在地县级人民政府", "积极探索草洲利用模式，发展绿色经济，引导和扶持当地农民产业转移，增加农民收入", .require⟩
theorem cases_aa4bd11ffd86_22 : Cases norm_aa4bd11ffd86_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　血防区县级以上人民政府应当加大血防科研投入，组织有关部门和高等院校、科研机构开展血防应用技术研究，引进、推广血防新技术，提高血防技术水平。 -/
def norm_aa4bd11ffd86_25 : Norm := ⟨"血防区县级以上人民政府", "加大血防科研投入，组织有关部门和高等院校、科研机构开展血防应用技术研究，引进、推广血防新技术，提高血防技术水平", .require⟩
theorem cases_aa4bd11ffd86_25 : Cases norm_aa4bd11ffd86_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　血防区县级以上人民政府应当根据血防规划，安排血防经费和基本建设投资，纳入本级财政预算。 -/
def norm_aa4bd11ffd86_26 : Norm := ⟨"血防区县级以上人民政府", "根据血防规划，安排血防经费和基本建设投资，纳入本级财政预算", .require⟩
theorem cases_aa4bd11ffd86_26 : Cases norm_aa4bd11ffd86_26 .aligned .opposed := obligation _ _

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
-/
/- 原文节选　第四条　县级以上人民政府应当加强对行政执法监督工作的组织领导，研究部署行政执法监督工作，强化行政执法监督机制建设，协调解决行政执法监督工作中的重大问题，支持和保障行政执法监督机构切实履行职责。 -/
def norm_a6f93a69e05a_4 : Norm := ⟨"县级以上人民政府", "加强对行政执法监督工作的组织领导，研究部署行政执法监督工作，强化行政执法监督机制建设，协调解决行政执法监督工作中的重大问题，支持和保障行政执法监督机构切实履行职责", .require⟩
theorem cases_a6f93a69e05a_4 : Cases norm_a6f93a69e05a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行政执法监督机构应当加强对行政执法机关落实行政执法事项清单管理制度情况的监督。 -/
def norm_a6f93a69e05a_12 : Norm := ⟨"行政执法监督机构", "加强对行政执法机关落实行政执法事项清单管理制度情况的监督", .require⟩
theorem cases_a6f93a69e05a_12 : Cases norm_a6f93a69e05a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当加强行政执法监督结果运用，并将行政执法监督结果作为评价行政执法机关法治政府建设成效的重要内容和主要负责人履行推进法治建设第一责任人职责的重要依据。 -/
def norm_a6f93a69e05a_29 : Norm := ⟨"各级人民政府", "加强行政执法监督结果运用，并将行政执法监督结果作为评价行政执法机关法治政府建设成效的重要内容和主要负责人履行推进法治建设第一责任人职责的重要依据", .require⟩
theorem cases_a6f93a69e05a_29 : Cases norm_a6f93a69e05a_29 .aligned .opposed := obligation _ _

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
-/
/- 原文节选　第二十四条　各级市场监督管理部门应当依法对进行贸易结算、安全防护、医疗卫生、环境监测等方面的计量活动和计量器具产品质量进行重点监督。 -/
def norm_43fb2cfbb66b_24 : Norm := ⟨"各级市场监督管理部门", "依法对进行贸易结算、安全防护、医疗卫生、环境监测等方面的计量活动和计量器具产品质量进行重点监督", .require⟩
theorem cases_43fb2cfbb66b_24 : Cases norm_43fb2cfbb66b_24 .aligned .opposed := obligation _ _

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
-/
/- 原文节选　第四条　县级以上人民政府应当加强对财政监督工作的领导，建立健全财政监督工作协调机制，支持财政主管部门依法履行财政监督职责。 -/
def norm_423aa4a7cf33_4 : Norm := ⟨"县级以上人民政府", "加强对财政监督工作的领导，建立健全财政监督工作协调机制，支持财政主管部门依法履行财政监督职责", .require⟩
theorem cases_423aa4a7cf33_4 : Cases norm_423aa4a7cf33_4 .aligned .opposed := obligation _ _

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
-/
/- 原文节选　第五条　县级以上人民政府应当制定资源综合利用中长期规划和年度计划，将资源综合利用纳入国民经济和社会发展计划。 -/
def norm_2df9c29578e6_5 : Norm := ⟨"县级以上人民政府", "制定资源综合利用中长期规划和年度计划，将资源综合利用纳入国民经济和社会发展计划", .require⟩
theorem cases_2df9c29578e6_5 : Cases norm_2df9c29578e6_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　排放废物单位和利用废物单位应当积极开发和采用资源综合利用新技术、新工艺、新设备，提高资源综合利用水平。 -/
def norm_2df9c29578e6_8 : Norm := ⟨"排放废物单位和利用废物单位", "积极开发和采用资源综合利用新技术、新工艺、新设备，提高资源综合利用水平", .require⟩
theorem cases_2df9c29578e6_8 : Cases norm_2df9c29578e6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业应当采用先进技术、设备回收和利用生产中产生的放散煤气、中低温烟气、尾气以及锅炉的余热、余压等。 -/
def norm_2df9c29578e6_10 : Norm := ⟨"企业", "采用先进技术、设备回收和利用生产中产生的放散煤气、中低温烟气、尾气以及锅炉的余热、余压等", .require⟩
theorem cases_2df9c29578e6_10 : Cases norm_2df9c29578e6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　报废汽车等机动车辆回收拆解企业必须先取得省资源综合利用主管部门颁发的认定证书，再依法办理其他相关手续，方可从事回收拆解业务。 -/
def norm_2df9c29578e6_15 : Norm := ⟨"报废汽车等机动车辆回收拆解企业", "先取得省资源综合利用主管部门颁发的认定证书，再依法办理其他相关手续，方可从事回收拆解业务", .require⟩
theorem cases_2df9c29578e6_15 : Cases norm_2df9c29578e6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府资源综合利用主管部门应当会同有关部门，根据国家规定制定鼓励、扶持资源综合利用的具体办法。 -/
def norm_2df9c29578e6_16 : Norm := ⟨"县级以上人民政府资源综合利用主管部门", "会同有关部门，根据国家规定制定鼓励、扶持资源综合利用的具体办法", .require⟩
theorem cases_2df9c29578e6_16 : Cases norm_2df9c29578e6_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　资源综合利用企业应当严格按照国家标准、行业标准或者地方标准组织生产。 -/
def norm_2df9c29578e6_29 : Norm := ⟨"资源综合利用企业", "严格按照国家标准、行业标准或者地方标准组织生产", .require⟩
theorem cases_2df9c29578e6_29 : Cases norm_2df9c29578e6_29 .aligned .opposed := obligation _ _

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
-/
/- 原文节选　第八条　灌区所在地的各级人民政府应当加强对本辖区内灌区管理工作的领导，将本辖区内灌区各级渠道纳入河长制管理。 -/
def norm_8b6d3b098901_8 : Norm := ⟨"灌区所在地的各级人民政府", "加强对本辖区内灌区管理工作的领导，将本辖区内灌区各级渠道纳入河长制管理", .require⟩
theorem cases_8b6d3b098901_8 : Cases norm_8b6d3b098901_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　灌区水利工程管理机构应当加强对水利工程的管理与维护。 -/
def norm_8b6d3b098901_16 : Norm := ⟨"灌区水利工程管理机构", "加强对水利工程的管理与维护", .require⟩
theorem cases_8b6d3b098901_16 : Cases norm_8b6d3b098901_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省管理局应当按照供水、防汛、航运要求编制年度供水计划。 -/
def norm_8b6d3b098901_20 : Norm := ⟨"省管理局", "按照供水、防汛、航运要求编制年度供水计划", .require⟩
theorem cases_8b6d3b098901_20 : Cases norm_8b6d3b098901_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得拦截和抢占水源，扰乱正常供水秩序。 -/
def norm_8b6d3b098901_26 : Norm := ⟨"任何单位和个人", "拦截和抢占水源，扰乱正常供水秩序", .forbid⟩
theorem cases_8b6d3b098901_26 : Cases norm_8b6d3b098901_26 .opposed .aligned := prohibition _ _

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
-/
/- 原文节选　第四条　县级以上人民政府应当根据国民经济和社会发展的需要，组织编制道路运输发展规划。 -/
def norm_27675f8628bd_4 : Norm := ⟨"县级以上人民政府", "根据国民经济和社会发展的需要，组织编制道路运输发展规划", .require⟩
theorem cases_27675f8628bd_4 : Cases norm_27675f8628bd_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立道路应急运输保障机制。 -/
def norm_27675f8628bd_6 : Norm := ⟨"县级以上人民政府", "建立道路应急运输保障机制", .require⟩
theorem cases_27675f8628bd_6 : Cases norm_27675f8628bd_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　道路运输行业协会应当建立健全行业自律机制，推动行业诚信建设，规范和指导会员经营行为，提升会员职业道德水平和服务质量，保护行业和会员的合法权益，促进道路运输业健康发展。 -/
def norm_27675f8628bd_7 : Norm := ⟨"道路运输行业协会", "建立健全行业自律机制，推动行业诚信建设，规范和指导会员经营行为，提升会员职业道德水平和服务质量，保护行业和会员的合法权益，促进道路运输业健康发展", .require⟩
theorem cases_27675f8628bd_7 : Cases norm_27675f8628bd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当采取措施提高乡镇和行政村的通班车率,满足农村居民的生产和生活基本需求。 -/
def norm_27675f8628bd_12 : Norm := ⟨"各级人民政府", "采取措施提高乡镇和行政村的通班车率,满足农村居民的生产和生活基本需求", .require⟩
theorem cases_27675f8628bd_12 : Cases norm_27675f8628bd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当优先发展城市公共交通。 -/
def norm_27675f8628bd_16 : Norm := ⟨"县级以上人民政府", "优先发展城市公共交通", .require⟩
theorem cases_27675f8628bd_16 : Cases norm_27675f8628bd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市公共汽（电）车客运经营者应当依照有关法律、法规的规定，承担社会福利和完成政府指令性任务。 -/
def norm_27675f8628bd_24 : Norm := ⟨"城市公共汽（电）车客运经营者", "依照有关法律、法规的规定，承担社会福利和完成政府指令性任务", .require⟩
theorem cases_27675f8628bd_24 : Cases norm_27675f8628bd_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得向未取得合法资质的车辆、驾驶员提供信息对接开展网约车客运经营服务。 -/
def norm_27675f8628bd_32 : Norm := ⟨"任何单位和个人", "向未取得合法资质的车辆、驾驶员提供信息对接开展网约车客运经营服务", .forbid⟩
theorem cases_27675f8628bd_32 : Cases norm_27675f8628bd_32 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　客运站经营者应当公布进站客车的班线类别、客车类型等级、运输线路、起讫停靠站点、班次、发车时间、票价等信息，调度车辆进站发车，疏导旅客，维持秩序。 -/
def norm_27675f8628bd_43 : Norm := ⟨"客运站经营者", "公布进站客车的班线类别、客车类型等级、运输线路、起讫停靠站点、班次、发车时间、票价等信息，调度车辆进站发车，疏导旅客，维持秩序", .require⟩
theorem cases_27675f8628bd_43 : Cases norm_27675f8628bd_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　机动车驾驶员培训机构应当聘用与其培训业务相适应的教练员，并将教练员信息报送当地县级道路运输管理机构。 -/
def norm_27675f8628bd_47 : Norm := ⟨"机动车驾驶员培训机构", "聘用与其培训业务相适应的教练员，并将教练员信息报送当地县级道路运输管理机构", .require⟩
theorem cases_27675f8628bd_47 : Cases norm_27675f8628bd_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级道路运输管理机构应当对机动车驾驶员培训机构上传的培训记录进行核查。 -/
def norm_27675f8628bd_48 : Norm := ⟨"县级道路运输管理机构", "对机动车驾驶员培训机构上传的培训记录进行核查", .require⟩
theorem cases_27675f8628bd_48 : Cases norm_27675f8628bd_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　道路运输经营者应当落实道路运输车辆动态监控主体责任，建立健全动态监控管理相关制度，加强对车辆运行的安全管理。 -/
def norm_27675f8628bd_55 : Norm := ⟨"道路运输经营者", "落实道路运输车辆动态监控主体责任，建立健全动态监控管理相关制度，加强对车辆运行的安全管理", .require⟩
theorem cases_27675f8628bd_55 : Cases norm_27675f8628bd_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　道路运输经营者应当采取安全监控、运营调度等措施防止驾驶员疲劳驾驶。 -/
def norm_27675f8628bd_56 : Norm := ⟨"道路运输经营者", "采取安全监控、运营调度等措施防止驾驶员疲劳驾驶", .require⟩
theorem cases_27675f8628bd_56 : Cases norm_27675f8628bd_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　客运经营者应当按照国家和省标准，为车辆配备安全设施设备，并保证齐全有效。 -/
def norm_27675f8628bd_58 : Norm := ⟨"客运经营者", "按照国家和省标准，为车辆配备安全设施设备，并保证齐全有效", .require⟩
theorem cases_27675f8628bd_58 : Cases norm_27675f8628bd_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上道路运输管理机构应当建立健全监督检查制度，采取随机抽查、定期巡查、重点检查相结合的方式，严格按照法定权限和程序对道路运输经营、道路运输相关业务活动进行监督检查，并推行执法全过程记录。 -/
def norm_27675f8628bd_60 : Norm := ⟨"县级以上道路运输管理机构", "建立健全监督检查制度，采取随机抽查、定期巡查、重点检查相结合的方式，严格按照法定权限和程序对道路运输经营、道路运输相关业务活动进行监督检查，并推行执法全过程记录", .require⟩
theorem cases_27675f8628bd_60 : Cases norm_27675f8628bd_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上道路运输管理机构应当重点在道路运输及相关业务经营场所、客货集散地和省人民政府批准设立的检查站进行监督检查。 -/
def norm_27675f8628bd_61 : Norm := ⟨"县级以上道路运输管理机构", "重点在道路运输及相关业务经营场所、客货集散地和省人民政府批准设立的检查站进行监督检查", .require⟩
theorem cases_27675f8628bd_61 : Cases norm_27675f8628bd_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上道路运输管理机构应当加强道路运输信息化服务与管理，依托互联网、云计算等科学技术，向社会发布道路运输公共服务信息。 -/
def norm_27675f8628bd_63 : Norm := ⟨"县级以上道路运输管理机构", "加强道路运输信息化服务与管理，依托互联网、云计算等科学技术，向社会发布道路运输公共服务信息", .require⟩
theorem cases_27675f8628bd_63 : Cases norm_27675f8628bd_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上道路运输管理机构应当建立健全道路运输服务行业信用管理体系，对道路运输及相关业务经营者、取得资格的从业人员按照国家和省有关规定进行信用评价，纳入公共信用信息平台，定期向社会公布信用评价结果。 -/
def norm_27675f8628bd_64 : Norm := ⟨"县级以上道路运输管理机构", "建立健全道路运输服务行业信用管理体系，对道路运输及相关业务经营者、取得资格的从业人员按照国家和省有关规定进行信用评价，纳入公共信用信息平台，定期向社会公布信用评价结果", .require⟩
theorem cases_27675f8628bd_64 : Cases norm_27675f8628bd_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　县级以上道路运输管理机构应当依法对道路运输车辆技术等级评定情况、车辆结构及尺寸变动情况和违章记录等进行年度审验。 -/
def norm_27675f8628bd_66 : Norm := ⟨"县级以上道路运输管理机构", "依法对道路运输车辆技术等级评定情况、车辆结构及尺寸变动情况和违章记录等进行年度审验", .require⟩
theorem cases_27675f8628bd_66 : Cases norm_27675f8628bd_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　县级以上道路运输管理机构应当建立道路运输投诉举报制度，公开投诉举报电话号码、通信地址或者电子邮件信箱。 -/
def norm_27675f8628bd_69 : Norm := ⟨"县级以上道路运输管理机构", "建立道路运输投诉举报制度，公开投诉举报电话号码、通信地址或者电子邮件信箱", .require⟩
theorem cases_27675f8628bd_69 : Cases norm_27675f8628bd_69 .aligned .opposed := obligation _ _

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
-/
/- 原文节选　第六条　县级以上人民政府应当加强对遗体捐献工作的领导，统筹安排遗体捐献工作经费。 -/
def norm_81daaf1c6ef2_6 : Norm := ⟨"县级以上人民政府", "加强对遗体捐献工作的领导，统筹安排遗体捐献工作经费", .require⟩
theorem cases_81daaf1c6ef2_6 : Cases norm_81daaf1c6ef2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗机构应当支持捐献工作，及时向红十字会提供有关捐献意愿的信息。 -/
def norm_81daaf1c6ef2_14 : Norm := ⟨"医疗机构", "支持捐献工作，及时向红十字会提供有关捐献意愿的信息", .require⟩
theorem cases_81daaf1c6ef2_14 : Cases norm_81daaf1c6ef2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　遗体接受单位应当在接到法定的捐献人死亡证明和红十字会的遗体捐献执行通知后，方可接受遗体。 -/
def norm_81daaf1c6ef2_17 : Norm := ⟨"遗体接受单位", "在接到法定的捐献人死亡证明和红十字会的遗体捐献执行通知后，方可接受遗体", .require⟩
theorem cases_81daaf1c6ef2_17 : Cases norm_81daaf1c6ef2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府卫生主管部门应当制定遗体捐献管理制度，规范相关技术操作。 -/
def norm_81daaf1c6ef2_21 : Norm := ⟨"省人民政府卫生主管部门", "制定遗体捐献管理制度，规范相关技术操作", .require⟩
theorem cases_81daaf1c6ef2_21 : Cases norm_81daaf1c6ef2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　遗体接受单位应当建立真实、完整的遗体利用档案，并报省人民政府卫生主管部门备案。 -/
def norm_81daaf1c6ef2_25 : Norm := ⟨"遗体接受单位", "建立真实、完整的遗体利用档案，并报省人民政府卫生主管部门备案", .require⟩
theorem cases_81daaf1c6ef2_25 : Cases norm_81daaf1c6ef2_25 .aligned .opposed := obligation _ _

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
-/
/- 原文节选　第十条　各级人民政府应当支持村民委员会在农村逐步设置村邮站，并对村邮站兼职工作人员提供适当补贴，提高农村邮政普遍服务水平。 -/
def norm_16f0dc247c9c_10 : Norm := ⟨"各级人民政府", "支持村民委员会在农村逐步设置村邮站，并对村邮站兼职工作人员提供适当补贴，提高农村邮政普遍服务水平", .require⟩
theorem cases_16f0dc247c9c_10 : Cases norm_16f0dc247c9c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　邮政企业应当采用现代科学技术和管理手段，逐步建立集受理、咨询、查询、监督、市场调查与预测为一体的用户服务中心，增强普遍服务能力，满足社会用邮需求。 -/
def norm_16f0dc247c9c_15 : Norm := ⟨"邮政企业", "采用现代科学技术和管理手段，逐步建立集受理、咨询、查询、监督、市场调查与预测为一体的用户服务中心，增强普遍服务能力，满足社会用邮需求", .require⟩
theorem cases_16f0dc247c9c_15 : Cases norm_16f0dc247c9c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　邮政企业应当向社会公布提供邮政普遍服务的营业网点名称、地址、联系方式等信息。 -/
def norm_16f0dc247c9c_16 : Norm := ⟨"邮政企业", "向社会公布提供邮政普遍服务的营业网点名称、地址、联系方式等信息", .require⟩
theorem cases_16f0dc247c9c_16 : Cases norm_16f0dc247c9c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　邮政企业应当将给据邮件投递至标明的地址，并由收件人或者其指定的代收人签收。 -/
def norm_16f0dc247c9c_19 : Norm := ⟨"邮政企业", "将给据邮件投递至标明的地址，并由收件人或者其指定的代收人签收", .require⟩
theorem cases_16f0dc247c9c_19 : Cases norm_16f0dc247c9c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　邮政企业应当依法建立并执行邮件收寄验视制度。 -/
def norm_16f0dc247c9c_21 : Norm := ⟨"邮政企业", "依法建立并执行邮件收寄验视制度", .require⟩
theorem cases_16f0dc247c9c_21 : Cases norm_16f0dc247c9c_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　邮政管理部门应当建立邮政普遍服务、快递服务质量社会监督网络，聘请社会监督员，沟通与用户的联系，听取用户对邮政普遍服务、快递服务质量的意见与建议。 -/
def norm_16f0dc247c9c_47 : Norm := ⟨"邮政管理部门", "建立邮政普遍服务、快递服务质量社会监督网络，聘请社会监督员，沟通与用户的联系，听取用户对邮政普遍服务、快递服务质量的意见与建议", .require⟩
theorem cases_16f0dc247c9c_47 : Cases norm_16f0dc247c9c_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省邮政管理部门应当建立邮政普遍服务和快递服务质量评价体系，委托社会中介机构开展服务质量调查，组织用户满意度评价活动，向社会公布评价结果，并将用户满意度作为评价邮政普遍服务和快递服务质量的指标。 -/
def norm_16f0dc247c9c_48 : Norm := ⟨"省邮政管理部门", "建立邮政普遍服务和快递服务质量评价体系，委托社会中介机构开展服务质量调查，组织用户满意度评价活动，向社会公布评价结果，并将用户满意度作为评价邮政普遍服务和快递服务质量的指标", .require⟩
theorem cases_16f0dc247c9c_48 : Cases norm_16f0dc247c9c_48 .aligned .opposed := obligation _ _

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
-/
/- 原文节选　第四条　省人民政府应当加强对鄱阳湖流域总磷污染防治工作的统一领导，制定鄱阳湖流域总磷污染控制方案并组织实施，将总磷污染防治纳入目标考核责任体系。 -/
def norm_cee3b18c0e6e_4 : Norm := ⟨"省人民政府", "加强对鄱阳湖流域总磷污染防治工作的统一领导，制定鄱阳湖流域总磷污染控制方案并组织实施，将总磷污染防治纳入目标考核责任体系", .require⟩
theorem cases_cee3b18c0e6e_4 : Cases norm_cee3b18c0e6e_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府生态环境主管部门应当依据地表水环境质量国家标准考核要求明确设区的市、县（市、区）人民政府责任。 -/
def norm_cee3b18c0e6e_7 : Norm := ⟨"省人民政府生态环境主管部门", "依据地表水环境质量国家标准考核要求明确设区的市、县（市、区）人民政府责任", .require⟩
theorem cases_cee3b18c0e6e_7 : Cases norm_cee3b18c0e6e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织有关部门全面排查流域范围内面源、点源、移动源等各类总磷污染物排放情况，制定本行政区域内总磷污染源排放清单，根据污染源情况分类制定污染防治措施。 -/
def norm_cee3b18c0e6e_8 : Norm := ⟨"县级以上人民政府", "组织有关部门全面排查流域范围内面源、点源、移动源等各类总磷污染物排放情况，制定本行政区域内总磷污染源排放清单，根据污染源情况分类制定污染防治措施", .require⟩
theorem cases_cee3b18c0e6e_8 : Cases norm_cee3b18c0e6e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当鼓励发展生态健康养殖，推进畜禽粪污资源化利用，促进绿色种养循环。 -/
def norm_cee3b18c0e6e_10 : Norm := ⟨"县级以上人民政府", "鼓励发展生态健康养殖，推进畜禽粪污资源化利用，促进绿色种养循环", .require⟩
theorem cases_cee3b18c0e6e_10 : Cases norm_cee3b18c0e6e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当推广水产绿色健康养殖，落实养殖尾水排放属地监管职责和生产者环境保护主体责任，在集中连片养殖池塘区域合理规划和建设尾水生态化处理设施。 -/
def norm_cee3b18c0e6e_11 : Norm := ⟨"县级以上人民政府", "推广水产绿色健康养殖，落实养殖尾水排放属地监管职责和生产者环境保护主体责任，在集中连片养殖池塘区域合理规划和建设尾水生态化处理设施", .require⟩
theorem cases_cee3b18c0e6e_11 : Cases norm_cee3b18c0e6e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当合理制定产业规划，优化产业布局，推动磷矿、磷化工产业升级改造和涉磷企业实施清洁化改造，减少工业污染的总磷排放。 -/
def norm_cee3b18c0e6e_13 : Norm := ⟨"县级以上人民政府", "合理制定产业规划，优化产业布局，推动磷矿、磷化工产业升级改造和涉磷企业实施清洁化改造，减少工业污染的总磷排放", .require⟩
theorem cases_cee3b18c0e6e_13 : Cases norm_cee3b18c0e6e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当组织对本行政区域的入河排污口开展排查、监测、溯源、整治，明确排污口相应排污单位和责任人。 -/
def norm_cee3b18c0e6e_15 : Norm := ⟨"县级以上人民政府", "组织对本行政区域的入河排污口开展排查、监测、溯源、整治，明确排污口相应排污单位和责任人", .require⟩
theorem cases_cee3b18c0e6e_15 : Cases norm_cee3b18c0e6e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府水行政主管部门应当加强鄱阳湖流域水资源的统一调度，合理配置流域水资源，保障枯水期生态流量和水位。 -/
def norm_cee3b18c0e6e_17 : Norm := ⟨"省人民政府水行政主管部门", "加强鄱阳湖流域水资源的统一调度，合理配置流域水资源，保障枯水期生态流量和水位", .require⟩
theorem cases_cee3b18c0e6e_17 : Cases norm_cee3b18c0e6e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府水行政主管部门应当开展流域重点河湖清淤，推进环保疏浚等内源污染治理，实施污染底泥无害化与资源化处理。 -/
def norm_cee3b18c0e6e_18 : Norm := ⟨"县级以上人民政府水行政主管部门", "开展流域重点河湖清淤，推进环保疏浚等内源污染治理，实施污染底泥无害化与资源化处理", .require⟩
theorem cases_cee3b18c0e6e_18 : Cases norm_cee3b18c0e6e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当因地制宜开展河湖生态缓冲带建设和保护修复。 -/
def norm_cee3b18c0e6e_19 : Norm := ⟨"县级以上人民政府", "因地制宜开展河湖生态缓冲带建设和保护修复", .require⟩
theorem cases_cee3b18c0e6e_19 : Cases norm_cee3b18c0e6e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府生态环境主管部门应当会同省人民政府水行政、农业农村等部门按照法律、法规规定和监测规范的要求，优化鄱阳湖流域总磷动态监测预警体系和信息平台建设，发布监测预警信息，建立监测数据共享机制。 -/
def norm_cee3b18c0e6e_21 : Norm := ⟨"省人民政府生态环境主管部门", "会同省人民政府水行政、农业农村等部门按照法律、法规规定和监测规范的要求，优化鄱阳湖流域总磷动态监测预警体系和信息平台建设，发布监测预警信息，建立监测数据共享机制", .require⟩
theorem cases_cee3b18c0e6e_21 : Cases norm_cee3b18c0e6e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当加大鄱阳湖流域总磷污染防治财政投入，并纳入本级财政预算，引导社会资本参与，逐步完善政府、企业、社会多元化投入融资机制，优先支持鄱阳湖流域滨湖地区开展总磷污染防治工作。 -/
def norm_cee3b18c0e6e_22 : Norm := ⟨"县级以上人民政府", "加大鄱阳湖流域总磷污染防治财政投入，并纳入本级财政预算，引导社会资本参与，逐步完善政府、企业、社会多元化投入融资机制，优先支持鄱阳湖流域滨湖地区开展总磷污染防治工作", .require⟩
theorem cases_cee3b18c0e6e_22 : Cases norm_cee3b18c0e6e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当支持鄱阳湖流域总磷污染防治、藻类防控、废水深度处理等科学研究和先进技术的推广应用。 -/
def norm_cee3b18c0e6e_23 : Norm := ⟨"县级以上人民政府及其有关部门", "支持鄱阳湖流域总磷污染防治、藻类防控、废水深度处理等科学研究和先进技术的推广应用", .require⟩
theorem cases_cee3b18c0e6e_23 : Cases norm_cee3b18c0e6e_23 .aligned .opposed := obligation _ _

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
-/
/- 原文节选　第三条　各级人民政府应当加强对采石取土管理工作的领导，科学规划，合理布局，采取有效措施，规范采石取土行为。 -/
def norm_def7f30fb3e0_3 : Norm := ⟨"各级人民政府", "加强对采石取土管理工作的领导，科学规划，合理布局，采取有效措施，规范采石取土行为", .require⟩
theorem cases_def7f30fb3e0_3 : Cases norm_def7f30fb3e0_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采石取土企业应当向当地自然资源主管部门提交环境恢复治理设计方案，依法履行矿山环境恢复治理的义务。 -/
def norm_def7f30fb3e0_14 : Norm := ⟨"采石取土企业", "向当地自然资源主管部门提交环境恢复治理设计方案，依法履行矿山环境恢复治理的义务", .require⟩
theorem cases_def7f30fb3e0_14 : Cases norm_def7f30fb3e0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　采石取土企业必须依法做好环境保护、水土保持和安全生产工作，减少环境破坏，防止发生水土流失和安全生产事故。 -/
def norm_def7f30fb3e0_15 : Norm := ⟨"采石取土企业", "依法做好环境保护、水土保持和安全生产工作，减少环境破坏，防止发生水土流失和安全生产事故", .require⟩
theorem cases_def7f30fb3e0_15 : Cases norm_def7f30fb3e0_15 .aligned .opposed := obligation _ _

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
-/
/- 原文节选　第四条　通航水域所在地县级以上人民政府应当将船舶污染防治作为生态环境保护重要内容，纳入国民经济和社会发展规划，按照事权和支出责任划分原则，将所需经费纳入本级财政预算，保障船舶污染防治的资金需求。 -/
def norm_9105903affcf_4 : Norm := ⟨"通航水域所在地县级以上人民政府", "将船舶污染防治作为生态环境保护重要内容，纳入国民经济和社会发展规划，按照事权和支出责任划分原则，将所需经费纳入本级财政预算，保障船舶污染防治的资金需求", .require⟩
theorem cases_9105903affcf_4 : Cases norm_9105903affcf_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及有关部门应当加强船舶污染防治的宣传教育，增强全社会船舶污染防治意识。 -/
def norm_9105903affcf_7 : Norm := ⟨"县级以上人民政府及有关部门", "加强船舶污染防治的宣传教育，增强全社会船舶污染防治意识", .require⟩
theorem cases_9105903affcf_7 : Cases norm_9105903affcf_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当采取措施支持研发和应用船舶污染防治新技术、新设备，开展船舶绿色改造，推广应用节能环保型和新能源船舶，提高科技治污水平，减少船舶污染物排放。 -/
def norm_9105903affcf_8 : Norm := ⟨"县级以上人民政府", "采取措施支持研发和应用船舶污染防治新技术、新设备，开展船舶绿色改造，推广应用节能环保型和新能源船舶，提高科技治污水平，减少船舶污染物排放", .require⟩
theorem cases_9105903affcf_8 : Cases norm_9105903affcf_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　船舶打捞作业单位应当制定并执行作业方案，采取封堵透气孔、抽取污染物、布设围油栏等措施，防止打捞作业污染水域环境。 -/
def norm_9105903affcf_23 : Norm := ⟨"船舶打捞作业单位", "制定并执行作业方案，采取封堵透气孔、抽取污染物、布设围油栏等措施，防止打捞作业污染水域环境", .require⟩
theorem cases_9105903affcf_23 : Cases norm_9105903affcf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　通航水域所在地县级以上人民政府应当将船舶污染防治纳入应急管理体系，加强船舶污染事故应急力量建设，统筹建设应急设备库，加强应急物资储备以及更新，组织编制应急预案并定期演练。 -/
def norm_9105903affcf_24 : Norm := ⟨"通航水域所在地县级以上人民政府", "将船舶污染防治纳入应急管理体系，加强船舶污染事故应急力量建设，统筹建设应急设备库，加强应急物资储备以及更新，组织编制应急预案并定期演练", .require⟩
theorem cases_9105903affcf_24 : Cases norm_9105903affcf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立船舶污染事故监测预警机制，组织制定预警方案，依法及时发布预警信息、启动预防措施。 -/
def norm_9105903affcf_25 : Norm := ⟨"县级以上人民政府", "建立船舶污染事故监测预警机制，组织制定预警方案，依法及时发布预警信息、启动预防措施", .require⟩
theorem cases_9105903affcf_25 : Cases norm_9105903affcf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　通航水域所在地县级以上人民政府应当协调组织船舶污染防治主管部门和生态环境、住房城乡建设（环境卫生）、水行政、工业和信息化等部门，建立完善船舶污染物交付、接收、转运和处置联合监管机制，定期开展联合检查。 -/
def norm_9105903affcf_29 : Norm := ⟨"通航水域所在地县级以上人民政府", "协调组织船舶污染防治主管部门和生态环境、住房城乡建设（环境卫生）、水行政、工业和信息化等部门，建立完善船舶污染物交付、接收、转运和处置联合监管机制，定期开展联合检查", .require⟩
theorem cases_9105903affcf_29 : Cases norm_9105903affcf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　船舶污染防治主管部门应当坚持服务与监管并重，为船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位定期组织船舶污染防治培训，提供船舶污染物接收、岸电使用等相关技术指导。 -/
def norm_9105903affcf_30 : Norm := ⟨"船舶污染防治主管部门", "坚持服务与监管并重，为船舶所有人、经营人或者管理人和港口、码头、水上服务区、砂石装卸站以及船舶相关作业活动单位定期组织船舶污染防治培训，提供船舶污染物接收、岸电使用等相关技术指导", .require⟩
theorem cases_9105903affcf_30 : Cases norm_9105903affcf_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当与长江流域相关省、直辖市人民政府建立船舶污染防治协作机制，协商解决船舶污染防治重大事项。 -/
def norm_9105903affcf_31 : Norm := ⟨"省人民政府", "与长江流域相关省、直辖市人民政府建立船舶污染防治协作机制，协商解决船舶污染防治重大事项", .require⟩
theorem cases_9105903affcf_31 : Cases norm_9105903affcf_31 .aligned .opposed := obligation _ _

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
-/
/- 原文节选　第三条　各级人民政府应当按照预防为主、防御与救助相结合的方针和有重点的全面防御的要求，对本行政区域内的防震减灾工作实行统一领导。 -/
def norm_ee0c0e3e8790_3 : Norm := ⟨"各级人民政府", "按照预防为主、防御与救助相结合的方针和有重点的全面防御的要求，对本行政区域内的防震减灾工作实行统一领导", .require⟩
theorem cases_ee0c0e3e8790_3 : Cases norm_ee0c0e3e8790_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当采取措施，增强公民防震减灾意识，鼓励和支持防震减灾科学技术研究，积极参与国内、国际合作交流，推广先进科技成果，提高防震减灾工作水平。 -/
def norm_ee0c0e3e8790_10 : Norm := ⟨"县级以上人民政府", "采取措施，增强公民防震减灾意识，鼓励和支持防震减灾科学技术研究，积极参与国内、国际合作交流，推广先进科技成果，提高防震减灾工作水平", .require⟩
theorem cases_ee0c0e3e8790_10 : Cases norm_ee0c0e3e8790_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强地震监测设施建设、群测群防网络体系建设和专业队伍建设，依靠科学技术进步不断提高地震监测预报水平。 -/
def norm_ee0c0e3e8790_12 : Norm := ⟨"县级以上人民政府", "加强地震监测设施建设、群测群防网络体系建设和专业队伍建设，依靠科学技术进步不断提高地震监测预报水平", .require⟩
theorem cases_ee0c0e3e8790_12 : Cases norm_ee0c0e3e8790_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当依照国家发布地震预报的规定，统一向社会及时发布地震预报。 -/
def norm_ee0c0e3e8790_18 : Norm := ⟨"省人民政府", "依照国家发布地震预报的规定，统一向社会及时发布地震预报", .require⟩
theorem cases_ee0c0e3e8790_18 : Cases norm_ee0c0e3e8790_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省地震工作主管部门应当按照全国地震烈度速报系统建设的要求，组织实施省地震烈度速报系统建设，为地震灾害发生后指挥抗震救灾工作和重要工程设施的紧急自动处置提供依据。 -/
def norm_ee0c0e3e8790_20 : Norm := ⟨"省地震工作主管部门", "按照全国地震烈度速报系统建设的要求，组织实施省地震烈度速报系统建设，为地震灾害发生后指挥抗震救灾工作和重要工程设施的紧急自动处置提供依据", .require⟩
theorem cases_ee0c0e3e8790_20 : Cases norm_ee0c0e3e8790_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得降低抗震设防要求。 -/
def norm_ee0c0e3e8790_29 : Norm := ⟨"任何单位和个人", "降低抗震设防要求", .forbid⟩
theorem cases_ee0c0e3e8790_29 : Cases norm_ee0c0e3e8790_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据地震应急避难的需要，在城乡规划中合理确定应急疏散通道和应急避难场所，统筹安排地震应急避难场所必需的交通、供水、供电、排污等基础设施建设。 -/
def norm_ee0c0e3e8790_32 : Norm := ⟨"县级以上人民政府", "根据地震应急避难的需要，在城乡规划中合理确定应急疏散通道和应急避难场所，统筹安排地震应急避难场所必需的交通、供水、供电、排污等基础设施建设", .require⟩
theorem cases_ee0c0e3e8790_32 : Cases norm_ee0c0e3e8790_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府有关部门应当根据省地震应急预案，制定本部门的地震应急预案，并报省应急管理主管部门和省地震工作主管部门备案。 -/
def norm_ee0c0e3e8790_34 : Norm := ⟨"省人民政府有关部门", "根据省地震应急预案，制定本部门的地震应急预案，并报省应急管理主管部门和省地震工作主管部门备案", .require⟩
theorem cases_ee0c0e3e8790_34 : Cases norm_ee0c0e3e8790_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　地震灾区的各级人民政府应当及时将震情、灾情及其发展趋势等信息报告上一级人民政府和省地震工作主管部门。 -/
def norm_ee0c0e3e8790_39 : Norm := ⟨"地震灾区的各级人民政府", "及时将震情、灾情及其发展趋势等信息报告上一级人民政府和省地震工作主管部门", .require⟩
theorem cases_ee0c0e3e8790_39 : Cases norm_ee0c0e3e8790_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　地震灾区人民政府应当及时恢复灾区的生产、生活、社会秩序，根据省地震工作主管部门核定的抗震设防要求，统筹规划安排地震灾区重建工作。 -/
def norm_ee0c0e3e8790_46 : Norm := ⟨"地震灾区人民政府", "及时恢复灾区的生产、生活、社会秩序，根据省地震工作主管部门核定的抗震设防要求，统筹规划安排地震灾区重建工作", .require⟩
theorem cases_ee0c0e3e8790_46 : Cases norm_ee0c0e3e8790_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　地震灾区和受地震灾害影响较大地方的人民政府应当组织有关部门和单位，对可能发生山体滑坡、崩塌、泥石流、地面塌陷等地质灾害以及剧毒、强腐蚀性、放射性物质泄漏等其他次生灾害的危险源进行排查和长期监测，并采取必要措施加以防范或者消除。 -/
def norm_ee0c0e3e8790_48 : Norm := ⟨"地震灾区和受地震灾害影响较大地方的人民政府", "组织有关部门和单位，对可能发生山体滑坡、崩塌、泥石流、地面塌陷等地质灾害以及剧毒、强腐蚀性、放射性物质泄漏等其他次生灾害的危险源进行排查和长期监测，并采取必要措施加以防范或者消除", .require⟩
theorem cases_ee0c0e3e8790_48 : Cases norm_ee0c0e3e8790_48 .aligned .opposed := obligation _ _

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
-/
/- 原文节选　第三条　企业应当依法建立平等协商机制和集体合同制度。 -/
def norm_a9f5c93d8fb4_3 : Norm := ⟨"企业", "依法建立平等协商机制和集体合同制度", .require⟩
theorem cases_a9f5c93d8fb4_3 : Cases norm_a9f5c93d8fb4_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　协商代表应当真实反映本方意愿，维护本方合法权益，接受本方人员的咨询和监督。 -/
def norm_a9f5c93d8fb4_12 : Norm := ⟨"协商代表", "真实反映本方意愿，维护本方合法权益，接受本方人员的咨询和监督", .require⟩
theorem cases_a9f5c93d8fb4_12 : Cases norm_a9f5c93d8fb4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当保证协商代表履行职责所必要的条件。 -/
def norm_a9f5c93d8fb4_14 : Norm := ⟨"企业", "保证协商代表履行职责所必要的条件", .require⟩
theorem cases_a9f5c93d8fb4_14 : Cases norm_a9f5c93d8fb4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当依照法律和国家有关规定进行工资集体协商，签订工资协议。 -/
def norm_a9f5c93d8fb4_18 : Norm := ⟨"企业", "依照法律和国家有关规定进行工资集体协商，签订工资协议", .require⟩
theorem cases_a9f5c93d8fb4_18 : Cases norm_a9f5c93d8fb4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　集体合同的双方首席代表应当每年至少一次向职工代表大会或者职工大会报告集体合同的履行情况。 -/
def norm_a9f5c93d8fb4_29 : Norm := ⟨"集体合同的双方首席代表", "每年至少一次向职工代表大会或者职工大会报告集体合同的履行情况", .require⟩
theorem cases_a9f5c93d8fb4_29 : Cases norm_a9f5c93d8fb4_29 .aligned .opposed := obligation _ _

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
-/
/- 原文节选　第五条　县级以上人民政府应当制定非物质文化遗产保护规划，将非物质文化遗产保护、保存工作纳入国民经济和社会发展规划。 -/
def norm_116bace29055_5 : Norm := ⟨"县级以上人民政府", "制定非物质文化遗产保护规划，将非物质文化遗产保护、保存工作纳入国民经济和社会发展规划", .require⟩
theorem cases_116bace29055_5 : Cases norm_116bace29055_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加强非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识。 -/
def norm_116bace29055_7 : Norm := ⟨"县级以上人民政府", "加强非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识", .require⟩
theorem cases_116bace29055_7 : Cases norm_116bace29055_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据本行政区域非物质文化遗产保护、保存工作规划和保护、保存工作的需要，组织非物质文化遗产调查。 -/
def norm_116bace29055_9 : Norm := ⟨"县级以上人民政府", "根据本行政区域非物质文化遗产保护、保存工作规划和保护、保存工作的需要，组织非物质文化遗产调查", .require⟩
theorem cases_116bace29055_9 : Cases norm_116bace29055_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当建立本级非物质文化遗产代表性项目名录。 -/
def norm_116bace29055_13 : Norm := ⟨"县级以上人民政府", "建立本级非物质文化遗产代表性项目名录", .require⟩
theorem cases_116bace29055_13 : Cases norm_116bace29055_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府文化主管部门应当组织专家评审小组和专家评审委员会，对推荐或者建议列入本级非物质文化遗产代表性项目名录的项目进行初评和评审。 -/
def norm_116bace29055_17 : Norm := ⟨"县级以上人民政府文化主管部门", "组织专家评审小组和专家评审委员会，对推荐或者建议列入本级非物质文化遗产代表性项目名录的项目进行初评和评审", .require⟩
theorem cases_116bace29055_17 : Cases norm_116bace29055_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府文化主管部门应当根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门。 -/
def norm_116bace29055_19 : Norm := ⟨"县级以上人民政府文化主管部门", "根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门", .require⟩
theorem cases_116bace29055_19 : Cases norm_116bace29055_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府文化主管部门应当对列入非物质文化遗产代表性项目名录的项目确定保护单位。 -/
def norm_116bace29055_21 : Norm := ⟨"县级以上人民政府文化主管部门", "对列入非物质文化遗产代表性项目名录的项目确定保护单位", .require⟩
theorem cases_116bace29055_21 : Cases norm_116bace29055_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府文化主管部门应当定期对本级非物质文化遗产代表性项目保护规划的实施情况进行监督检查。 -/
def norm_116bace29055_23 : Norm := ⟨"县级以上人民政府文化主管部门", "定期对本级非物质文化遗产代表性项目保护规划的实施情况进行监督检查", .require⟩
theorem cases_116bace29055_23 : Cases norm_116bace29055_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府文化主管部门应当定期对代表性传承人进行评估。 -/
def norm_116bace29055_33 : Norm := ⟨"县级以上人民政府文化主管部门", "定期对代表性传承人进行评估", .require⟩
theorem cases_116bace29055_33 : Cases norm_116bace29055_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当利用现有场馆、在新建公共文化设施中设立专门区域或者根据需要新建专项公共文化设施，设立非物质文化遗产展示场馆，并将其纳入公共文化设施网络建设，用于非物质文化遗产代表性项目的收藏、展示和传播。 -/
def norm_116bace29055_35 : Norm := ⟨"县级以上人民政府", "利用现有场馆、在新建公共文化设施中设立专门区域或者根据需要新建专项公共文化设施，设立非物质文化遗产展示场馆，并将其纳入公共文化设施网络建设，用于非物质文化遗产代表性项目的收藏、展示和传播", .require⟩
theorem cases_116bace29055_35 : Cases norm_116bace29055_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府文化主管部门应当将非物质文化遗产传播与农村文化、社区文化、校园文化、企业文化、家庭文化建设相结合，组织非物质文化遗产项目传承人和保护单位开展文化服务和文化活动，丰富优秀公共文化产品供给。 -/
def norm_116bace29055_36 : Norm := ⟨"县级以上人民政府文化主管部门", "将非物质文化遗产传播与农村文化、社区文化、校园文化、企业文化、家庭文化建设相结合，组织非物质文化遗产项目传承人和保护单位开展文化服务和文化活动，丰富优秀公共文化产品供给", .require⟩
theorem cases_116bace29055_36 : Cases norm_116bace29055_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府文化主管部门应当开展非物质文化遗产的数字化保护和传播，运用数字化存储手段系统记录和归档相关资料，建立数据库和数字化保护系统平台，方便公民、法人和其他组织进行资料查询和复制，支持非物质文化遗产保护技术研究、传播推广和成果转化。 -/
def norm_116bace29055_37 : Norm := ⟨"县级以上人民政府文化主管部门", "开展非物质文化遗产的数字化保护和传播，运用数字化存储手段系统记录和归档相关资料，建立数据库和数字化保护系统平台，方便公民、法人和其他组织进行资料查询和复制，支持非物质文化遗产保护技术研究、传播推广和成果转化", .require⟩
theorem cases_116bace29055_37 : Cases norm_116bace29055_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当建立健全非物质文化遗产保护工作部门间协调合作制度，健全工作体系和机制，加强非物质文化遗产保护队伍建设和专业人才的培养与使用。 -/
def norm_116bace29055_47 : Norm := ⟨"县级以上人民政府", "建立健全非物质文化遗产保护工作部门间协调合作制度，健全工作体系和机制，加强非物质文化遗产保护队伍建设和专业人才的培养与使用", .require⟩
theorem cases_116bace29055_47 : Cases norm_116bace29055_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府文化主管部门应当会同有关部门，鼓励、支持代表性传承人和保护单位将项目申请专利、注册商标、申报地理标志、登记版权等。 -/
def norm_116bace29055_49 : Norm := ⟨"县级以上人民政府文化主管部门", "会同有关部门，鼓励、支持代表性传承人和保护单位将项目申请专利、注册商标、申报地理标志、登记版权等", .require⟩
theorem cases_116bace29055_49 : Cases norm_116bace29055_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当对合理开发利用非物质文化遗产代表性项目的公民、法人和其他组织，在场所提供、宣传推介、产品销售等方面予以扶持和帮助。 -/
def norm_116bace29055_50 : Norm := ⟨"县级以上人民政府", "对合理开发利用非物质文化遗产代表性项目的公民、法人和其他组织，在场所提供、宣传推介、产品销售等方面予以扶持和帮助", .require⟩
theorem cases_116bace29055_50 : Cases norm_116bace29055_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　教育主管部门应当将具有本地特色的非物质文化遗产知识编入地方教材，纳入素质教育内容，提高青少年保护和传承非物质文化遗产的意识。 -/
def norm_116bace29055_52 : Norm := ⟨"教育主管部门", "将具有本地特色的非物质文化遗产知识编入地方教材，纳入素质教育内容，提高青少年保护和传承非物质文化遗产的意识", .require⟩
theorem cases_116bace29055_52 : Cases norm_116bace29055_52 .aligned .opposed := obligation _ _

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
-/
/- 原文节选　第四条　县级以上人民政府应当加强对非道路移动机械排气污染防治工作的领导，并将其纳入生态环境保护规划，建立健全相应的协调机制。 -/
def norm_272ee52d9bcb_4 : Norm := ⟨"县级以上人民政府", "加强对非道路移动机械排气污染防治工作的领导，并将其纳入生态环境保护规划，建立健全相应的协调机制", .require⟩
theorem cases_272ee52d9bcb_4 : Cases norm_272ee52d9bcb_4 .aligned .opposed := obligation _ _

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
-/
/- 原文节选　第七条　县级以上人民代表大会及其常务委员会应当建立健全预算绩效管理监督机制，加强对重点支出和重大投资项目绩效目标、绩效评价结果的审查监督。 -/
def norm_3bed69c150c6_7 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "建立健全预算绩效管理监督机制，加强对重点支出和重大投资项目绩效目标、绩效评价结果的审查监督", .require⟩
theorem cases_3bed69c150c6_7 : Cases norm_3bed69c150c6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民代表大会常务委员会应当建立健全人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制，加强信息共享，形成监督合力。 -/
def norm_3bed69c150c6_10 : Norm := ⟨"县级以上人民代表大会常务委员会", "建立健全人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制，加强信息共享，形成监督合力", .require⟩
theorem cases_3bed69c150c6_10 : Cases norm_3bed69c150c6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民代表大会常务委员会应当加强对本级预算公开情况的监督。 -/
def norm_3bed69c150c6_11 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对本级预算公开情况的监督", .require⟩
theorem cases_3bed69c150c6_11 : Cases norm_3bed69c150c6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府财政部门应当根据初步审查意见、预先审查意见，对预算草案进行修改完善，并将意见处理情况及时反馈。 -/
def norm_3bed69c150c6_20 : Norm := ⟨"县级以上人民政府财政部门", "根据初步审查意见、预先审查意见，对预算草案进行修改完善，并将意见处理情况及时反馈", .require⟩
theorem cases_3bed69c150c6_20 : Cases norm_3bed69c150c6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当及时将经本级人民代表大会批准的本级预算及下一级人民政府报送备案的预算汇总，报本级人民代表大会常务委员会备案。 -/
def norm_3bed69c150c6_25 : Norm := ⟨"县级以上人民政府", "及时将经本级人民代表大会批准的本级预算及下一级人民政府报送备案的预算汇总，报本级人民代表大会常务委员会备案", .require⟩
theorem cases_3bed69c150c6_25 : Cases norm_3bed69c150c6_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民代表大会常务委员会应当在每年六月至九月期间，审查和批准本级人民政府提交的上一年度本级决算草案及其报告。 -/
def norm_3bed69c150c6_33 : Norm := ⟨"县级以上人民代表大会常务委员会", "在每年六月至九月期间，审查和批准本级人民政府提交的上一年度本级决算草案及其报告", .require⟩
theorem cases_3bed69c150c6_33 : Cases norm_3bed69c150c6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当及时将经批准的本级决算及下一级人民政府报送备案的决算汇总，报本级人民代表大会常务委员会备案。 -/
def norm_3bed69c150c6_38 : Norm := ⟨"县级以上人民政府", "及时将经批准的本级决算及下一级人民政府报送备案的决算汇总，报本级人民代表大会常务委员会备案", .require⟩
theorem cases_3bed69c150c6_38 : Cases norm_3bed69c150c6_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民代表大会及其常务委员会应当围绕政府预算草案、预算调整方案、决算草案的审查批准和预算执行监督，综合运用专题询问、质询、特定问题调查等监督方式，依法加强对地方政府债务有关情况的审查监督。 -/
def norm_3bed69c150c6_39 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "围绕政府预算草案、预算调整方案、决算草案的审查批准和预算执行监督，综合运用专题询问、质询、特定问题调查等监督方式，依法加强对地方政府债务有关情况的审查监督", .require⟩
theorem cases_3bed69c150c6_39 : Cases norm_3bed69c150c6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民代表大会及其常务委员会应当运用听取和审议专项工作报告、开展专题调研、组织人大代表视察等方式，加强对本级人民政府举债融资的监督。 -/
def norm_3bed69c150c6_45 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "运用听取和审议专项工作报告、开展专题调研、组织人大代表视察等方式，加强对本级人民政府举债融资的监督", .require⟩
theorem cases_3bed69c150c6_45 : Cases norm_3bed69c150c6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府审计机关应当按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，配合本级人民代表大会常务委员会开展预算审查监督工作。 -/
def norm_3bed69c150c6_46 : Norm := ⟨"县级以上人民政府审计机关", "按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，配合本级人民代表大会常务委员会开展预算审查监督工作", .require⟩
theorem cases_3bed69c150c6_46 : Cases norm_3bed69c150c6_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当及时将审计机关在日常审计中发现的本级预算管理重要问题向本级人民代表大会常务委员会报告。 -/
def norm_3bed69c150c6_49 : Norm := ⟨"县级以上人民政府", "及时将审计机关在日常审计中发现的本级预算管理重要问题向本级人民代表大会常务委员会报告", .require⟩
theorem cases_3bed69c150c6_49 : Cases norm_3bed69c150c6_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当及时部署审计查出问题整改工作，对违纪违法问题依法纠正或者作出处理、处罚，并将整改工作纳入督查事项。 -/
def norm_3bed69c150c6_50 : Norm := ⟨"县级以上人民政府", "及时部署审计查出问题整改工作，对违纪违法问题依法纠正或者作出处理、处罚，并将整改工作纳入督查事项", .require⟩
theorem cases_3bed69c150c6_50 : Cases norm_3bed69c150c6_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当在本级人民代表大会常务委员会听取和审议审计工作报告后的四个月内，向本级人民代表大会常务委员会报告审计查出问题整改情况。 -/
def norm_3bed69c150c6_52 : Norm := ⟨"县级以上人民政府", "在本级人民代表大会常务委员会听取和审议审计工作报告后的四个月内，向本级人民代表大会常务委员会报告审计查出问题整改情况", .require⟩
theorem cases_3bed69c150c6_52 : Cases norm_3bed69c150c6_52 .aligned .opposed := obligation _ _

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
-/
/- 原文节选　第八条　食品行业协会应当加强行业自律，推动行业诚信建设，宣传、普及食品安全知识，引导食品小作坊、小餐饮、小食杂店和食品小摊贩依法开展生产经营活动。 -/
def norm_b335a1bc4d0c_8 : Norm := ⟨"食品行业协会", "加强行业自律，推动行业诚信建设，宣传、普及食品安全知识，引导食品小作坊、小餐饮、小食杂店和食品小摊贩依法开展生产经营活动", .require⟩
theorem cases_b335a1bc4d0c_8 : Cases norm_b335a1bc4d0c_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当加强对地方食品传统工艺的保护，对富有地方特色的食品小作坊、小餐饮、小食杂店和食品小摊贩，鼓励通过连锁、联合生产经营，形成品牌效应和规模效应。 -/
def norm_b335a1bc4d0c_34 : Norm := ⟨"县级以上人民政府", "加强对地方食品传统工艺的保护，对富有地方特色的食品小作坊、小餐饮、小食杂店和食品小摊贩，鼓励通过连锁、联合生产经营，形成品牌效应和规模效应", .require⟩
theorem cases_b335a1bc4d0c_34 : Cases norm_b335a1bc4d0c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级人民政府应当组织本级市场监督管理、农业农村等部门制定包括食品小作坊、小餐饮、小食杂店和食品小摊贩监督管理的食品安全年度监督管理计划，组织有关部门及乡镇人民政府、街道办事处对本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营活动实施监督检查，查处违法行为。 -/
def norm_b335a1bc4d0c_37 : Norm := ⟨"县级人民政府", "组织本级市场监督管理、农业农村等部门制定包括食品小作坊、小餐饮、小食杂店和食品小摊贩监督管理的食品安全年度监督管理计划，组织有关部门及乡镇人民政府、街道办事处对本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营活动实施监督检查，查处违法行为", .require⟩
theorem cases_b335a1bc4d0c_37 : Cases norm_b335a1bc4d0c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市场监督管理部门及其派出机构应当建立日常监督检查和随机抽查制度，制定分类监管措施，采用行政指导、示范引导、免费培训等方式，督促食品小作坊、小餐饮、小食杂店和食品小摊贩自觉遵守食品安全法律、法规，保证食品安全。 -/
def norm_b335a1bc4d0c_38 : Norm := ⟨"市场监督管理部门及其派出机构", "建立日常监督检查和随机抽查制度，制定分类监管措施，采用行政指导、示范引导、免费培训等方式，督促食品小作坊、小餐饮、小食杂店和食品小摊贩自觉遵守食品安全法律、法规，保证食品安全", .require⟩
theorem cases_b335a1bc4d0c_38 : Cases norm_b335a1bc4d0c_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市场监督管理部门及其派出机构应当对食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营的食品进行定期和不定期抽样检验。 -/
def norm_b335a1bc4d0c_40 : Norm := ⟨"市场监督管理部门及其派出机构", "对食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营的食品进行定期和不定期抽样检验", .require⟩
theorem cases_b335a1bc4d0c_40 : Cases norm_b335a1bc4d0c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市场监督管理部门应当会同有关部门科学统筹、合理布局检验检测机构建设，充分利用高等院校、科研机构现有的检验检测设备和技术人才，满足食品安全监管需要。 -/
def norm_b335a1bc4d0c_41 : Norm := ⟨"市场监督管理部门", "会同有关部门科学统筹、合理布局检验检测机构建设，充分利用高等院校、科研机构现有的检验检测设备和技术人才，满足食品安全监管需要", .require⟩
theorem cases_b335a1bc4d0c_41 : Cases norm_b335a1bc4d0c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市场监督管理部门及其派出机构应当建立食品小作坊、小餐饮、小食杂店和食品小摊贩信用档案，记录登记备案信息、日常监督检查结果、违法行为查处等情况，并依法予以公开。 -/
def norm_b335a1bc4d0c_42 : Norm := ⟨"市场监督管理部门及其派出机构", "建立食品小作坊、小餐饮、小食杂店和食品小摊贩信用档案，记录登记备案信息、日常监督检查结果、违法行为查处等情况，并依法予以公开", .require⟩
theorem cases_b335a1bc4d0c_42 : Cases norm_b335a1bc4d0c_42 .aligned .opposed := obligation _ _

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
-/
/- 原文节选　第三十四条　省人民政府林业主管部门应当对龙虎山和龟峰风景名胜区的规划实施情况、资源保护状况进行监督检查。 -/
def norm_f49e4e0b1b01_34 : Norm := ⟨"省人民政府林业主管部门", "对龙虎山和龟峰风景名胜区的规划实施情况、资源保护状况进行监督检查", .require⟩
theorem cases_f49e4e0b1b01_34 : Cases norm_f49e4e0b1b01_34 .aligned .opposed := obligation _ _

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
-/
/- 原文节选　第十条　鄱阳湖生态经济区内县级以上人民政府应当将环境保护工作纳入国民经济和社会发展规划，采取有利于环境保护的政策和措施，加大对环境保护的投入，促进环境保护、经济建设和社会发展相协调。 -/
def norm_ec50cc93b5b7_10 : Norm := ⟨"鄱阳湖生态经济区内县级以上人民政府", "将环境保护工作纳入国民经济和社会发展规划，采取有利于环境保护的政策和措施，加大对环境保护的投入，促进环境保护、经济建设和社会发展相协调", .require⟩
theorem cases_ec50cc93b5b7_10 : Cases norm_ec50cc93b5b7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当建立健全鄱阳湖生态经济区生态补偿机制，设立生态补偿专项资金。 -/
def norm_ec50cc93b5b7_14 : Norm := ⟨"省人民政府", "建立健全鄱阳湖生态经济区生态补偿机制，设立生态补偿专项资金", .require⟩
theorem cases_ec50cc93b5b7_14 : Cases norm_ec50cc93b5b7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　沿鄱阳湖县级以上人民政府及其有关主管部门应当制定和实施鄱阳湖生态移民、产业转移计划，减少人为活动对鄱阳湖生态环境的影响。 -/
def norm_ec50cc93b5b7_18 : Norm := ⟨"沿鄱阳湖县级以上人民政府及其有关主管部门", "制定和实施鄱阳湖生态移民、产业转移计划，减少人为活动对鄱阳湖生态环境的影响", .require⟩
theorem cases_ec50cc93b5b7_18 : Cases norm_ec50cc93b5b7_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　沿鄱阳湖县级以上人民政府应当组织农业农村、生态环境、水利、林业等部门，按照鄱阳湖生态经济区规划和防洪抗旱、供水和水资源保护、湿地生态保护、野生动植物保护等要求，在湖体核心保护区内科学划定用于种植、养殖、捕捞的区域。 -/
def norm_ec50cc93b5b7_19 : Norm := ⟨"沿鄱阳湖县级以上人民政府", "组织农业农村、生态环境、水利、林业等部门，按照鄱阳湖生态经济区规划和防洪抗旱、供水和水资源保护、湿地生态保护、野生动植物保护等要求，在湖体核心保护区内科学划定用于种植、养殖、捕捞的区域", .require⟩
theorem cases_ec50cc93b5b7_19 : Cases norm_ec50cc93b5b7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省林业主管部门应当加强鄱阳湖候鸟保护区的建设和管理，限制和减少候鸟主要生息繁衍场所的人为活动，保护候鸟及其赖以生存的自然环境。 -/
def norm_ec50cc93b5b7_21 : Norm := ⟨"省林业主管部门", "加强鄱阳湖候鸟保护区的建设和管理，限制和减少候鸟主要生息繁衍场所的人为活动，保护候鸟及其赖以生存的自然环境", .require⟩
theorem cases_ec50cc93b5b7_21 : Cases norm_ec50cc93b5b7_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　鄱阳湖生态经济区内县级以上人民政府应当组织生态环境等有关部门编制突发环境事件应急预案，做好突发环境污染事件的应急准备、应急处置和事后恢复等工作。 -/
def norm_ec50cc93b5b7_35 : Norm := ⟨"鄱阳湖生态经济区内县级以上人民政府", "组织生态环境等有关部门编制突发环境事件应急预案，做好突发环境污染事件的应急准备、应急处置和事后恢复等工作", .require⟩
theorem cases_ec50cc93b5b7_35 : Cases norm_ec50cc93b5b7_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上生态环境主管部门应当会同水利、林业、农业农村等主管部门建立生态环境保护监测体系，加强对水环境、大气环境、声环境及土壤等其他生态环境的监测。 -/
def norm_ec50cc93b5b7_38 : Norm := ⟨"县级以上生态环境主管部门", "会同水利、林业、农业农村等主管部门建立生态环境保护监测体系，加强对水环境、大气环境、声环境及土壤等其他生态环境的监测", .require⟩
theorem cases_ec50cc93b5b7_38 : Cases norm_ec50cc93b5b7_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上生态环境主管部门应当建立排污者环境保护信用档案，记录其环境保护信用信息，将遵守环境保护法律、法规，承担环境保护社会责任等情况载入信用档案，并向社会公开。 -/
def norm_ec50cc93b5b7_42 : Norm := ⟨"县级以上生态环境主管部门", "建立排污者环境保护信用档案，记录其环境保护信用信息，将遵守环境保护法律、法规，承担环境保护社会责任等情况载入信用档案，并向社会公开", .require⟩
theorem cases_ec50cc93b5b7_42 : Cases norm_ec50cc93b5b7_42 .aligned .opposed := obligation _ _

end LocalLaw.Duty
