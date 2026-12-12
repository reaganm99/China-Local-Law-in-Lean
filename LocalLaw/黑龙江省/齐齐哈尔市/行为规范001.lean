import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
-/
/- 原文节选　第十条　设立中小学校的企事业单位不得以任何理由侵占中小学校用地。 -/
def norm_926f2a0c6d85_10 : Norm := ⟨"设立中小学校的企事业单位", "以任何理由侵占中小学校用地", .forbid⟩
theorem cases_926f2a0c6d85_10 : Cases norm_926f2a0c6d85_10 .opposed .aligned := prohibition _ _

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
-/
/- 原文节选　第十三条　城镇排水与污水处理设施维护运营单位应当建立健全安全生产管理制度，加强对窨井盖等城镇排水与污水处理设施的日常巡查、维修和养护，保障设施安全运行。 -/
def norm_e7ff7a4e0033_13 : Norm := ⟨"城镇排水与污水处理设施维护运营单位", "建立健全安全生产管理制度，加强对窨井盖等城镇排水与污水处理设施的日常巡查、维修和养护，保障设施安全运行", .require⟩
theorem cases_e7ff7a4e0033_13 : Cases norm_e7ff7a4e0033_13 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
-/
/- 原文节选　第九条　常务委员会办事机构应当将开会日期、建议会议讨论的主要事项，在常务委员会举行会议七日前，通知常务委员会组成人员和列席人员，并将有关文本及资料发送常务委员会组成人员。 -/
def norm_1d64eb3027bf_9 : Norm := ⟨"常务委员会办事机构", "将开会日期、建议会议讨论的主要事项，在常务委员会举行会议七日前，通知常务委员会组成人员和列席人员，并将有关文本及资料发送常务委员会组成人员", .require⟩
theorem cases_1d64eb3027bf_9 : Cases norm_1d64eb3027bf_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　常务委员会应当围绕年度监督计划，有重点地对市人民政府、市监察委员会、市中级人民法院和市人民检察院进行专题询问。 -/
def norm_1d64eb3027bf_27 : Norm := ⟨"常务委员会", "围绕年度监督计划，有重点地对市人民政府、市监察委员会、市中级人民法院和市人民检察院进行专题询问", .require⟩
theorem cases_1d64eb3027bf_27 : Cases norm_1d64eb3027bf_27 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
-/
/- 原文节选　第七条　建设单位应当在销售房屋前，按照国家规定通过招投标方式选聘前期物业服务人。 -/
def norm_03e880ae9453_7 : Norm := ⟨"建设单位", "在销售房屋前，按照国家规定通过招投标方式选聘前期物业服务人", .require⟩
theorem cases_03e880ae9453_7 : Cases norm_03e880ae9453_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　业主应当在办理房屋入住手续前交存首期维修资金。 -/
def norm_03e880ae9453_24 : Norm := ⟨"业主", "在办理房屋入住手续前交存首期维修资金", .require⟩
theorem cases_03e880ae9453_24 : Cases norm_03e880ae9453_24 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
-/
/- 原文节选　第五条　再生资源回收利用主管部门应当会同有关部门编制再生资源行业发展规划，报市政府批准后，由再生资源回收利用主管部门组织实施。 -/
def norm_e06515dc428c_5 : Norm := ⟨"再生资源回收利用主管部门", "会同有关部门编制再生资源行业发展规划，报市政府批准后，由再生资源回收利用主管部门组织实施", .require⟩
theorem cases_e06515dc428c_5 : Cases norm_e06515dc428c_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当开展有关再生资源回收利用的宣传教育工作，普及再生资源综合利用知识，增强全民节约资源、保护环境的意识。 -/
def norm_e06515dc428c_7 : Norm := ⟨"各级人民政府", "开展有关再生资源回收利用的宣传教育工作，普及再生资源综合利用知识，增强全民节约资源、保护环境的意识", .require⟩
theorem cases_e06515dc428c_7 : Cases norm_e06515dc428c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　再生资源回收利用主管部门应当会同相关部门制定和实施旧货业产业政策、行业标准以及发展规划。 -/
def norm_e06515dc428c_19 : Norm := ⟨"再生资源回收利用主管部门", "会同相关部门制定和实施旧货业产业政策、行业标准以及发展规划", .require⟩
theorem cases_e06515dc428c_19 : Cases norm_e06515dc428c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　工业企业应当将再生资源综合利用纳入技术改造计划，完善综合利用设施，推广先进适用技术，实行清洁生产，减少污染，提高再生资源综合利用率。 -/
def norm_e06515dc428c_25 : Norm := ⟨"工业企业", "将再生资源综合利用纳入技术改造计划，完善综合利用设施，推广先进适用技术，实行清洁生产，减少污染，提高再生资源综合利用率", .require⟩
theorem cases_e06515dc428c_25 : Cases norm_e06515dc428c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生产企业应当在产品说明书或者包装物上注明产品及其包装物被最终使用后进行再利用、资源化或者无害化处置的方法以及其他必要信息。 -/
def norm_e06515dc428c_27 : Norm := ⟨"生产企业", "在产品说明书或者包装物上注明产品及其包装物被最终使用后进行再利用、资源化或者无害化处置的方法以及其他必要信息", .require⟩
theorem cases_e06515dc428c_27 : Cases norm_e06515dc428c_27 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
-/
/- 原文节选　第七条　市人民政府应当设立农业技术推广奖。 -/
def norm_d819d76c342a_7 : Norm := ⟨"市人民政府", "设立农业技术推广奖", .require⟩
theorem cases_d819d76c342a_7 : Cases norm_d819d76c342a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　农业技术推广机构的专业技术人员应当具有相应的专业技术水平，符合岗位职责要求。 -/
def norm_d819d76c342a_17 : Norm := ⟨"农业技术推广机构的专业技术人员", "具有相应的专业技术水平，符合岗位职责要求", .require⟩
theorem cases_d819d76c342a_17 : Cases norm_d819d76c342a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　村农业技术推广服务站点的人员应当从具有各类专业技术资格证书的农民中择优选聘。 -/
def norm_d819d76c342a_18 : Norm := ⟨"村农业技术推广服务站点的人员", "从具有各类专业技术资格证书的农民中择优选聘", .require⟩
theorem cases_d819d76c342a_18 : Cases norm_d819d76c342a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级农业技术推广机构应当组织农业劳动者学习农业科学技术知识，提高其应用农业技术的能力。 -/
def norm_d819d76c342a_20 : Norm := ⟨"各级农业技术推广机构", "组织农业劳动者学习农业科学技术知识，提高其应用农业技术的能力", .require⟩
theorem cases_d819d76c342a_20 : Cases norm_d819d76c342a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当确保农业技术推广机构、编制、队伍稳定，保障和改善农业专业技术人员待遇，并且按照国家和省规定给予补贴。 -/
def norm_d819d76c342a_28 : Norm := ⟨"各级人民政府", "确保农业技术推广机构、编制、队伍稳定，保障和改善农业专业技术人员待遇，并且按照国家和省规定给予补贴", .require⟩
theorem cases_d819d76c342a_28 : Cases norm_d819d76c342a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当通过财政拨款以及从农业发展基金、产粮大县奖励资金等资金中提取一定比例，作为农业技术推广专项资金，用于项目的试验、示范、推广和培训。 -/
def norm_d819d76c342a_30 : Norm := ⟨"各级人民政府", "通过财政拨款以及从农业发展基金、产粮大县奖励资金等资金中提取一定比例，作为农业技术推广专项资金，用于项目的试验、示范、推广和培训", .require⟩
theorem cases_d819d76c342a_30 : Cases norm_d819d76c342a_30 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
-/
/- 原文节选　第十条　各级人民政府应当组织开展历史街区、历史建筑保护的宣传教育活动，增强市民对历史街区、历史建筑的保护意识。 -/
def norm_7677cf8e5ebb_10 : Norm := ⟨"各级人民政府", "组织开展历史街区、历史建筑保护的宣传教育活动，增强市民对历史街区、历史建筑的保护意识", .require⟩
theorem cases_7677cf8e5ebb_10 : Cases norm_7677cf8e5ebb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市住建部门应当根据保护工作要求，指导县（市）、区人民政府组织编制所辖行政区域内的历史街区和历史建筑专项保护规划,经专家委员会评审后报市人民政府审批。 -/
def norm_7677cf8e5ebb_17 : Norm := ⟨"市住建部门", "根据保护工作要求，指导县（市）、区人民政府组织编制所辖行政区域内的历史街区和历史建筑专项保护规划,经专家委员会评审后报市人民政府审批", .require⟩
theorem cases_7677cf8e5ebb_17 : Cases norm_7677cf8e5ebb_17 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
-/
/- 原文节选　第六条　各级人民政府应当将基础测绘、城乡规划编制和管理等经费纳入本级财政预算，保障城乡规划的制定和实施。 -/
def norm_50564963874a_6 : Norm := ⟨"各级人民政府", "将基础测绘、城乡规划编制和管理等经费纳入本级财政预算，保障城乡规划的制定和实施", .require⟩
theorem cases_50564963874a_6 : Cases norm_50564963874a_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城乡规划行政主管部门应当加强城市道路、配套基础设施以及地下管线建设的规划管理和综合协调，统筹各专业管线的规划和建设，建立统一的综合地下管线地理信息公共服务平台。 -/
def norm_50564963874a_30 : Norm := ⟨"城乡规划行政主管部门", "加强城市道路、配套基础设施以及地下管线建设的规划管理和综合协调，统筹各专业管线的规划和建设，建立统一的综合地下管线地理信息公共服务平台", .require⟩
theorem cases_50564963874a_30 : Cases norm_50564963874a_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　建设单位应当签订《报送建设工程竣工档案责任书》。 -/
def norm_50564963874a_45 : Norm := ⟨"建设单位", "签订《报送建设工程竣工档案责任书》", .require⟩
theorem cases_50564963874a_45 : Cases norm_50564963874a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当每年向本级人民代表大会常务委员会或者乡镇人民代表大会书面报告城乡规划的实施情况，并接受监督。 -/
def norm_50564963874a_46 : Norm := ⟨"各级人民政府", "每年向本级人民代表大会常务委员会或者乡镇人民代表大会书面报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_50564963874a_46 : Cases norm_50564963874a_46 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
-/
/- 原文节选　第五条　城市供水行政主管部门应当根据国土空间总体规划，组织编制本辖区城市供水专项规划，制定城市供水设施、二次供水设施及老旧小区供水管网建设改造计划，报同级人民政府批准后组织实施。 -/
def norm_1245f874bc44_5 : Norm := ⟨"城市供水行政主管部门", "根据国土空间总体规划，组织编制本辖区城市供水专项规划，制定城市供水设施、二次供水设施及老旧小区供水管网建设改造计划，报同级人民政府批准后组织实施", .require⟩
theorem cases_1245f874bc44_5 : Cases norm_1245f874bc44_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　价格行政主管部门应当按照国家和省的有关规定核定城市供水价格。 -/
def norm_1245f874bc44_15 : Norm := ⟨"价格行政主管部门", "按照国家和省的有关规定核定城市供水价格", .require⟩
theorem cases_1245f874bc44_15 : Cases norm_1245f874bc44_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市供水企业应当建立健全水质检测制度。 -/
def norm_1245f874bc44_25 : Norm := ⟨"城市供水企业", "建立健全水质检测制度", .require⟩
theorem cases_1245f874bc44_25 : Cases norm_1245f874bc44_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市供水单位应当按照国家有关规定设置管网测压点，做好供水水压的监测工作，确保供水压力符合规定标准。 -/
def norm_1245f874bc44_26 : Norm := ⟨"城市供水单位", "按照国家有关规定设置管网测压点，做好供水水压的监测工作，确保供水压力符合规定标准", .require⟩
theorem cases_1245f874bc44_26 : Cases norm_1245f874bc44_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市供水行政主管部门应当依法制定城市供水突发事件应急预案，经同级人民政府批准后组织实施。 -/
def norm_1245f874bc44_27 : Norm := ⟨"城市供水行政主管部门", "依法制定城市供水突发事件应急预案，经同级人民政府批准后组织实施", .require⟩
theorem cases_1245f874bc44_27 : Cases norm_1245f874bc44_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市供水单位应当根据城市供水突发事件应急预案，制定相应的突发事件应急方案。 -/
def norm_1245f874bc44_28 : Norm := ⟨"城市供水单位", "根据城市供水突发事件应急预案，制定相应的突发事件应急方案", .require⟩
theorem cases_1245f874bc44_28 : Cases norm_1245f874bc44_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市供水行政主管部门应当开展节水宣传，鼓励使用节水型器具。 -/
def norm_1245f874bc44_31 : Norm := ⟨"城市供水行政主管部门", "开展节水宣传，鼓励使用节水型器具", .require⟩
theorem cases_1245f874bc44_31 : Cases norm_1245f874bc44_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市供水单位应当建立和完善公开、公正、高效的管理机制，设立用户服务电话，受理用户的查询、投诉，及时答复、处理用户反映的供水用水问题。 -/
def norm_1245f874bc44_35 : Norm := ⟨"城市供水单位", "建立和完善公开、公正、高效的管理机制，设立用户服务电话，受理用户的查询、投诉，及时答复、处理用户反映的供水用水问题", .require⟩
theorem cases_1245f874bc44_35 : Cases norm_1245f874bc44_35 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
-/
/- 原文节选　第九条　城市绿化行政主管部门应当依法加强对城市绿化工程质量安全和竣工验收的监督管理。 -/
def norm_cfa8b89b2fd6_9 : Norm := ⟨"城市绿化行政主管部门", "依法加强对城市绿化工程质量安全和竣工验收的监督管理", .require⟩
theorem cases_cfa8b89b2fd6_9 : Cases norm_cfa8b89b2fd6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　绿化管理责任单位应当建立健全管理制度，完善城市绿化管理档案，按照绿化施工及养护规范进行养护。 -/
def norm_cfa8b89b2fd6_11 : Norm := ⟨"绿化管理责任单位", "建立健全管理制度，完善城市绿化管理档案，按照绿化施工及养护规范进行养护", .require⟩
theorem cases_cfa8b89b2fd6_11 : Cases norm_cfa8b89b2fd6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_cfa8b89b2fd6_14 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_cfa8b89b2fd6_14 : Cases norm_cfa8b89b2fd6_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　任何单位和个人不得擅自迁移、砍伐树木。 -/
def norm_cfa8b89b2fd6_16 : Norm := ⟨"任何单位和个人", "擅自迁移、砍伐树木", .forbid⟩
theorem cases_cfa8b89b2fd6_16 : Cases norm_cfa8b89b2fd6_16 .opposed .aligned := prohibition _ _

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
-/
/- 原文节选　第六条　市人民政府应当制定有利于城市道路发展的政策，鼓励和支持城市道路科学技术研究，推广使用先进技术和设备，提高城市道路管理的科学技术水平。 -/
def norm_a8236ae3b22d_6 : Norm := ⟨"市人民政府", "制定有利于城市道路发展的政策，鼓励和支持城市道路科学技术研究，推广使用先进技术和设备，提高城市道路管理的科学技术水平", .require⟩
theorem cases_a8236ae3b22d_6 : Cases norm_a8236ae3b22d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织计划、建设、规划、环境保护、国土资源、公安交通、信息产业等部门，依照城市总体规划编制城市道路发展规划。 -/
def norm_a8236ae3b22d_8 : Norm := ⟨"市人民政府", "组织计划、建设、规划、环境保护、国土资源、公安交通、信息产业等部门，依照城市总体规划编制城市道路发展规划", .require⟩
theorem cases_a8236ae3b22d_8 : Cases norm_a8236ae3b22d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设工程质量监督部门应当依据有关的法律、法规和质量评定标准，对城市道路施工质量进行监督检查评定。 -/
def norm_a8236ae3b22d_14 : Norm := ⟨"建设工程质量监督部门", "依据有关的法律、法规和质量评定标准，对城市道路施工质量进行监督检查评定", .require⟩
theorem cases_a8236ae3b22d_14 : Cases norm_a8236ae3b22d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自占用城市道路。 -/
def norm_a8236ae3b22d_19 : Norm := ⟨"任何单位和个人", "擅自占用城市道路", .forbid⟩
theorem cases_a8236ae3b22d_19 : Cases norm_a8236ae3b22d_19 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市政设施管理部门应当建立巡视、检查制度，明确路政管理人员的职责和任务，确保城市道路设施完好。 -/
def norm_a8236ae3b22d_36 : Norm := ⟨"市政设施管理部门", "建立巡视、检查制度，明确路政管理人员的职责和任务，确保城市道路设施完好", .require⟩
theorem cases_a8236ae3b22d_36 : Cases norm_a8236ae3b22d_36 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
-/
/- 原文节选　第八条　燃气经营企业应当根据燃气发展规划和燃气输配能力，持续、稳定、安全供应符合国家质量标准的燃气。 -/
def norm_4cbf957d3e1e_8 : Norm := ⟨"燃气经营企业", "根据燃气发展规划和燃气输配能力，持续、稳定、安全供应符合国家质量标准的燃气", .require⟩
theorem cases_4cbf957d3e1e_8 : Cases norm_4cbf957d3e1e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　燃气经营企业应当按照规定设置燃气设施保护装置和安全警示标志，定期进行巡查、检测、维修和维护，根据生产运行情况，对燃气设施进行安全评估，并对发现的安全隐患及时进行整改。 -/
def norm_4cbf957d3e1e_9 : Norm := ⟨"燃气经营企业", "按照规定设置燃气设施保护装置和安全警示标志，定期进行巡查、检测、维修和维护，根据生产运行情况，对燃气设施进行安全评估，并对发现的安全隐患及时进行整改", .require⟩
theorem cases_4cbf957d3e1e_9 : Cases norm_4cbf957d3e1e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　管道燃气经营企业应当定期为用户免费进行安全检查并建立检查档案。 -/
def norm_4cbf957d3e1e_11 : Norm := ⟨"管道燃气经营企业", "定期为用户免费进行安全检查并建立检查档案", .require⟩
theorem cases_4cbf957d3e1e_11 : Cases norm_4cbf957d3e1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　瓶装燃气经营企业应当在核定的经营场所、分销站点销售瓶装燃气。 -/
def norm_4cbf957d3e1e_13 : Norm := ⟨"瓶装燃气经营企业", "在核定的经营场所、分销站点销售瓶装燃气", .require⟩
theorem cases_4cbf957d3e1e_13 : Cases norm_4cbf957d3e1e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　燃气行政主管部门应当会同有关部门制定燃气安全事故应急预案。 -/
def norm_4cbf957d3e1e_19 : Norm := ⟨"燃气行政主管部门", "会同有关部门制定燃气安全事故应急预案", .require⟩
theorem cases_4cbf957d3e1e_19 : Cases norm_4cbf957d3e1e_19 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
-/
/- 原文节选　第六条　各级人民政府应当加强市容环境卫生法律、法规和相关政策宣传，提高市民市容和环境卫生意识。 -/
def norm_6677b34f8a8a_6 : Norm := ⟨"各级人民政府", "加强市容环境卫生法律、法规和相关政策宣传，提高市民市容和环境卫生意识", .require⟩
theorem cases_6677b34f8a8a_6 : Cases norm_6677b34f8a8a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当采取有效措施改善市容和环境卫生人员工作条件，逐步提高其相关待遇。 -/
def norm_6677b34f8a8a_7 : Norm := ⟨"各级人民政府", "采取有效措施改善市容和环境卫生人员工作条件，逐步提高其相关待遇", .require⟩
theorem cases_6677b34f8a8a_7 : Cases norm_6677b34f8a8a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位。 -/
def norm_6677b34f8a8a_17 : Norm := ⟨"任何单位和个人", "设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位", .forbid⟩
theorem cases_6677b34f8a8a_17 : Cases norm_6677b34f8a8a_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　市容环境卫生行政主管部门应当根据城市环境卫生专项规划，设置公共厕所并且配备专人或者委托有关单位和个人负责管理以及保洁。 -/
def norm_6677b34f8a8a_21 : Norm := ⟨"市容环境卫生行政主管部门", "根据城市环境卫生专项规划，设置公共厕所并且配备专人或者委托有关单位和个人负责管理以及保洁", .require⟩
theorem cases_6677b34f8a8a_21 : Cases norm_6677b34f8a8a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　水域管理单位应当指定专人负责打捞、清除漂浮垃圾和水生植物。 -/
def norm_6677b34f8a8a_22 : Norm := ⟨"水域管理单位", "指定专人负责打捞、清除漂浮垃圾和水生植物", .require⟩
theorem cases_6677b34f8a8a_22 : Cases norm_6677b34f8a8a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市容环境卫生行政主管部门应当会同发展改革、住房和城乡建设、自然资源、生态环境等行政主管部门，组织编制生活垃圾治理规划，报同级人民政府批准后实施。 -/
def norm_6677b34f8a8a_25 : Norm := ⟨"市容环境卫生行政主管部门", "会同发展改革、住房和城乡建设、自然资源、生态环境等行政主管部门，组织编制生活垃圾治理规划，报同级人民政府批准后实施", .require⟩
theorem cases_6677b34f8a8a_25 : Cases norm_6677b34f8a8a_25 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
-/
/- 原文节选　第五条　县级以上人民政府应当把旅游业纳入国民经济和社会发展计划，制定旅游发展规划和促进旅游开发政策，协调处理旅游发展中的重大事项。 -/
def norm_ce9593fa4c29_5 : Norm := ⟨"县级以上人民政府", "把旅游业纳入国民经济和社会发展计划，制定旅游发展规划和促进旅游开发政策，协调处理旅游发展中的重大事项", .require⟩
theorem cases_ce9593fa4c29_5 : Cases norm_ce9593fa4c29_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当加大对发展旅游业的投入，设立旅游发展专项资金，列入年度财政预算。 -/
def norm_ce9593fa4c29_8 : Norm := ⟨"市人民政府", "加大对发展旅游业的投入，设立旅游发展专项资金，列入年度财政预算", .require⟩
theorem cases_ce9593fa4c29_8 : Cases norm_ce9593fa4c29_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强旅游区（点）基础设施建设和管理，在城市主要交通集散地设置旅游地图、旅游公益宣传牌，通往风景区的干道设置游览导向标志，旅游区（点）设置中英文对照的说明牌、指示牌、警示牌、消防等安全标志，并采用国际标准的公共信息图形符号。 -/
def norm_ce9593fa4c29_12 : Norm := ⟨"各级人民政府", "加强旅游区（点）基础设施建设和管理，在城市主要交通集散地设置旅游地图、旅游公益宣传牌，通往风景区的干道设置游览导向标志，旅游区（点）设置中英文对照的说明牌、指示牌、警示牌、消防等安全标志，并采用国际标准的公共信息图形符号", .require⟩
theorem cases_ce9593fa4c29_12 : Cases norm_ce9593fa4c29_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旅游经营企业应当通过国家的质量管理体系认证，建立健全各项管理制度，依法经营、公平竞争、诚实守信。 -/
def norm_ce9593fa4c29_14 : Norm := ⟨"旅游经营企业", "通过国家的质量管理体系认证，建立健全各项管理制度，依法经营、公平竞争、诚实守信", .require⟩
theorem cases_ce9593fa4c29_14 : Cases norm_ce9593fa4c29_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旅游经营者应当建立安全责任制度，健全安全防范设施。 -/
def norm_ce9593fa4c29_15 : Norm := ⟨"旅游经营者", "建立安全责任制度，健全安全防范设施", .require⟩
theorem cases_ce9593fa4c29_15 : Cases norm_ce9593fa4c29_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　旅游经营者应当租用经交通、旅游部门共同认定的客运工具运输旅游者。 -/
def norm_ce9593fa4c29_16 : Norm := ⟨"旅游经营者", "租用经交通、旅游部门共同认定的客运工具运输旅游者", .require⟩
theorem cases_ce9593fa4c29_16 : Cases norm_ce9593fa4c29_16 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
-/
/- 原文节选　第十一条　档案馆以及其他档案保管单位应当对红色档案采取相应保护措施。 -/
def norm_a537dee8cf8f_11 : Norm := ⟨"档案馆以及其他档案保管单位", "对红色档案采取相应保护措施", .require⟩
theorem cases_a537dee8cf8f_11 : Cases norm_a537dee8cf8f_11 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
-/
/- 原文节选　第四条　各级人民政府应当加强对残疾人保障工作的领导，健全残疾人服务和保障体系，将残疾人事业纳入国民经济和社会发展规划，保障残疾人事业与经济、社会协调发展。 -/
def norm_c2108b97db0c_4 : Norm := ⟨"各级人民政府", "加强对残疾人保障工作的领导，健全残疾人服务和保障体系，将残疾人事业纳入国民经济和社会发展规划，保障残疾人事业与经济、社会协调发展", .require⟩
theorem cases_c2108b97db0c_4 : Cases norm_c2108b97db0c_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当根据需要有计划地设立公益性残疾人康复服务机构，在有条件的医疗机构设立康复医学科室，在社区卫生服务中心设立残疾人康复服务站，在乡镇卫生院、村卫生室设立残疾人康复场所，组织开展技术培训和专业指导，为残疾人开展康复服务。 -/
def norm_c2108b97db0c_11 : Norm := ⟨"各级人民政府", "根据需要有计划地设立公益性残疾人康复服务机构，在有条件的医疗机构设立康复医学科室，在社区卫生服务中心设立残疾人康复服务站，在乡镇卫生院、村卫生室设立残疾人康复场所，组织开展技术培训和专业指导，为残疾人开展康复服务", .require⟩
theorem cases_c2108b97db0c_11 : Cases norm_c2108b97db0c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　普通学校应当接收具有接受普通教育能力的适龄残疾儿童和少年，并在其就近入学等方面予以照顾。 -/
def norm_c2108b97db0c_15 : Norm := ⟨"普通学校", "接收具有接受普通教育能力的适龄残疾儿童和少年，并在其就近入学等方面予以照顾", .require⟩
theorem cases_c2108b97db0c_15 : Cases norm_c2108b97db0c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当对残疾人劳动就业进行统筹规划，建立残疾人就业服务体系，拓宽残疾人就业渠道，发布残疾人就业信息，保障其劳动权利。 -/
def norm_c2108b97db0c_17 : Norm := ⟨"各级人民政府", "对残疾人劳动就业进行统筹规划，建立残疾人就业服务体系，拓宽残疾人就业渠道，发布残疾人就业信息，保障其劳动权利", .require⟩
theorem cases_c2108b97db0c_17 : Cases norm_c2108b97db0c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当开展农村残疾人生产实用技术培训，扶持有劳动能力的残疾人从事种植业、养殖业、手工业和多种经营。 -/
def norm_c2108b97db0c_22 : Norm := ⟨"各级人民政府", "开展农村残疾人生产实用技术培训，扶持有劳动能力的残疾人从事种植业、养殖业、手工业和多种经营", .require⟩
theorem cases_c2108b97db0c_22 : Cases norm_c2108b97db0c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当确定适合残疾人生产、经营的产品和项目，优先安排集中使用残疾人的用人单位生产或者经营。 -/
def norm_c2108b97db0c_24 : Norm := ⟨"各级人民政府", "确定适合残疾人生产、经营的产品和项目，优先安排集中使用残疾人的用人单位生产或者经营", .require⟩
theorem cases_c2108b97db0c_24 : Cases norm_c2108b97db0c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当鼓励和扶持社会创投机构、服务中介机构和社会组织搭建用人单位与残疾人劳务对接的平台，提供相关服务。 -/
def norm_c2108b97db0c_25 : Norm := ⟨"各级人民政府", "鼓励和扶持社会创投机构、服务中介机构和社会组织搭建用人单位与残疾人劳务对接的平台，提供相关服务", .require⟩
theorem cases_c2108b97db0c_25 : Cases norm_c2108b97db0c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当支持残疾人开展各项文化体育活动，配备适合残疾人参与活动的器材。 -/
def norm_c2108b97db0c_27 : Norm := ⟨"各级人民政府", "支持残疾人开展各项文化体育活动，配备适合残疾人参与活动的器材", .require⟩
theorem cases_c2108b97db0c_27 : Cases norm_c2108b97db0c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当通过民办公助、公办民营、政府补贴、政府购买服务等形式，鼓励社会力量兴办托养、照料等残疾人服务机构。 -/
def norm_c2108b97db0c_32 : Norm := ⟨"各级人民政府", "通过民办公助、公办民营、政府补贴、政府购买服务等形式，鼓励社会力量兴办托养、照料等残疾人服务机构", .require⟩
theorem cases_c2108b97db0c_32 : Cases norm_c2108b97db0c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当对贫困和重度残疾人实施救助，落实贫困残疾人生活补贴和重度残疾人护理补贴制度。 -/
def norm_c2108b97db0c_33 : Norm := ⟨"各级人民政府", "对贫困和重度残疾人实施救助，落实贫困残疾人生活补贴和重度残疾人护理补贴制度", .require⟩
theorem cases_c2108b97db0c_33 : Cases norm_c2108b97db0c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当对无障碍环境建设进行统筹规划，实施公共场所、社区（村）、办公场所和贫困残疾人家庭等无障碍改造。 -/
def norm_c2108b97db0c_38 : Norm := ⟨"各级人民政府", "对无障碍环境建设进行统筹规划，实施公共场所、社区（村）、办公场所和贫困残疾人家庭等无障碍改造", .require⟩
theorem cases_c2108b97db0c_38 : Cases norm_c2108b97db0c_38 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
-/
/- 原文节选　第十九条　各级人民政府应当采取有效措施，搞好水土保持工程建设，植树种草，保护自然植被，加强水源源头环境保护，涵养水源，防治水质污染和水土流失。 -/
def norm_a63113e4cea6_19 : Norm := ⟨"各级人民政府", "采取有效措施，搞好水土保持工程建设，植树种草，保护自然植被，加强水源源头环境保护，涵养水源，防治水质污染和水土流失", .require⟩
theorem cases_a63113e4cea6_19 : Cases norm_a63113e4cea6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级水行政主管部门应当按照水功能区对水质的要求和水体自然净化能力，核定该水域的纳污能力，并且向生态环境主管部门提出该水域限制排污总量的意见。 -/
def norm_a63113e4cea6_20 : Norm := ⟨"各级水行政主管部门", "按照水功能区对水质的要求和水体自然净化能力，核定该水域的纳污能力，并且向生态环境主管部门提出该水域限制排污总量的意见", .require⟩
theorem cases_a63113e4cea6_20 : Cases norm_a63113e4cea6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当加强对生活饮用水水源的保护，采取措施防止水源枯竭和水体污染，制定应对自然灾害和突发事件预案，确保城乡居民生活饮用水水源安全。 -/
def norm_a63113e4cea6_21 : Norm := ⟨"各级人民政府", "加强对生活饮用水水源的保护，采取措施防止水源枯竭和水体污染，制定应对自然灾害和突发事件预案，确保城乡居民生活饮用水水源安全", .require⟩
theorem cases_a63113e4cea6_21 : Cases norm_a63113e4cea6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市水行政主管部门应当根据中长期供求规划、下一年度供需预测、节约用水计划，确定全市下一年度的取水控制总量并且下达年度取水计划。 -/
def norm_a63113e4cea6_25 : Norm := ⟨"市水行政主管部门", "根据中长期供求规划、下一年度供需预测、节约用水计划，确定全市下一年度的取水控制总量并且下达年度取水计划", .require⟩
theorem cases_a63113e4cea6_25 : Cases norm_a63113e4cea6_25 .aligned .opposed := obligation _ _

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
-/
/- 原文节选　第十条　县（市）区人民政府应当建立违法建设防控巡查机制。 -/
def norm_8245e507c89a_10 : Norm := ⟨"县（市）区人民政府", "建立违法建设防控巡查机制", .require⟩
theorem cases_8245e507c89a_10 : Cases norm_8245e507c89a_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
