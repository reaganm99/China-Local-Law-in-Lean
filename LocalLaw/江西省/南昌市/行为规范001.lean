import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
-/
/- 原文节选　第六十三条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_04048ecbfdd0_63 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_04048ecbfdd0_63 : Cases norm_04048ecbfdd0_63 .aligned .opposed := obligation _ _

/- 《南昌市人民防空设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
-/
/- 原文节选　第九条　人民防空主管部门应当对人民防空工程的使用和维护管理情况进行监督检查，对影响人民防空工程防护效能的行为及时予以纠正，并将监督检查的情况和处理结果予以记录。 -/
def norm_06cb26760f12_9 : Norm := ⟨"人民防空主管部门", "对人民防空工程的使用和维护管理情况进行监督检查，对影响人民防空工程防护效能的行为及时予以纠正，并将监督检查的情况和处理结果予以记录", .require⟩
theorem cases_06cb26760f12_9 : Cases norm_06cb26760f12_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人民防空主管部门应当每6个月至少对人民防空通信、警报设施进行一次检测。 -/
def norm_06cb26760f12_15 : Norm := ⟨"人民防空主管部门", "每6个月至少对人民防空通信、警报设施进行一次检测", .require⟩
theorem cases_06cb26760f12_15 : Cases norm_06cb26760f12_15 .aligned .opposed := obligation _ _

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
-/
/- 原文节选　第七条　行政机关应当将其依法管理的经济发展信息以及与投资事项有关的信息，通过各种有效途径向社会公开。 -/
def norm_f9422a839238_7 : Norm := ⟨"行政机关", "将其依法管理的经济发展信息以及与投资事项有关的信息，通过各种有效途径向社会公开", .require⟩
theorem cases_f9422a839238_7 : Cases norm_f9422a839238_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政机关及其工作人员应当严格依法行政，公正执法，文明执法，维护社会主义市场经济秩序。 -/
def norm_f9422a839238_13 : Norm := ⟨"行政机关及其工作人员", "严格依法行政，公正执法，文明执法，维护社会主义市场经济秩序", .require⟩
theorem cases_f9422a839238_13 : Cases norm_f9422a839238_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　行政机关应当制定执法的工作标准、规范、程序和要求，实行行政执法责任制和执法过错追究制。 -/
def norm_f9422a839238_14 : Norm := ⟨"行政机关", "制定执法的工作标准、规范、程序和要求，实行行政执法责任制和执法过错追究制", .require⟩
theorem cases_f9422a839238_14 : Cases norm_f9422a839238_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政机关应当加强与投资者和企业的联系，定期或者不定期征询、听取投资者和企业对行政执法的意见，及时提供法律、政策、信息等咨询服务。 -/
def norm_f9422a839238_18 : Norm := ⟨"行政机关", "加强与投资者和企业的联系，定期或者不定期征询、听取投资者和企业对行政执法的意见，及时提供法律、政策、信息等咨询服务", .require⟩
theorem cases_f9422a839238_18 : Cases norm_f9422a839238_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　行政机关应当依法加强对中介机构的管理、监督和指导，促进中介机构独立、客观、公正、诚信执业，为投资者和企业提供优质服务。 -/
def norm_f9422a839238_19 : Norm := ⟨"行政机关", "依法加强对中介机构的管理、监督和指导，促进中介机构独立、客观、公正、诚信执业，为投资者和企业提供优质服务", .require⟩
theorem cases_f9422a839238_19 : Cases norm_f9422a839238_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行政管理部门应当免费提供办事指南。 -/
def norm_f9422a839238_21 : Norm := ⟨"行政管理部门", "免费提供办事指南", .require⟩
theorem cases_f9422a839238_21 : Cases norm_f9422a839238_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行政管理部门应当根据法律、法规、规章的规定和管理工作需要，制定年度行政检查工作计划。 -/
def norm_f9422a839238_30 : Norm := ⟨"行政管理部门", "根据法律、法规、规章的规定和管理工作需要，制定年度行政检查工作计划", .require⟩
theorem cases_f9422a839238_30 : Cases norm_f9422a839238_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　实施行政事业性收费的行政管理部门应当依法取得《收费许可证》。 -/
def norm_f9422a839238_40 : Norm := ⟨"实施行政事业性收费的行政管理部门", "依法取得《收费许可证》", .require⟩
theorem cases_f9422a839238_40 : Cases norm_f9422a839238_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法机关应当依法打击危害公共安全、扰乱社会秩序和破坏社会主义市场经济秩序等违法犯罪活动，维护良好的社会治安环境和社会主义市场经济秩序。 -/
def norm_f9422a839238_47 : Norm := ⟨"司法机关", "依法打击危害公共安全、扰乱社会秩序和破坏社会主义市场经济秩序等违法犯罪活动，维护良好的社会治安环境和社会主义市场经济秩序", .require⟩
theorem cases_f9422a839238_47 : Cases norm_f9422a839238_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　司法机关应当加强对其工作人员的考核和管理，严格执法，文明执法。 -/
def norm_f9422a839238_49 : Norm := ⟨"司法机关", "加强对其工作人员的考核和管理，严格执法，文明执法", .require⟩
theorem cases_f9422a839238_49 : Cases norm_f9422a839238_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　人民代表大会及其常务委员会应当加强对本级行政机关、司法机关与投资环境有关行为的监督，听取贯彻实施本条例的情况汇报，开展调查、视察，依法实行个案监督和执法检查。 -/
def norm_f9422a839238_55 : Norm := ⟨"人民代表大会及其常务委员会", "加强对本级行政机关、司法机关与投资环境有关行为的监督，听取贯彻实施本条例的情况汇报，开展调查、视察，依法实行个案监督和执法检查", .require⟩
theorem cases_f9422a839238_55 : Cases norm_f9422a839238_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府应当加强对所属行政管理部门及其下级人民政府实施本条例情况的监督检查，对实施本条例存在的问题及时依法纠正。 -/
def norm_f9422a839238_56 : Norm := ⟨"各级人民政府", "加强对所属行政管理部门及其下级人民政府实施本条例情况的监督检查，对实施本条例存在的问题及时依法纠正", .require⟩
theorem cases_f9422a839238_56 : Cases norm_f9422a839238_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　新闻单位应当加强优化投资环境的舆论监督。 -/
def norm_f9422a839238_58 : Norm := ⟨"新闻单位", "加强优化投资环境的舆论监督", .require⟩
theorem cases_f9422a839238_58 : Cases norm_f9422a839238_58 .aligned .opposed := obligation _ _

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
-/
/- 原文节选　第七条　新型墙体材料管理机构应当加强对新型墙体材料研究开发、生产、推广使用的指导和宣传，做好信息交流和业务培训等服务工作，受理和处理有关举报或者投诉。 -/
def norm_7bbd16edca40_7 : Norm := ⟨"新型墙体材料管理机构", "加强对新型墙体材料研究开发、生产、推广使用的指导和宣传，做好信息交流和业务培训等服务工作，受理和处理有关举报或者投诉", .require⟩
theorem cases_7bbd16edca40_7 : Cases norm_7bbd16edca40_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　新型墙体材料生产企业应当按照国家和省的有关规定如实填报生产、销售情况统计报表。 -/
def norm_7bbd16edca40_10 : Norm := ⟨"新型墙体材料生产企业", "按照国家和省的有关规定如实填报生产、销售情况统计报表", .require⟩
theorem cases_7bbd16edca40_10 : Cases norm_7bbd16edca40_10 .aligned .opposed := obligation _ _

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
-/
/- 原文节选　第六十七条　市人民代表大会常务委员会法制工作机构应当将已公布施行的地方性法规定期汇编成册。 -/
def norm_3147a4f1ca12_67 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "将已公布施行的地方性法规定期汇编成册", .require⟩
theorem cases_3147a4f1ca12_67 : Cases norm_3147a4f1ca12_67 .aligned .opposed := obligation _ _

