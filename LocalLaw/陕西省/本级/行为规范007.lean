import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
-/
/- 原文节选　第四条　县级以上人民政府应当加强对节能工作的领导，将节能工作纳入国民经济和社会发展规划，建立健全节能保障机制，促进能源利用效率的提高和全社会的合理用能。 -/
def norm_4c1341e9c87e_4 : Norm := ⟨"县级以上人民政府", "加强对节能工作的领导，将节能工作纳入国民经济和社会发展规划，建立健全节能保障机制，促进能源利用效率的提高和全社会的合理用能", .require⟩
theorem cases_4c1341e9c87e_4 : Cases norm_4c1341e9c87e_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关部门应当加强节能法律法规和政策的宣传，组织开展节能新知识和新技术的专业培训，普及节能科学知识，增强全民的节能意识，养成良好节能习惯。 -/
def norm_4c1341e9c87e_7 : Norm := ⟨"各级人民政府及其有关部门", "加强节能法律法规和政策的宣传，组织开展节能新知识和新技术的专业培训，普及节能科学知识，增强全民的节能意识，养成良好节能习惯", .require⟩
theorem cases_4c1341e9c87e_7 : Cases norm_4c1341e9c87e_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织编制和实施本行政区域节能中长期专项规划和年度节能计划，并报上一级发展改革行政主管部门备案。 -/
def norm_4c1341e9c87e_9 : Norm := ⟨"县级以上人民政府", "组织编制和实施本行政区域节能中长期专项规划和年度节能计划，并报上一级发展改革行政主管部门备案", .require⟩
theorem cases_4c1341e9c87e_9 : Cases norm_4c1341e9c87e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据国家和本省产业结构调整指导目录，控制高耗能行业增长，加快淘汰落后的耗能过高的用能产品、设备和生产工艺。 -/
def norm_4c1341e9c87e_10 : Norm := ⟨"县级以上人民政府", "根据国家和本省产业结构调整指导目录，控制高耗能行业增长，加快淘汰落后的耗能过高的用能产品、设备和生产工艺", .require⟩
theorem cases_4c1341e9c87e_10 : Cases norm_4c1341e9c87e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省发展改革行政主管部门应当会同有关部门根据科学合理的原则，对本省生产过程中耗能较高的产品制定单位产品能耗限额标准。 -/
def norm_4c1341e9c87e_13 : Norm := ⟨"省发展改革行政主管部门", "会同有关部门根据科学合理的原则，对本省生产过程中耗能较高的产品制定单位产品能耗限额标准", .require⟩
theorem cases_4c1341e9c87e_13 : Cases norm_4c1341e9c87e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上统计部门应当会同有关部门，建立健全能源统计信息系统，加强能源消费和利用状况的统计分析，定期公布主要耗能行业的能源消费和节能情况，提高能源信息的利用率。 -/
def norm_4c1341e9c87e_16 : Norm := ⟨"县级以上统计部门", "会同有关部门，建立健全能源统计信息系统，加强能源消费和利用状况的统计分析，定期公布主要耗能行业的能源消费和节能情况，提高能源信息的利用率", .require⟩
theorem cases_4c1341e9c87e_16 : Cases norm_4c1341e9c87e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用能单位应当建立健全能源管理制度，建立节能工作责任制，加强科学管理，优先使用清洁能源和可再生能源，采用节能新技术、新工艺，加快淘汰技术落后的高耗能设备。 -/
def norm_4c1341e9c87e_17 : Norm := ⟨"用能单位", "建立健全能源管理制度，建立节能工作责任制，加强科学管理，优先使用清洁能源和可再生能源，采用节能新技术、新工艺，加快淘汰技术落后的高耗能设备", .require⟩
theorem cases_4c1341e9c87e_17 : Cases norm_4c1341e9c87e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用能单位应当建立和完善能源监测制度，按照国家和本省规定配备相应的计量器具和必要的检测设备，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析。 -/
def norm_4c1341e9c87e_18 : Norm := ⟨"用能单位", "建立和完善能源监测制度，按照国家和本省规定配备相应的计量器具和必要的检测设备，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析", .require⟩
theorem cases_4c1341e9c87e_18 : Cases norm_4c1341e9c87e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　能源生产经营单位和用能单位应当采用技术成熟、效益显著的通用和专用节能技术，提高能源利用效率。 -/
def norm_4c1341e9c87e_19 : Norm := ⟨"能源生产经营单位和用能单位", "采用技术成熟、效益显著的通用和专用节能技术，提高能源利用效率", .require⟩
theorem cases_4c1341e9c87e_19 : Cases norm_4c1341e9c87e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上工业和信息化行政主管部门应当支持工业企业采用先进的节能技术和设备，降低单位产值能耗和单位产品能耗，并对淘汰落后产能工作实施考核和监督。 -/
def norm_4c1341e9c87e_22 : Norm := ⟨"县级以上工业和信息化行政主管部门", "支持工业企业采用先进的节能技术和设备，降低单位产值能耗和单位产品能耗，并对淘汰落后产能工作实施考核和监督", .require⟩
theorem cases_4c1341e9c87e_22 : Cases norm_4c1341e9c87e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市人民政府应当制定工业热电冷联产发展规划，建设集中供热管网，推行热电联产集中供热。 -/
def norm_4c1341e9c87e_23 : Norm := ⟨"城市人民政府", "制定工业热电冷联产发展规划，建设集中供热管网，推行热电联产集中供热", .require⟩
theorem cases_4c1341e9c87e_23 : Cases norm_4c1341e9c87e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当制定农村地区可再生能源发展规划，组织农村节能技术研究。 -/
def norm_4c1341e9c87e_24 : Norm := ⟨"县级以上人民政府", "制定农村地区可再生能源发展规划，组织农村节能技术研究", .require⟩
theorem cases_4c1341e9c87e_24 : Cases norm_4c1341e9c87e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上住房城乡建设行政主管部门应当执行国家和本省建筑节能标准，组织开展建筑能耗调查统计、评价分析、监测、公示等，推进建筑能源利用效率测评和标识工作，实施建筑能耗定额管理。 -/
def norm_4c1341e9c87e_26 : Norm := ⟨"县级以上住房城乡建设行政主管部门", "执行国家和本省建筑节能标准，组织开展建筑能耗调查统计、评价分析、监测、公示等，推进建筑能源利用效率测评和标识工作，实施建筑能耗定额管理", .require⟩
theorem cases_4c1341e9c87e_26 : Cases norm_4c1341e9c87e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上交通运输行政主管部门应当根据国家有关标准，加强对交通运输营运车船燃料消耗量检测和监督管理，加快淘汰、更新高耗能的营运车船，推广节能环保型运输装备。 -/
def norm_4c1341e9c87e_28 : Norm := ⟨"县级以上交通运输行政主管部门", "根据国家有关标准，加强对交通运输营运车船燃料消耗量检测和监督管理，加快淘汰、更新高耗能的营运车船，推广节能环保型运输装备", .require⟩
theorem cases_4c1341e9c87e_28 : Cases norm_4c1341e9c87e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府管理机关事务工作的机构应当会同有关部门，制定本级公共机构节能规划、能源消耗定额和节能考核评价、能效公示等办法，并向社会公示。 -/
def norm_4c1341e9c87e_30 : Norm := ⟨"县级以上人民政府管理机关事务工作的机构", "会同有关部门，制定本级公共机构节能规划、能源消耗定额和节能考核评价、能效公示等办法，并向社会公示", .require⟩
theorem cases_4c1341e9c87e_30 : Cases norm_4c1341e9c87e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上管理机关事务工作的机构应当会同有关部门，制定本级国家机关能源消耗定额。 -/
def norm_4c1341e9c87e_31 : Norm := ⟨"县级以上管理机关事务工作的机构", "会同有关部门，制定本级国家机关能源消耗定额", .require⟩
theorem cases_4c1341e9c87e_31 : Cases norm_4c1341e9c87e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共机构应当建立、健全本单位节能运行管理制度和用能系统操作规程，加强用能系统和设备运行调节、维护保养、巡视检查，推行低成本、无成本节能措施。 -/
def norm_4c1341e9c87e_33 : Norm := ⟨"公共机构", "建立、健全本单位节能运行管理制度和用能系统操作规程，加强用能系统和设备运行调节、维护保养、巡视检查，推行低成本、无成本节能措施", .require⟩
theorem cases_4c1341e9c87e_33 : Cases norm_4c1341e9c87e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　重点用能单位应当按照国家和本省有关规定，定期向发展改革行政主管部门报送能源利用状况报告。 -/
def norm_4c1341e9c87e_37 : Norm := ⟨"重点用能单位", "按照国家和本省有关规定，定期向发展改革行政主管部门报送能源利用状况报告", .require⟩
theorem cases_4c1341e9c87e_37 : Cases norm_4c1341e9c87e_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　发展改革行政主管部门应当组织对重点用能单位报送的能源利用状况报告进行审查。 -/
def norm_4c1341e9c87e_38 : Norm := ⟨"发展改革行政主管部门", "组织对重点用能单位报送的能源利用状况报告进行审查", .require⟩
theorem cases_4c1341e9c87e_38 : Cases norm_4c1341e9c87e_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当按照因地制宜、多能互补、综合利用、讲求效益的原则，加强农业和农村节能工作，增加对农业和农村节能技术、节能产品推广应用的资金投入。 -/
def norm_4c1341e9c87e_40 : Norm := ⟨"县级以上人民政府", "按照因地制宜、多能互补、综合利用、讲求效益的原则，加强农业和农村节能工作，增加对农业和农村节能技术、节能产品推广应用的资金投入", .require⟩
theorem cases_4c1341e9c87e_40 : Cases norm_4c1341e9c87e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省发展改革行政主管部门应当会同有关部门依照国家公布的节能技术、节能产品的推广目录，结合本省实际，制定并公布鼓励推广的节能技术、节能产品目录，引导用能单位和个人使用先进的节能技术、节能产品。 -/
def norm_4c1341e9c87e_41 : Norm := ⟨"省发展改革行政主管部门", "会同有关部门依照国家公布的节能技术、节能产品的推广目录，结合本省实际，制定并公布鼓励推广的节能技术、节能产品目录，引导用能单位和个人使用先进的节能技术、节能产品", .require⟩
theorem cases_4c1341e9c87e_41 : Cases norm_4c1341e9c87e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当引导金融机构增加对节能项目的信贷支持，为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供优惠贷款。 -/
def norm_4c1341e9c87e_43 : Norm := ⟨"县级以上人民政府", "引导金融机构增加对节能项目的信贷支持，为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供优惠贷款", .require⟩
theorem cases_4c1341e9c87e_43 : Cases norm_4c1341e9c87e_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　用能单位应当安排一定的资金用于本单位的节能奖励。 -/
def norm_4c1341e9c87e_48 : Norm := ⟨"用能单位", "安排一定的资金用于本单位的节能奖励", .require⟩
theorem cases_4c1341e9c87e_48 : Cases norm_4c1341e9c87e_48 .aligned .opposed := obligation _ _

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
-/
/- 原文节选　第七条　各级人民政府应当加强对行政事业性收费的管理和监督，负责本条例的组织实施。 -/
def norm_3a6329e2eed0_7 : Norm := ⟨"各级人民政府", "加强对行政事业性收费的管理和监督，负责本条例的组织实施", .require⟩
theorem cases_3a6329e2eed0_7 : Cases norm_3a6329e2eed0_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　收费单位应当使用由省财政部门统一监（印）制的政府非税收入收费票据。 -/
def norm_3a6329e2eed0_24 : Norm := ⟨"收费单位", "使用由省财政部门统一监（印）制的政府非税收入收费票据", .require⟩
theorem cases_3a6329e2eed0_24 : Cases norm_3a6329e2eed0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　收费单位应当实行收费公示制度。 -/
def norm_3a6329e2eed0_26 : Norm := ⟨"收费单位", "实行收费公示制度", .require⟩
theorem cases_3a6329e2eed0_26 : Cases norm_3a6329e2eed0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　收费单位应当接受财政部门、价格主管部门和审计部门、行政监察部门对其实施的收费项目、收费标准、收费范围、收费票据和收支管理工作的监督检查。 -/
def norm_3a6329e2eed0_29 : Norm := ⟨"收费单位", "接受财政部门、价格主管部门和审计部门、行政监察部门对其实施的收费项目、收费标准、收费范围、收费票据和收支管理工作的监督检查", .require⟩
theorem cases_3a6329e2eed0_29 : Cases norm_3a6329e2eed0_29 .aligned .opposed := obligation _ _

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
-/
/- 原文节选　第六条　行政执法监督机关应当建立健全行政执法监督制度，总结、分析、解决行政执法和行政执法监督工作中存在的问题，加强对行政执法人员和行政执法监督人员的培训，做好对行政执法的监督、指导、协调工作。 -/
def norm_7a14496b584e_6 : Norm := ⟨"行政执法监督机关", "建立健全行政执法监督制度，总结、分析、解决行政执法和行政执法监督工作中存在的问题，加强对行政执法人员和行政执法监督人员的培训，做好对行政执法的监督、指导、协调工作", .require⟩
theorem cases_7a14496b584e_6 : Cases norm_7a14496b584e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上司法行政部门应当制定年度行政执法监督工作计划，报本级人民政府批准后实施。 -/
def norm_7a14496b584e_8 : Norm := ⟨"县级以上司法行政部门", "制定年度行政执法监督工作计划，报本级人民政府批准后实施", .require⟩
theorem cases_7a14496b584e_8 : Cases norm_7a14496b584e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行政执法监督机关应当建立健全行政执法案件专项监督调查处理制度。 -/
def norm_7a14496b584e_10 : Norm := ⟨"行政执法监督机关", "建立健全行政执法案件专项监督调查处理制度", .require⟩
theorem cases_7a14496b584e_10 : Cases norm_7a14496b584e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　行政执法机关应当建立和落实本单位内部的行政执法监督制度，对本单位的行政执法活动开展经常性监督，及时发现和纠正本单位行政执法工作中存在的问题。 -/
def norm_7a14496b584e_11 : Norm := ⟨"行政执法机关", "建立和落实本单位内部的行政执法监督制度，对本单位的行政执法活动开展经常性监督，及时发现和纠正本单位行政执法工作中存在的问题", .require⟩
theorem cases_7a14496b584e_11 : Cases norm_7a14496b584e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政执法监督机关应当推动行政执法监督方式创新，拓宽行政执法监督渠道，强化全方位、全流程监督，健全对行政执法工作常态化、长效化监督制约机制。 -/
def norm_7a14496b584e_13 : Norm := ⟨"行政执法监督机关", "推动行政执法监督方式创新，拓宽行政执法监督渠道，强化全方位、全流程监督，健全对行政执法工作常态化、长效化监督制约机制", .require⟩
theorem cases_7a14496b584e_13 : Cases norm_7a14496b584e_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行政执法监督机关应当对执法检查、执法质量考评、案卷评查、典型案例等进行分析、研究，并将监督情况或者结果在一定范围内公开。 -/
def norm_7a14496b584e_23 : Norm := ⟨"行政执法监督机关", "对执法检查、执法质量考评、案卷评查、典型案例等进行分析、研究，并将监督情况或者结果在一定范围内公开", .require⟩
theorem cases_7a14496b584e_23 : Cases norm_7a14496b584e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　行政执法监督机关应当加强行政执法监督队伍建设，配备与行政执法监督工作相适应的行政执法监督人员。 -/
def norm_7a14496b584e_25 : Norm := ⟨"行政执法监督机关", "加强行政执法监督队伍建设，配备与行政执法监督工作相适应的行政执法监督人员", .require⟩
theorem cases_7a14496b584e_25 : Cases norm_7a14496b584e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当加强行政执法和行政执法监督信息化建设，推进执法公开和执法信息共享，提高行政执法监督信息化和规范化水平。 -/
def norm_7a14496b584e_26 : Norm := ⟨"县级以上人民政府及其有关部门", "加强行政执法和行政执法监督信息化建设，推进执法公开和执法信息共享，提高行政执法监督信息化和规范化水平", .require⟩
theorem cases_7a14496b584e_26 : Cases norm_7a14496b584e_26 .aligned .opposed := obligation _ _

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
-/
/- 原文节选　第五条　县级以上人民政府应当将辅警的工资薪酬、社会保险、教育培训、服装装备、优待抚恤以及日常管理等经费列入财政预算，加强监督检查，督促有关部门落实保障措施。 -/
def norm_e4fbd3fe73ca_5 : Norm := ⟨"县级以上人民政府", "将辅警的工资薪酬、社会保险、教育培训、服装装备、优待抚恤以及日常管理等经费列入财政预算，加强监督检查，督促有关部门落实保障措施", .require⟩
theorem cases_e4fbd3fe73ca_5 : Cases norm_e4fbd3fe73ca_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府公安机关应当会同同级机构编制、财政、人力资源社会保障等部门，根据经济社会发展水平、公安工作需要等情况，按照控制总量、倾斜基层、动态调整、分类使用的原则，确定全省辅警用人额度，研究制定公安机关辅警用人额度管理办法，报省人民政府批准后实施。 -/
def norm_e4fbd3fe73ca_9 : Norm := ⟨"省人民政府公安机关", "会同同级机构编制、财政、人力资源社会保障等部门，根据经济社会发展水平、公安工作需要等情况，按照控制总量、倾斜基层、动态调整、分类使用的原则，确定全省辅警用人额度，研究制定公安机关辅警用人额度管理办法，报省人民政府批准后实施", .require⟩
theorem cases_e4fbd3fe73ca_9 : Cases norm_e4fbd3fe73ca_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上公安机关应当根据辅警分类及其职责范围，科学设置辅警岗位，明确具体岗位职责。 -/
def norm_e4fbd3fe73ca_17 : Norm := ⟨"县级以上公安机关", "根据辅警分类及其职责范围，科学设置辅警岗位，明确具体岗位职责", .require⟩
theorem cases_e4fbd3fe73ca_17 : Cases norm_e4fbd3fe73ca_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上公安机关应当为辅警履行职责提供必要的办公、备勤场所和交通工具。 -/
def norm_e4fbd3fe73ca_24 : Norm := ⟨"县级以上公安机关", "为辅警履行职责提供必要的办公、备勤场所和交通工具", .require⟩
theorem cases_e4fbd3fe73ca_24 : Cases norm_e4fbd3fe73ca_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上公安机关应当会同同级财政、人力资源社会保障等部门，参照当地上年度在岗职工平均工资、基本养老保险缴费基数等，合理确定辅警薪酬标准，但不低于城镇居民人均可支配收入，并建立动态调整机制。 -/
def norm_e4fbd3fe73ca_25 : Norm := ⟨"县级以上公安机关", "会同同级财政、人力资源社会保障等部门，参照当地上年度在岗职工平均工资、基本养老保险缴费基数等，合理确定辅警薪酬标准，但不低于城镇居民人均可支配收入，并建立动态调整机制", .require⟩
theorem cases_e4fbd3fe73ca_25 : Cases norm_e4fbd3fe73ca_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当为辅警依法履行职责提供必要的劳动保护，定期组织辅警参加健康体检。 -/
def norm_e4fbd3fe73ca_27 : Norm := ⟨"公安机关", "为辅警依法履行职责提供必要的劳动保护，定期组织辅警参加健康体检", .require⟩
theorem cases_e4fbd3fe73ca_27 : Cases norm_e4fbd3fe73ca_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当按照谁使用、谁管理、谁负责的原则，建立健全辅警管理和监督制度，落实辅警管理和监督责任。 -/
def norm_e4fbd3fe73ca_32 : Norm := ⟨"公安机关", "按照谁使用、谁管理、谁负责的原则，建立健全辅警管理和监督制度，落实辅警管理和监督责任", .require⟩
theorem cases_e4fbd3fe73ca_32 : Cases norm_e4fbd3fe73ca_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关应当建立人民警察带领辅警履行职责管理机制，明确人民警察对辅警的监督管理责任。 -/
def norm_e4fbd3fe73ca_33 : Norm := ⟨"公安机关", "建立人民警察带领辅警履行职责管理机制，明确人民警察对辅警的监督管理责任", .require⟩
theorem cases_e4fbd3fe73ca_33 : Cases norm_e4fbd3fe73ca_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当建立符合辅警岗位特点的层级化管理制度，按照规定的标准和程序，评定、晋升或者降低辅警等级。 -/
def norm_e4fbd3fe73ca_34 : Norm := ⟨"公安机关", "建立符合辅警岗位特点的层级化管理制度，按照规定的标准和程序，评定、晋升或者降低辅警等级", .require⟩
theorem cases_e4fbd3fe73ca_34 : Cases norm_e4fbd3fe73ca_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关应当加强辅警的思想政治、法律法规、业务知识、纪律作风、保密意识、体能技能等教育培训，提升辅警的专业能力和综合素质。 -/
def norm_e4fbd3fe73ca_35 : Norm := ⟨"公安机关", "加强辅警的思想政治、法律法规、业务知识、纪律作风、保密意识、体能技能等教育培训，提升辅警的专业能力和综合素质", .require⟩
theorem cases_e4fbd3fe73ca_35 : Cases norm_e4fbd3fe73ca_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关应当建立健全辅警考核制度，对辅警的思想政治、工作业绩、业务能力、纪律作风、廉洁自律等情况进行考核，考核结果作为辅警层级化管理、表彰奖惩、薪酬调整、解聘续聘等工作的主要依据。 -/
def norm_e4fbd3fe73ca_36 : Norm := ⟨"公安机关", "建立健全辅警考核制度，对辅警的思想政治、工作业绩、业务能力、纪律作风、廉洁自律等情况进行考核，考核结果作为辅警层级化管理、表彰奖惩、薪酬调整、解聘续聘等工作的主要依据", .require⟩
theorem cases_e4fbd3fe73ca_36 : Cases norm_e4fbd3fe73ca_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公安机关应当按照国家规定为辅警配发统一的工作证件、制式服装、标志标识。 -/
def norm_e4fbd3fe73ca_37 : Norm := ⟨"公安机关", "按照国家规定为辅警配发统一的工作证件、制式服装、标志标识", .require⟩
theorem cases_e4fbd3fe73ca_37 : Cases norm_e4fbd3fe73ca_37 .aligned .opposed := obligation _ _

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
-/
/- 原文节选　第四条　县级以上人民政府应当将计量事业纳入本地区国民经济和社会发展计划，组织宣传普及计量知识，推广先进的计量科学技术和管理方法，鼓励、支持计量科学技术研究。 -/
def norm_8f2b8b2069c3_4 : Norm := ⟨"县级以上人民政府", "将计量事业纳入本地区国民经济和社会发展计划，组织宣传普及计量知识，推广先进的计量科学技术和管理方法，鼓励、支持计量科学技术研究", .require⟩
theorem cases_8f2b8b2069c3_4 : Cases norm_8f2b8b2069c3_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　企业事业单位应当建立、健全与生产、科研、经营管理相适应的计量检测体系。 -/
def norm_8f2b8b2069c3_22 : Norm := ⟨"企业事业单位", "建立、健全与生产、科研、经营管理相适应的计量检测体系", .require⟩
theorem cases_8f2b8b2069c3_22 : Cases norm_8f2b8b2069c3_22 .aligned .opposed := obligation _ _

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
-/
/- 原文节选　第八条　审计部门应当依照《中华人民共和国审计法》及相关法规、规章规定的审计程序，对财政预算执行情况和其他财政收支情况进行审计监督。 -/
def norm_e77297139ef6_8 : Norm := ⟨"审计部门", "依照《中华人民共和国审计法》及相关法规、规章规定的审计程序，对财政预算执行情况和其他财政收支情况进行审计监督", .require⟩
theorem cases_e77297139ef6_8 : Cases norm_e77297139ef6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方各级国家税务部门应当按月向所在地的审计部门提供共享税的征管情况和有关资料。 -/
def norm_e77297139ef6_11 : Norm := ⟨"地方各级国家税务部门", "按月向所在地的审计部门提供共享税的征管情况和有关资料", .require⟩
theorem cases_e77297139ef6_11 : Cases norm_e77297139ef6_11 .aligned .opposed := obligation _ _

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
-/
/- 原文节选　第九条　省市场监督管理部门会同有关行政管理部门应当按照统一规划、科学布局、充分利用现有检验资源、提高整体检验能力的原则，合理设置、授权或者确认质量检验机构。 -/
def norm_de5a51cdc7f9_9 : Norm := ⟨"省市场监督管理部门会同有关行政管理部门", "按照统一规划、科学布局、充分利用现有检验资源、提高整体检验能力的原则，合理设置、授权或者确认质量检验机构", .require⟩
theorem cases_de5a51cdc7f9_9 : Cases norm_de5a51cdc7f9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　质量检验机构应当在《计量认证合格证书》有效期届满前六个月向省市场监督管理部门提出复查申请，复查评审考核合格的，重新换发证书。 -/
def norm_de5a51cdc7f9_17 : Norm := ⟨"质量检验机构", "在《计量认证合格证书》有效期届满前六个月向省市场监督管理部门提出复查申请，复查评审考核合格的，重新换发证书", .require⟩
theorem cases_de5a51cdc7f9_17 : Cases norm_de5a51cdc7f9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　质量检验机构应当与委托方约定合理的检验期限，按时完成质量检验，向委托方出具数据和结果。 -/
def norm_de5a51cdc7f9_25 : Norm := ⟨"质量检验机构", "与委托方约定合理的检验期限，按时完成质量检验，向委托方出具数据和结果", .require⟩
theorem cases_de5a51cdc7f9_25 : Cases norm_de5a51cdc7f9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　质量检验机构应当建立抽样与检验相分离的管理制度，保证检验活动的客观公正。 -/
def norm_de5a51cdc7f9_27 : Norm := ⟨"质量检验机构", "建立抽样与检验相分离的管理制度，保证检验活动的客观公正", .require⟩
theorem cases_de5a51cdc7f9_27 : Cases norm_de5a51cdc7f9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　质量检验机构应当保存检验活动的相关记录。 -/
def norm_de5a51cdc7f9_30 : Norm := ⟨"质量检验机构", "保存检验活动的相关记录", .require⟩
theorem cases_de5a51cdc7f9_30 : Cases norm_de5a51cdc7f9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　质量检验机构应当参加有关行政管理部门组织的技术校核。 -/
def norm_de5a51cdc7f9_37 : Norm := ⟨"质量检验机构", "参加有关行政管理部门组织的技术校核", .require⟩
theorem cases_de5a51cdc7f9_37 : Cases norm_de5a51cdc7f9_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上有关行政管理部门应当建立健全投诉举报制度，加强对质量检验机构和质量检验的监督管理。 -/
def norm_de5a51cdc7f9_40 : Norm := ⟨"县级以上有关行政管理部门", "建立健全投诉举报制度，加强对质量检验机构和质量检验的监督管理", .require⟩
theorem cases_de5a51cdc7f9_40 : Cases norm_de5a51cdc7f9_40 .aligned .opposed := obligation _ _

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
-/
/- 原文节选　第三条　县级以上人民政府应当将邮政业发展纳入国民经济和社会发展规划，并采取措施，保障邮政业与当地经济、社会协调发展。 -/
def norm_1dd78c77459d_3 : Norm := ⟨"县级以上人民政府", "将邮政业发展纳入国民经济和社会发展规划，并采取措施，保障邮政业与当地经济、社会协调发展", .require⟩
theorem cases_1dd78c77459d_3 : Cases norm_1dd78c77459d_3 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　快递行业协会应当加强行业自律，为企业提供信息、培训等方面的服务，引导快递企业依法、诚信经营，维护快递企业的合法利益，促进快递服务的健康发展。 -/
def norm_1dd78c77459d_42 : Norm := ⟨"快递行业协会", "加强行业自律，为企业提供信息、培训等方面的服务，引导快递企业依法、诚信经营，维护快递企业的合法利益，促进快递服务的健康发展", .require⟩
theorem cases_1dd78c77459d_42 : Cases norm_1dd78c77459d_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省邮政管理部门应当加强对邮政普遍服务、快递服务和邮政市场的监督管理，按照国家规定对邮政企业使用邮政普遍服务、特殊服务补贴资金实施监督，保障邮政法律、法规的执行。 -/
def norm_1dd78c77459d_55 : Norm := ⟨"省邮政管理部门", "加强对邮政普遍服务、快递服务和邮政市场的监督管理，按照国家规定对邮政企业使用邮政普遍服务、特殊服务补贴资金实施监督，保障邮政法律、法规的执行", .require⟩
theorem cases_1dd78c77459d_55 : Cases norm_1dd78c77459d_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　邮政管理部门工作人员应当恪守职责，公正执法，保守国家机密、商业秘密和个人隐私，维护当事人的合法权益。 -/
def norm_1dd78c77459d_62 : Norm := ⟨"邮政管理部门工作人员", "恪守职责，公正执法，保守国家机密、商业秘密和个人隐私，维护当事人的合法权益", .require⟩
theorem cases_1dd78c77459d_62 : Cases norm_1dd78c77459d_62 .aligned .opposed := obligation _ _

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
-/
/- 原文节选　第五条　县级以上人民政府应当加强野生植物保护工作的领导，将保护野生植物所需经费列入本级财政预算。 -/
def norm_dfa9e110d150_5 : Norm := ⟨"县级以上人民政府", "加强野生植物保护工作的领导，将保护野生植物所需经费列入本级财政预算", .require⟩
theorem cases_dfa9e110d150_5 : Cases norm_dfa9e110d150_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当组织野生植物保护主管部门，对野生植物资源的种类、数量、分布和生长状况等，每五年进行一次调查，并建立野生植物资源档案。 -/
def norm_dfa9e110d150_12 : Norm := ⟨"县级以上人民政府", "组织野生植物保护主管部门，对野生植物资源的种类、数量、分布和生长状况等，每五年进行一次调查，并建立野生植物资源档案", .require⟩
theorem cases_dfa9e110d150_12 : Cases norm_dfa9e110d150_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省野生植物保护主管部门应当会同有关部门，根据野生植物资源调查结果，按照国家有关规定，通过规划建设植物园等方式对野生植物进行保护。 -/
def norm_dfa9e110d150_13 : Norm := ⟨"省野生植物保护主管部门", "会同有关部门，根据野生植物资源调查结果，按照国家有关规定，通过规划建设植物园等方式对野生植物进行保护", .require⟩
theorem cases_dfa9e110d150_13 : Cases norm_dfa9e110d150_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其野生植物保护主管部门应当支持单位和个人依法建立野生植物繁育基地，增加野生植物资源总量，开展野生植物人工繁育和开发利用，促进地方经济发展。 -/
def norm_dfa9e110d150_17 : Norm := ⟨"县级以上人民政府及其野生植物保护主管部门", "支持单位和个人依法建立野生植物繁育基地，增加野生植物资源总量，开展野生植物人工繁育和开发利用，促进地方经济发展", .require⟩
theorem cases_dfa9e110d150_17 : Cases norm_dfa9e110d150_17 .aligned .opposed := obligation _ _

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
-/
/- 原文节选　第四条　县级以上人民政府应当把防震减灾工作纳入本级国民经济和社会发展规划，将防震减灾工作经费纳入本级财政预算，并随财政收入的增长逐步增加。 -/
def norm_0e4ea36d8450_4 : Norm := ⟨"县级以上人民政府", "把防震减灾工作纳入本级国民经济和社会发展规划，将防震减灾工作经费纳入本级财政预算，并随财政收入的增长逐步增加", .require⟩
theorem cases_0e4ea36d8450_4 : Cases norm_0e4ea36d8450_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当加强对防震减灾工作的领导，建立健全防震减灾工作机构，加强防震减灾工作队伍建设，完善防震减灾工作体系，组织有关部门采取措施，做好防震减灾工作。 -/
def norm_0e4ea36d8450_5 : Norm := ⟨"县级以上人民政府", "加强对防震减灾工作的领导，建立健全防震减灾工作机构，加强防震减灾工作队伍建设，完善防震减灾工作体系，组织有关部门采取措施，做好防震减灾工作", .require⟩
theorem cases_0e4ea36d8450_5 : Cases norm_0e4ea36d8450_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当组织开展防震减灾知识的宣传教育，增强公民的防震减灾意识，支持开展地震群测群防活动，鼓励、引导志愿者参加防震减灾活动，建立完善防震减灾自救、互救、共救的应急救援机制，提高全社会的防震减灾能力。 -/
def norm_0e4ea36d8450_7 : Norm := ⟨"各级人民政府", "组织开展防震减灾知识的宣传教育，增强公民的防震减灾意识，支持开展地震群测群防活动，鼓励、引导志愿者参加防震减灾活动，建立完善防震减灾自救、互救、共救的应急救援机制，提高全社会的防震减灾能力", .require⟩
theorem cases_0e4ea36d8450_7 : Cases norm_0e4ea36d8450_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当组织编制本行政区域防震减灾规划，列为本级人民政府的专项规划，并保证防震减灾规划的实施。 -/
def norm_0e4ea36d8450_12 : Norm := ⟨"县级以上人民政府", "组织编制本行政区域防震减灾规划，列为本级人民政府的专项规划，并保证防震减灾规划的实施", .require⟩
theorem cases_0e4ea36d8450_12 : Cases norm_0e4ea36d8450_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地震工作主管部门应当会同同级有关部门，根据国家有关规定，合理划定地震观测环境保护范围，设立保护标志，标明保护要求。 -/
def norm_0e4ea36d8450_20 : Norm := ⟨"县级以上地震工作主管部门", "会同同级有关部门，根据国家有关规定，合理划定地震观测环境保护范围，设立保护标志，标明保护要求", .require⟩
theorem cases_0e4ea36d8450_20 : Cases norm_0e4ea36d8450_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省地震工作主管部门应当建立健全地震监测信息共享平台，为社会提供服务。 -/
def norm_0e4ea36d8450_22 : Norm := ⟨"省地震工作主管部门", "建立健全地震监测信息共享平台，为社会提供服务", .require⟩
theorem cases_0e4ea36d8450_22 : Cases norm_0e4ea36d8450_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省地震工作主管部门应当组织召开震情会商会，对地震预测意见和有关异常现象进行分析研究。 -/
def norm_0e4ea36d8450_26 : Norm := ⟨"省地震工作主管部门", "组织召开震情会商会，对地震预测意见和有关异常现象进行分析研究", .require⟩
theorem cases_0e4ea36d8450_26 : Cases norm_0e4ea36d8450_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省地震工作主管部门应当根据国家年度防震减灾工作要求，结合本省地震活动趋势，提出全省年度防震减灾工作意见，报省人民政府批准后实施。 -/
def norm_0e4ea36d8450_30 : Norm := ⟨"省地震工作主管部门", "根据国家年度防震减灾工作要求，结合本省地震活动趋势，提出全省年度防震减灾工作意见，报省人民政府批准后实施", .require⟩
theorem cases_0e4ea36d8450_30 : Cases norm_0e4ea36d8450_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当按照全国地震烈度速报与预警系统建设的要求，建立和完善省地震烈度速报与预警系统，并保障系统正常运行，为指挥抗震救灾和工程建设提供依据。 -/
def norm_0e4ea36d8450_31 : Norm := ⟨"省人民政府", "按照全国地震烈度速报与预警系统建设的要求，建立和完善省地震烈度速报与预警系统，并保障系统正常运行，为指挥抗震救灾和工程建设提供依据", .require⟩
theorem cases_0e4ea36d8450_31 : Cases norm_0e4ea36d8450_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地震工作主管部门应当对发生地震灾害的区域加强地震监测，在地震现场设立流动观测点，及时分析、判定地震活动趋势，为余震防范工作提供依据。 -/
def norm_0e4ea36d8450_34 : Norm := ⟨"县级以上地震工作主管部门", "对发生地震灾害的区域加强地震监测，在地震现场设立流动观测点，及时分析、判定地震活动趋势，为余震防范工作提供依据", .require⟩
theorem cases_0e4ea36d8450_34 : Cases norm_0e4ea36d8450_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当组织有关部门开展地震活动断层探测，为编制和修订土地利用总体规划和城乡规划提供依据。 -/
def norm_0e4ea36d8450_36 : Norm := ⟨"县级以上人民政府", "组织有关部门开展地震活动断层探测，为编制和修订土地利用总体规划和城乡规划提供依据", .require⟩
theorem cases_0e4ea36d8450_36 : Cases norm_0e4ea36d8450_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位应当按照国务院有关规定进行地震安全性评价，委托相关单位承担地震安全性评价工作，并按照地震安全性评价报告所确定的抗震设防要求进行抗震设防。 -/
def norm_0e4ea36d8450_39 : Norm := ⟨"建设单位", "按照国务院有关规定进行地震安全性评价，委托相关单位承担地震安全性评价工作，并按照地震安全性评价报告所确定的抗震设防要求进行抗震设防", .require⟩
theorem cases_0e4ea36d8450_39 : Cases norm_0e4ea36d8450_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上地震工作主管部门应当指导、协助、督促有关单位做好防震减灾知识宣传教育、防震减灾科普教育基地建设。 -/
def norm_0e4ea36d8450_51 : Norm := ⟨"县级以上地震工作主管部门", "指导、协助、督促有关单位做好防震减灾知识宣传教育、防震减灾科普教育基地建设", .require⟩
theorem cases_0e4ea36d8450_51 : Cases norm_0e4ea36d8450_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当制定本行政区域的地震应急预案，报上一级应急管理部门备案。 -/
def norm_0e4ea36d8450_52 : Norm := ⟨"各级人民政府", "制定本行政区域的地震应急预案，报上一级应急管理部门备案", .require⟩
theorem cases_0e4ea36d8450_52 : Cases norm_0e4ea36d8450_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府及其有关部门应当建立健全应急通信保障体系，加强地震应急通信系统建设，确保地震应急工作通信畅通。 -/
def norm_0e4ea36d8450_53 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全应急通信保障体系，加强地震应急通信系统建设，确保地震应急工作通信畅通", .require⟩
theorem cases_0e4ea36d8450_53 : Cases norm_0e4ea36d8450_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　地震灾区的县级以上人民政府应当及时向上一级人民政府报告地震震情、灾情等信息，同时抄送上一级应急管理、地震、卫生健康等部门。 -/
def norm_0e4ea36d8450_59 : Norm := ⟨"地震灾区的县级以上人民政府", "及时向上一级人民政府报告地震震情、灾情等信息，同时抄送上一级应急管理、地震、卫生健康等部门", .require⟩
theorem cases_0e4ea36d8450_59 : Cases norm_0e4ea36d8450_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府有关部门应当按照职责分工，协调配合，采取有效措施，保障地震灾害紧急救援队伍、医疗救治队伍以及其他救援力量快速、高效地开展地震灾害紧急救援活动。 -/
def norm_0e4ea36d8450_61 : Norm := ⟨"县级以上人民政府有关部门", "按照职责分工，协调配合，采取有效措施，保障地震灾害紧急救援队伍、医疗救治队伍以及其他救援力量快速、高效地开展地震灾害紧急救援活动", .require⟩
theorem cases_0e4ea36d8450_61 : Cases norm_0e4ea36d8450_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　省人民政府应当及时组织开展地震灾害损失调查评估工作，为地震应急救援、灾后过渡性安置和恢复重建提供依据。 -/
def norm_0e4ea36d8450_62 : Norm := ⟨"省人民政府", "及时组织开展地震灾害损失调查评估工作，为地震应急救援、灾后过渡性安置和恢复重建提供依据", .require⟩
theorem cases_0e4ea36d8450_62 : Cases norm_0e4ea36d8450_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　地震灾区各级人民政府应当组织应急管理、公安、卫生健康、住房和城乡建设、交通运输、水利、电力、通信和农业农村等有关部门，做好受灾群众的过渡性安置工作，组织受灾群众和企业开展生产自救。 -/
def norm_0e4ea36d8450_63 : Norm := ⟨"地震灾区各级人民政府", "组织应急管理、公安、卫生健康、住房和城乡建设、交通运输、水利、电力、通信和农业农村等有关部门，做好受灾群众的过渡性安置工作，组织受灾群众和企业开展生产自救", .require⟩
theorem cases_0e4ea36d8450_63 : Cases norm_0e4ea36d8450_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　地震灾区的各级人民政府应当组织相关部门、社会团体等，针对受灾群众不同情况，做好救助、救治、康复、补偿、抚慰、抚恤、安置、心理援助、法律服务、公共文化服务等工作。 -/
def norm_0e4ea36d8450_66 : Norm := ⟨"地震灾区的各级人民政府", "组织相关部门、社会团体等，针对受灾群众不同情况，做好救助、救治、康复、补偿、抚慰、抚恤、安置、心理援助、法律服务、公共文化服务等工作", .require⟩
theorem cases_0e4ea36d8450_66 : Cases norm_0e4ea36d8450_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　地震灾区的县级以上人民政府应当组织有关部门和单位，抢救、保护与收集整理有关档案、资料，对因地震灾害遗失、毁损的档案、资料，进行补充和恢复，并及时收集、整理抗震救灾中形成的各类档案。 -/
def norm_0e4ea36d8450_67 : Norm := ⟨"地震灾区的县级以上人民政府", "组织有关部门和单位，抢救、保护与收集整理有关档案、资料，对因地震灾害遗失、毁损的档案、资料，进行补充和恢复，并及时收集、整理抗震救灾中形成的各类档案", .require⟩
theorem cases_0e4ea36d8450_67 : Cases norm_0e4ea36d8450_67 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　县级以上地震工作主管部门应当对地震监测台网的建设、运行和地震观测环境保护情况进行监督管理。 -/
def norm_0e4ea36d8450_70 : Norm := ⟨"县级以上地震工作主管部门", "对地震监测台网的建设、运行和地震观测环境保护情况进行监督管理", .require⟩
theorem cases_0e4ea36d8450_70 : Cases norm_0e4ea36d8450_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　县级以上地震工作主管部门应当加强对建设工程抗震设防要求、地震安全性评价、地震动参数复核的监督管理。 -/
def norm_0e4ea36d8450_71 : Norm := ⟨"县级以上地震工作主管部门", "加强对建设工程抗震设防要求、地震安全性评价、地震动参数复核的监督管理", .require⟩
theorem cases_0e4ea36d8450_71 : Cases norm_0e4ea36d8450_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上监察机关应当对参与防震减灾工作的行政机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员实施监察。 -/
def norm_0e4ea36d8450_74 : Norm := ⟨"县级以上监察机关", "对参与防震减灾工作的行政机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员实施监察", .require⟩
theorem cases_0e4ea36d8450_74 : Cases norm_0e4ea36d8450_74 .aligned .opposed := obligation _ _

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
-/
/- 原文节选　第六条　县级以上人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，建立非物质文化遗产保护联席会议制度，解决非物质文化遗产保护、保存工作中的重大问题，并将保护、保存经费列入本级人民政府财政预算。 -/
def norm_cd97ca87bbe7_6 : Norm := ⟨"县级以上人民政府", "将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，建立非物质文化遗产保护联席会议制度，解决非物质文化遗产保护、保存工作中的重大问题，并将保护、保存经费列入本级人民政府财政预算", .require⟩
theorem cases_cd97ca87bbe7_6 : Cases norm_cd97ca87bbe7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上文化主管部门应当组织专家评审委员会，对推荐或者建议列入本级非物质文化遗产代表性项目名录的申请进行审议，并提出审议意见。 -/
def norm_cd97ca87bbe7_18 : Norm := ⟨"县级以上文化主管部门", "组织专家评审委员会，对推荐或者建议列入本级非物质文化遗产代表性项目名录的申请进行审议，并提出审议意见", .require⟩
theorem cases_cd97ca87bbe7_18 : Cases norm_cd97ca87bbe7_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上文化主管部门应当将拟列入非物质文化遗产代表性项目名录的推荐名单予以公示，征求公众意见。 -/
def norm_cd97ca87bbe7_19 : Norm := ⟨"县级以上文化主管部门", "将拟列入非物质文化遗产代表性项目名录的推荐名单予以公示，征求公众意见", .require⟩
theorem cases_cd97ca87bbe7_19 : Cases norm_cd97ca87bbe7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上文化主管部门应当建立非物质文化遗产代表性传承人评估制度，每年对其履行义务情况进行评估。 -/
def norm_cd97ca87bbe7_28 : Norm := ⟨"县级以上文化主管部门", "建立非物质文化遗产代表性传承人评估制度，每年对其履行义务情况进行评估", .require⟩
theorem cases_cd97ca87bbe7_28 : Cases norm_cd97ca87bbe7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上文化主管部门应当建立非物质文化遗产档案及相关数据库，运用数字化存储手段系统记录和归档相关资料，支持非物质文化遗产保护技术研究和成果转化。 -/
def norm_cd97ca87bbe7_34 : Norm := ⟨"县级以上文化主管部门", "建立非物质文化遗产档案及相关数据库，运用数字化存储手段系统记录和归档相关资料，支持非物质文化遗产保护技术研究和成果转化", .require⟩
theorem cases_cd97ca87bbe7_34 : Cases norm_cd97ca87bbe7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及其有关部门应当鼓励、支持非物质文化遗产代表性项目保护单位和代表性传承人，通过注册商标等形式保护其合法权益，并为其提供便利条件。 -/
def norm_cd97ca87bbe7_35 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励、支持非物质文化遗产代表性项目保护单位和代表性传承人，通过注册商标等形式保护其合法权益，并为其提供便利条件", .require⟩
theorem cases_cd97ca87bbe7_35 : Cases norm_cd97ca87bbe7_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当推进非物质文化遗产展示、传习、陈列等场所和示范基地建设，为非物质文化遗产保护、保存创造条件。 -/
def norm_cd97ca87bbe7_36 : Norm := ⟨"县级以上人民政府", "推进非物质文化遗产展示、传习、陈列等场所和示范基地建设，为非物质文化遗产保护、保存创造条件", .require⟩
theorem cases_cd97ca87bbe7_36 : Cases norm_cd97ca87bbe7_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当对合理利用非物质文化遗产代表性项目的单位予以扶持。 -/
def norm_cd97ca87bbe7_37 : Norm := ⟨"县级以上人民政府", "对合理利用非物质文化遗产代表性项目的单位予以扶持", .require⟩
theorem cases_cd97ca87bbe7_37 : Cases norm_cd97ca87bbe7_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　教育部门和学校应当按照国家规定将非物质文化遗产纳入相关教学内容，因地制宜地开展教育活动。 -/
def norm_cd97ca87bbe7_38 : Norm := ⟨"教育部门和学校", "按照国家规定将非物质文化遗产纳入相关教学内容，因地制宜地开展教育活动", .require⟩
theorem cases_cd97ca87bbe7_38 : Cases norm_cd97ca87bbe7_38 .aligned .opposed := obligation _ _

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
-/
/- 原文节选　第九条　县级以上人民代表大会常务委员会应当建立健全预算联网监督体系，在与本级人民政府财政部门实现预算联网的基础上，逐步实现与收入征管、社保、国资和审计等部门有关信息系统的网络联通，并建立问题反馈处理机制，提升预算审查监督的科技化水平。 -/
def norm_6fa6cdae210a_9 : Norm := ⟨"县级以上人民代表大会常务委员会", "建立健全预算联网监督体系，在与本级人民政府财政部门实现预算联网的基础上，逐步实现与收入征管、社保、国资和审计等部门有关信息系统的网络联通，并建立问题反馈处理机制，提升预算审查监督的科技化水平", .require⟩
theorem cases_6fa6cdae210a_9 : Cases norm_6fa6cdae210a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当向本级人民代表大会报告本年度预算草案和上一年度预算执行情况。 -/
def norm_6fa6cdae210a_16 : Norm := ⟨"县级以上人民政府", "向本级人民代表大会报告本年度预算草案和上一年度预算执行情况", .require⟩
theorem cases_6fa6cdae210a_16 : Cases norm_6fa6cdae210a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民代表大会常务委员会应当在每年六月至九月期间，听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告。 -/
def norm_6fa6cdae210a_22 : Norm := ⟨"县级以上人民代表大会常务委员会", "在每年六月至九月期间，听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告", .require⟩
theorem cases_6fa6cdae210a_22 : Cases norm_6fa6cdae210a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府财政部门应当按照规定时限，向本级人民代表大会财政经济委员会、常务委员会预算工作机构提交本年度上一阶段预算执行情况的报告和相关资料。 -/
def norm_6fa6cdae210a_23 : Norm := ⟨"县级以上人民政府财政部门", "按照规定时限，向本级人民代表大会财政经济委员会、常务委员会预算工作机构提交本年度上一阶段预算执行情况的报告和相关资料", .require⟩
theorem cases_6fa6cdae210a_23 : Cases norm_6fa6cdae210a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民代表大会财政经济委员会和常务委员会预算工作机构应当利用人大预算联网监督系统加强对预算执行的监督，实现对支出预算和政策落实、部门预算执行、转移支付下达、重点项目预算执行及绩效情况、政府债务等方面的实时监督。 -/
def norm_6fa6cdae210a_26 : Norm := ⟨"县级以上人民代表大会财政经济委员会和常务委员会预算工作机构", "利用人大预算联网监督系统加强对预算执行的监督，实现对支出预算和政策落实、部门预算执行、转移支付下达、重点项目预算执行及绩效情况、政府债务等方面的实时监督", .require⟩
theorem cases_6fa6cdae210a_26 : Cases norm_6fa6cdae210a_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民代表大会常务委员会应当在每年六月至九月期间，审查和批准本级人民政府上一年度决算草案和决算报告，同时听取和审议上一年度预算执行和其他财政收支的审计工作报告。 -/
def norm_6fa6cdae210a_33 : Norm := ⟨"县级以上人民代表大会常务委员会", "在每年六月至九月期间，审查和批准本级人民政府上一年度决算草案和决算报告，同时听取和审议上一年度预算执行和其他财政收支的审计工作报告", .require⟩
theorem cases_6fa6cdae210a_33 : Cases norm_6fa6cdae210a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当建设全方位、全过程、全覆盖的预算绩效管理体系，推进预算和绩效管理一体化。 -/
def norm_6fa6cdae210a_39 : Norm := ⟨"县级以上人民政府", "建设全方位、全过程、全覆盖的预算绩效管理体系，推进预算和绩效管理一体化", .require⟩
theorem cases_6fa6cdae210a_39 : Cases norm_6fa6cdae210a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民代表大会及其常务委员会应当建立健全预算绩效管理监督机制。 -/
def norm_6fa6cdae210a_40 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "建立健全预算绩效管理监督机制", .require⟩
theorem cases_6fa6cdae210a_40 : Cases norm_6fa6cdae210a_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当及时将经本级人民代表大会及其常务委员会批准的预算、决算、预算调整方案及其决议、决定及下一级人民政府报送备案的预算、决算汇总，报送上一级人民政府备案。 -/
def norm_6fa6cdae210a_51 : Norm := ⟨"县级以上人民政府", "及时将经本级人民代表大会及其常务委员会批准的预算、决算、预算调整方案及其决议、决定及下一级人民政府报送备案的预算、决算汇总，报送上一级人民政府备案", .require⟩
theorem cases_6fa6cdae210a_51 : Cases norm_6fa6cdae210a_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府财政部门应当按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性，报送本级人民代表大会常务委员会备案。 -/
def norm_6fa6cdae210a_53 : Norm := ⟨"县级以上人民政府财政部门", "按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性，报送本级人民代表大会常务委员会备案", .require⟩
theorem cases_6fa6cdae210a_53 : Cases norm_6fa6cdae210a_53 .aligned .opposed := obligation _ _

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
-/
/- 原文节选　第二十一条　设区的市市场监督管理部门应当根据本地实际情况，制定本地区允许食品小作坊生产加工的食品目录及具体要求，报本级人民政府批准公布，并报省市场监督管理部门备案。 -/
def norm_24bcf4fbd2f5_21 : Norm := ⟨"设区的市市场监督管理部门", "根据本地实际情况，制定本地区允许食品小作坊生产加工的食品目录及具体要求，报本级人民政府批准公布，并报省市场监督管理部门备案", .require⟩
theorem cases_24bcf4fbd2f5_21 : Cases norm_24bcf4fbd2f5_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　小餐饮经营者应当按照许可范围依法经营，并在就餐场所醒目位置公示小餐饮经营许可证、营业执照、从业人员健康证明和食品添加剂使用情况等食品安全相关信息。 -/
def norm_24bcf4fbd2f5_31 : Norm := ⟨"小餐饮经营者", "按照许可范围依法经营，并在就餐场所醒目位置公示小餐饮经营许可证、营业执照、从业人员健康证明和食品添加剂使用情况等食品安全相关信息", .require⟩
theorem cases_24bcf4fbd2f5_31 : Cases norm_24bcf4fbd2f5_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上市场监督管理部门应当加强对执法人员法律、法规、食品安全标准和专业知识等方面的培训，对食品小作坊、小餐饮和食品摊贩从业人员进行免费培训，发放宣传食品安全方面的法律、法规和食品安全相关知识图册、宣传单等。 -/
def norm_24bcf4fbd2f5_41 : Norm := ⟨"县级以上市场监督管理部门", "加强对执法人员法律、法规、食品安全标准和专业知识等方面的培训，对食品小作坊、小餐饮和食品摊贩从业人员进行免费培训，发放宣传食品安全方面的法律、法规和食品安全相关知识图册、宣传单等", .require⟩
theorem cases_24bcf4fbd2f5_41 : Cases norm_24bcf4fbd2f5_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立食品安全举报奖励制度，对举报有功人员给予奖励。 -/
def norm_24bcf4fbd2f5_42 : Norm := ⟨"县级以上人民政府", "建立食品安全举报奖励制度，对举报有功人员给予奖励", .require⟩
theorem cases_24bcf4fbd2f5_42 : Cases norm_24bcf4fbd2f5_42 .aligned .opposed := obligation _ _

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
-/
/- 原文节选　第五条　县级以上卫生健康主管部门应当会同盐业、市场监督管理、教育等部门，加强食盐加碘消除碘缺乏危害相关知识宣传，普及安全卫生用盐知识，指导公众科学用盐，提高孕妇、儿童和碘缺乏地区公众的科学补碘意识。 -/
def norm_3dbf31db2e1d_5 : Norm := ⟨"县级以上卫生健康主管部门", "会同盐业、市场监督管理、教育等部门，加强食盐加碘消除碘缺乏危害相关知识宣传，普及安全卫生用盐知识，指导公众科学用盐，提高孕妇、儿童和碘缺乏地区公众的科学补碘意识", .require⟩
theorem cases_3dbf31db2e1d_5 : Cases norm_3dbf31db2e1d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　食盐定点生产企业应当按照法律、法规、规章和食盐相关标准生产食盐，对食盐的质量安全负责。 -/
def norm_3dbf31db2e1d_8 : Norm := ⟨"食盐定点生产企业", "按照法律、法规、规章和食盐相关标准生产食盐，对食盐的质量安全负责", .require⟩
theorem cases_3dbf31db2e1d_8 : Cases norm_3dbf31db2e1d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　食盐定点生产企业应当建立生产销售记录制度，如实记录并保存合法有效凭证。 -/
def norm_3dbf31db2e1d_14 : Norm := ⟨"食盐定点生产企业", "建立生产销售记录制度，如实记录并保存合法有效凭证", .require⟩
theorem cases_3dbf31db2e1d_14 : Cases norm_3dbf31db2e1d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　电子商务平台经营者应当对入网食盐经营者进行实名登记，查验相关定点批发资质，督促其在经营活动主页面显著位置公示食盐定点批发企业相关证书，明确其食盐安全管理责任。 -/
def norm_3dbf31db2e1d_17 : Norm := ⟨"电子商务平台经营者", "对入网食盐经营者进行实名登记，查验相关定点批发资质，督促其在经营活动主页面显著位置公示食盐定点批发企业相关证书，明确其食盐安全管理责任", .require⟩
theorem cases_3dbf31db2e1d_17 : Cases norm_3dbf31db2e1d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当建立健全由政府储备和企业社会责任储备组成的食盐储备体系，确保自然灾害和突发事件发生时的食盐安全供应。 -/
def norm_3dbf31db2e1d_24 : Norm := ⟨"省人民政府", "建立健全由政府储备和企业社会责任储备组成的食盐储备体系，确保自然灾害和突发事件发生时的食盐安全供应", .require⟩
theorem cases_3dbf31db2e1d_24 : Cases norm_3dbf31db2e1d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省盐业主管部门应当指导食盐定点生产企业、批发企业建立健全食盐电子追溯体系，利用信息技术手段，加强食盐安全监管，保证销售的食盐来源可追溯和流向可查询。 -/
def norm_3dbf31db2e1d_30 : Norm := ⟨"省盐业主管部门", "指导食盐定点生产企业、批发企业建立健全食盐电子追溯体系，利用信息技术手段，加强食盐安全监管，保证销售的食盐来源可追溯和流向可查询", .require⟩
theorem cases_3dbf31db2e1d_30 : Cases norm_3dbf31db2e1d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　食盐行业协会应当依照法律、法规和章程，加强行业自律，建立健全行业规范和奖惩机制，维护会员合法权益，推动行业信用建设，引导会员守法、诚信经营。 -/
def norm_3dbf31db2e1d_31 : Norm := ⟨"食盐行业协会", "依照法律、法规和章程，加强行业自律，建立健全行业规范和奖惩机制，维护会员合法权益，推动行业信用建设，引导会员守法、诚信经营", .require⟩
theorem cases_3dbf31db2e1d_31 : Cases norm_3dbf31db2e1d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上盐业主管部门和市场监督管理部门应当建立健全投诉举报处理机制，接受有关食盐安全的咨询、投诉和举报。 -/
def norm_3dbf31db2e1d_32 : Norm := ⟨"县级以上盐业主管部门和市场监督管理部门", "建立健全投诉举报处理机制，接受有关食盐安全的咨询、投诉和举报", .require⟩
theorem cases_3dbf31db2e1d_32 : Cases norm_3dbf31db2e1d_32 .aligned .opposed := obligation _ _

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
-/
/- 原文节选　第十一条　县级以上人民政府应当组织有关部门开展饮用水水源普查和环境状况调查工作，按照水量充足、水质优良、风险可控的原则确定现用、备用和规划饮用水水源。 -/
def norm_0d6822fc71dd_11 : Norm := ⟨"县级以上人民政府", "组织有关部门开展饮用水水源普查和环境状况调查工作，按照水量充足、水质优良、风险可控的原则确定现用、备用和规划饮用水水源", .require⟩
theorem cases_0d6822fc71dd_11 : Cases norm_0d6822fc71dd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府及其有关部门应当合理布局饮用水水源取水口。 -/
def norm_0d6822fc71dd_12 : Norm := ⟨"县级以上人民政府及其有关部门", "合理布局饮用水水源取水口", .require⟩
theorem cases_0d6822fc71dd_12 : Cases norm_0d6822fc71dd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。 -/
def norm_0d6822fc71dd_19 : Norm := ⟨"县级以上人民政府", "在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_0d6822fc71dd_19 : Cases norm_0d6822fc71dd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强备用饮用水水源建设，完善备用饮用水水源供水系统和管网，加强水质监测和污染防治，确保备用饮用水水源安全，并实现应急供水。 -/
def norm_0d6822fc71dd_21 : Norm := ⟨"县级以上人民政府", "加强备用饮用水水源建设，完善备用饮用水水源供水系统和管网，加强水质监测和污染防治，确保备用饮用水水源安全，并实现应急供水", .require⟩
theorem cases_0d6822fc71dd_21 : Cases norm_0d6822fc71dd_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立由生态环境、水利、自然资源、住房城乡建设、卫生健康等主管部门共同参与的饮用水水源保护工作机制，统筹协调本行政区域内饮用水水源保护工作。 -/
def norm_0d6822fc71dd_30 : Norm := ⟨"县级以上人民政府", "建立由生态环境、水利、自然资源、住房城乡建设、卫生健康等主管部门共同参与的饮用水水源保护工作机制，统筹协调本行政区域内饮用水水源保护工作", .require⟩
theorem cases_0d6822fc71dd_30 : Cases norm_0d6822fc71dd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当按照分级负责的原则，组织有关主管部门整合现有饮用水水源监测资源，合理布局监测站网，推进监测工作现代化、信息化。 -/
def norm_0d6822fc71dd_31 : Norm := ⟨"县级以上人民政府", "按照分级负责的原则，组织有关主管部门整合现有饮用水水源监测资源，合理布局监测站网，推进监测工作现代化、信息化", .require⟩
theorem cases_0d6822fc71dd_31 : Cases norm_0d6822fc71dd_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立集中式饮用水水源安全评估制度。 -/
def norm_0d6822fc71dd_32 : Norm := ⟨"县级以上人民政府", "建立集中式饮用水水源安全评估制度", .require⟩
theorem cases_0d6822fc71dd_32 : Cases norm_0d6822fc71dd_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当按照国家有关规定，实施农村饮水安全工程，加强农村饮用水水源选择、水质检测和卫生防护等工作，改善农村饮用水条件。 -/
def norm_0d6822fc71dd_34 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，实施农村饮水安全工程，加强农村饮用水水源选择、水质检测和卫生防护等工作，改善农村饮用水条件", .require⟩
theorem cases_0d6822fc71dd_34 : Cases norm_0d6822fc71dd_34 .aligned .opposed := obligation _ _

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
-/
/- 原文节选　第四条　县级以上人民政府应当将高新技术产业的发展纳入国民经济和社会发展规划，按照集约化、专业化聚集发展的原则，建立健全高新技术产业培育机制，制定扶持高新技术产业发展的政策，协调解决高新技术产业发展的重大问题，优化高新技术产业发展环境，促进高新技术产业发展。 -/
def norm_28b65dc24aef_4 : Norm := ⟨"县级以上人民政府", "将高新技术产业的发展纳入国民经济和社会发展规划，按照集约化、专业化聚集发展的原则，建立健全高新技术产业培育机制，制定扶持高新技术产业发展的政策，协调解决高新技术产业发展的重大问题，优化高新技术产业发展环境，促进高新技术产业发展", .require⟩
theorem cases_28b65dc24aef_4 : Cases norm_28b65dc24aef_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及有关部门应当优化高新技术产业化管理服务，采取政策引导、提高行政效率、落实税收优惠、推动产学研结合、建立科技转化平台、鼓励风险投资、人才培养培训等多种方式，促进企业成为高新技术产业化投资主体，发挥市场机制在高新技术产业发展中的主导作用。 -/
def norm_28b65dc24aef_6 : Norm := ⟨"县级以上人民政府及有关部门", "优化高新技术产业化管理服务，采取政策引导、提高行政效率、落实税收优惠、推动产学研结合、建立科技转化平台、鼓励风险投资、人才培养培训等多种方式，促进企业成为高新技术产业化投资主体，发挥市场机制在高新技术产业发展中的主导作用", .require⟩
theorem cases_28b65dc24aef_6 : Cases norm_28b65dc24aef_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及有关部门应当通过报刊、广播电视、网络等媒体，公开高新技术产业发展的政务信息和服务信息。 -/
def norm_28b65dc24aef_7 : Norm := ⟨"县级以上人民政府及有关部门", "通过报刊、广播电视、网络等媒体，公开高新技术产业发展的政务信息和服务信息", .require⟩
theorem cases_28b65dc24aef_7 : Cases norm_28b65dc24aef_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省财政部门应当会同省发展和改革、科学技术行政主管部门将拥有自主知识产权的高新技术产品纳入政府采购目录，经省人民政府批准公布。 -/
def norm_28b65dc24aef_24 : Norm := ⟨"省财政部门", "会同省发展和改革、科学技术行政主管部门将拥有自主知识产权的高新技术产品纳入政府采购目录，经省人民政府批准公布", .require⟩
theorem cases_28b65dc24aef_24 : Cases norm_28b65dc24aef_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当采取有效措施，支持高新技术产业开发区和高技术产业基地的建设发展。 -/
def norm_28b65dc24aef_29 : Norm := ⟨"县级以上人民政府及其有关部门", "采取有效措施，支持高新技术产业开发区和高技术产业基地的建设发展", .require⟩
theorem cases_28b65dc24aef_29 : Cases norm_28b65dc24aef_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当为创业投资机构进行企业并购、股权转让、证券交易所挂牌交易以及其他方式回收其创业风险投资，提供服务和创造良好的环境。 -/
def norm_28b65dc24aef_45 : Norm := ⟨"县级以上人民政府", "为创业投资机构进行企业并购、股权转让、证券交易所挂牌交易以及其他方式回收其创业风险投资，提供服务和创造良好的环境", .require⟩
theorem cases_28b65dc24aef_45 : Cases norm_28b65dc24aef_45 .aligned .opposed := obligation _ _

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
-/
/- 原文节选　第五条　省人民政府应当加强对黄帝陵保护工作的统筹规划，协调解决黄帝陵保护、管理和文化传承利用工作中的重大问题。 -/
def norm_8a1329c7f4f4_5 : Norm := ⟨"省人民政府", "加强对黄帝陵保护工作的统筹规划，协调解决黄帝陵保护、管理和文化传承利用工作中的重大问题", .require⟩
theorem cases_8a1329c7f4f4_5 : Cases norm_8a1329c7f4f4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省黄帝陵文化园区管理委员会应当对黄帝陵古柏群制定保护和养护管理制度，加强科学监测，做好安全防护，落实日常养护。 -/
def norm_8a1329c7f4f4_14 : Norm := ⟨"省黄帝陵文化园区管理委员会", "对黄帝陵古柏群制定保护和养护管理制度，加强科学监测，做好安全防护，落实日常养护", .require⟩
theorem cases_8a1329c7f4f4_14 : Cases norm_8a1329c7f4f4_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省黄帝陵文化园区管理委员会应当将黄帝陵文化保护传承标志、标识和艺术表现方法等，以申请专利、注册商标、登记版权等方式加以保护。 -/
def norm_8a1329c7f4f4_23 : Norm := ⟨"省黄帝陵文化园区管理委员会", "将黄帝陵文化保护传承标志、标识和艺术表现方法等，以申请专利、注册商标、登记版权等方式加以保护", .require⟩
theorem cases_8a1329c7f4f4_23 : Cases norm_8a1329c7f4f4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省黄帝陵文化园区管理委员会应当加强黄帝陵文化保护传承展示的数字化、场景化建设，搭建黄帝陵文化产业发展平台，培育黄帝陵文化旅游品牌，促进黄帝陵文化与产业融合发展。 -/
def norm_8a1329c7f4f4_24 : Norm := ⟨"省黄帝陵文化园区管理委员会", "加强黄帝陵文化保护传承展示的数字化、场景化建设，搭建黄帝陵文化产业发展平台，培育黄帝陵文化旅游品牌，促进黄帝陵文化与产业融合发展", .require⟩
theorem cases_8a1329c7f4f4_24 : Cases norm_8a1329c7f4f4_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