/- 《南昌市国有企业法定代表人任期经济责任审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36
-/
/- 原文节选　第十二条　审计人员应当具备与实施国有企业法定代表人任期经济责任审计工作相适应的专业知识和业务能力。 -/
def norm_6ffb79feadb0_12 : Norm := ⟨"审计人员", "具备与实施国有企业法定代表人任期经济责任审计工作相适应的专业知识和业务能力", .require⟩
theorem cases_6ffb79feadb0_12 : Cases norm_6ffb79feadb0_12 .aligned .opposed := obligation _ _

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
-/
/- 原文节选　第八条　市人民政府发展改革部门应当在市人民代表大会举行的一个月前，将经市人民政府审定的计划草案的主要内容提交市人民代表大会财政经济委员会进行初步审查。 -/
def norm_16199372f0d1_8 : Norm := ⟨"市人民政府发展改革部门", "在市人民代表大会举行的一个月前，将经市人民政府审定的计划草案的主要内容提交市人民代表大会财政经济委员会进行初步审查", .require⟩
theorem cases_16199372f0d1_8 : Cases norm_16199372f0d1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会财政经济委员会应当在收到计划草案的主要内容的10日内，向市人民政府发展改革部门通报初步审查的意见、建议。 -/
def norm_16199372f0d1_11 : Norm := ⟨"市人民代表大会财政经济委员会", "在收到计划草案的主要内容的10日内，向市人民政府发展改革部门通报初步审查的意见、建议", .require⟩
theorem cases_16199372f0d1_11 : Cases norm_16199372f0d1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府有关部门应当按月将经济运行情况分析和月报表及相关资料及时报送市人民代表大会财政经济委员会。 -/
def norm_16199372f0d1_14 : Norm := ⟨"市人民政府有关部门", "按月将经济运行情况分析和月报表及相关资料及时报送市人民代表大会财政经济委员会", .require⟩
theorem cases_16199372f0d1_14 : Cases norm_16199372f0d1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在每年第三季度将本年度上一阶段年度计划执行情况的报告提请市人民代表大会常务委员会审议。 -/
def norm_16199372f0d1_15 : Norm := ⟨"市人民政府", "在每年第三季度将本年度上一阶段年度计划执行情况的报告提请市人民代表大会常务委员会审议", .require⟩
theorem cases_16199372f0d1_15 : Cases norm_16199372f0d1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民代表大会常务委员会应当在听取市人民政府的计划调整方案和市人民代表大会财政经济委员会的初步审查报告后，经过审议，作出是否批准调整方案的决定。 -/
def norm_16199372f0d1_21 : Norm := ⟨"市人民代表大会常务委员会", "在听取市人民政府的计划调整方案和市人民代表大会财政经济委员会的初步审查报告后，经过审议，作出是否批准调整方案的决定", .require⟩
theorem cases_16199372f0d1_21 : Cases norm_16199372f0d1_21 .aligned .opposed := obligation _ _

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
-/
/- 原文节选　第三十条　客运管理机构应当加强对出租汽车的监督和检查。 -/
def norm_0f9b0e745a36_30 : Norm := ⟨"客运管理机构", "加强对出租汽车的监督和检查", .require⟩
theorem cases_0f9b0e745a36_30 : Cases norm_0f9b0e745a36_30 .aligned .opposed := obligation _ _

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
-/
/- 原文节选　第七条　市市政行政管理部门应当根据城市总体规划，编制市政工程设施发展规划，经市城市规划行政管理部门审核，报市人民政府批准后实施。 -/
def norm_626236e74fa5_7 : Norm := ⟨"市市政行政管理部门", "根据城市总体规划，编制市政工程设施发展规划，经市城市规划行政管理部门审核，报市人民政府批准后实施", .require⟩
theorem cases_626236e74fa5_7 : Cases norm_626236e74fa5_7 .aligned .opposed := obligation _ _

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
-/
/- 原文节选　第九条　公民应当热爱祖国、遵纪守法、诚信友善、文明礼貌、弘扬正气。 -/
def norm_ba6bf778f9ca_9 : Norm := ⟨"公民", "热爱祖国、遵纪守法、诚信友善、文明礼貌、弘扬正气", .require⟩
theorem cases_ba6bf778f9ca_9 : Cases norm_ba6bf778f9ca_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当培育良好家风，争创文明家庭，遵循尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结等家庭美德。 -/
def norm_ba6bf778f9ca_10 : Norm := ⟨"公民", "培育良好家风，争创文明家庭，遵循尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结等家庭美德", .require⟩
theorem cases_ba6bf778f9ca_10 : Cases norm_ba6bf778f9ca_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当遵循职业道德、商业道德规范，爱岗敬业，勤勉踏实。 -/
def norm_ba6bf778f9ca_11 : Norm := ⟨"公民", "遵循职业道德、商业道德规范，爱岗敬业，勤勉踏实", .require⟩
theorem cases_ba6bf778f9ca_11 : Cases norm_ba6bf778f9ca_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明旅游，爱护名胜古迹、文物和其他重要历史文化遗产，服从景区景点工作人员引导、管理，不从事危及他人以及自身人身财产安全的活动。 -/
def norm_ba6bf778f9ca_17 : Norm := ⟨"公民", "文明旅游，爱护名胜古迹、文物和其他重要历史文化遗产，服从景区景点工作人员引导、管理，不从事危及他人以及自身人身财产安全的活动", .require⟩
theorem cases_ba6bf778f9ca_17 : Cases norm_ba6bf778f9ca_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　租赁自行车等运营企业应当加强对车辆停放的管理，采取综合措施，规范用户停车行为，及时清理违规停放的车辆。 -/
def norm_ba6bf778f9ca_34 : Norm := ⟨"租赁自行车等运营企业", "加强对车辆停放的管理，采取综合措施，规范用户停车行为，及时清理违规停放的车辆", .require⟩
theorem cases_ba6bf778f9ca_34 : Cases norm_ba6bf778f9ca_34 .aligned .opposed := obligation _ _

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
-/
/- 原文节选　第六条　市人民政府生态环境主管部门应当按照国家规定，对在本市注册登记的重型柴油车逐步安装排放远程监控车载终端，并与排放远程监控管理系统联网。 -/
def norm_f786fecdf63c_6 : Norm := ⟨"市人民政府生态环境主管部门", "按照国家规定，对在本市注册登记的重型柴油车逐步安装排放远程监控车载终端，并与排放远程监控管理系统联网", .require⟩
theorem cases_f786fecdf63c_6 : Cases norm_f786fecdf63c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府生态环境主管部门应当加强机动车和非道路移动机械排放污染防治的信息化建设，会同公安机关交通管理、住房和城乡建设、市场监督管理、交通运输、城市管理、农业农村、水利、林业等有关部门，建立包含基础数据、排放检验、维修治理等在内的信息共享机制。 -/
def norm_f786fecdf63c_12 : Norm := ⟨"市人民政府生态环境主管部门", "加强机动车和非道路移动机械排放污染防治的信息化建设，会同公安机关交通管理、住房和城乡建设、市场监督管理、交通运输、城市管理、农业农村、水利、林业等有关部门，建立包含基础数据、排放检验、维修治理等在内的信息共享机制", .require⟩
theorem cases_f786fecdf63c_12 : Cases norm_f786fecdf63c_12 .aligned .opposed := obligation _ _

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
-/
/- 原文节选　第六条　市林业行政主管部门应当根据全市土地利用总体规划和森林资源的总体状况，制定全市森林公园发展规划，报市人民政府批准后实施。 -/
def norm_edc15a268f3c_6 : Norm := ⟨"市林业行政主管部门", "根据全市土地利用总体规划和森林资源的总体状况，制定全市森林公园发展规划，报市人民政府批准后实施", .require⟩
theorem cases_edc15a268f3c_6 : Cases norm_edc15a268f3c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　森林公园经营机构应当自设立森林公园之日起一年内完成森林公园总体规划的编制。 -/
def norm_edc15a268f3c_9 : Norm := ⟨"森林公园经营机构", "自设立森林公园之日起一年内完成森林公园总体规划的编制", .require⟩
theorem cases_edc15a268f3c_9 : Cases norm_edc15a268f3c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　森林公园经营机构应当做好森林防火、森林病虫害防治和安全管理工作，划定禁火区、建立防火隔离带和设置防火标志牌，在危险地段、野兽出没和有害生物生长区域设置安全设施、警示标志和防范说明。 -/
def norm_edc15a268f3c_12 : Norm := ⟨"森林公园经营机构", "做好森林防火、森林病虫害防治和安全管理工作，划定禁火区、建立防火隔离带和设置防火标志牌，在危险地段、野兽出没和有害生物生长区域设置安全设施、警示标志和防范说明", .require⟩
theorem cases_edc15a268f3c_12 : Cases norm_edc15a268f3c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　森林公园经营机构应当对园内的古树、名木、古建筑、历史遗迹等进行编号登记，建立档案，设置保护设施。 -/
def norm_edc15a268f3c_13 : Norm := ⟨"森林公园经营机构", "对园内的古树、名木、古建筑、历史遗迹等进行编号登记，建立档案，设置保护设施", .require⟩
theorem cases_edc15a268f3c_13 : Cases norm_edc15a268f3c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　森林公园经营机构应当培育多树种、多层次、乔灌藤草相结合的森林景观，保护具有地方特色的植物群落，提高游览观光价值和综合功能。 -/
def norm_edc15a268f3c_14 : Norm := ⟨"森林公园经营机构", "培育多树种、多层次、乔灌藤草相结合的森林景观，保护具有地方特色的植物群落，提高游览观光价值和综合功能", .require⟩
theorem cases_edc15a268f3c_14 : Cases norm_edc15a268f3c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　森林公园经营机构应当对森林公园内的旅游、服务网点统一规划、合理布局。 -/
def norm_edc15a268f3c_17 : Norm := ⟨"森林公园经营机构", "对森林公园内的旅游、服务网点统一规划、合理布局", .require⟩
theorem cases_edc15a268f3c_17 : Cases norm_edc15a268f3c_17 .aligned .opposed := obligation _ _

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
-/
/- 原文节选　第四条　本市各级人民政府应当加强对殡葬管理工作的领导，把新建和改造殡仪馆、火葬场、骨灰堂、公墓等殡葬设施纳入城乡建设规划和基本建设计划，建立殡葬工作目标管理责任制，加大殡葬改革的力度。 -/
def norm_0929beb286f5_4 : Norm := ⟨"本市各级人民政府", "加强对殡葬管理工作的领导，把新建和改造殡仪馆、火葬场、骨灰堂、公墓等殡葬设施纳入城乡建设规划和基本建设计划，建立殡葬工作目标管理责任制，加大殡葬改革的力度", .require⟩
theorem cases_0929beb286f5_4 : Cases norm_0929beb286f5_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政主管部门应当根据实际需要统一规划、建设骨灰堂、骨灰壁、骨灰塔等骨灰安置设施。 -/
def norm_0929beb286f5_29 : Norm := ⟨"民政主管部门", "根据实际需要统一规划、建设骨灰堂、骨灰壁、骨灰塔等骨灰安置设施", .require⟩
theorem cases_0929beb286f5_29 : Cases norm_0929beb286f5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公墓管理单位应当加强对公墓内设施的维护管理，维持墓区秩序，提高服务质量。 -/
def norm_0929beb286f5_34 : Norm := ⟨"公墓管理单位", "加强对公墓内设施的维护管理，维持墓区秩序，提高服务质量", .require⟩
theorem cases_0929beb286f5_34 : Cases norm_0929beb286f5_34 .aligned .opposed := obligation _ _

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
-/
/- 原文节选　第八条　市滕王阁管理部门应当加强对景区的管理，保持滕王阁主楼及其配套建筑和园林设施完好，做好防火安全工作，维护环境卫生，改善游览条件和服务设施。 -/
def norm_93f65d7999e0_8 : Norm := ⟨"市滕王阁管理部门", "加强对景区的管理，保持滕王阁主楼及其配套建筑和园林设施完好，做好防火安全工作，维护环境卫生，改善游览条件和服务设施", .require⟩
theorem cases_93f65d7999e0_8 : Cases norm_93f65d7999e0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　进入景区的游客和其他人员应当遵守景区管理规定，爱护国家财产，维护环境卫生和公共秩序。 -/
def norm_93f65d7999e0_11 : Norm := ⟨"进入景区的游客和其他人员", "遵守景区管理规定，爱护国家财产，维护环境卫生和公共秩序", .require⟩
theorem cases_93f65d7999e0_11 : Cases norm_93f65d7999e0_11 .aligned .opposed := obligation _ _

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
-/
/- 原文节选　第十四条　爱国卫生组织应当根据本区域病媒生物活动规律，组织指导病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。 -/
def norm_467c592e8ec3_14 : Norm := ⟨"爱国卫生组织", "根据本区域病媒生物活动规律，组织指导病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行", .require⟩
theorem cases_467c592e8ec3_14 : Cases norm_467c592e8ec3_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　中小学校应当按照国家和省有关要求开设健康教育课程，加强师生心理辅导，并按照国家体育锻炼标准，保证学生在校期间的室外体育活动时间，引导师生养成健康的行为习惯和生活方式。 -/
def norm_467c592e8ec3_22 : Norm := ⟨"中小学校", "按照国家和省有关要求开设健康教育课程，加强师生心理辅导，并按照国家体育锻炼标准，保证学生在校期间的室外体育活动时间，引导师生养成健康的行为习惯和生活方式", .require⟩
theorem cases_467c592e8ec3_22 : Cases norm_467c592e8ec3_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市爱卫会成员单位应当建立健全本单位爱国卫生工作制度，加强部门协作配合，指导、督促、检查本行业、本系统爱国卫生工作。 -/
def norm_467c592e8ec3_33 : Norm := ⟨"市爱卫会成员单位", "建立健全本单位爱国卫生工作制度，加强部门协作配合，指导、督促、检查本行业、本系统爱国卫生工作", .require⟩
theorem cases_467c592e8ec3_33 : Cases norm_467c592e8ec3_33 .aligned .opposed := obligation _ _

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
-/
/- 原文节选　第十一条　政府有关部门应当在生产建设和发展资金中安排一定比例的资金，用于科学技术研究开发和科学技术成果转化。 -/
def norm_6314b74d9d4b_11 : Norm := ⟨"政府有关部门", "在生产建设和发展资金中安排一定比例的资金，用于科学技术研究开发和科学技术成果转化", .require⟩
theorem cases_6314b74d9d4b_11 : Cases norm_6314b74d9d4b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　科学研究机构应当从税后利润中提取一定比例的资金，用于研究开发的再投入。 -/
def norm_6314b74d9d4b_14 : Norm := ⟨"科学研究机构", "从税后利润中提取一定比例的资金，用于研究开发的再投入", .require⟩
theorem cases_6314b74d9d4b_14 : Cases norm_6314b74d9d4b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　科学技术行政部门应当会同有关部门做好科学技术贷款项目的立项和管理工作，协助金融机构做好科学技术贷款的审查、投放和回收工作。 -/
def norm_6314b74d9d4b_25 : Norm := ⟨"科学技术行政部门", "会同有关部门做好科学技术贷款项目的立项和管理工作，协助金融机构做好科学技术贷款的审查、投放和回收工作", .require⟩
theorem cases_6314b74d9d4b_25 : Cases norm_6314b74d9d4b_25 .aligned .opposed := obligation _ _

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
-/
/- 原文节选　第七条　市人民政府应当在常务会议审议通过后，向市人民代表大会常务委员会提出授予荣誉市民称号的议案。 -/
def norm_84a2604601ac_7 : Norm := ⟨"市人民政府", "在常务会议审议通过后，向市人民代表大会常务委员会提出授予荣誉市民称号的议案", .require⟩
theorem cases_84a2604601ac_7 : Cases norm_84a2604601ac_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府及相关部门应当加强对荣誉市民先进事迹的宣传报道，通过不定期召开座谈会、组织专题调研、赴异地交流活动等方式加强与荣誉市民的沟通和联系，并向荣誉市民提供本市经济社会发展有关信息，听取荣誉市民的意见和建议。 -/
def norm_84a2604601ac_11 : Norm := ⟨"市人民政府及相关部门", "加强对荣誉市民先进事迹的宣传报道，通过不定期召开座谈会、组织专题调研、赴异地交流活动等方式加强与荣誉市民的沟通和联系，并向荣誉市民提供本市经济社会发展有关信息，听取荣誉市民的意见和建议", .require⟩
theorem cases_84a2604601ac_11 : Cases norm_84a2604601ac_11 .aligned .opposed := obligation _ _

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
-/
/- 原文节选　第十一条　开发区管委会和有关行政管理部门应当建立畅通、高效的投诉处理机制，及时解决单位和个人反映的问题。 -/
def norm_7a9ee90f8115_11 : Norm := ⟨"开发区管委会和有关行政管理部门", "建立畅通、高效的投诉处理机制，及时解决单位和个人反映的问题", .require⟩
theorem cases_7a9ee90f8115_11 : Cases norm_7a9ee90f8115_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　开发区的企业应当依法设置会计账簿，进行核算，按照有关规定报送会计报表和统计报表，并依法接受监督。 -/
def norm_7a9ee90f8115_17 : Norm := ⟨"开发区的企业", "依法设置会计账簿，进行核算，按照有关规定报送会计报表和统计报表，并依法接受监督", .require⟩
theorem cases_7a9ee90f8115_17 : Cases norm_7a9ee90f8115_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开发区的企业应当依照国家和省、市关于劳动保护的规定，为职工提供安全、卫生的工作条件，保障职工的合法权益。 -/
def norm_7a9ee90f8115_18 : Norm := ⟨"开发区的企业", "依照国家和省、市关于劳动保护的规定，为职工提供安全、卫生的工作条件，保障职工的合法权益", .require⟩
theorem cases_7a9ee90f8115_18 : Cases norm_7a9ee90f8115_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当安排专项经费或者以其他形式，重点支持开发区基础设施建设和维护。 -/
def norm_7a9ee90f8115_24 : Norm := ⟨"市人民政府", "安排专项经费或者以其他形式，重点支持开发区基础设施建设和维护", .require⟩
theorem cases_7a9ee90f8115_24 : Cases norm_7a9ee90f8115_24 .aligned .opposed := obligation _ _

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
-/
/- 原文节选　第八条　本市各级人民政府及其有关行政管理部门应当为组织和个人在高新区从事技术创新、创业活动提供优质、高效、便捷的服务，建设有利于创新、创业的良好环境。 -/
def norm_047e107cf487_8 : Norm := ⟨"本市各级人民政府及其有关行政管理部门", "为组织和个人在高新区从事技术创新、创业活动提供优质、高效、便捷的服务，建设有利于创新、创业的良好环境", .require⟩
theorem cases_047e107cf487_8 : Cases norm_047e107cf487_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府有关行政管理部门和高新区所在地的区人民政府应当支持和配合高新区管理机构的工作。 -/
def norm_047e107cf487_10 : Norm := ⟨"市人民政府有关行政管理部门和高新区所在地的区人民政府", "支持和配合高新区管理机构的工作", .require⟩
theorem cases_047e107cf487_10 : Cases norm_047e107cf487_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　高新区管理机构应当安排专项扶持资金，支持高新技术企业和其他市场主体从事技术创新活动。 -/
def norm_047e107cf487_30 : Norm := ⟨"高新区管理机构", "安排专项扶持资金，支持高新技术企业和其他市场主体从事技术创新活动", .require⟩
theorem cases_047e107cf487_30 : Cases norm_047e107cf487_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　高新区管理机构和有关行政管理部门应当公开有关行政审批的条件、时限和程序以及有关高新区的政务和服务信息，对高新技术企业的业务优先予以办理。 -/
def norm_047e107cf487_42 : Norm := ⟨"高新区管理机构和有关行政管理部门", "公开有关行政审批的条件、时限和程序以及有关高新区的政务和服务信息，对高新技术企业的业务优先予以办理", .require⟩
theorem cases_047e107cf487_42 : Cases norm_047e107cf487_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　高新区管理机构应当会同市城市规划行政管理部门，根据城市总体规划及高新区的发展需要，编制高新区规划，报市人民政府批准后实施。 -/
def norm_047e107cf487_45 : Norm := ⟨"高新区管理机构", "会同市城市规划行政管理部门，根据城市总体规划及高新区的发展需要，编制高新区规划，报市人民政府批准后实施", .require⟩
theorem cases_047e107cf487_45 : Cases norm_047e107cf487_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当安排专项经费或者以其他形式，重点支持高新区基础设施建设。 -/
def norm_047e107cf487_47 : Norm := ⟨"市人民政府", "安排专项经费或者以其他形式，重点支持高新区基础设施建设", .require⟩
theorem cases_047e107cf487_47 : Cases norm_047e107cf487_47 .aligned .opposed := obligation _ _

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
-/
/- 原文节选　第十条　市人民政府商务主管部门应当会同自然资源主管部门，组织编制农贸市场建设专项规划，报市人民政府批准后公布实施。 -/
def norm_738bdd90df0a_10 : Norm := ⟨"市人民政府商务主管部门", "会同自然资源主管部门，组织编制农贸市场建设专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_738bdd90df0a_10 : Cases norm_738bdd90df0a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府商务主管部门应当会同有关部门制定农贸市场建设规范和验收规范，报市人民政府批准后公布实施。 -/
def norm_738bdd90df0a_12 : Norm := ⟨"市人民政府商务主管部门", "会同有关部门制定农贸市场建设规范和验收规范，报市人民政府批准后公布实施", .require⟩
theorem cases_738bdd90df0a_12 : Cases norm_738bdd90df0a_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当统筹规划、科学引导，实行活禽集中屠宰、检验检疫，推进禽类产品冷鲜供应体系建设。 -/
def norm_738bdd90df0a_33 : Norm := ⟨"市人民政府", "统筹规划、科学引导，实行活禽集中屠宰、检验检疫，推进禽类产品冷鲜供应体系建设", .require⟩
theorem cases_738bdd90df0a_33 : Cases norm_738bdd90df0a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　场内经营者和消费者应当根据农贸市场管理规定，在指定的区域内有序停放车辆。 -/
def norm_738bdd90df0a_36 : Norm := ⟨"场内经营者和消费者", "根据农贸市场管理规定，在指定的区域内有序停放车辆", .require⟩
theorem cases_738bdd90df0a_36 : Cases norm_738bdd90df0a_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　负有农贸市场监督管理职责的有关部门应当加强部门协作配合和信息共享，形成常态化监督管理机制。 -/
def norm_738bdd90df0a_47 : Norm := ⟨"负有农贸市场监督管理职责的有关部门", "加强部门协作配合和信息共享，形成常态化监督管理机制", .require⟩
theorem cases_738bdd90df0a_47 : Cases norm_738bdd90df0a_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市人民政府商务主管部门应当制定本市中心城区和县中心城区的农贸市场具体名录并向社会公布。 -/
def norm_738bdd90df0a_48 : Norm := ⟨"市人民政府商务主管部门", "制定本市中心城区和县中心城区的农贸市场具体名录并向社会公布", .require⟩
theorem cases_738bdd90df0a_48 : Cases norm_738bdd90df0a_48 .aligned .opposed := obligation _ _

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
-/
/- 原文节选　第七条　备案审查工作机构应当加强规范性文件主动审查工作，围绕党中央决策部署、国家重大改革和政策调整以及本省、本市重点工作，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量。 -/
def norm_9c1d506c6f19_7 : Norm := ⟨"备案审查工作机构", "加强规范性文件主动审查工作，围绕党中央决策部署、国家重大改革和政策调整以及本省、本市重点工作，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量", .require⟩
theorem cases_9c1d506c6f19_7 : Cases norm_9c1d506c6f19_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民代表大会常务委员会应当坚持备案审查工作与代表工作相结合，邀请代表参与调研等工作，认真办理代表议案、建议，回应代表关切。 -/
def norm_9c1d506c6f19_17 : Norm := ⟨"市人民代表大会常务委员会", "坚持备案审查工作与代表工作相结合，邀请代表参与调研等工作，认真办理代表议案、建议，回应代表关切", .require⟩
theorem cases_9c1d506c6f19_17 : Cases norm_9c1d506c6f19_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　备案审查工作机构应当建立规范性文件备案审查工作情况沟通协调和信息交流机制，定期汇总相关工作情况和统计相关数据。 -/
def norm_9c1d506c6f19_18 : Norm := ⟨"备案审查工作机构", "建立规范性文件备案审查工作情况沟通协调和信息交流机制，定期汇总相关工作情况和统计相关数据", .require⟩
theorem cases_9c1d506c6f19_18 : Cases norm_9c1d506c6f19_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　备案审查工作机构应当建立规范性文件备案审查案例指导制度，开展备案审查案例选编和交流工作，并根据需要向社会公布典型案例。 -/
def norm_9c1d506c6f19_20 : Norm := ⟨"备案审查工作机构", "建立规范性文件备案审查案例指导制度，开展备案审查案例选编和交流工作，并根据需要向社会公布典型案例", .require⟩
theorem cases_9c1d506c6f19_20 : Cases norm_9c1d506c6f19_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民代表大会常务委员会应当加强对县（区）人民代表大会常务委员会规范性文件备案审查工作的联系和指导，通过座谈会、业务培训、案例交流等方式，提升备案审查工作能力和质量。 -/
def norm_9c1d506c6f19_21 : Norm := ⟨"市人民代表大会常务委员会", "加强对县（区）人民代表大会常务委员会规范性文件备案审查工作的联系和指导，通过座谈会、业务培训、案例交流等方式，提升备案审查工作能力和质量", .require⟩
theorem cases_9c1d506c6f19_21 : Cases norm_9c1d506c6f19_21 .aligned .opposed := obligation _ _

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
-/
/- 原文节选　第四十条　特定问题调查委员会应当向常务委员会提出调查报告。 -/
def norm_07f4f70e32f7_40 : Norm := ⟨"特定问题调查委员会", "向常务委员会提出调查报告", .require⟩
theorem cases_07f4f70e32f7_40 : Cases norm_07f4f70e32f7_40 .aligned .opposed := obligation _ _

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
-/
/- 原文节选　第五条　市人民政府应当建立低碳发展决策和协调机制，决策低碳发展中的重大事项，协调解决低碳发展中的重大问题。 -/
def norm_ee196aaff2f9_5 : Norm := ⟨"市人民政府", "建立低碳发展决策和协调机制，决策低碳发展中的重大事项，协调解决低碳发展中的重大问题", .require⟩
theorem cases_ee196aaff2f9_5 : Cases norm_ee196aaff2f9_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市生态环境主管部门应当组织编制本市低碳城市发展规划和低碳发展年度实施方案，报市人民政府批准后施行。 -/
def norm_ee196aaff2f9_8 : Norm := ⟨"市生态环境主管部门", "组织编制本市低碳城市发展规划和低碳发展年度实施方案，报市人民政府批准后施行", .require⟩
theorem cases_ee196aaff2f9_8 : Cases norm_ee196aaff2f9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市生态环境主管部门应当会同有关部门制定本市低碳示范标准，报市人民政府批准后施行。 -/
def norm_ee196aaff2f9_10 : Norm := ⟨"市生态环境主管部门", "会同有关部门制定本市低碳示范标准，报市人民政府批准后施行", .require⟩
theorem cases_ee196aaff2f9_10 : Cases norm_ee196aaff2f9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市工业和信息化等部门应当根据国家、省有关淘汰落后产能政策要求，组织制定温室气体排放高、环境污染重、资源消耗大的生产技术、工艺、设备或者产品限期淘汰计划，并公布施行。 -/
def norm_ee196aaff2f9_13 : Norm := ⟨"市工业和信息化等部门", "根据国家、省有关淘汰落后产能政策要求，组织制定温室气体排放高、环境污染重、资源消耗大的生产技术、工艺、设备或者产品限期淘汰计划，并公布施行", .require⟩
theorem cases_ee196aaff2f9_13 : Cases norm_ee196aaff2f9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当对工业园区科学规划、合理布局，促进产城融合，形成资源共享、产品链延伸和副产品互换的产业共生网络，实现物质循环、能量多级利用和废物产生最小化。 -/
def norm_ee196aaff2f9_14 : Norm := ⟨"市人民政府", "对工业园区科学规划、合理布局，促进产城融合，形成资源共享、产品链延伸和副产品互换的产业共生网络，实现物质循环、能量多级利用和废物产生最小化", .require⟩
theorem cases_ee196aaff2f9_14 : Cases norm_ee196aaff2f9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市农业农村主管部门应当加强农业面源污染治理，推行农业清洁生产。 -/
def norm_ee196aaff2f9_16 : Norm := ⟨"市农业农村主管部门", "加强农业面源污染治理，推行农业清洁生产", .require⟩
theorem cases_ee196aaff2f9_16 : Cases norm_ee196aaff2f9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市生态环境主管部门应当组织开展低碳示范创建工作，鼓励创建低碳经济示范区、低碳示范城镇、低碳示范企业、低碳示范社区、低碳示范学校等示范单位。 -/
def norm_ee196aaff2f9_19 : Norm := ⟨"市生态环境主管部门", "组织开展低碳示范创建工作，鼓励创建低碳经济示范区、低碳示范城镇、低碳示范企业、低碳示范社区、低碳示范学校等示范单位", .require⟩
theorem cases_ee196aaff2f9_19 : Cases norm_ee196aaff2f9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设部门应当加强公共建筑能耗监测、能源统计、能源审计、能效公示的节能监管体系建设，推动节能改造与运行管理。 -/
def norm_ee196aaff2f9_24 : Norm := ⟨"建设部门", "加强公共建筑能耗监测、能源统计、能源审计、能效公示的节能监管体系建设，推动节能改造与运行管理", .require⟩
theorem cases_ee196aaff2f9_24 : Cases norm_ee196aaff2f9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当组织生态环境、自然资源、农业农村、林业、建设等有关部门定期组织开展土壤环境现状调查。 -/
def norm_ee196aaff2f9_26 : Norm := ⟨"市人民政府", "组织生态环境、自然资源、农业农村、林业、建设等有关部门定期组织开展土壤环境现状调查", .require⟩
theorem cases_ee196aaff2f9_26 : Cases norm_ee196aaff2f9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当规划建设完整、便利的城市步行系统和绿道系统，为步行和非机动车出行提供便利。 -/
def norm_ee196aaff2f9_27 : Norm := ⟨"市人民政府", "规划建设完整、便利的城市步行系统和绿道系统，为步行和非机动车出行提供便利", .require⟩
theorem cases_ee196aaff2f9_27 : Cases norm_ee196aaff2f9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　餐饮经营者应当提供可循环使用筷子。 -/
def norm_ee196aaff2f9_34 : Norm := ⟨"餐饮经营者", "提供可循环使用筷子", .require⟩
theorem cases_ee196aaff2f9_34 : Cases norm_ee196aaff2f9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建设垃圾分类处理设施，鼓励和引导市民分类投放生活垃圾，遵守废弃电器电子产品等固体废弃物的回收处理规定。 -/
def norm_ee196aaff2f9_36 : Norm := ⟨"市人民政府", "建设垃圾分类处理设施，鼓励和引导市民分类投放生活垃圾，遵守废弃电器电子产品等固体废弃物的回收处理规定", .require⟩
theorem cases_ee196aaff2f9_36 : Cases norm_ee196aaff2f9_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当将低碳发展内容纳入目标管理考核体系。 -/
def norm_ee196aaff2f9_49 : Norm := ⟨"市人民政府", "将低碳发展内容纳入目标管理考核体系", .require⟩
theorem cases_ee196aaff2f9_49 : Cases norm_ee196aaff2f9_49 .aligned .opposed := obligation _ _

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
-/
/- 原文节选　第七条　市人民政府应当加强对住房公积金管理工作的领导。 -/
def norm_f9e05c0efb2a_7 : Norm := ⟨"市人民政府", "加强对住房公积金管理工作的领导", .require⟩
theorem cases_f9e05c0efb2a_7 : Cases norm_f9e05c0efb2a_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市财政部门应当对住房公积金的归集、提取和使用情况进行监督，并向管委会通报。 -/
def norm_f9e05c0efb2a_32 : Norm := ⟨"市财政部门", "对住房公积金的归集、提取和使用情况进行监督，并向管委会通报", .require⟩
theorem cases_f9e05c0efb2a_32 : Cases norm_f9e05c0efb2a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市审计部门应当每年对住房公积金的归集、使用和管理中心的财务收支、管理费用支出等情况进行审计监督。 -/
def norm_f9e05c0efb2a_33 : Norm := ⟨"市审计部门", "每年对住房公积金的归集、使用和管理中心的财务收支、管理费用支出等情况进行审计监督", .require⟩
theorem cases_f9e05c0efb2a_33 : Cases norm_f9e05c0efb2a_33 .aligned .opposed := obligation _ _

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
-/
/- 原文节选　第七条　公园经营管理单位应当根据城市绿地系统规划和公园设计规范，组织编制公园建设发展规划。 -/
def norm_448c2ac7e967_7 : Norm := ⟨"公园经营管理单位", "根据城市绿地系统规划和公园设计规范，组织编制公园建设发展规划", .require⟩
theorem cases_448c2ac7e967_7 : Cases norm_448c2ac7e967_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　规划行政主管部门应当会同园林行政主管部门划定公园的外围保护地带。 -/
def norm_448c2ac7e967_10 : Norm := ⟨"规划行政主管部门", "会同园林行政主管部门划定公园的外围保护地带", .require⟩
theorem cases_448c2ac7e967_10 : Cases norm_448c2ac7e967_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得占用公园用地。 -/
def norm_448c2ac7e967_14 : Norm := ⟨"任何单位和个人", "占用公园用地", .forbid⟩
theorem cases_448c2ac7e967_14 : Cases norm_448c2ac7e967_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　公园经营管理单位应当在公园内设置游园示意图、服务指示牌、游客须知、警示牌等公共信息标识。 -/
def norm_448c2ac7e967_16 : Norm := ⟨"公园经营管理单位", "在公园内设置游园示意图、服务指示牌、游客须知、警示牌等公共信息标识", .require⟩
theorem cases_448c2ac7e967_16 : Cases norm_448c2ac7e967_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公园经营管理单位应当加强公园内安全管理，落实防范措施，保障游客安全。 -/
def norm_448c2ac7e967_17 : Norm := ⟨"公园经营管理单位", "加强公园内安全管理，落实防范措施，保障游客安全", .require⟩
theorem cases_448c2ac7e967_17 : Cases norm_448c2ac7e967_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公园经营管理单位应当加强公园内环境卫生管理，落实环境卫生责任制度，保持公园环境整洁、水体清洁。 -/
def norm_448c2ac7e967_18 : Norm := ⟨"公园经营管理单位", "加强公园内环境卫生管理，落实环境卫生责任制度，保持公园环境整洁、水体清洁", .require⟩
theorem cases_448c2ac7e967_18 : Cases norm_448c2ac7e967_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公园经营管理单位应当按照统一规划、控制规模、限制数量、合理布局、方便游客的原则设置公园内的商业经营点。 -/
def norm_448c2ac7e967_19 : Norm := ⟨"公园经营管理单位", "按照统一规划、控制规模、限制数量、合理布局、方便游客的原则设置公园内的商业经营点", .require⟩
theorem cases_448c2ac7e967_19 : Cases norm_448c2ac7e967_19 .aligned .opposed := obligation _ _

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
-/
/- 原文节选　第六条　居（村）民委员会应当协助有关部门开展养犬管理工作，对居（村）民进行宣传教育，劝阻违法养犬行为，调解养犬纠纷。 -/
def norm_9646b249413f_6 : Norm := ⟨"居（村）民委员会", "协助有关部门开展养犬管理工作，对居（村）民进行宣传教育，劝阻违法养犬行为，调解养犬纠纷", .require⟩
theorem cases_9646b249413f_6 : Cases norm_9646b249413f_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关和畜牧兽医部门应当将犬只的狂犬病免疫接种与养犬登记发证设置在同一场所，并向社会公布办理地点。 -/
def norm_9646b249413f_20 : Norm := ⟨"公安机关和畜牧兽医部门", "将犬只的狂犬病免疫接种与养犬登记发证设置在同一场所，并向社会公布办理地点", .require⟩
theorem cases_9646b249413f_20 : Cases norm_9646b249413f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当建立重点管理区养犬管理信息系统和养犬管理电子档案，与畜牧兽医、城市管理行政执法、卫生和计划生育等部门以及街道办事处、镇（乡）人民政府、居（村）民委员会、物业服务企业信息共享，为社会公众提供相关管理和服务信息。 -/
def norm_9646b249413f_26 : Norm := ⟨"公安机关", "建立重点管理区养犬管理信息系统和养犬管理电子档案，与畜牧兽医、城市管理行政执法、卫生和计划生育等部门以及街道办事处、镇（乡）人民政府、居（村）民委员会、物业服务企业信息共享，为社会公众提供相关管理和服务信息", .require⟩
theorem cases_9646b249413f_26 : Cases norm_9646b249413f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当设立犬只收容场所，配备无害化处理设施，纳入本市公共设施建设体系。 -/
def norm_9646b249413f_36 : Norm := ⟨"市人民政府", "设立犬只收容场所，配备无害化处理设施，纳入本市公共设施建设体系", .require⟩
theorem cases_9646b249413f_36 : Cases norm_9646b249413f_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　开办犬只诊疗机构应当取得畜牧兽医部门颁发的动物诊疗许可证，并依法办理工商登记手续。 -/
def norm_9646b249413f_40 : Norm := ⟨"开办犬只诊疗机构", "取得畜牧兽医部门颁发的动物诊疗许可证，并依法办理工商登记手续", .require⟩
theorem cases_9646b249413f_40 : Cases norm_9646b249413f_40 .aligned .opposed := obligation _ _

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
-/
/- 原文节选　第五条　市人民政府应当加强对军山湖保护工作的领导和监督，加大对军山湖保护的投入。 -/
def norm_ec0337586ab5_5 : Norm := ⟨"市人民政府", "加强对军山湖保护工作的领导和监督，加大对军山湖保护的投入", .require⟩
theorem cases_ec0337586ab5_5 : Cases norm_ec0337586ab5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　进贤县人民政府应当将军山湖保护纳入国民经济和社会发展计划，建立军山湖保护资金投入和生态补偿机制。 -/
def norm_ec0337586ab5_6 : Norm := ⟨"进贤县人民政府", "将军山湖保护纳入国民经济和社会发展计划，建立军山湖保护资金投入和生态补偿机制", .require⟩
theorem cases_ec0337586ab5_6 : Cases norm_ec0337586ab5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　进贤县人民政府应当及时将批准的军山湖保护利用规划的主要内容向社会公布。 -/
def norm_ec0337586ab5_10 : Norm := ⟨"进贤县人民政府", "及时将批准的军山湖保护利用规划的主要内容向社会公布", .require⟩
theorem cases_ec0337586ab5_10 : Cases norm_ec0337586ab5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　进贤县水行政主管部门应当会同有关部门划定保护区和控制区的具体范围，设立保护标志，并在军山湖主要堤段和沿湖各村明显位置设置军山湖保护范围示意图。 -/
def norm_ec0337586ab5_11 : Norm := ⟨"进贤县水行政主管部门", "会同有关部门划定保护区和控制区的具体范围，设立保护标志，并在军山湖主要堤段和沿湖各村明显位置设置军山湖保护范围示意图", .require⟩
theorem cases_ec0337586ab5_11 : Cases norm_ec0337586ab5_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　进贤县水行政主管部门应当会同有关部门科学调度军山湖的水位，满足养殖、用水、调蓄的需要。 -/
def norm_ec0337586ab5_24 : Norm := ⟨"进贤县水行政主管部门", "会同有关部门科学调度军山湖的水位，满足养殖、用水、调蓄的需要", .require⟩
theorem cases_ec0337586ab5_24 : Cases norm_ec0337586ab5_24 .aligned .opposed := obligation _ _

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
-/
/- 原文节选　第十四条　城乡规划主管部门应当会同同级文化（文物）、房产等主管部门定期组织下一级人民政府和相关部门普查历史文化资源，发现具有保护价值的，及时向市名城管理机构提出将其列入保护名录的意见。 -/
def norm_1b54e1fab548_14 : Norm := ⟨"城乡规划主管部门", "会同同级文化（文物）、房产等主管部门定期组织下一级人民政府和相关部门普查历史文化资源，发现具有保护价值的，及时向市名城管理机构提出将其列入保护名录的意见", .require⟩
theorem cases_1b54e1fab548_14 : Cases norm_1b54e1fab548_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市名城管理机构应当建立保护名录档案和历史文化名城保护信息系统。 -/
def norm_1b54e1fab548_16 : Norm := ⟨"市名城管理机构", "建立保护名录档案和历史文化名城保护信息系统", .require⟩
theorem cases_1b54e1fab548_16 : Cases norm_1b54e1fab548_16 .aligned .opposed := obligation _ _

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
-/
/- 原文节选　第六条　城乡规划主管部门应当开展城乡规划研究，加强城乡规划信息、档案及数据库的建设和管理，创新管理方式，提高城乡规划的制定、实施和监督管理水平。 -/
def norm_452da1ed019b_6 : Norm := ⟨"城乡规划主管部门", "开展城乡规划研究，加强城乡规划信息、档案及数据库的建设和管理，创新管理方式，提高城乡规划的制定、实施和监督管理水平", .require⟩
theorem cases_452da1ed019b_6 : Cases norm_452da1ed019b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城乡规划主管部门应当根据有关法律、法规和国家、省有关技术标准和规定，结合实际，拟定本市城乡规划技术管理规定，经市人民政府批准后，报市人民代表大会常务委员会备案。 -/
def norm_452da1ed019b_7 : Norm := ⟨"市城乡规划主管部门", "根据有关法律、法规和国家、省有关技术标准和规定，结合实际，拟定本市城乡规划技术管理规定，经市人民政府批准后，报市人民代表大会常务委员会备案", .require⟩
theorem cases_452da1ed019b_7 : Cases norm_452da1ed019b_7 .aligned .opposed := obligation _ _

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
-/
/- 原文节选　第五条　市教育主管部门应当会同区人民政府和市自然资源等行政主管部门，根据城市总体规划、土地利用总体规划、分区规划和教育事业发展规划组织编制中小学校用地规划，报市人民政府批准。 -/
def norm_df496f307854_5 : Norm := ⟨"市教育主管部门", "会同区人民政府和市自然资源等行政主管部门，根据城市总体规划、土地利用总体规划、分区规划和教育事业发展规划组织编制中小学校用地规划，报市人民政府批准", .require⟩
theorem cases_df496f307854_5 : Cases norm_df496f307854_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得侵占中小学校用地或者擅自改变其用途。 -/
def norm_df496f307854_8 : Norm := ⟨"任何单位和个人", "侵占中小学校用地或者擅自改变其用途", .forbid⟩
theorem cases_df496f307854_8 : Cases norm_df496f307854_8 .opposed .aligned := prohibition _ _

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
-/
/- 原文节选　第八条　城市供水和节约用水主管部门应当会同环保、国土资源等行政管理部门根据城市总体规划、土地利用总体规划编制城市供水专项规划和节约用水专项规划，经城乡规划主管部门审核后，报本级人民政府批准实施。 -/
def norm_76fc65901529_8 : Norm := ⟨"城市供水和节约用水主管部门", "会同环保、国土资源等行政管理部门根据城市总体规划、土地利用总体规划编制城市供水专项规划和节约用水专项规划，经城乡规划主管部门审核后，报本级人民政府批准实施", .require⟩
theorem cases_76fc65901529_8 : Cases norm_76fc65901529_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市供水和节约用水主管部门应当参加建设单位组织的城市供水项目竣工验收。 -/
def norm_76fc65901529_11 : Norm := ⟨"城市供水和节约用水主管部门", "参加建设单位组织的城市供水项目竣工验收", .require⟩
theorem cases_76fc65901529_11 : Cases norm_76fc65901529_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自将自建设施供水管网与城市公共供水管网连接。 -/
def norm_76fc65901529_20 : Norm := ⟨"任何单位和个人", "擅自将自建设施供水管网与城市公共供水管网连接", .forbid⟩
theorem cases_76fc65901529_20 : Cases norm_76fc65901529_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　城市供水企业应当建立水质检验室，配备相应的检验技术人员和仪器设备，制定有关规章制度，按照规定对供水水质进行检测，保证供水水质符合国家规定的标准。 -/
def norm_76fc65901529_22 : Norm := ⟨"城市供水企业", "建立水质检验室，配备相应的检验技术人员和仪器设备，制定有关规章制度，按照规定对供水水质进行检测，保证供水水质符合国家规定的标准", .require⟩
theorem cases_76fc65901529_22 : Cases norm_76fc65901529_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市供水企业应当按照国家有关规定设置管网测压点，做好水压检测工作，确保水压符合国家规定的标准。 -/
def norm_76fc65901529_23 : Norm := ⟨"城市供水企业", "按照国家有关规定设置管网测压点，做好水压检测工作，确保水压符合国家规定的标准", .require⟩
theorem cases_76fc65901529_23 : Cases norm_76fc65901529_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市公共供水企业应当制定并公布供水服务标准，发布服务信息，设立查询电话，建立投诉处理制度，接受公众监督。 -/
def norm_76fc65901529_25 : Norm := ⟨"城市公共供水企业", "制定并公布供水服务标准，发布服务信息，设立查询电话，建立投诉处理制度，接受公众监督", .require⟩
theorem cases_76fc65901529_25 : Cases norm_76fc65901529_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市公共供水企业应当与用户签订城市供用水合同，明确双方的权利和义务。 -/
def norm_76fc65901529_26 : Norm := ⟨"城市公共供水企业", "与用户签订城市供用水合同，明确双方的权利和义务", .require⟩
theorem cases_76fc65901529_26 : Cases norm_76fc65901529_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市供水和节约用水主管部门应当根据城市节约用水专项规划编制城市年度节约用水计划，报本级人民政府批准后执行。 -/
def norm_76fc65901529_36 : Norm := ⟨"城市供水和节约用水主管部门", "根据城市节约用水专项规划编制城市年度节约用水计划，报本级人民政府批准后执行", .require⟩
theorem cases_76fc65901529_36 : Cases norm_76fc65901529_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市城市供水和节约用水主管部门应当定期向社会公布节水型工艺、设备、器具名录。 -/
def norm_76fc65901529_37 : Norm := ⟨"市城市供水和节约用水主管部门", "定期向社会公布节水型工艺、设备、器具名录", .require⟩
theorem cases_76fc65901529_37 : Cases norm_76fc65901529_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市供水和节约用水主管部门应当建立健全供水和节约用水统计制度。 -/
def norm_76fc65901529_39 : Norm := ⟨"城市供水和节约用水主管部门", "建立健全供水和节约用水统计制度", .require⟩
theorem cases_76fc65901529_39 : Cases norm_76fc65901529_39 .aligned .opposed := obligation _ _

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
-/
/- 原文节选　第六条　市交通运输主管部门应当根据城市总体规划，编制公共汽车电车客运发展规划，经市城乡规划主管部门审查，报市人民政府批准后组织实施。 -/
def norm_abe2e8cb0423_6 : Norm := ⟨"市交通运输主管部门", "根据城市总体规划，编制公共汽车电车客运发展规划，经市城乡规划主管部门审查，报市人民政府批准后组织实施", .require⟩
theorem cases_abe2e8cb0423_6 : Cases norm_abe2e8cb0423_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市交通运输主管部门应当会同有关部门根据公共汽车电车客运发展规划，制定公共汽车电车客运线网规划及客运服务设施建设规划，报市人民政府批准后组织实施。 -/
def norm_abe2e8cb0423_7 : Norm := ⟨"市交通运输主管部门", "会同有关部门根据公共汽车电车客运发展规划，制定公共汽车电车客运线网规划及客运服务设施建设规划，报市人民政府批准后组织实施", .require⟩
theorem cases_abe2e8cb0423_7 : Cases norm_abe2e8cb0423_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公共汽车电车客运经营者应当按照市交通运输主管部门规定的统一样式，在公共汽车电车站点设置站牌。 -/
def norm_abe2e8cb0423_13 : Norm := ⟨"公共汽车电车客运经营者", "按照市交通运输主管部门规定的统一样式，在公共汽车电车站点设置站牌", .require⟩
theorem cases_abe2e8cb0423_13 : Cases norm_abe2e8cb0423_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共汽车电车客运经营者应当对客运服务设施定期维修保养，严格管理，保证其技术、安全性能符合国家规定的标准。 -/
def norm_abe2e8cb0423_33 : Norm := ⟨"公共汽车电车客运经营者", "对客运服务设施定期维修保养，严格管理，保证其技术、安全性能符合国家规定的标准", .require⟩
theorem cases_abe2e8cb0423_33 : Cases norm_abe2e8cb0423_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得擅自迁移、拆除、占用客运服务设施。 -/
def norm_abe2e8cb0423_34 : Norm := ⟨"任何单位和个人", "擅自迁移、拆除、占用客运服务设施", .forbid⟩
theorem cases_abe2e8cb0423_34 : Cases norm_abe2e8cb0423_34 .opposed .aligned := prohibition _ _

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
-/
/- 原文节选　第十六条　地下管线工程建设单位应当委托有相应资质的设计单位进行地下管线工程设计。 -/
def norm_34d68d0bc6cb_16 : Norm := ⟨"地下管线工程建设单位", "委托有相应资质的设计单位进行地下管线工程设计", .require⟩
theorem cases_34d68d0bc6cb_16 : Cases norm_34d68d0bc6cb_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府政务数据主管部门应当结合行业实际差异化推动数字孪生技术在地下管线管理中的可视化应用。 -/
def norm_34d68d0bc6cb_31 : Norm := ⟨"市人民政府政务数据主管部门", "结合行业实际差异化推动数字孪生技术在地下管线管理中的可视化应用", .require⟩
theorem cases_34d68d0bc6cb_31 : Cases norm_34d68d0bc6cb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　管线单位应当结合实际，建设地下管线智能化感知和监控系统，在地下管线重要节点安装智能化感知设备，推进地下管线智能化管理。 -/
def norm_34d68d0bc6cb_33 : Norm := ⟨"管线单位", "结合实际，建设地下管线智能化感知和监控系统，在地下管线重要节点安装智能化感知设备，推进地下管线智能化管理", .require⟩
theorem cases_34d68d0bc6cb_33 : Cases norm_34d68d0bc6cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　管线单位应当加强对地下管线附属设施的管理和维护，在井盖上标明管线单位名称和相关专业标志。 -/
def norm_34d68d0bc6cb_34 : Norm := ⟨"管线单位", "加强对地下管线附属设施的管理和维护，在井盖上标明管线单位名称和相关专业标志", .require⟩
theorem cases_34d68d0bc6cb_34 : Cases norm_34d68d0bc6cb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　管线单位不得擅自废弃地下管线。 -/
def norm_34d68d0bc6cb_38 : Norm := ⟨"管线单位", "擅自废弃地下管线", .forbid⟩
theorem cases_34d68d0bc6cb_38 : Cases norm_34d68d0bc6cb_38 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　市人民政府住房城乡建设主管部门应当会同同级自然资源主管部门组织编制地下综合管廊专项规划，报市人民政府批准后实施。 -/
def norm_34d68d0bc6cb_39 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同同级自然资源主管部门组织编制地下综合管廊专项规划，报市人民政府批准后实施", .require⟩
theorem cases_34d68d0bc6cb_39 : Cases norm_34d68d0bc6cb_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建立健全地下管网综合管理信息系统，实现地下管线数据的动态采集、集中管理、信息共享和综合利用。 -/
def norm_34d68d0bc6cb_43 : Norm := ⟨"市人民政府", "建立健全地下管网综合管理信息系统，实现地下管线数据的动态采集、集中管理、信息共享和综合利用", .require⟩
theorem cases_34d68d0bc6cb_43 : Cases norm_34d68d0bc6cb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城建档案管理机构应当及时将地下管线测量成果数据录入地下管网综合管理信息系统，作为地下管线查询、利用和管理的依据。 -/
def norm_34d68d0bc6cb_48 : Norm := ⟨"城建档案管理机构", "及时将地下管线测量成果数据录入地下管网综合管理信息系统，作为地下管线查询、利用和管理的依据", .require⟩
theorem cases_34d68d0bc6cb_48 : Cases norm_34d68d0bc6cb_48 .aligned .opposed := obligation _ _

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
-/
/- 原文节选　第五条　市人民政府市容环境卫生主管部门应当根据城市总体规划编制市容和环境卫生事业发展规划、环境卫生设施建设规划，报市人民政府批准后组织实施。 -/
def norm_839286ba6fc9_5 : Norm := ⟨"市人民政府市容环境卫生主管部门", "根据城市总体规划编制市容和环境卫生事业发展规划、环境卫生设施建设规划，报市人民政府批准后组织实施", .require⟩
theorem cases_839286ba6fc9_5 : Cases norm_839286ba6fc9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强城市市容环境卫生科学知识的宣传，让公民提高环境卫生意识，养成良好的卫生习惯。 -/
def norm_839286ba6fc9_7 : Norm := ⟨"各级人民政府", "加强城市市容环境卫生科学知识的宣传，让公民提高环境卫生意识，养成良好的卫生习惯", .require⟩
theorem cases_839286ba6fc9_7 : Cases norm_839286ba6fc9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得在街道两侧和公共场地以及公共基础设施旁堆放物料、搭建建筑物、构筑物或者其他设施。 -/
def norm_839286ba6fc9_12 : Norm := ⟨"任何单位和个人", "在街道两侧和公共场地以及公共基础设施旁堆放物料、搭建建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_839286ba6fc9_12 : Cases norm_839286ba6fc9_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　任何单位和个人不得占用街道从事摆摊设点等经营活动、乱停乱放各种车辆。 -/
def norm_839286ba6fc9_13 : Norm := ⟨"任何单位和个人", "占用街道从事摆摊设点等经营活动、乱停乱放各种车辆", .forbid⟩
theorem cases_839286ba6fc9_13 : Cases norm_839286ba6fc9_13 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　市容环境卫生主管部门应当按照国家规定的标准组织建设公共厕所、垃圾转运站、垃圾处理场、粪便处理场，在街道两侧、公共广场设置果壳箱等环境卫生设施。 -/
def norm_839286ba6fc9_32 : Norm := ⟨"市容环境卫生主管部门", "按照国家规定的标准组织建设公共厕所、垃圾转运站、垃圾处理场、粪便处理场，在街道两侧、公共广场设置果壳箱等环境卫生设施", .require⟩
theorem cases_839286ba6fc9_32 : Cases norm_839286ba6fc9_32 .aligned .opposed := obligation _ _

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
-/
/- 原文节选　第四条　市人民政府应当建立健全建筑垃圾管理协调机制，及时研究解决建筑垃圾管理中的重大事项，协调和督促有关部门依法履行监督管理职责。 -/
def norm_d6e0ab594e11_4 : Norm := ⟨"市人民政府", "建立健全建筑垃圾管理协调机制，及时研究解决建筑垃圾管理中的重大事项，协调和督促有关部门依法履行监督管理职责", .require⟩
theorem cases_d6e0ab594e11_4 : Cases norm_d6e0ab594e11_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　运输单位应当配备管理人员，在施工场地出入口监督运输车辆的密闭使用和清洗，督促驾驶人规范使用运输车辆行驶记录、卫星定位等电子装置，安全文明行驶。 -/
def norm_d6e0ab594e11_19 : Norm := ⟨"运输单位", "配备管理人员，在施工场地出入口监督运输车辆的密闭使用和清洗，督促驾驶人规范使用运输车辆行驶记录、卫星定位等电子装置，安全文明行驶", .require⟩
theorem cases_d6e0ab594e11_19 : Cases norm_d6e0ab594e11_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市管理主管部门应当会同市城乡规划主管部门及有关部门编制全市建筑垃圾消纳场设置规划，报市人民政府批准。 -/
def norm_d6e0ab594e11_22 : Norm := ⟨"市城市管理主管部门", "会同市城乡规划主管部门及有关部门编制全市建筑垃圾消纳场设置规划，报市人民政府批准", .require⟩
theorem cases_d6e0ab594e11_22 : Cases norm_d6e0ab594e11_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理主管部门应当与其他有关部门建立执法联动机制，实现城市管理、公安机关、城市管理行政执法、道路运输管理等部门、机构工作联动，开展建筑垃圾处置联合执法。 -/
def norm_d6e0ab594e11_31 : Norm := ⟨"城市管理主管部门", "与其他有关部门建立执法联动机制，实现城市管理、公安机关、城市管理行政执法、道路运输管理等部门、机构工作联动，开展建筑垃圾处置联合执法", .require⟩
theorem cases_d6e0ab594e11_31 : Cases norm_d6e0ab594e11_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市城乡建设主管部门应当将施工单位处置建筑垃圾情况，纳入建筑业企业诚信综合评价体系进行管理。 -/
def norm_d6e0ab594e11_32 : Norm := ⟨"市城乡建设主管部门", "将施工单位处置建筑垃圾情况，纳入建筑业企业诚信综合评价体系进行管理", .require⟩
theorem cases_d6e0ab594e11_32 : Cases norm_d6e0ab594e11_32 .aligned .opposed := obligation _ _

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
-/
/- 原文节选　第二十二条　水行政主管部门应当加强城市水土保持的监督管理，建立健全监督管理制度。 -/
def norm_57e9a59c4355_22 : Norm := ⟨"水行政主管部门", "加强城市水土保持的监督管理，建立健全监督管理制度", .require⟩
theorem cases_57e9a59c4355_22 : Cases norm_57e9a59c4355_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水行政主管部门应当对水土流失动态和防治情况进行监测，每6个月发布一次信息。 -/
def norm_57e9a59c4355_25 : Norm := ⟨"水行政主管部门", "对水土流失动态和防治情况进行监测，每6个月发布一次信息", .require⟩
theorem cases_57e9a59c4355_25 : Cases norm_57e9a59c4355_25 .aligned .opposed := obligation _ _

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
-/
/- 原文节选　第十一条　居（村）民委员会应当协助街道办事处、镇人民政府开展城市管理工作，组织居（村）民参与城市管理活动，发现、收集和反映本地城市管理中的有关问题，并配合城市管理有关部门进行处理，组织居（村）民参与对城市管理考核对象的考核评价。 -/
def norm_9618c25b6bd6_11 : Norm := ⟨"居（村）民委员会", "协助街道办事处、镇人民政府开展城市管理工作，组织居（村）民参与城市管理活动，发现、收集和反映本地城市管理中的有关问题，并配合城市管理有关部门进行处理，组织居（村）民参与对城市管理考核对象的考核评价", .require⟩
theorem cases_9618c25b6bd6_11 : Cases norm_9618c25b6bd6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市管理主管部门应当会同其他城市管理有关部门根据本市国民经济和社会发展规划以及城市总体规划，编制城市管理发展规划和城市管理有关专业规划，报市人民政府批准后向社会公布。 -/
def norm_9618c25b6bd6_22 : Norm := ⟨"市城市管理主管部门", "会同其他城市管理有关部门根据本市国民经济和社会发展规划以及城市总体规划，编制城市管理发展规划和城市管理有关专业规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_9618c25b6bd6_22 : Cases norm_9618c25b6bd6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区人民政府应当根据辖区城市管理工作需要，在不影响消防安全、道路通行和居民生活的前提下，划定临时设摊经营区域，报市城市管理主管部门备案，并组织做好临时设摊经营区域的管理工作。 -/
def norm_9618c25b6bd6_28 : Norm := ⟨"区人民政府", "根据辖区城市管理工作需要，在不影响消防安全、道路通行和居民生活的前提下，划定临时设摊经营区域，报市城市管理主管部门备案，并组织做好临时设摊经营区域的管理工作", .require⟩
theorem cases_9618c25b6bd6_28 : Cases norm_9618c25b6bd6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　绿化管理单位应当按照绿化养护技术标准对其管理范围内的绿地、树木进行管理和养护。 -/
def norm_9618c25b6bd6_37 : Norm := ⟨"绿化管理单位", "按照绿化养护技术标准对其管理范围内的绿地、树木进行管理和养护", .require⟩
theorem cases_9618c25b6bd6_37 : Cases norm_9618c25b6bd6_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当建立健全城市管理有关部门联席会议制度，定期召开会议，协调解决城市管理有关重要事项。 -/
def norm_9618c25b6bd6_50 : Norm := ⟨"市人民政府", "建立健全城市管理有关部门联席会议制度，定期召开会议，协调解决城市管理有关重要事项", .require⟩
theorem cases_9618c25b6bd6_50 : Cases norm_9618c25b6bd6_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城市管理行政执法部门和其他城市管理有关部门应当加强与人民法院的协调沟通，建立城市管理申请强制执行案件工作协调机制。 -/
def norm_9618c25b6bd6_52 : Norm := ⟨"城市管理行政执法部门和其他城市管理有关部门", "加强与人民法院的协调沟通，建立城市管理申请强制执行案件工作协调机制", .require⟩
theorem cases_9618c25b6bd6_52 : Cases norm_9618c25b6bd6_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城市管理有关部门应当建立和完善内部监督机制，实行行政监督检查、评议考核、督办督察、责任追究等监督制度。 -/
def norm_9618c25b6bd6_53 : Norm := ⟨"城市管理有关部门", "建立和完善内部监督机制，实行行政监督检查、评议考核、督办督察、责任追究等监督制度", .require⟩
theorem cases_9618c25b6bd6_53 : Cases norm_9618c25b6bd6_53 .aligned .opposed := obligation _ _

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
-/
/- 原文节选　第十一条　市城乡规划主管部门应当会同市城市绿化主管部门对已建成的城市绿地，规划确定的公共绿地、防护绿地、风景林地和城市主要道路、铁路、公路、江河堤岸、湖泊沿线绿地以及其他景观、生态保护需要控制的区域，划定规划绿线。 -/
def norm_a6ecceefda9d_11 : Norm := ⟨"市城乡规划主管部门", "会同市城市绿化主管部门对已建成的城市绿地，规划确定的公共绿地、防护绿地、风景林地和城市主要道路、铁路、公路、江河堤岸、湖泊沿线绿地以及其他景观、生态保护需要控制的区域，划定规划绿线", .require⟩
theorem cases_a6ecceefda9d_11 : Cases norm_a6ecceefda9d_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市绿化主管部门应当加强国有苗圃、花圃、草圃等生产绿地的建设，提高苗木、花卉自给率。 -/
def norm_a6ecceefda9d_24 : Norm := ⟨"城市绿化主管部门", "加强国有苗圃、花圃、草圃等生产绿地的建设，提高苗木、花卉自给率", .require⟩
theorem cases_a6ecceefda9d_24 : Cases norm_a6ecceefda9d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得擅自修剪公共场所的花、草、树木。 -/
def norm_a6ecceefda9d_35 : Norm := ⟨"任何单位和个人", "擅自修剪公共场所的花、草、树木", .forbid⟩
theorem cases_a6ecceefda9d_35 : Cases norm_a6ecceefda9d_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　城市绿化主管部门应当将城市维护建设税、公用事业附加费和城市市政公用设施配套费中的绿化资金以及依法收取的其他费用专户储存，用于城市绿化建设和维护，并接受同级财政、物价、审计部门的监督检查。 -/
def norm_a6ecceefda9d_39 : Norm := ⟨"城市绿化主管部门", "将城市维护建设税、公用事业附加费和城市市政公用设施配套费中的绿化资金以及依法收取的其他费用专户储存，用于城市绿化建设和维护，并接受同级财政、物价、审计部门的监督检查", .require⟩
theorem cases_a6ecceefda9d_39 : Cases norm_a6ecceefda9d_39 .aligned .opposed := obligation _ _

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
-/
/- 原文节选　第六条　市人民政府应当组织城市道路、城乡规划、公安交通等部门和供电、供水、通信、燃气等公用事业单位，根据城市总体规划编制城市道路发展规划。 -/
def norm_40c423ded152_6 : Norm := ⟨"市人民政府", "组织城市道路、城乡规划、公安交通等部门和供电、供水、通信、燃气等公用事业单位，根据城市总体规划编制城市道路发展规划", .require⟩
theorem cases_40c423ded152_6 : Cases norm_40c423ded152_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市道路主管部门应当加强对城市道路的管理，建立巡查制度，设立监督电话，及时受理投诉。 -/
def norm_40c423ded152_23 : Norm := ⟨"城市道路主管部门", "加强对城市道路的管理，建立巡查制度，设立监督电话，及时受理投诉", .require⟩
theorem cases_40c423ded152_23 : Cases norm_40c423ded152_23 .aligned .opposed := obligation _ _

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
-/
/- 原文节选　第十条　市人民政府应当组织市水主管部门和其他有关部门根据城市防洪规划，制定河道整治、堤防加高加固、城市防洪排涝设施建设的年度计划。 -/
def norm_0baf3510cd0c_10 : Norm := ⟨"市人民政府", "组织市水主管部门和其他有关部门根据城市防洪规划，制定河道整治、堤防加高加固、城市防洪排涝设施建设的年度计划", .require⟩
theorem cases_0baf3510cd0c_10 : Cases norm_0baf3510cd0c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水主管部门等有关主管部门应当对所管辖的起调蓄雨水、排涝作用的河道、湖塘洼淀、沟汊水渠以及城区内的下水道、排渍道组织清淤排障，充分发挥其调蓄洪水和排除内涝的功能。 -/
def norm_0baf3510cd0c_18 : Norm := ⟨"水主管部门等有关主管部门", "对所管辖的起调蓄雨水、排涝作用的河道、湖塘洼淀、沟汊水渠以及城区内的下水道、排渍道组织清淤排障，充分发挥其调蓄洪水和排除内涝的功能", .require⟩
theorem cases_0baf3510cd0c_18 : Cases norm_0baf3510cd0c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水主管部门应当组织堤防工程管理人员定期对河道堤防工程进行巡查，及时发现鼠蚁穴、泡泉、渗漏等隐患和雨淋沟、滑坡等险段，并报告同级人民政府，及时组织清除或者修复。 -/
def norm_0baf3510cd0c_24 : Norm := ⟨"水主管部门", "组织堤防工程管理人员定期对河道堤防工程进行巡查，及时发现鼠蚁穴、泡泉、渗漏等隐患和雨淋沟、滑坡等险段，并报告同级人民政府，及时组织清除或者修复", .require⟩
theorem cases_0baf3510cd0c_24 : Cases norm_0baf3510cd0c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得破坏、侵占、毁损堤防、护岸、水闸、泵站、排水渠系等城市防洪工程设施和水文、通信设施以及防汛备用的器材、物料等。 -/
def norm_0baf3510cd0c_25 : Norm := ⟨"任何单位和个人", "破坏、侵占、毁损堤防、护岸、水闸、泵站、排水渠系等城市防洪工程设施和水文、通信设施以及防汛备用的器材、物料等", .forbid⟩
theorem cases_0baf3510cd0c_25 : Cases norm_0baf3510cd0c_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市人民政府应当根据市城市防洪规划、城市防洪工程设施实际状况和国家规定的防洪标准，制定市城市防御洪水方案。 -/
def norm_0baf3510cd0c_31 : Norm := ⟨"市人民政府", "根据市城市防洪规划、城市防洪工程设施实际状况和国家规定的防洪标准，制定市城市防御洪水方案", .require⟩
theorem cases_0baf3510cd0c_31 : Cases norm_0baf3510cd0c_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　任何单位和个人不得截留、挤占、挪用防洪、救灾资金和物资。 -/
def norm_0baf3510cd0c_45 : Norm := ⟨"任何单位和个人", "截留、挤占、挪用防洪、救灾资金和物资", .forbid⟩
theorem cases_0baf3510cd0c_45 : Cases norm_0baf3510cd0c_45 .opposed .aligned := prohibition _ _

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
-/
/- 原文节选　第六条　公安机关应当建立娱乐场所违法行为警示记录系统，并根据娱乐场所治安秩序状况进行分级管理，定期考核。 -/
def norm_5a1376be7a81_6 : Norm := ⟨"公安机关", "建立娱乐场所违法行为警示记录系统，并根据娱乐场所治安秩序状况进行分级管理，定期考核", .require⟩
theorem cases_5a1376be7a81_6 : Cases norm_5a1376be7a81_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　娱乐场所经营单位应当建立治安防范制度，并履行维护场所内治安秩序的义务。 -/
def norm_5a1376be7a81_8 : Norm := ⟨"娱乐场所经营单位", "建立治安防范制度，并履行维护场所内治安秩序的义务", .require⟩
theorem cases_5a1376be7a81_8 : Cases norm_5a1376be7a81_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　歌舞娱乐场所经营单位应当每日将从业人员名簿和营业日志等信息登录到公安机关设立的娱乐场所治安管理网络信息平台。 -/
def norm_5a1376be7a81_14 : Norm := ⟨"歌舞娱乐场所经营单位", "每日将从业人员名簿和营业日志等信息登录到公安机关设立的娱乐场所治安管理网络信息平台", .require⟩
theorem cases_5a1376be7a81_14 : Cases norm_5a1376be7a81_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　保安服务企业应当加强对派驻娱乐场所保安人员的教育培训，并开展经常性督查，确保服务质量。 -/
def norm_5a1376be7a81_16 : Norm := ⟨"保安服务企业", "加强对派驻娱乐场所保安人员的教育培训，并开展经常性督查，确保服务质量", .require⟩
theorem cases_5a1376be7a81_16 : Cases norm_5a1376be7a81_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关应当依法履行对娱乐场所的治安管理职责，预防、制止和惩治娱乐场所内的违法犯罪活动。 -/
def norm_5a1376be7a81_21 : Norm := ⟨"公安机关", "依法履行对娱乐场所的治安管理职责，预防、制止和惩治娱乐场所内的违法犯罪活动", .require⟩
theorem cases_5a1376be7a81_21 : Cases norm_5a1376be7a81_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关及其工作人员不得以任何理由，向娱乐场所经营单位索要或者摊派钱物。 -/
def norm_5a1376be7a81_24 : Norm := ⟨"公安机关及其工作人员", "以任何理由，向娱乐场所经营单位索要或者摊派钱物", .forbid⟩
theorem cases_5a1376be7a81_24 : Cases norm_5a1376be7a81_24 .opposed .aligned := prohibition _ _

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
-/
/- 原文节选　第五条　各级人民政府及其有关部门应当推行安全生产教育，提高安全生产防范意识和自救能力。 -/
def norm_4731334622b0_5 : Norm := ⟨"各级人民政府及其有关部门", "推行安全生产教育，提高安全生产防范意识和自救能力", .require⟩
theorem cases_4731334622b0_5 : Cases norm_4731334622b0_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强对安全生产工作的领导，把安全生产工作纳入国民经济和社会发展规划，加大安全生产管理投入，建立和完善安全生产监控体系。 -/
def norm_4731334622b0_6 : Norm := ⟨"各级人民政府", "加强对安全生产工作的领导，把安全生产工作纳入国民经济和社会发展规划，加大安全生产管理投入，建立和完善安全生产监控体系", .require⟩
theorem cases_4731334622b0_6 : Cases norm_4731334622b0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生产经营单位应当具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人予以保证，并对由于安全生产所必需的资金投入不足导致的后果承担责任。 -/
def norm_4731334622b0_14 : Norm := ⟨"生产经营单位", "具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人予以保证，并对由于安全生产所必需的资金投入不足导致的后果承担责任", .require⟩
theorem cases_4731334622b0_14 : Cases norm_4731334622b0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位应当对从业人员进行安全生产教育和培训。 -/
def norm_4731334622b0_17 : Norm := ⟨"生产经营单位", "对从业人员进行安全生产教育和培训", .require⟩
theorem cases_4731334622b0_17 : Cases norm_4731334622b0_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　安全生产监督管理部门和其他负有安全生产监督管理职责的部门应当建立健全重大危险源登记备案制度，审查重大危险源的安全评估情况，加强对重大危险源的监督管理工作。 -/
def norm_4731334622b0_33 : Norm := ⟨"安全生产监督管理部门和其他负有安全生产监督管理职责的部门", "建立健全重大危险源登记备案制度，审查重大危险源的安全评估情况，加强对重大危险源的监督管理工作", .require⟩
theorem cases_4731334622b0_33 : Cases norm_4731334622b0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　安全生产监督管理部门和其他负有安全生产监督管理职责的部门应当建立安全生产违法行为网上公示制度，在市安全生产信息网页上记载生产经营单位及其主要负责人、安全生产中介服务机构的有关违法行为以及处理情况。 -/
def norm_4731334622b0_34 : Norm := ⟨"安全生产监督管理部门和其他负有安全生产监督管理职责的部门", "建立安全生产违法行为网上公示制度，在市安全生产信息网页上记载生产经营单位及其主要负责人、安全生产中介服务机构的有关违法行为以及处理情况", .require⟩
theorem cases_4731334622b0_34 : Cases norm_4731334622b0_34 .aligned .opposed := obligation _ _

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
-/
/- 原文节选　第十四条　县（区）人民政府应当整合利用社区综合服务设施和社会公共服务设施，建立养老、卫生、文体、教育、商业设施相对集中的社区邻里中心，为老年人提供居家养老服务。 -/
def norm_4883b5fc2504_14 : Norm := ⟨"县（区）人民政府", "整合利用社区综合服务设施和社会公共服务设施，建立养老、卫生、文体、教育、商业设施相对集中的社区邻里中心，为老年人提供居家养老服务", .require⟩
theorem cases_4883b5fc2504_14 : Cases norm_4883b5fc2504_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当盘活现有的国有、集体资产，将闲置的医院、厂房、学校、农村集体房屋以及各类公办培训中心、活动中心等改造用于居家养老服务设施用房。 -/
def norm_4883b5fc2504_15 : Norm := ⟨"县（区）人民政府", "盘活现有的国有、集体资产，将闲置的医院、厂房、学校、农村集体房屋以及各类公办培训中心、活动中心等改造用于居家养老服务设施用房", .require⟩
theorem cases_4883b5fc2504_15 : Cases norm_4883b5fc2504_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　居家养老服务机构应当与接受服务的老年人或者其监护人、赡养人、扶养人签订服务协议，根据需求制定服务方案，明确服务内容、双方的权利和义务、违约责任等事项，并建立服务档案。 -/
def norm_4883b5fc2504_24 : Norm := ⟨"居家养老服务机构", "与接受服务的老年人或者其监护人、赡养人、扶养人签订服务协议，根据需求制定服务方案，明确服务内容、双方的权利和义务、违约责任等事项，并建立服务档案", .require⟩
theorem cases_4883b5fc2504_24 : Cases norm_4883b5fc2504_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当建立居家养老服务工作考核制度，将县（区）人民政府、有关部门居家养老服务工作落实情况纳入政府绩效考核范围，并建立责任追究制度。 -/
def norm_4883b5fc2504_35 : Norm := ⟨"市人民政府", "建立居家养老服务工作考核制度，将县（区）人民政府、有关部门居家养老服务工作落实情况纳入政府绩效考核范围，并建立责任追究制度", .require⟩
theorem cases_4883b5fc2504_35 : Cases norm_4883b5fc2504_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府民政主管部门应当会同市市场监督管理部门制定居家养老服务标准，提升服务质量和管理效能。 -/
def norm_4883b5fc2504_39 : Norm := ⟨"市人民政府民政主管部门", "会同市市场监督管理部门制定居家养老服务标准，提升服务质量和管理效能", .require⟩
theorem cases_4883b5fc2504_39 : Cases norm_4883b5fc2504_39 .aligned .opposed := obligation _ _

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
-/
/- 原文节选　第十二条　工业园区管理机构应当根据产业定位，划定产业园区，相同类型的项目相对集中。 -/
def norm_6c695ef1562d_12 : Norm := ⟨"工业园区管理机构", "根据产业定位，划定产业园区，相同类型的项目相对集中", .require⟩
theorem cases_6c695ef1562d_12 : Cases norm_6c695ef1562d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　进入工业园区的企业应当依法进行建设项目环境影响评价，配套建设环境保护设施，采取有效措施控制和减少污染物排放，达到国家规定的排放标准和污染物排放总量控制要求。 -/
def norm_6c695ef1562d_17 : Norm := ⟨"进入工业园区的企业", "依法进行建设项目环境影响评价，配套建设环境保护设施，采取有效措施控制和减少污染物排放，达到国家规定的排放标准和污染物排放总量控制要求", .require⟩
theorem cases_6c695ef1562d_17 : Cases norm_6c695ef1562d_17 .aligned .opposed := obligation _ _

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
-/
/- 原文节选　第四条　市工业节能主管部门应当加强工业节能监察工作信息化建设，逐步建立电子监察平台，对被监察单位用能行为进行监察。 -/
def norm_91690f3dd64b_4 : Norm := ⟨"市工业节能主管部门", "加强工业节能监察工作信息化建设，逐步建立电子监察平台，对被监察单位用能行为进行监察", .require⟩
theorem cases_91690f3dd64b_4 : Cases norm_91690f3dd64b_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　工业节能主管部门应当加强对节能监察人员的培训、管理和监督。 -/
def norm_91690f3dd64b_7 : Norm := ⟨"工业节能主管部门", "加强对节能监察人员的培训、管理和监督", .require⟩
theorem cases_91690f3dd64b_7 : Cases norm_91690f3dd64b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　工业节能主管部门应当自收到被监察单位报送材料之日或者实施现场监察次日起十个工作日内将节能监察意见书送达被监察单位。 -/
def norm_91690f3dd64b_20 : Norm := ⟨"工业节能主管部门", "自收到被监察单位报送材料之日或者实施现场监察次日起十个工作日内将节能监察意见书送达被监察单位", .require⟩
theorem cases_91690f3dd64b_20 : Cases norm_91690f3dd64b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　工业节能主管部门应当及时向社会公布被监察单位违法行为查处情况、限期整改情况等节能监察信息。 -/
def norm_91690f3dd64b_23 : Norm := ⟨"工业节能主管部门", "及时向社会公布被监察单位违法行为查处情况、限期整改情况等节能监察信息", .require⟩
theorem cases_91690f3dd64b_23 : Cases norm_91690f3dd64b_23 .aligned .opposed := obligation _ _

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
-/
/- 原文节选　第七条　各级人民政府和有关行政管理部门应当依法支持工会开展劳动法律监督工作。 -/
def norm_e02a24ca1f51_7 : Norm := ⟨"各级人民政府和有关行政管理部门", "依法支持工会开展劳动法律监督工作", .require⟩
theorem cases_e02a24ca1f51_7 : Cases norm_e02a24ca1f51_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和工会对工会劳动法律监督工作中成绩显著的单位和个人应当给予表彰、奖励。 -/
def norm_e02a24ca1f51_8 : Norm := ⟨"各级人民政府和工会对工会劳动法律监督工作中成绩显著的单位和个人", "给予表彰、奖励", .require⟩
theorem cases_e02a24ca1f51_8 : Cases norm_e02a24ca1f51_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当支持工会劳动法律监督委员会和工会劳动法律监督员开展工作。 -/
def norm_e02a24ca1f51_18 : Norm := ⟨"用人单位", "支持工会劳动法律监督委员会和工会劳动法律监督员开展工作", .require⟩
theorem cases_e02a24ca1f51_18 : Cases norm_e02a24ca1f51_18 .aligned .opposed := obligation _ _

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
-/
/- 原文节选　第五条　建筑市场相关行业协会应当建立健全行业自律和规范交易活动的规章制度，引导行业健康发展，督促会员依法从事建筑市场活动。 -/
def norm_dd59a274bea0_5 : Norm := ⟨"建筑市场相关行业协会", "建立健全行业自律和规范交易活动的规章制度，引导行业健康发展，督促会员依法从事建筑市场活动", .require⟩
theorem cases_dd59a274bea0_5 : Cases norm_dd59a274bea0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照法律法规规定和合同约定，进行工程预付款、工程进度款、工程竣工价款的结算和支付。 -/
def norm_dd59a274bea0_15 : Norm := ⟨"建设单位", "按照法律法规规定和合同约定，进行工程预付款、工程进度款、工程竣工价款的结算和支付", .require⟩
theorem cases_dd59a274bea0_15 : Cases norm_dd59a274bea0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市建设主管部门应当制定全市工程造价信息数据标准，建立全市工程造价信息平台，及时发布国家和省颁布的建筑工程定额、劳动定额、工期定额、全市建筑材料价格信息、城市住宅建筑工程造价信息、工程造价指数、建筑工程实物工程量人工成本和各工种人工成本信息以及有关计价依据。 -/
def norm_dd59a274bea0_16 : Norm := ⟨"市建设主管部门", "制定全市工程造价信息数据标准，建立全市工程造价信息平台，及时发布国家和省颁布的建筑工程定额、劳动定额、工期定额、全市建筑材料价格信息、城市住宅建筑工程造价信息、工程造价指数、建筑工程实物工程量人工成本和各工种人工成本信息以及有关计价依据", .require⟩
theorem cases_dd59a274bea0_16 : Cases norm_dd59a274bea0_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设主管部门应当根据建筑市场主体诚信信息进行分类管理，加强对失信单位和人员的监管，对信用良好的单位和人员实施便利措施。 -/
def norm_dd59a274bea0_28 : Norm := ⟨"建设主管部门", "根据建筑市场主体诚信信息进行分类管理，加强对失信单位和人员的监管，对信用良好的单位和人员实施便利措施", .require⟩
theorem cases_dd59a274bea0_28 : Cases norm_dd59a274bea0_28 .aligned .opposed := obligation _ _

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
-/
/- 原文节选　第十六条　区（县）人民政府房产主管部门应当督促物业服务企业或者其他管理人对房屋装修行为进行日常巡查。 -/
def norm_b95c3b1f5bf4_16 : Norm := ⟨"区（县）人民政府房产主管部门", "督促物业服务企业或者其他管理人对房屋装修行为进行日常巡查", .require⟩
theorem cases_b95c3b1f5bf4_16 : Cases norm_b95c3b1f5bf4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　白蚁防治机构和白蚁灭治单位应当建立健全白蚁防治质量保证体系，按照国家和省有关白蚁防治的施工技术规范和操作程序进行防治。 -/
def norm_b95c3b1f5bf4_22 : Norm := ⟨"白蚁防治机构和白蚁灭治单位", "建立健全白蚁防治质量保证体系，按照国家和省有关白蚁防治的施工技术规范和操作程序进行防治", .require⟩
theorem cases_b95c3b1f5bf4_22 : Cases norm_b95c3b1f5bf4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　房屋安全鉴定机构应当具有独立的法人资格以及相应的勘察、设计资质，或者是法律、法规规定的其他机构。 -/
def norm_b95c3b1f5bf4_26 : Norm := ⟨"房屋安全鉴定机构", "具有独立的法人资格以及相应的勘察、设计资质，或者是法律、法规规定的其他机构", .require⟩
theorem cases_b95c3b1f5bf4_26 : Cases norm_b95c3b1f5bf4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　房屋安全鉴定机构应当按照国家有关规定、规范和标准对房屋进行安全鉴定，并对其出具的房屋安全鉴定报告的真实性、准确性负责。 -/
def norm_b95c3b1f5bf4_27 : Norm := ⟨"房屋安全鉴定机构", "按照国家有关规定、规范和标准对房屋进行安全鉴定，并对其出具的房屋安全鉴定报告的真实性、准确性负责", .require⟩
theorem cases_b95c3b1f5bf4_27 : Cases norm_b95c3b1f5bf4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府房产主管部门应当建立房屋使用安全信息系统。 -/
def norm_b95c3b1f5bf4_35 : Norm := ⟨"市人民政府房产主管部门", "建立房屋使用安全信息系统", .require⟩
theorem cases_b95c3b1f5bf4_35 : Cases norm_b95c3b1f5bf4_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　单位和个人不得出租危险房屋或者将危险房屋用于生产经营、公益事业活动。 -/
def norm_b95c3b1f5bf4_40 : Norm := ⟨"单位和个人", "出租危险房屋或者将危险房屋用于生产经营、公益事业活动", .forbid⟩
theorem cases_b95c3b1f5bf4_40 : Cases norm_b95c3b1f5bf4_40 .opposed .aligned := prohibition _ _

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
-/
/- 原文节选　第四条　各级人民政府应当加强对拥军优属工作的领导，把拥军优属工作纳入当地经济和社会发展规划，保障拥军优属工作所需经费。 -/
def norm_608bec242744_4 : Norm := ⟨"各级人民政府", "加强对拥军优属工作的领导，把拥军优属工作纳入当地经济和社会发展规划，保障拥军优属工作所需经费", .require⟩
theorem cases_608bec242744_4 : Cases norm_608bec242744_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当将拥军优属的宣传教育纳入爱国主义教育、国防教育和法制教育规划。 -/
def norm_608bec242744_6 : Norm := ⟨"各级人民政府", "将拥军优属的宣传教育纳入爱国主义教育、国防教育和法制教育规划", .require⟩
theorem cases_608bec242744_6 : Cases norm_608bec242744_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当定期走访当地驻军以及优抚对象，征求对拥军优属工作的意见和建议。 -/
def norm_608bec242744_7 : Norm := ⟨"各级人民政府", "定期走访当地驻军以及优抚对象，征求对拥军优属工作的意见和建议", .require⟩
theorem cases_608bec242744_7 : Cases norm_608bec242744_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当根据城市总体规划，规划建设以拥军优属为主题的标志性建筑。 -/
def norm_608bec242744_8 : Norm := ⟨"市人民政府", "根据城市总体规划，规划建设以拥军优属为主题的标志性建筑", .require⟩
theorem cases_608bec242744_8 : Cases norm_608bec242744_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当建立征兵工作责任制，动员和鼓励适龄青年特别是高学历适龄青年履行兵役义务，保证兵员质量，完成征兵任务。 -/
def norm_608bec242744_9 : Norm := ⟨"各级人民政府", "建立征兵工作责任制，动员和鼓励适龄青年特别是高学历适龄青年履行兵役义务，保证兵员质量，完成征兵任务", .require⟩
theorem cases_608bec242744_9 : Cases norm_608bec242744_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当充分发挥地方人才、技术、设备等优势，组织动员社会各方面力量，帮助部队提高官兵科学文化素质，支持部队开展科技练兵和技术革新，提高部队高科技水平和战斗力。 -/
def norm_608bec242744_12 : Norm := ⟨"各级人民政府", "充分发挥地方人才、技术、设备等优势，组织动员社会各方面力量，帮助部队提高官兵科学文化素质，支持部队开展科技练兵和技术革新，提高部队高科技水平和战斗力", .require⟩
theorem cases_608bec242744_12 : Cases norm_608bec242744_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当按照有关法律、法规的规定对退出现役的军人予以妥善安置。 -/
def norm_608bec242744_21 : Norm := ⟨"各级人民政府", "按照有关法律、法规的规定对退出现役的军人予以妥善安置", .require⟩
theorem cases_608bec242744_21 : Cases norm_608bec242744_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　法律援助机构和法律援助人员应当依法为申请法律援助的优抚对象提供法律援助。 -/
def norm_608bec242744_33 : Norm := ⟨"法律援助机构和法律援助人员", "依法为申请法律援助的优抚对象提供法律援助", .require⟩
theorem cases_608bec242744_33 : Cases norm_608bec242744_33 .aligned .opposed := obligation _ _

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
-/
/- 原文节选　第十五条　建设主管部门应当对施工图设计文件和招标文件中要求使用散装水泥、预拌混凝土和预拌砂浆的情况进行监督，将使用散装水泥、预拌混凝土和预拌砂浆的情况纳入文明施工管理和优质工程奖评选条件，并在工程竣工验收备案工作中对使用散装水泥、预拌混凝土和预拌砂浆的情况进行监督。 -/
def norm_1f655f44a267_15 : Norm := ⟨"建设主管部门", "对施工图设计文件和招标文件中要求使用散装水泥、预拌混凝土和预拌砂浆的情况进行监督，将使用散装水泥、预拌混凝土和预拌砂浆的情况纳入文明施工管理和优质工程奖评选条件，并在工程竣工验收备案工作中对使用散装水泥、预拌混凝土和预拌砂浆的情况进行监督", .require⟩
theorem cases_1f655f44a267_15 : Cases norm_1f655f44a267_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　价格主管部门应当加强对散装水泥、预拌混凝土和预拌砂浆价格的监管，支持和促进公平、公开、合法的市场竞争，维护正常的价格秩序。 -/
def norm_1f655f44a267_16 : Norm := ⟨"价格主管部门", "加强对散装水泥、预拌混凝土和预拌砂浆价格的监管，支持和促进公平、公开、合法的市场竞争，维护正常的价格秩序", .require⟩
theorem cases_1f655f44a267_16 : Cases norm_1f655f44a267_16 .aligned .opposed := obligation _ _

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
-/
/- 原文节选　第六条　市人民政府应当支持和引导各县（区）结合本地资源优势差异化发展数字经济，优化功能布局。 -/
def norm_807617607413_6 : Norm := ⟨"市人民政府", "支持和引导各县（区）结合本地资源优势差异化发展数字经济，优化功能布局", .require⟩
theorem cases_807617607413_6 : Cases norm_807617607413_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当按照统筹布局、集约共享、适度超前、保障安全的原则完善数字基础设施体系，重点统筹规划通信网络、算力、新技术等基础设施建设，推动传统基础设施的数字化改造。 -/
def norm_807617607413_10 : Norm := ⟨"市人民政府", "按照统筹布局、集约共享、适度超前、保障安全的原则完善数字基础设施体系，重点统筹规划通信网络、算力、新技术等基础设施建设，推动传统基础设施的数字化改造", .require⟩
theorem cases_807617607413_10 : Cases norm_807617607413_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府工业和信息化等部门应当支持新一代移动通信网络建设，优化光纤宽带网络布局，发展物联网、卫星互联网、量子通信网，推进南昌国家级互联网骨干直联点建设和运行，统筹骨干网、城域网、接入网建设。 -/
def norm_807617607413_12 : Norm := ⟨"市人民政府工业和信息化等部门", "支持新一代移动通信网络建设，优化光纤宽带网络布局，发展物联网、卫星互联网、量子通信网，推进南昌国家级互联网骨干直联点建设和运行，统筹骨干网、城域网、接入网建设", .require⟩
theorem cases_807617607413_12 : Cases norm_807617607413_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府工业和信息化等部门应当统筹数据中心布局和建设，推动数据中心集约化、规模化、绿色化发展，推动云计算、边缘计算等多元计算协同发展，促进算力资源的高效利用和优化配置。 -/
def norm_807617607413_13 : Norm := ⟨"市人民政府工业和信息化等部门", "统筹数据中心布局和建设，推动数据中心集约化、规模化、绿色化发展，推动云计算、边缘计算等多元计算协同发展，促进算力资源的高效利用和优化配置", .require⟩
theorem cases_807617607413_13 : Cases norm_807617607413_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府相关部门应当结合本地实际，促进数字技术与传统基础设施的融合，推动交通、能源、水利、环保、公共安全、市政设施等重点领域传统基础设施的数字化改造，建立健全跨行业基础设施协同推进机制。 -/
def norm_807617607413_15 : Norm := ⟨"市人民政府相关部门", "结合本地实际，促进数字技术与传统基础设施的融合，推动交通、能源、水利、环保、公共安全、市政设施等重点领域传统基础设施的数字化改造，建立健全跨行业基础设施协同推进机制", .require⟩
theorem cases_807617607413_15 : Cases norm_807617607413_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当结合产业基础优势，统筹规划数字产业发展方向，重点推动虚拟现实（以下简称VR）、移动智能终端、半导体照明、电子元器件、软件和信息服务、物联网、智能网联汽车等核心数字产业发展，加大人工智能、大数据、云计算、区块链、元宇宙等新兴数字产业培育力度。 -/
def norm_807617607413_16 : Norm := ⟨"市人民政府", "结合产业基础优势，统筹规划数字产业发展方向，重点推动虚拟现实（以下简称VR）、移动智能终端、半导体照明、电子元器件、软件和信息服务、物联网、智能网联汽车等核心数字产业发展，加大人工智能、大数据、云计算、区块链、元宇宙等新兴数字产业培育力度", .require⟩
theorem cases_807617607413_16 : Cases norm_807617607413_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府工业和信息化等部门应当支持移动智能终端产业发展，鼓励新一代移动通信技术在终端的集成应用，实现从通信技术标准、芯片、系统、设备、终端到行业应用的全产业链布局，打造高水平的国家和省级移动智能终端产业示范基地。 -/
def norm_807617607413_18 : Norm := ⟨"市人民政府工业和信息化等部门", "支持移动智能终端产业发展，鼓励新一代移动通信技术在终端的集成应用，实现从通信技术标准、芯片、系统、设备、终端到行业应用的全产业链布局，打造高水平的国家和省级移动智能终端产业示范基地", .require⟩
theorem cases_807617607413_18 : Cases norm_807617607413_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府工业和信息化等部门应当支持软件和信息服务产业发展，培育壮大行业应用软件、嵌入式软件、工业软件等软件产业，鼓励研发具有自主知识产权南昌首版次软件产品，推进软件产品迭代、适配测试和产业化应用。 -/
def norm_807617607413_20 : Norm := ⟨"市人民政府工业和信息化等部门", "支持软件和信息服务产业发展，培育壮大行业应用软件、嵌入式软件、工业软件等软件产业，鼓励研发具有自主知识产权南昌首版次软件产品，推进软件产品迭代、适配测试和产业化应用", .require⟩
theorem cases_807617607413_20 : Cases norm_807617607413_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府工业和信息化等部门应当推广自动驾驶、自动编队行驶、远程驾驶测试以及客货运试运行，推进车载智能电子、车载控制系统等智能网联终端应用，支持车联网平台的优化升级，提升大数据分析与支持服务能力。 -/
def norm_807617607413_22 : Norm := ⟨"市人民政府工业和信息化等部门", "推广自动驾驶、自动编队行驶、远程驾驶测试以及客货运试运行，推进车载智能电子、车载控制系统等智能网联终端应用，支持车联网平台的优化升级，提升大数据分析与支持服务能力", .require⟩
theorem cases_807617607413_22 : Cases norm_807617607413_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当鼓励和支持工业、建筑业、农业、服务业等传统产业应用数字技术和数据资源进行数字化改造，实现产出增加和效率提升。 -/
def norm_807617607413_23 : Norm := ⟨"市人民政府", "鼓励和支持工业、建筑业、农业、服务业等传统产业应用数字技术和数据资源进行数字化改造，实现产出增加和效率提升", .require⟩
theorem cases_807617607413_23 : Cases norm_807617607413_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府工业和信息化等部门应当推动汽车和零部件、航空装备、机电装备、现代针纺、绿色食品、生物医药、新型材料等优势制造业和其他工业领域数字化转型和数字化改造，支持智能工厂、共享工厂、数字车间、个性化制造、网络协同制造等生产方式和组织模式创新。 -/
def norm_807617607413_24 : Norm := ⟨"市人民政府工业和信息化等部门", "推动汽车和零部件、航空装备、机电装备、现代针纺、绿色食品、生物医药、新型材料等优势制造业和其他工业领域数字化转型和数字化改造，支持智能工厂、共享工厂、数字车间、个性化制造、网络协同制造等生产方式和组织模式创新", .require⟩
theorem cases_807617607413_24 : Cases norm_807617607413_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府工业和信息化等部门应当推动工业互联网普及应用，推进工业互联网标识解析二级节点建设，鼓励企业开展内网、外网改造升级，鼓励大型工业企业、龙头企业建设企业级工业互联网平台，开展工业互联网集成应用创新，带动供应链企业数字化转型，引导中小企业工业设备和业务系统上云上平台。 -/
def norm_807617607413_25 : Norm := ⟨"市人民政府工业和信息化等部门", "推动工业互联网普及应用，推进工业互联网标识解析二级节点建设，鼓励企业开展内网、外网改造升级，鼓励大型工业企业、龙头企业建设企业级工业互联网平台，开展工业互联网集成应用创新，带动供应链企业数字化转型，引导中小企业工业设备和业务系统上云上平台", .require⟩
theorem cases_807617607413_25 : Cases norm_807617607413_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府商务等部门应当推动商圈、街区、农贸市场等传统商贸数字化升级，培育新零售、跨境电子商务、直播电商、线上会展等新业态，打造电子商务基地、跨境电商综合服务平台和国际商务会展核心功能区，提升商贸数字化水平。 -/
def norm_807617607413_28 : Norm := ⟨"市人民政府商务等部门", "推动商圈、街区、农贸市场等传统商贸数字化升级，培育新零售、跨境电子商务、直播电商、线上会展等新业态，打造电子商务基地、跨境电商综合服务平台和国际商务会展核心功能区，提升商贸数字化水平", .require⟩
theorem cases_807617607413_28 : Cases norm_807617607413_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府文化旅游主管部门应当支持数字技术在文化旅游领域的应用，推动博物馆、图书馆、美术馆等文化场馆的数字化改造，鼓励对文化资源进行数字化转化和开发，培育壮大数字出版、数字收藏、数字演艺、创意设计服务、电竞游戏、动漫影视、网络文学等新业态新模式，支持建设特色数字创意产业园。 -/
def norm_807617607413_30 : Norm := ⟨"市人民政府文化旅游主管部门", "支持数字技术在文化旅游领域的应用，推动博物馆、图书馆、美术馆等文化场馆的数字化改造，鼓励对文化资源进行数字化转化和开发，培育壮大数字出版、数字收藏、数字演艺、创意设计服务、电竞游戏、动漫影视、网络文学等新业态新模式，支持建设特色数字创意产业园", .require⟩
theorem cases_807617607413_30 : Cases norm_807617607413_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府地方金融工作部门应当推动金融业数字化转型，鼓励金融机构优化移动支付应用，运用数字技术改进信贷流程和信用评价模型，开展金融产品和服务创新，推进一站式金融综合服务平台建设，完善风险防范机制。 -/
def norm_807617607413_32 : Norm := ⟨"市人民政府地方金融工作部门", "推动金融业数字化转型，鼓励金融机构优化移动支付应用，运用数字技术改进信贷流程和信用评价模型，开展金融产品和服务创新，推进一站式金融综合服务平台建设，完善风险防范机制", .require⟩
theorem cases_807617607413_32 : Cases norm_807617607413_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府政务服务数据主管部门应当运用数字技术汇聚整合数据资源，拓展城市运行动态监测、统计分析、趋势研判、效果评估、风险防控等应用场景，加快建设智慧城市，探索建设数字孪生城市。 -/
def norm_807617607413_35 : Norm := ⟨"市人民政府政务服务数据主管部门", "运用数字技术汇聚整合数据资源，拓展城市运行动态监测、统计分析、趋势研判、效果评估、风险防控等应用场景，加快建设智慧城市，探索建设数字孪生城市", .require⟩
theorem cases_807617607413_35 : Cases norm_807617607413_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府政务服务数据等部门应当推动数据资源全生命周期管理，提升数据质量，保障数据安全，培育数据要素市场，促进数据资源汇聚融合、共享开放、有效流动。 -/
def norm_807617607413_44 : Norm := ⟨"市人民政府政务服务数据等部门", "推动数据资源全生命周期管理，提升数据质量，保障数据安全，培育数据要素市场，促进数据资源汇聚融合、共享开放、有效流动", .require⟩
theorem cases_807617607413_44 : Cases norm_807617607413_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府政务服务数据主管部门应当对本市政务数据共享交换平台进行整合优化，推动与全省政务数据统一共享交换平台和公共数据开放平台对接。 -/
def norm_807617607413_46 : Norm := ⟨"市人民政府政务服务数据主管部门", "对本市政务数据共享交换平台进行整合优化，推动与全省政务数据统一共享交换平台和公共数据开放平台对接", .require⟩
theorem cases_807617607413_46 : Cases norm_807617607413_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市人民政府政务服务数据等部门应当推动设立数据交易平台，制定交易制度规则，鼓励和引导数据供需方在数据交易平台进行交易，培育数据交易市场，规范数据交易行为，创新数据交易模式。 -/
def norm_807617607413_48 : Norm := ⟨"市人民政府政务服务数据等部门", "推动设立数据交易平台，制定交易制度规则，鼓励和引导数据供需方在数据交易平台进行交易，培育数据交易市场，规范数据交易行为，创新数据交易模式", .require⟩
theorem cases_807617607413_48 : Cases norm_807617607413_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市网信部门应当会同市人民政府公安、政务服务数据等部门建立数据安全管理制度，明确数据质量和安全责任主体，提升网络安全态势感知、威胁发现、应急指挥、协同处置和攻击溯源能力。 -/
def norm_807617607413_49 : Norm := ⟨"市网信部门", "会同市人民政府公安、政务服务数据等部门建立数据安全管理制度，明确数据质量和安全责任主体，提升网络安全态势感知、威胁发现、应急指挥、协同处置和攻击溯源能力", .require⟩
theorem cases_807617607413_49 : Cases norm_807617607413_49 .aligned .opposed := obligation _ _

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
-/
/- 原文节选　第八条　水行政主管部门应当按照上一级人民政府批准的取用水总量控制指标和水量分配方案，制定本行政区域水量分配细化方案和年度用水计划，报同级人民政府批准后实施。 -/
def norm_05eb593f5e0d_8 : Norm := ⟨"水行政主管部门", "按照上一级人民政府批准的取用水总量控制指标和水量分配方案，制定本行政区域水量分配细化方案和年度用水计划，报同级人民政府批准后实施", .require⟩
theorem cases_05eb593f5e0d_8 : Cases norm_05eb593f5e0d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　取水单位和个人应当向批准取水许可的水行政主管部门缴纳水资源费。 -/
def norm_05eb593f5e0d_13 : Norm := ⟨"取水单位和个人", "向批准取水许可的水行政主管部门缴纳水资源费", .require⟩
theorem cases_05eb593f5e0d_13 : Cases norm_05eb593f5e0d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门应当制定和完善水资源调度方案、调度计划和应急调度预案，对水资源实行统一调度。 -/
def norm_05eb593f5e0d_15 : Norm := ⟨"水行政主管部门", "制定和完善水资源调度方案、调度计划和应急调度预案，对水资源实行统一调度", .require⟩
theorem cases_05eb593f5e0d_15 : Cases norm_05eb593f5e0d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水行政主管部门应当会同同级发展改革、工业和信息化、农业等有关部门，根据年度节约用水计划、行业用水定额、单位合理用水需求，核定非居民用户用水计划指标并向社会公布。 -/
def norm_05eb593f5e0d_16 : Norm := ⟨"水行政主管部门", "会同同级发展改革、工业和信息化、农业等有关部门，根据年度节约用水计划、行业用水定额、单位合理用水需求，核定非居民用户用水计划指标并向社会公布", .require⟩
theorem cases_05eb593f5e0d_16 : Cases norm_05eb593f5e0d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业企业应当开展节水技术改造，实施水平衡测试，充分利用水循环技术，提高水资源利用率，推进工业废水处理回用，发展节水型工业。 -/
def norm_05eb593f5e0d_19 : Norm := ⟨"工业企业", "开展节水技术改造，实施水平衡测试，充分利用水循环技术，提高水资源利用率，推进工业废水处理回用，发展节水型工业", .require⟩
theorem cases_05eb593f5e0d_19 : Cases norm_05eb593f5e0d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当会同同级环境保护主管部门拟定本行政区域内江河、湖泊的水功能区划，报同级人民政府批准，并报上一级水行政主管部门和环境保护主管部门备案。 -/
def norm_05eb593f5e0d_24 : Norm := ⟨"水行政主管部门", "会同同级环境保护主管部门拟定本行政区域内江河、湖泊的水功能区划，报同级人民政府批准，并报上一级水行政主管部门和环境保护主管部门备案", .require⟩
theorem cases_05eb593f5e0d_24 : Cases norm_05eb593f5e0d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水行政主管部门应当加强水资源监测站网的规划和建设，组织对水功能区水质状况进行监测。 -/
def norm_05eb593f5e0d_25 : Norm := ⟨"水行政主管部门", "加强水资源监测站网的规划和建设，组织对水功能区水质状况进行监测", .require⟩
theorem cases_05eb593f5e0d_25 : Cases norm_05eb593f5e0d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　水行政主管部门应当建立水资源管理信息系统和城镇供水、用水、排水、污水数据库，建立健全水资源监测系统，每年向社会发布水资源公报。 -/
def norm_05eb593f5e0d_35 : Norm := ⟨"水行政主管部门", "建立水资源管理信息系统和城镇供水、用水、排水、污水数据库，建立健全水资源监测系统，每年向社会发布水资源公报", .require⟩
theorem cases_05eb593f5e0d_35 : Cases norm_05eb593f5e0d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　水行政主管部门应当加强对本行政区域内水资源开发、利用、保护和节约用水等情况的检查和监督。 -/
def norm_05eb593f5e0d_36 : Norm := ⟨"水行政主管部门", "加强对本行政区域内水资源开发、利用、保护和节约用水等情况的检查和监督", .require⟩
theorem cases_05eb593f5e0d_36 : Cases norm_05eb593f5e0d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　水行政主管部门应当与环境保护、农业等有关部门建立信息共享和联合执法机制。 -/
def norm_05eb593f5e0d_37 : Norm := ⟨"水行政主管部门", "与环境保护、农业等有关部门建立信息共享和联合执法机制", .require⟩
theorem cases_05eb593f5e0d_37 : Cases norm_05eb593f5e0d_37 .aligned .opposed := obligation _ _

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
-/
/- 原文节选　第二十三条　隧道运营单位应当定期检查通风、排烟等消防设施，保持设施完好有效。 -/
def norm_41fd782ea5b0_23 : Norm := ⟨"隧道运营单位", "定期检查通风、排烟等消防设施，保持设施完好有效", .require⟩
theorem cases_41fd782ea5b0_23 : Cases norm_41fd782ea5b0_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关消防机构应当加强消防法律、法规的宣传，督促、指导、协助有关单位开展消防宣传教育工作，定期组织对消防志愿者进行消防知识培训，向公众开放消防站普及消防知识。 -/
def norm_41fd782ea5b0_34 : Norm := ⟨"公安机关消防机构", "加强消防法律、法规的宣传，督促、指导、协助有关单位开展消防宣传教育工作，定期组织对消防志愿者进行消防知识培训，向公众开放消防站普及消防知识", .require⟩
theorem cases_41fd782ea5b0_34 : Cases norm_41fd782ea5b0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　有关行业主管部门应当结合本系统、本行业特点，开展消防宣传教育，并将消防安全知识纳入相关岗位培训及考核内容。 -/
def norm_41fd782ea5b0_36 : Norm := ⟨"有关行业主管部门", "结合本系统、本行业特点，开展消防宣传教育，并将消防安全知识纳入相关岗位培训及考核内容", .require⟩
theorem cases_41fd782ea5b0_36 : Cases norm_41fd782ea5b0_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当根据经济社会发展的需要，建立公安消防队、专职消防队、志愿消防队等多种形式的消防组织。 -/
def norm_41fd782ea5b0_39 : Norm := ⟨"各级人民政府", "根据经济社会发展的需要，建立公安消防队、专职消防队、志愿消防队等多种形式的消防组织", .require⟩
theorem cases_41fd782ea5b0_39 : Cases norm_41fd782ea5b0_39 .aligned .opposed := obligation _ _

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
-/
/- 原文节选　第五条　市国家安全机关应当会同市城乡规划、国土资源、房产管理、公安等部门，建立涉及国家安全事项建设项目管理工作联动机制，建立信息共享平台，及时互相通报有关情况，实现信息共享。 -/
def norm_34ea27415a29_5 : Norm := ⟨"市国家安全机关", "会同市城乡规划、国土资源、房产管理、公安等部门，建立涉及国家安全事项建设项目管理工作联动机制，建立信息共享平台，及时互相通报有关情况，实现信息共享", .require⟩
theorem cases_34ea27415a29_5 : Cases norm_34ea27415a29_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市国家安全机关应当依法对涉及国家安全事项建设项目的建设、使用情况进行监督检查，及时查处违法行为。 -/
def norm_34ea27415a29_18 : Norm := ⟨"市国家安全机关", "依法对涉及国家安全事项建设项目的建设、使用情况进行监督检查，及时查处违法行为", .require⟩
theorem cases_34ea27415a29_18 : Cases norm_34ea27415a29_18 .aligned .opposed := obligation _ _

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
-/
/- 原文节选　第十二条　市和县（新建区）人民政府应当规划建设燃气应急气源储备基地，组织编制燃气供应应急预案，提高燃气供应应急保障能力。 -/
def norm_dfc427545f59_12 : Norm := ⟨"市和县（新建区）人民政府", "规划建设燃气应急气源储备基地，组织编制燃气供应应急预案，提高燃气供应应急保障能力", .require⟩
theorem cases_dfc427545f59_12 : Cases norm_dfc427545f59_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　燃气经营企业应当建立燃气安全管理责任制，健全安全管理网络，定期巡查、检验、检修和更新燃气设施，及时发现和消除事故隐患，并向用户宣传燃气安全使用知识。 -/
def norm_dfc427545f59_34 : Norm := ⟨"燃气经营企业", "建立燃气安全管理责任制，健全安全管理网络，定期巡查、检验、检修和更新燃气设施，及时发现和消除事故隐患，并向用户宣传燃气安全使用知识", .require⟩
theorem cases_dfc427545f59_34 : Cases norm_dfc427545f59_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　燃气经营企业应当在燃气管道安全范围内及重要燃气设施上设置明显的安全警示标志。 -/
def norm_dfc427545f59_35 : Norm := ⟨"燃气经营企业", "在燃气管道安全范围内及重要燃气设施上设置明显的安全警示标志", .require⟩
theorem cases_dfc427545f59_35 : Cases norm_dfc427545f59_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　燃气主管部门应当加强燃气信息平台建设，为用户提供相关服务。 -/
def norm_dfc427545f59_49 : Norm := ⟨"燃气主管部门", "加强燃气信息平台建设，为用户提供相关服务", .require⟩
theorem cases_dfc427545f59_49 : Cases norm_dfc427545f59_49 .aligned .opposed := obligation _ _

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
-/
/- 原文节选　第七条　电动自行车相关行业协会应当建立健全行业自律的规章制度，积极开展电动自行车生产、销售的指导、服务工作，引导行业健康发展。 -/
def norm_fc47150c1b83_7 : Norm := ⟨"电动自行车相关行业协会", "建立健全行业自律的规章制度，积极开展电动自行车生产、销售的指导、服务工作，引导行业健康发展", .require⟩
theorem cases_fc47150c1b83_7 : Cases norm_fc47150c1b83_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关交通管理部门应当将电动自行车登记的条件、程序、申请表示范文本和其他需要提交的材料、登记业务地点等向社会公布，并按照就近、便捷办理的原则，采取增设登记办理点、代办点和网上办理等方式，为办理电动自行车登记、查询等提供便利。 -/
def norm_fc47150c1b83_20 : Norm := ⟨"公安机关交通管理部门", "将电动自行车登记的条件、程序、申请表示范文本和其他需要提交的材料、登记业务地点等向社会公布，并按照就近、便捷办理的原则，采取增设登记办理点、代办点和网上办理等方式，为办理电动自行车登记、查询等提供便利", .require⟩
theorem cases_fc47150c1b83_20 : Cases norm_fc47150c1b83_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府城市管理主管部门应当会同同级交通运输、公安机关交通管理等部门，根据本市实际建立互联网租赁电动自行车停放秩序监管平台，实行动态管理，督促经营企业履行日常停放管理责任。 -/
def norm_fc47150c1b83_36 : Norm := ⟨"市人民政府城市管理主管部门", "会同同级交通运输、公安机关交通管理等部门，根据本市实际建立互联网租赁电动自行车停放秩序监管平台，实行动态管理，督促经营企业履行日常停放管理责任", .require⟩
theorem cases_fc47150c1b83_36 : Cases norm_fc47150c1b83_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
