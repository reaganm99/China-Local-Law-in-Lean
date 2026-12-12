import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
-/
/- 原文节选　第十二条　有关部门和单位应当按照全国公共信用信息基础目录和公共信用信息补充目录以及相关标准规范要求记录、存储公共信用信息，及时、准确、完整地向公共信用信息工作机构提供公共信用信息，并实时更新。 -/
def norm_3605e77d032a_12 : Norm := ⟨"有关部门和单位", "按照全国公共信用信息基础目录和公共信用信息补充目录以及相关标准规范要求记录、存储公共信用信息，及时、准确、完整地向公共信用信息工作机构提供公共信用信息，并实时更新", .require⟩
theorem cases_3605e77d032a_12 : Cases norm_3605e77d032a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　社会信用主管部门应当会同有关部门和单位加强信用信息共享平台建设，完善信用信息共享平台数据、技术、应用等安全管理保障措施，突出信用信息共享平台在城市管理、民生服务等领域的服务功能。 -/
def norm_3605e77d032a_15 : Norm := ⟨"社会信用主管部门", "会同有关部门和单位加强信用信息共享平台建设，完善信用信息共享平台数据、技术、应用等安全管理保障措施，突出信用信息共享平台在城市管理、民生服务等领域的服务功能", .require⟩
theorem cases_3605e77d032a_15 : Cases norm_3605e77d032a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共信用信息工作机构应当将信用信息共享平台与一体化政务服务平台、企业信用信息公示系统和金融信用信息基础数据库等相关信息系统互联互通，将信用主体的公共信用信息与有关部门和单位业务系统按需共享，在信用监管等过程中予以应用，支撑形成数据同步、措施统一、标准一致的信用监管协同机制。 -/
def norm_3605e77d032a_16 : Norm := ⟨"公共信用信息工作机构", "将信用信息共享平台与一体化政务服务平台、企业信用信息公示系统和金融信用信息基础数据库等相关信息系统互联互通，将信用主体的公共信用信息与有关部门和单位业务系统按需共享，在信用监管等过程中予以应用，支撑形成数据同步、措施统一、标准一致的信用监管协同机制", .require⟩
theorem cases_3605e77d032a_16 : Cases norm_3605e77d032a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　社会信用主管部门应当会同有关部门和单位建立以信用为基础，贯穿信用主体全生命周期，衔接事前、事中、事后全监管环节的新型监管机制，提升监管能力和水平。 -/
def norm_3605e77d032a_18 : Norm := ⟨"社会信用主管部门", "会同有关部门和单位建立以信用为基础，贯穿信用主体全生命周期，衔接事前、事中、事后全监管环节的新型监管机制，提升监管能力和水平", .require⟩
theorem cases_3605e77d032a_18 : Cases norm_3605e77d032a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关部门和单位应当按照国家有关规定推行信用承诺制度，将信用主体信用承诺及其履行情况纳入信用记录。 -/
def norm_3605e77d032a_19 : Norm := ⟨"有关部门和单位", "按照国家有关规定推行信用承诺制度，将信用主体信用承诺及其履行情况纳入信用记录", .require⟩
theorem cases_3605e77d032a_19 : Cases norm_3605e77d032a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　有关部门和单位应当对照公共信用信息目录，对信用主体失信行为进行认定。 -/
def norm_3605e77d032a_23 : Norm := ⟨"有关部门和单位", "对照公共信用信息目录，对信用主体失信行为进行认定", .require⟩
theorem cases_3605e77d032a_23 : Cases norm_3605e77d032a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省社会信用主管部门应当会同有关部门和单位实行严重失信主体名单制度。 -/
def norm_3605e77d032a_27 : Norm := ⟨"省社会信用主管部门", "会同有关部门和单位实行严重失信主体名单制度", .require⟩
theorem cases_3605e77d032a_27 : Cases norm_3605e77d032a_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　社会信用主管部门应当会同有关部门和单位建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，严格保护信用主体合法权益。 -/
def norm_3605e77d032a_34 : Norm := ⟨"社会信用主管部门", "会同有关部门和单位建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，严格保护信用主体合法权益", .require⟩
theorem cases_3605e77d032a_34 : Cases norm_3605e77d032a_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　信用服务机构应当建立合规运营体系，建立健全包括信息安全、商业秘密和个人隐私保护在内的规范体系，依法独立开展业务。 -/
def norm_3605e77d032a_43 : Norm := ⟨"信用服务机构", "建立合规运营体系，建立健全包括信息安全、商业秘密和个人隐私保护在内的规范体系，依法独立开展业务", .require⟩
theorem cases_3605e77d032a_43 : Cases norm_3605e77d032a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　信用服务行业组织应当加强行业自律管理，制定行业标准、规范，编制行业发展报告，开展宣传培训，提出政策建议，发布行业信息。 -/
def norm_3605e77d032a_44 : Norm := ⟨"信用服务行业组织", "加强行业自律管理，制定行业标准、规范，编制行业发展报告，开展宣传培训，提出政策建议，发布行业信息", .require⟩
theorem cases_3605e77d032a_44 : Cases norm_3605e77d032a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级国家机关和有关单位应当推进政务诚信、商务诚信、社会诚信和司法公信等社会信用体系建设，倡导社会主义核心价值观，提高全社会诚信意识和信用水平。 -/
def norm_3605e77d032a_45 : Norm := ⟨"各级国家机关和有关单位", "推进政务诚信、商务诚信、社会诚信和司法公信等社会信用体系建设，倡导社会主义核心价值观，提高全社会诚信意识和信用水平", .require⟩
theorem cases_3605e77d032a_45 : Cases norm_3605e77d032a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法机关应当加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，维护社会公平正义。 -/
def norm_3605e77d032a_47 : Norm := ⟨"司法机关", "加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，维护社会公平正义", .require⟩
theorem cases_3605e77d032a_47 : Cases norm_3605e77d032a_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各类学校应当对学生开展诚信教育，将诚实守信作为学生素质教育的重要内容。 -/
def norm_3605e77d032a_50 : Norm := ⟨"各类学校", "对学生开展诚信教育，将诚实守信作为学生素质教育的重要内容", .require⟩
theorem cases_3605e77d032a_50 : Cases norm_3605e77d032a_50 .aligned .opposed := obligation _ _

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
-/
/- 原文节选　第九条　教育行政部门应当将禁毒知识纳入教育、教学内容，组织、指导学校开展禁毒宣传教育活动。 -/
def norm_cb6b65fc9be5_9 : Norm := ⟨"教育行政部门", "将禁毒知识纳入教育、教学内容，组织、指导学校开展禁毒宣传教育活动", .require⟩
theorem cases_cb6b65fc9be5_9 : Cases norm_cb6b65fc9be5_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何组织和个人不得使用网络制作、发布、传播含有种毒、吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等信息。 -/
def norm_cb6b65fc9be5_21 : Norm := ⟨"任何组织和个人", "使用网络制作、发布、传播含有种毒、吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等信息", .forbid⟩
theorem cases_cb6b65fc9be5_21 : Cases norm_cb6b65fc9be5_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　卫生健康部门应当会同公安机关、司法行政部门根据戒毒治疗资源情况、吸毒人员分布状况和戒毒需求，合理设置戒毒医疗机构。 -/
def norm_cb6b65fc9be5_24 : Norm := ⟨"卫生健康部门", "会同公安机关、司法行政部门根据戒毒治疗资源情况、吸毒人员分布状况和戒毒需求，合理设置戒毒医疗机构", .require⟩
theorem cases_cb6b65fc9be5_24 : Cases norm_cb6b65fc9be5_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当对吸毒人员进行登记，依法实行动态管控。 -/
def norm_cb6b65fc9be5_31 : Norm := ⟨"公安机关", "对吸毒人员进行登记，依法实行动态管控", .require⟩
theorem cases_cb6b65fc9be5_31 : Cases norm_cb6b65fc9be5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省公安机关应当推进毒情监测预警体系和禁毒信息化建设，建立禁毒综合信息平台，依托互联网、大数据、人工智能、区块链等技术为禁毒工作提供服务和支撑，开展毒品监测和禁毒信息的收集、分析、使用、交流工作。 -/
def norm_cb6b65fc9be5_36 : Norm := ⟨"省公安机关", "推进毒情监测预警体系和禁毒信息化建设，建立禁毒综合信息平台，依托互联网、大数据、人工智能、区块链等技术为禁毒工作提供服务和支撑，开展毒品监测和禁毒信息的收集、分析、使用、交流工作", .require⟩
theorem cases_cb6b65fc9be5_36 : Cases norm_cb6b65fc9be5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　公安机关应当建立健全毒品违法犯罪常态化查处机制，并会同有关部门建立健全禁毒执法协作机制，提升执法效能。 -/
def norm_cb6b65fc9be5_38 : Norm := ⟨"公安机关", "建立健全毒品违法犯罪常态化查处机制，并会同有关部门建立健全禁毒执法协作机制，提升执法效能", .require⟩
theorem cases_cb6b65fc9be5_38 : Cases norm_cb6b65fc9be5_38 .aligned .opposed := obligation _ _

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
-/
/- 原文节选　第二十三条　基层组织应当立足自身特点，动员和组织科学技术工作者开展学术交流，普及科学技术，推广实用技术，助力创新驱动，发挥在社会治理中的作用。 -/
def norm_a273af02f0cb_23 : Norm := ⟨"基层组织", "立足自身特点，动员和组织科学技术工作者开展学术交流，普及科学技术，推广实用技术，助力创新驱动，发挥在社会治理中的作用", .require⟩
theorem cases_a273af02f0cb_23 : Cases norm_a273af02f0cb_23 .aligned .opposed := obligation _ _

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
-/
/- 原文节选　第十一条　心理咨询机构应当依法登记，按照法律、法规、规章规定和执业规范要求提供心理咨询服务。 -/
def norm_d502d5820df7_11 : Norm := ⟨"心理咨询机构", "依法登记，按照法律、法规、规章规定和执业规范要求提供心理咨询服务", .require⟩
theorem cases_d502d5820df7_11 : Cases norm_d502d5820df7_11 .aligned .opposed := obligation _ _

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
-/
/- 原文节选　第七条　住房城乡建设主管部门应当协调工业和信息化、市场监督管理等有关部门，加强对应用在绿色建筑上的材料和设备的生产、销售、使用等环节的监督管理。 -/
def norm_bed2fa4b6c06_7 : Norm := ⟨"住房城乡建设主管部门", "协调工业和信息化、市场监督管理等有关部门，加强对应用在绿色建筑上的材料和设备的生产、销售、使用等环节的监督管理", .require⟩
theorem cases_bed2fa4b6c06_7 : Cases norm_bed2fa4b6c06_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房城乡建设主管部门应当根据国民经济和社会发展规划，结合城镇建设和经济发展的实际需要，组织编制绿色建筑发展规划，报本级人民政府批准后实施。 -/
def norm_bed2fa4b6c06_8 : Norm := ⟨"住房城乡建设主管部门", "根据国民经济和社会发展规划，结合城镇建设和经济发展的实际需要，组织编制绿色建筑发展规划，报本级人民政府批准后实施", .require⟩
theorem cases_bed2fa4b6c06_8 : Cases norm_bed2fa4b6c06_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城乡规划主管部门应当在土地出让的规划条件中明确绿色建筑要求。 -/
def norm_bed2fa4b6c06_11 : Norm := ⟨"城乡规划主管部门", "在土地出让的规划条件中明确绿色建筑要求", .require⟩
theorem cases_bed2fa4b6c06_11 : Cases norm_bed2fa4b6c06_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当按照规定在施工现场显著位置公示绿色建筑节能、节水、节地、节材和环境保护等信息。 -/
def norm_bed2fa4b6c06_12 : Norm := ⟨"建设单位", "按照规定在施工现场显著位置公示绿色建筑节能、节水、节地、节材和环境保护等信息", .require⟩
theorem cases_bed2fa4b6c06_12 : Cases norm_bed2fa4b6c06_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　设计单位应当按照绿色建筑标准进行设计，提供绿色建筑专篇。 -/
def norm_bed2fa4b6c06_13 : Norm := ⟨"设计单位", "按照绿色建筑标准进行设计，提供绿色建筑专篇", .require⟩
theorem cases_bed2fa4b6c06_13 : Cases norm_bed2fa4b6c06_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　监理单位应当编制绿色建筑专项监理方案，对施工单位是否按照施工图设计文件和绿色建筑标准进行施工实施监理。 -/
def norm_bed2fa4b6c06_16 : Norm := ⟨"监理单位", "编制绿色建筑专项监理方案，对施工单位是否按照施工图设计文件和绿色建筑标准进行施工实施监理", .require⟩
theorem cases_bed2fa4b6c06_16 : Cases norm_bed2fa4b6c06_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当委托符合资质条件的工程质量检测机构对进入施工现场的节能材料、设备等进行见证取样检测、建筑外墙节能构造现场实体检验、建筑外窗气密性现场实体检测、建筑设备工程系统节能性检测等。 -/
def norm_bed2fa4b6c06_17 : Norm := ⟨"建设单位", "委托符合资质条件的工程质量检测机构对进入施工现场的节能材料、设备等进行见证取样检测、建筑外墙节能构造现场实体检验、建筑外窗气密性现场实体检测、建筑设备工程系统节能性检测等", .require⟩
theorem cases_bed2fa4b6c06_17 : Cases norm_bed2fa4b6c06_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　住房城乡建设主管部门应当会同有关部门对本行政区域内民用建筑能耗情况进行调查统计和评价分析，建立国家机关办公建筑和大型公共建筑能耗监测平台。 -/
def norm_bed2fa4b6c06_21 : Norm := ⟨"住房城乡建设主管部门", "会同有关部门对本行政区域内民用建筑能耗情况进行调查统计和评价分析，建立国家机关办公建筑和大型公共建筑能耗监测平台", .require⟩
theorem cases_bed2fa4b6c06_21 : Cases norm_bed2fa4b6c06_21 .aligned .opposed := obligation _ _

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
-/
/- 原文节选　第十三条　企业应当按照国家有关规定实施培训上岗制度，根据实际需求建立员工培训体系。 -/
def norm_b0b24fbeb586_13 : Norm := ⟨"企业", "按照国家有关规定实施培训上岗制度，根据实际需求建立员工培训体系", .require⟩
theorem cases_b0b24fbeb586_13 : Cases norm_b0b24fbeb586_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省教育行政部门应当建立健全文化素质与职业技能相结合的职业教育考试招生制度，优化职业教育考试评价方式，完善专升本考试办法和培养方式，利用统一招生平台汇总发布实施职业教育的学校及其专业设置、招生情况等信息，提供查询、报考等服务。 -/
def norm_b0b24fbeb586_20 : Norm := ⟨"省教育行政部门", "建立健全文化素质与职业技能相结合的职业教育考试招生制度，优化职业教育考试评价方式，完善专升本考试办法和培养方式，利用统一招生平台汇总发布实施职业教育的学校及其专业设置、招生情况等信息，提供查询、报考等服务", .require⟩
theorem cases_b0b24fbeb586_20 : Cases norm_b0b24fbeb586_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　职业学校应当构建德智体美劳学生全面培养体系，完善全员全过程全方位育人机制，促进学生全面发展，并按照国家有关规定配齐相应教师队伍。 -/
def norm_b0b24fbeb586_21 : Norm := ⟨"职业学校", "构建德智体美劳学生全面培养体系，完善全员全过程全方位育人机制，促进学生全面发展，并按照国家有关规定配齐相应教师队伍", .require⟩
theorem cases_b0b24fbeb586_21 : Cases norm_b0b24fbeb586_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　职业学校应当加强智慧校园建设，推动建设一体化智能化教学、管理与服务平台，丰富教育教学、实习实训、管理服务等应用场景，利用大数据、人工智能等技术，改造课程体系，开发精品在线开放课程、数字化教材、虚拟仿真实训基地等，全面提升师生数字素养、教育评价和管理质效。 -/
def norm_b0b24fbeb586_22 : Norm := ⟨"职业学校", "加强智慧校园建设，推动建设一体化智能化教学、管理与服务平台，丰富教育教学、实习实训、管理服务等应用场景，利用大数据、人工智能等技术，改造课程体系，开发精品在线开放课程、数字化教材、虚拟仿真实训基地等，全面提升师生数字素养、教育评价和管理质效", .require⟩
theorem cases_b0b24fbeb586_22 : Cases norm_b0b24fbeb586_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　职业学校应当完善创新创业引导培育体系，将创新创业教育融入人才培养全过程，鼓励学生开展创新创业活动，在课程研发、学分认定、师资保障、场地建设、知识产权保护、资金支持、奖励措施等方面给予支持，促进学生高质量就业。 -/
def norm_b0b24fbeb586_23 : Norm := ⟨"职业学校", "完善创新创业引导培育体系，将创新创业教育融入人才培养全过程，鼓励学生开展创新创业活动，在课程研发、学分认定、师资保障、场地建设、知识产权保护、资金支持、奖励措施等方面给予支持，促进学生高质量就业", .require⟩
theorem cases_b0b24fbeb586_23 : Cases norm_b0b24fbeb586_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省教育行政部门应当完善职业教育教师培养培训体系，将师德师风和教育家精神融入教师培养培训全过程，支持具备条件的高等学校开展职业学校教师专业学位研究生培养，鼓励高水平大学与高等职业学校、企业共同开展职业教育教师培养培训。 -/
def norm_b0b24fbeb586_28 : Norm := ⟨"省教育行政部门", "完善职业教育教师培养培训体系，将师德师风和教育家精神融入教师培养培训全过程，支持具备条件的高等学校开展职业学校教师专业学位研究生培养，鼓励高水平大学与高等职业学校、企业共同开展职业教育教师培养培训", .require⟩
theorem cases_b0b24fbeb586_28 : Cases norm_b0b24fbeb586_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　职业学校应当建立与行业企业联合培养具备理论教学和实践教学能力的“双师型”教师制度，在“双师型”教师职称推荐申报、教育培训、评先评优等方面给予倾斜支持，逐步提高“双师型”教师占专业课教师的比例。 -/
def norm_b0b24fbeb586_29 : Norm := ⟨"职业学校", "建立与行业企业联合培养具备理论教学和实践教学能力的“双师型”教师制度，在“双师型”教师职称推荐申报、教育培训、评先评优等方面给予倾斜支持，逐步提高“双师型”教师占专业课教师的比例", .require⟩
theorem cases_b0b24fbeb586_29 : Cases norm_b0b24fbeb586_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省教育行政部门应当建立健全不同学段、不同类型学校教学资源共建共享机制，推动职普融通教学资源开发建设。 -/
def norm_b0b24fbeb586_37 : Norm := ⟨"省教育行政部门", "建立健全不同学段、不同类型学校教学资源共建共享机制，推动职普融通教学资源开发建设", .require⟩
theorem cases_b0b24fbeb586_37 : Cases norm_b0b24fbeb586_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　人力资源社会保障行政部门应当会同有关部门建立健全人才供需信息对接机制，定期编制发布产业结构动态调整报告、行业人才就业状况和需求预测报告。 -/
def norm_b0b24fbeb586_40 : Norm := ⟨"人力资源社会保障行政部门", "会同有关部门建立健全人才供需信息对接机制，定期编制发布产业结构动态调整报告、行业人才就业状况和需求预测报告", .require⟩
theorem cases_b0b24fbeb586_40 : Cases norm_b0b24fbeb586_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　企业应当按照国家规定的标准提取和使用职工教育经费。 -/
def norm_b0b24fbeb586_51 : Norm := ⟨"企业", "按照国家规定的标准提取和使用职工教育经费", .require⟩
theorem cases_b0b24fbeb586_51 : Cases norm_b0b24fbeb586_51 .aligned .opposed := obligation _ _

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
-/
/- 原文节选　第五条　县级以上人民政府应当加强对职工劳动权益保障工作的领导。 -/
def norm_8c9a21e0286c_5 : Norm := ⟨"县级以上人民政府", "加强对职工劳动权益保障工作的领导", .require⟩
theorem cases_8c9a21e0286c_5 : Cases norm_8c9a21e0286c_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　用人单位应当依法保障职工劳动权益。 -/
def norm_8c9a21e0286c_8 : Norm := ⟨"用人单位", "依法保障职工劳动权益", .require⟩
theorem cases_8c9a21e0286c_8 : Cases norm_8c9a21e0286c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用人单位不得克扣或者拖欠职工工资。 -/
def norm_8c9a21e0286c_13 : Norm := ⟨"用人单位", "克扣或者拖欠职工工资", .forbid⟩
theorem cases_8c9a21e0286c_13 : Cases norm_8c9a21e0286c_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　用人单位应当依法遵守工时制度。 -/
def norm_8c9a21e0286c_14 : Norm := ⟨"用人单位", "依法遵守工时制度", .require⟩
theorem cases_8c9a21e0286c_14 : Cases norm_8c9a21e0286c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当保证职工享有国家规定的节假日和周休息日，年休假、探亲假、婚丧假、计划生育假等带薪假期，以及劳动合同、集体合同约定的其他假期。 -/
def norm_8c9a21e0286c_15 : Norm := ⟨"用人单位", "保证职工享有国家规定的节假日和周休息日，年休假、探亲假、婚丧假、计划生育假等带薪假期，以及劳动合同、集体合同约定的其他假期", .require⟩
theorem cases_8c9a21e0286c_15 : Cases norm_8c9a21e0286c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用人单位应当建立健全劳动安全卫生制度，为职工提供符合国家规定的安全生产设施、劳动卫生条件和必要的劳动防护用品。 -/
def norm_8c9a21e0286c_16 : Norm := ⟨"用人单位", "建立健全劳动安全卫生制度，为职工提供符合国家规定的安全生产设施、劳动卫生条件和必要的劳动防护用品", .require⟩
theorem cases_8c9a21e0286c_16 : Cases norm_8c9a21e0286c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　劳务派遣单位应当与用工单位建立经常性联系，监督劳务派遣合同履行情况，维护被派遣职工的合法权益。 -/
def norm_8c9a21e0286c_28 : Norm := ⟨"劳务派遣单位", "与用工单位建立经常性联系，监督劳务派遣合同履行情况，维护被派遣职工的合法权益", .require⟩
theorem cases_8c9a21e0286c_28 : Cases norm_8c9a21e0286c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人力资源社会保障行政部门应当建立劳动合同、集体合同信息查询系统，供职工查询，监督劳动合同、集体合同的订立和履行。 -/
def norm_8c9a21e0286c_34 : Norm := ⟨"市人力资源社会保障行政部门", "建立劳动合同、集体合同信息查询系统，供职工查询，监督劳动合同、集体合同的订立和履行", .require⟩
theorem cases_8c9a21e0286c_34 : Cases norm_8c9a21e0286c_34 .aligned .opposed := obligation _ _

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
-/
/- 原文节选　第八条　水行政主管部门应当会同发展改革、住房城乡建设等部门，根据本行政区域经济社会发展实际需要、水资源状况和水资源综合规划，编制本行政区域节约用水规划，报本级人民政府批准后执行。 -/
def norm_cb89febb3c18_8 : Norm := ⟨"水行政主管部门", "会同发展改革、住房城乡建设等部门，根据本行政区域经济社会发展实际需要、水资源状况和水资源综合规划，编制本行政区域节约用水规划，报本级人民政府批准后执行", .require⟩
theorem cases_cb89febb3c18_8 : Cases norm_cb89febb3c18_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省水行政主管部门应当会同省住房城乡建设主管部门和有关行业主管部门，依据节约用水规划和经济社会发展实际需要，拟订本省行业用水定额标准，经省标准化行政主管部门审核同意,报省人民政府批准。 -/
def norm_cb89febb3c18_9 : Norm := ⟨"省水行政主管部门", "会同省住房城乡建设主管部门和有关行业主管部门，依据节约用水规划和经济社会发展实际需要，拟订本省行业用水定额标准，经省标准化行政主管部门审核同意,报省人民政府批准", .require⟩
theorem cases_cb89febb3c18_9 : Cases norm_cb89febb3c18_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　节约用水主管部门应当在计划用水单位中确定本行政区域计划用水的重点监控单位并制作名录。 -/
def norm_cb89febb3c18_11 : Norm := ⟨"节约用水主管部门", "在计划用水单位中确定本行政区域计划用水的重点监控单位并制作名录", .require⟩
theorem cases_cb89febb3c18_11 : Cases norm_cb89febb3c18_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　计划用水单位和公共供水企业应当按照有关规定向节约用水主管部门报送供、用水资料。 -/
def norm_cb89febb3c18_12 : Norm := ⟨"计划用水单位和公共供水企业", "按照有关规定向节约用水主管部门报送供、用水资料", .require⟩
theorem cases_cb89febb3c18_12 : Cases norm_cb89febb3c18_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工业企业应当建立节约用水管理制度，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用和废水处理回用等措施，降低用水消耗，提高重复利用率。 -/
def norm_cb89febb3c18_18 : Norm := ⟨"工业企业", "建立节约用水管理制度，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用和废水处理回用等措施，降低用水消耗，提高重复利用率", .require⟩
theorem cases_cb89febb3c18_18 : Cases norm_cb89febb3c18_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共供水企业应当采用先进制水技术，加强制水环节管理，减少制水水量损耗。 -/
def norm_cb89febb3c18_21 : Norm := ⟨"公共供水企业", "采用先进制水技术，加强制水环节管理，减少制水水量损耗", .require⟩
theorem cases_cb89febb3c18_21 : Cases norm_cb89febb3c18_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　节约用水主管部门应当建立用水信息公开制度，依法公开节约用水规划、计划用水重点监控单位名录、累进加价和阶梯水价标准以及监督管理情况等信息。 -/
def norm_cb89febb3c18_32 : Norm := ⟨"节约用水主管部门", "建立用水信息公开制度，依法公开节约用水规划、计划用水重点监控单位名录、累进加价和阶梯水价标准以及监督管理情况等信息", .require⟩
theorem cases_cb89febb3c18_32 : Cases norm_cb89febb3c18_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　节约用水主管部门应当会同有关部门，按照职责分工，对供、用水单位节约用水情况进行监督检查。 -/
def norm_cb89febb3c18_34 : Norm := ⟨"节约用水主管部门", "会同有关部门，按照职责分工，对供、用水单位节约用水情况进行监督检查", .require⟩
theorem cases_cb89febb3c18_34 : Cases norm_cb89febb3c18_34 .aligned .opposed := obligation _ _

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
-/
/- 原文节选　第十五条　用能单位应当建立节能工作责任制，制定能源消耗定额，实行能源成本核算制度、控制管理制度和奖罚制度。 -/
def norm_4aae65160395_15 : Norm := ⟨"用能单位", "建立节能工作责任制，制定能源消耗定额，实行能源成本核算制度、控制管理制度和奖罚制度", .require⟩
theorem cases_4aae65160395_15 : Cases norm_4aae65160395_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用能单位应当依照国家规定配备相应的计量器具和必要的检测设备，严格能源计量管理，建立能源消耗原始记录、统计台账和经济核算制度，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析。 -/
def norm_4aae65160395_16 : Norm := ⟨"用能单位", "依照国家规定配备相应的计量器具和必要的检测设备，严格能源计量管理，建立能源消耗原始记录、统计台账和经济核算制度，定期对主要用能设备以及本单位的能源利用状况进行技术和经济分析", .require⟩
theorem cases_4aae65160395_16 : Cases norm_4aae65160395_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　重点用能单位应当在每年1月底前向县级以上人民政府管理节能工作部门报送上年度能源利用状况报告。 -/
def norm_4aae65160395_19 : Norm := ⟨"重点用能单位", "在每年1月底前向县级以上人民政府管理节能工作部门报送上年度能源利用状况报告", .require⟩
theorem cases_4aae65160395_19 : Cases norm_4aae65160395_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　能源生产经营单位应当在能源生产、经营、运输、储存过程中降低能源消耗，防止和减少损失和浪费，提高能源开采、加工转换效率及输送效率，节约非生产用能。 -/
def norm_4aae65160395_20 : Norm := ⟨"能源生产经营单位", "在能源生产、经营、运输、储存过程中降低能源消耗，防止和减少损失和浪费，提高能源开采、加工转换效率及输送效率，节约非生产用能", .require⟩
theorem cases_4aae65160395_20 : Cases norm_4aae65160395_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加强农村能源建设，制定农村地区可再生能源和新能源发展规划，因地制宜，组织农村节能技术研究，推广省柴节煤的炉、窑、炕灶、新型高效燃料技术。 -/
def norm_4aae65160395_25 : Norm := ⟨"县级以上人民政府", "加强农村能源建设，制定农村地区可再生能源和新能源发展规划，因地制宜，组织农村节能技术研究，推广省柴节煤的炉、窑、炕灶、新型高效燃料技术", .require⟩
theorem cases_4aae65160395_25 : Cases norm_4aae65160395_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　国家机关和公共财政支持的单位应当完善节能规章制度，实施能耗定额和支出标准，制定降低单位面积能耗和人均能耗目标，建立能源计量、统计、核算体系，对建筑物及采暖、空调和照明系统进行节能改造，优先采购节能产品，逐步淘汰低能效设施。 -/
def norm_4aae65160395_27 : Norm := ⟨"国家机关和公共财政支持的单位", "完善节能规章制度，实施能耗定额和支出标准，制定降低单位面积能耗和人均能耗目标，建立能源计量、统计、核算体系，对建筑物及采暖、空调和照明系统进行节能改造，优先采购节能产品，逐步淘汰低能效设施", .require⟩
theorem cases_4aae65160395_27 : Cases norm_4aae65160395_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当将节能科学技术的研究、开发纳入科学技术和高新技术产业化发展规划。 -/
def norm_4aae65160395_30 : Norm := ⟨"县级以上人民政府", "将节能科学技术的研究、开发纳入科学技术和高新技术产业化发展规划", .require⟩
theorem cases_4aae65160395_30 : Cases norm_4aae65160395_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府发展和改革部门应当会同有关部门定期发布全省开发、引进、应用先进节能新技术、新工艺、新设备、新材料的重点和方向，组织实施重大节能工程项目、重大节能技术推广和示范项目。 -/
def norm_4aae65160395_31 : Norm := ⟨"省人民政府发展和改革部门", "会同有关部门定期发布全省开发、引进、应用先进节能新技术、新工艺、新设备、新材料的重点和方向，组织实施重大节能工程项目、重大节能技术推广和示范项目", .require⟩
theorem cases_4aae65160395_31 : Cases norm_4aae65160395_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当支持科研单位、大专院校、企事业单位和个人开展节能科学技术研究、节能产品开发、节能技术成果推广、节能信息和技术交流，建立和完善节能技术服务体系，培育和规范节能技术市场，培养节能专业人才。 -/
def norm_4aae65160395_32 : Norm := ⟨"县级以上人民政府", "支持科研单位、大专院校、企事业单位和个人开展节能科学技术研究、节能产品开发、节能技术成果推广、节能信息和技术交流，建立和完善节能技术服务体系，培育和规范节能技术市场，培养节能专业人才", .require⟩
theorem cases_4aae65160395_32 : Cases norm_4aae65160395_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当积极推行综合资源规划、电力需求管理、能源审计、中小企业能源评估、合同能源管理和节能自愿协议，建立节能投资担保机制。 -/
def norm_4aae65160395_33 : Norm := ⟨"县级以上人民政府", "积极推行综合资源规划、电力需求管理、能源审计、中小企业能源评估、合同能源管理和节能自愿协议，建立节能投资担保机制", .require⟩
theorem cases_4aae65160395_33 : Cases norm_4aae65160395_33 .aligned .opposed := obligation _ _

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
-/
/- 原文节选　第六条　中介服务机构及其从业人员应当依法提供中介服务，遵循诚信、公平原则，恪守从业规则和职业道德，维护国家利益、公共利益以及中介服务对象的合法权益。 -/
def norm_01a393f85d34_6 : Norm := ⟨"中介服务机构及其从业人员", "依法提供中介服务，遵循诚信、公平原则，恪守从业规则和职业道德，维护国家利益、公共利益以及中介服务对象的合法权益", .require⟩
theorem cases_01a393f85d34_6 : Cases norm_01a393f85d34_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行业主管部门应当按照谁审批、谁监管，谁主管、谁监管的原则，对中介服务机构实施监督。 -/
def norm_01a393f85d34_10 : Norm := ⟨"行业主管部门", "按照谁审批、谁监管，谁主管、谁监管的原则，对中介服务机构实施监督", .require⟩
theorem cases_01a393f85d34_10 : Cases norm_01a393f85d34_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省行业主管部门应当制定和完善中介服务规范和标准，明确办理时限、工作流程、申报条件、收费标准等，指导督促中介服务机构建立服务承诺、限时办理、执业公示、执业记录等制度。 -/
def norm_01a393f85d34_11 : Norm := ⟨"省行业主管部门", "制定和完善中介服务规范和标准，明确办理时限、工作流程、申报条件、收费标准等，指导督促中介服务机构建立服务承诺、限时办理、执业公示、执业记录等制度", .require⟩
theorem cases_01a393f85d34_11 : Cases norm_01a393f85d34_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省行业主管部门应当会同行政审批部门制定中介服务随机抽查实施办法，按照“双随机、一公开”的要求，定期组织对中介服务机构执行中介服务规范和标准等情况进行随机抽查。 -/
def norm_01a393f85d34_12 : Norm := ⟨"省行业主管部门", "会同行政审批部门制定中介服务随机抽查实施办法，按照“双随机、一公开”的要求，定期组织对中介服务机构执行中介服务规范和标准等情况进行随机抽查", .require⟩
theorem cases_01a393f85d34_12 : Cases norm_01a393f85d34_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省行业主管部门应当制定反垄断和反不正当竞争的措施，扶持和培育中介服务机构健康发展，鼓励省外中介服务机构参与本省中介服务。 -/
def norm_01a393f85d34_13 : Norm := ⟨"省行业主管部门", "制定反垄断和反不正当竞争的措施，扶持和培育中介服务机构健康发展，鼓励省外中介服务机构参与本省中介服务", .require⟩
theorem cases_01a393f85d34_13 : Cases norm_01a393f85d34_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省市场监督管理部门应当制定中介服务收费监督管理办法，实施对中介服务收费监督检查工作。 -/
def norm_01a393f85d34_16 : Norm := ⟨"省市场监督管理部门", "制定中介服务收费监督管理办法，实施对中介服务收费监督检查工作", .require⟩
theorem cases_01a393f85d34_16 : Cases norm_01a393f85d34_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市场监督管理部门应当定期将中介服务市场发展、规范管理等相关情况报送同级人民政府。 -/
def norm_01a393f85d34_18 : Norm := ⟨"市场监督管理部门", "定期将中介服务市场发展、规范管理等相关情况报送同级人民政府", .require⟩
theorem cases_01a393f85d34_18 : Cases norm_01a393f85d34_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行业协会应当按照法律、法规规定和行业主管部门的相关规定细化本行业中介服务规范和标准，指导本行业中介服务机构提高服务质量，规范监督从业人员执业行为。 -/
def norm_01a393f85d34_21 : Norm := ⟨"行业协会", "按照法律、法规规定和行业主管部门的相关规定细化本行业中介服务规范和标准，指导本行业中介服务机构提高服务质量，规范监督从业人员执业行为", .require⟩
theorem cases_01a393f85d34_21 : Cases norm_01a393f85d34_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　行政审批部门应当依据法律、法规、规章委托中介服务机构为其审批提供技术性服务。 -/
def norm_01a393f85d34_28 : Norm := ⟨"行政审批部门", "依据法律、法规、规章委托中介服务机构为其审批提供技术性服务", .require⟩
theorem cases_01a393f85d34_28 : Cases norm_01a393f85d34_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　行政审批部门应当依法采用竞争方式选定中介服务机构，综合评估中介服务机构服务质量、价格、成本等因素。 -/
def norm_01a393f85d34_29 : Norm := ⟨"行政审批部门", "依法采用竞争方式选定中介服务机构，综合评估中介服务机构服务质量、价格、成本等因素", .require⟩
theorem cases_01a393f85d34_29 : Cases norm_01a393f85d34_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　行政审批部门应当直接采信中介服务机构依法提供的中介服务意见。 -/
def norm_01a393f85d34_32 : Norm := ⟨"行政审批部门", "直接采信中介服务机构依法提供的中介服务意见", .require⟩
theorem cases_01a393f85d34_32 : Cases norm_01a393f85d34_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府应当组织政务服务管理等相关部门和机构，依托省政务服务网建立全省统一的网上中介服务交易平台，实行网上展示、网上竞价、网上中标、网上评价、网上投诉，为当事人选择购买中介服务提供便利。 -/
def norm_01a393f85d34_33 : Norm := ⟨"省人民政府", "组织政务服务管理等相关部门和机构，依托省政务服务网建立全省统一的网上中介服务交易平台，实行网上展示、网上竞价、网上中标、网上评价、网上投诉，为当事人选择购买中介服务提供便利", .require⟩
theorem cases_01a393f85d34_33 : Cases norm_01a393f85d34_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省政务服务管理部门应当建立联合奖励和惩戒机制，加强网上中介服务交易平台运营服务的监督管理。 -/
def norm_01a393f85d34_35 : Norm := ⟨"省政务服务管理部门", "建立联合奖励和惩戒机制，加强网上中介服务交易平台运营服务的监督管理", .require⟩
theorem cases_01a393f85d34_35 : Cases norm_01a393f85d34_35 .aligned .opposed := obligation _ _

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
-/
/- 原文节选　第十二条　行政执法机关及其行政执法人员必须在法定的职权范围内，依法从事行政执法活动。 -/
def norm_3c0159d4cd24_12 : Norm := ⟨"行政执法机关及其行政执法人员", "在法定的职权范围内，依法从事行政执法活动", .require⟩
theorem cases_3c0159d4cd24_12 : Cases norm_3c0159d4cd24_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政执法机关应当建立行政执法公示制度，将本机关的职责范围、行政执法依据、行政执法程序以及相关事项向社会公示。 -/
def norm_3c0159d4cd24_18 : Norm := ⟨"行政执法机关", "建立行政执法公示制度，将本机关的职责范围、行政执法依据、行政执法程序以及相关事项向社会公示", .require⟩
theorem cases_3c0159d4cd24_18 : Cases norm_3c0159d4cd24_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　行政执法机关应当建立行政许可、行政处罚、行政强制等行政执法的案卷。 -/
def norm_3c0159d4cd24_26 : Norm := ⟨"行政执法机关", "建立行政许可、行政处罚、行政强制等行政执法的案卷", .require⟩
theorem cases_3c0159d4cd24_26 : Cases norm_3c0159d4cd24_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行政执法机关应当建立行政执法检查制度。 -/
def norm_3c0159d4cd24_30 : Norm := ⟨"行政执法机关", "建立行政执法检查制度", .require⟩
theorem cases_3c0159d4cd24_30 : Cases norm_3c0159d4cd24_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　行政执法机关应当建立行政执法责任制。 -/
def norm_3c0159d4cd24_31 : Norm := ⟨"行政执法机关", "建立行政执法责任制", .require⟩
theorem cases_3c0159d4cd24_31 : Cases norm_3c0159d4cd24_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　行政执法机关应当接受行政监察机关、审计机关依法实施的监督。 -/
def norm_3c0159d4cd24_33 : Norm := ⟨"行政执法机关", "接受行政监察机关、审计机关依法实施的监督", .require⟩
theorem cases_3c0159d4cd24_33 : Cases norm_3c0159d4cd24_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　行政执法机关应当接受新闻舆论的监督，对新闻媒体反映的问题认真调查核实。 -/
def norm_3c0159d4cd24_39 : Norm := ⟨"行政执法机关", "接受新闻舆论的监督，对新闻媒体反映的问题认真调查核实", .require⟩
theorem cases_3c0159d4cd24_39 : Cases norm_3c0159d4cd24_39 .aligned .opposed := obligation _ _

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
-/
/- 原文节选　第六条　省公安机关和省电信主管部门应当建立工作协调机制，完善信息安全保障措施。 -/
def norm_f66d40c6aacc_6 : Norm := ⟨"省公安机关和省电信主管部门", "建立工作协调机制，完善信息安全保障措施", .require⟩
theorem cases_f66d40c6aacc_6 : Cases norm_f66d40c6aacc_6 .aligned .opposed := obligation _ _

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
-/
/- 原文节选　第三十二条　计量纠纷的当事人应当如实提供计量纠纷的情况、资料。 -/
def norm_f7b27afeea21_32 : Norm := ⟨"计量纠纷的当事人", "如实提供计量纠纷的情况、资料", .require⟩
theorem cases_f7b27afeea21_32 : Cases norm_f7b27afeea21_32 .aligned .opposed := obligation _ _

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
-/
/- 原文节选　第四条　财政部门应当将财政监督与财政管理工作紧密结合，做到源头审核、过程跟踪和绩效评价相结合。 -/
def norm_3a5c9980dd4d_4 : Norm := ⟨"财政部门", "将财政监督与财政管理工作紧密结合，做到源头审核、过程跟踪和绩效评价相结合", .require⟩
theorem cases_3a5c9980dd4d_4 : Cases norm_3a5c9980dd4d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　财政部门应当制定年度财政监督检查计划，按照计划组织开展财政检查，或者根据日常财政管理需要，组织开展财政检查。 -/
def norm_3a5c9980dd4d_6 : Norm := ⟨"财政部门", "制定年度财政监督检查计划，按照计划组织开展财政检查，或者根据日常财政管理需要，组织开展财政检查", .require⟩
theorem cases_3a5c9980dd4d_6 : Cases norm_3a5c9980dd4d_6 .aligned .opposed := obligation _ _

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
-/
/- 原文节选　第十五条　交通运输主管部门和公安机关交通管理部门应当健全完善执法协作机制，以超限超载检测站点为依托，加强和创新公路执法管理，提升公路交通管理和服务水平。 -/
def norm_1d06e046d1dc_15 : Norm := ⟨"交通运输主管部门和公安机关交通管理部门", "健全完善执法协作机制，以超限超载检测站点为依托，加强和创新公路执法管理，提升公路交通管理和服务水平", .require⟩
theorem cases_1d06e046d1dc_15 : Cases norm_1d06e046d1dc_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省交通运输主管部门应当按照统一规划、合理布局、总量控制、适时调整的原则，编制超限超载检测站点建设规划，报省人民政府批准后执行。 -/
def norm_1d06e046d1dc_16 : Norm := ⟨"省交通运输主管部门", "按照统一规划、合理布局、总量控制、适时调整的原则，编制超限超载检测站点建设规划，报省人民政府批准后执行", .require⟩
theorem cases_1d06e046d1dc_16 : Cases norm_1d06e046d1dc_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　道路运输管理机构应当建立健全货运源头监管信息报送制度。 -/
def norm_1d06e046d1dc_25 : Norm := ⟨"道路运输管理机构", "建立健全货运源头监管信息报送制度", .require⟩
theorem cases_1d06e046d1dc_25 : Cases norm_1d06e046d1dc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　交通运输主管部门应当建立公路超限货运车辆信息系统，并与公安机关交通管理部门的货运车辆违法超载运输记录、货运车辆年检信息系统等联网，实现信息共享，并将违法超限超载运输行为记录向社会公布。 -/
def norm_1d06e046d1dc_27 : Norm := ⟨"交通运输主管部门", "建立公路超限货运车辆信息系统，并与公安机关交通管理部门的货运车辆违法超载运输记录、货运车辆年检信息系统等联网，实现信息共享，并将违法超限超载运输行为记录向社会公布", .require⟩
theorem cases_1d06e046d1dc_27 : Cases norm_1d06e046d1dc_27 .aligned .opposed := obligation _ _

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
-/
/- 原文节选　第十二条　边境地区居民应当加强牲畜家禽的看护管理，防止牲畜家禽进入邻国境内。 -/
def norm_3f707828146f_12 : Norm := ⟨"边境地区居民", "加强牲畜家禽的看护管理，防止牲畜家禽进入邻国境内", .require⟩
theorem cases_3f707828146f_12 : Cases norm_3f707828146f_12 .aligned .opposed := obligation _ _

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
-/
/- 原文节选　第五条　交通运输主管部门应当根据国民经济和社会发展需要，按照建立统一开放、竞争有序的道路运输市场的要求，编制本行政区道路运输发展规划，并负责组织实施。 -/
def norm_6d5bdf5144eb_5 : Norm := ⟨"交通运输主管部门", "根据国民经济和社会发展需要，按照建立统一开放、竞争有序的道路运输市场的要求，编制本行政区道路运输发展规划，并负责组织实施", .require⟩
theorem cases_6d5bdf5144eb_5 : Cases norm_6d5bdf5144eb_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　交通运输主管部门应当通过设立举报电话、信箱、接待室以及聘请社会监督员等方式，受理群众投诉、举报，并将处理结果及时告知投诉人、举报人。 -/
def norm_6d5bdf5144eb_6 : Norm := ⟨"交通运输主管部门", "通过设立举报电话、信箱、接待室以及聘请社会监督员等方式，受理群众投诉、举报，并将处理结果及时告知投诉人、举报人", .require⟩
theorem cases_6d5bdf5144eb_6 : Cases norm_6d5bdf5144eb_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　道路运输经营者应当按照国家有关规定具备与其经营种类、项目、规模和范围相适应的设备、设施和专业人员等条件。 -/
def norm_6d5bdf5144eb_9 : Norm := ⟨"道路运输经营者", "按照国家有关规定具备与其经营种类、项目、规模和范围相适应的设备、设施和专业人员等条件", .require⟩
theorem cases_6d5bdf5144eb_9 : Cases norm_6d5bdf5144eb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　道路运输经营者应当按照道路运输经营许可证或者备案核定的范围经营。 -/
def norm_6d5bdf5144eb_11 : Norm := ⟨"道路运输经营者", "按照道路运输经营许可证或者备案核定的范围经营", .require⟩
theorem cases_6d5bdf5144eb_11 : Cases norm_6d5bdf5144eb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　道路运输经营者应当按照规定建立车辆技术档案，并按照国家颁发的技术规范使用和维护车辆，保证车辆技术状况和装备完好，车容整洁，并按时接受车辆检验检测。 -/
def norm_6d5bdf5144eb_14 : Norm := ⟨"道路运输经营者", "按照规定建立车辆技术档案，并按照国家颁发的技术规范使用和维护车辆，保证车辆技术状况和装备完好，车容整洁，并按时接受车辆检验检测", .require⟩
theorem cases_6d5bdf5144eb_14 : Cases norm_6d5bdf5144eb_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　出租汽车客运经营者及其从业人员应当按照乘车人指定的目的地，选择合理、经济的线路行驶。 -/
def norm_6d5bdf5144eb_26 : Norm := ⟨"出租汽车客运经营者及其从业人员", "按照乘车人指定的目的地，选择合理、经济的线路行驶", .require⟩
theorem cases_6d5bdf5144eb_26 : Cases norm_6d5bdf5144eb_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　车辆维修经营者应当按照国家有关技术标准维修车辆，做好维修记录，执行国家和省规定的工时定额，并向车主开具结算票据和工时材料明细表。 -/
def norm_6d5bdf5144eb_30 : Norm := ⟨"车辆维修经营者", "按照国家有关技术标准维修车辆，做好维修记录，执行国家和省规定的工时定额，并向车主开具结算票据和工时材料明细表", .require⟩
theorem cases_6d5bdf5144eb_30 : Cases norm_6d5bdf5144eb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　车辆检验检测经营者应当按照国家制定的标准进行检验检测，如实出具检验检测结果，并承担相应的责任。 -/
def norm_6d5bdf5144eb_35 : Norm := ⟨"车辆检验检测经营者", "按照国家制定的标准进行检验检测，如实出具检验检测结果，并承担相应的责任", .require⟩
theorem cases_6d5bdf5144eb_35 : Cases norm_6d5bdf5144eb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　搬运装卸经营者应当按照国家规定的安全操作规程组织搬运装卸，保证作业质量。 -/
def norm_6d5bdf5144eb_37 : Norm := ⟨"搬运装卸经营者", "按照国家规定的安全操作规程组织搬运装卸，保证作业质量", .require⟩
theorem cases_6d5bdf5144eb_37 : Cases norm_6d5bdf5144eb_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　货运信息服务经营者应当保证所提供信息的准确性，并对因信息误差造成的车辆空驶、运输延误等经济损失依照约定承担责任。 -/
def norm_6d5bdf5144eb_40 : Norm := ⟨"货运信息服务经营者", "保证所提供信息的准确性，并对因信息误差造成的车辆空驶、运输延误等经济损失依照约定承担责任", .require⟩
theorem cases_6d5bdf5144eb_40 : Cases norm_6d5bdf5144eb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　仓储服务经营者应当按照货物的性质、保管条件和有效期限，对货物分类存放，保证货物完好无损。 -/
def norm_6d5bdf5144eb_41 : Norm := ⟨"仓储服务经营者", "按照货物的性质、保管条件和有效期限，对货物分类存放，保证货物完好无损", .require⟩
theorem cases_6d5bdf5144eb_41 : Cases norm_6d5bdf5144eb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　道路运输经营者应当按照规定真实、准确、完整、及时地向所在地交通运输主管部门提供统计调查所需的资料。 -/
def norm_6d5bdf5144eb_45 : Norm := ⟨"道路运输经营者", "按照规定真实、准确、完整、及时地向所在地交通运输主管部门提供统计调查所需的资料", .require⟩
theorem cases_6d5bdf5144eb_45 : Cases norm_6d5bdf5144eb_45 .aligned .opposed := obligation _ _

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
-/
/- 原文节选　第六条　各级人民政府应当将邮政设施的布局和建设纳入本地区城乡规划。 -/
def norm_d654b16c1caf_6 : Norm := ⟨"各级人民政府", "将邮政设施的布局和建设纳入本地区城乡规划", .require⟩
theorem cases_d654b16c1caf_6 : Cases norm_d654b16c1caf_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当按照城乡公共服务均等化的要求，加强对村邮站的投入和建设，重点扶持农村边远地区邮政设施建设。 -/
def norm_d654b16c1caf_9 : Norm := ⟨"各级人民政府", "按照城乡公共服务均等化的要求，加强对村邮站的投入和建设，重点扶持农村边远地区邮政设施建设", .require⟩
theorem cases_d654b16c1caf_9 : Cases norm_d654b16c1caf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得损毁邮政设施或者影响邮政设施的正常使用。 -/
def norm_d654b16c1caf_11 : Norm := ⟨"任何单位和个人", "损毁邮政设施或者影响邮政设施的正常使用", .forbid⟩
theorem cases_d654b16c1caf_11 : Cases norm_d654b16c1caf_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　邮政企业应当采用现代科学技术和管理手段，增强普遍服务能力，按照邮政普遍服务标准的规定，为用户提供迅速、准确、安全、方便的邮政服务。 -/
def norm_d654b16c1caf_12 : Norm := ⟨"邮政企业", "采用现代科学技术和管理手段，增强普遍服务能力，按照邮政普遍服务标准的规定，为用户提供迅速、准确、安全、方便的邮政服务", .require⟩
theorem cases_d654b16c1caf_12 : Cases norm_d654b16c1caf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　邮政企业应当按照国务院邮政管理部门的规定，保障对交通不便的边远地区每周的营业时间以及投递邮件的频次。 -/
def norm_d654b16c1caf_14 : Norm := ⟨"邮政企业", "按照国务院邮政管理部门的规定，保障对交通不便的边远地区每周的营业时间以及投递邮件的频次", .require⟩
theorem cases_d654b16c1caf_14 : Cases norm_d654b16c1caf_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　邮政企业应当建立和完善邮政普遍服务质量自查机制，并定期将邮政普遍服务质量自查结果报送省邮政管理部门。 -/
def norm_d654b16c1caf_23 : Norm := ⟨"邮政企业", "建立和完善邮政普遍服务质量自查机制，并定期将邮政普遍服务质量自查结果报送省邮政管理部门", .require⟩
theorem cases_d654b16c1caf_23 : Cases norm_d654b16c1caf_23 .aligned .opposed := obligation _ _

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
-/
/- 原文节选　第七条　铁路监督管理部门和铁路运输企业应当加强铁路安全宣传教育，提高铁路沿线群众守法意识和安全防范意识，营造全民爱路、依法护路的社会氛围。 -/
def norm_6c13638bc8ac_7 : Norm := ⟨"铁路监督管理部门和铁路运输企业", "加强铁路安全宣传教育，提高铁路沿线群众守法意识和安全防范意识，营造全民爱路、依法护路的社会氛围", .require⟩
theorem cases_6c13638bc8ac_7 : Cases norm_6c13638bc8ac_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　铁路监督管理部门应当督促铁路运输企业和相关单位按标准设置铁路封闭设施、安全防护设备设施和警示标志，健全维修保养制度，开展经常性巡查，并督促铁路运输企业开展隐患排查整治，落实防伤害措施。 -/
def norm_6c13638bc8ac_13 : Norm := ⟨"铁路监督管理部门", "督促铁路运输企业和相关单位按标准设置铁路封闭设施、安全防护设备设施和警示标志，健全维修保养制度，开展经常性巡查，并督促铁路运输企业开展隐患排查整治，落实防伤害措施", .require⟩
theorem cases_6c13638bc8ac_13 : Cases norm_6c13638bc8ac_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　铁路运输企业应当根据应对铁路突发事件的需要，制定应急预案，组织应急演练，配备报警装置和必要的应急救援设施设备。 -/
def norm_6c13638bc8ac_15 : Norm := ⟨"铁路运输企业", "根据应对铁路突发事件的需要，制定应急预案，组织应急演练，配备报警装置和必要的应急救援设施设备", .require⟩
theorem cases_6c13638bc8ac_15 : Cases norm_6c13638bc8ac_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旅客及其他进站人员应当接受铁路车站的安全检查。 -/
def norm_6c13638bc8ac_32 : Norm := ⟨"旅客及其他进站人员", "接受铁路车站的安全检查", .require⟩
theorem cases_6c13638bc8ac_32 : Cases norm_6c13638bc8ac_32 .aligned .opposed := obligation _ _

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
-/
/- 原文节选　第九条　金融机构应当按照审慎经营的原则，依法建立风险防控的业务规则和管理制度。 -/
def norm_319c27a2b260_9 : Norm := ⟨"金融机构", "按照审慎经营的原则，依法建立风险防控的业务规则和管理制度", .require⟩
theorem cases_319c27a2b260_9 : Cases norm_319c27a2b260_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　国务院银行保险业监督管理机构和国务院证券监督管理机构的派出机构应当按照国家有关规定加强对金融机构的日常监管，建立或者利用行业监督管理信息系统，分析、评价金融机构的风险状况。 -/
def norm_319c27a2b260_10 : Norm := ⟨"国务院银行保险业监督管理机构和国务院证券监督管理机构的派出机构", "按照国家有关规定加强对金融机构的日常监管，建立或者利用行业监督管理信息系统，分析、评价金融机构的风险状况", .require⟩
theorem cases_319c27a2b260_10 : Cases norm_319c27a2b260_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　国务院证券监督管理机构的派出机构应当按照国家有关规定加强对上市公司的监督管理，完善上市公司风险控制体系，查处违法违规行为，与证券交易场所、省地方金融监管部门建立信息通报、共享机制，及时将可能被强制退市的上市公司有关情况报告所在地人民政府。 -/
def norm_319c27a2b260_12 : Norm := ⟨"国务院证券监督管理机构的派出机构", "按照国家有关规定加强对上市公司的监督管理，完善上市公司风险控制体系，查处违法违规行为，与证券交易场所、省地方金融监管部门建立信息通报、共享机制，及时将可能被强制退市的上市公司有关情况报告所在地人民政府", .require⟩
theorem cases_319c27a2b260_12 : Cases norm_319c27a2b260_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省地方金融监管部门以及有关部门应当加强对本行业、本领域非法集资风险的排查和监测预警。 -/
def norm_319c27a2b260_15 : Norm := ⟨"省地方金融监管部门以及有关部门", "加强对本行业、本领域非法集资风险的排查和监测预警", .require⟩
theorem cases_319c27a2b260_15 : Cases norm_319c27a2b260_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　驻辽金融管理部门应当按照国家有关规定制定完善突发性金融风险应急处置预案，并督促金融机构定期开展应急演练。 -/
def norm_319c27a2b260_17 : Norm := ⟨"驻辽金融管理部门", "按照国家有关规定制定完善突发性金融风险应急处置预案，并督促金融机构定期开展应急演练", .require⟩
theorem cases_319c27a2b260_17 : Cases norm_319c27a2b260_17 .aligned .opposed := obligation _ _

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
-/
/- 原文节选　第七条　地震工作主管部门应当根据上一级防震减灾规划和本行政区域的实际情况，会同有关部门，组织编制本行政区域的防震减灾规划，报本级人民政府批准后组织实施，并报上一级地震工作主管部门备案。 -/
def norm_9b485d3d8e26_7 : Norm := ⟨"地震工作主管部门", "根据上一级防震减灾规划和本行政区域的实际情况，会同有关部门，组织编制本行政区域的防震减灾规划，报本级人民政府批准后组织实施，并报上一级地震工作主管部门备案", .require⟩
theorem cases_9b485d3d8e26_7 : Cases norm_9b485d3d8e26_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当加强地震监测预报工作，建立多学科地震监测系统，逐步提高地震监测预报水平。 -/
def norm_9b485d3d8e26_10 : Norm := ⟨"省人民政府", "加强地震监测预报工作，建立多学科地震监测系统，逐步提高地震监测预报水平", .require⟩
theorem cases_9b485d3d8e26_10 : Cases norm_9b485d3d8e26_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地震工作主管部门应当根据上级和本级防震减灾规划，按照布局合理、资源共享的原则，制定本级地震监测台网建设规划，报本级人民政府批准后实施。 -/
def norm_9b485d3d8e26_11 : Norm := ⟨"地震工作主管部门", "根据上级和本级防震减灾规划，按照布局合理、资源共享的原则，制定本级地震监测台网建设规划，报本级人民政府批准后实施", .require⟩
theorem cases_9b485d3d8e26_11 : Cases norm_9b485d3d8e26_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　地震工作主管部门应当会同有关部门，按照国家有关规定设置地震监测设施和地震观测环境保护标志，标明保护范围和要求。 -/
def norm_9b485d3d8e26_13 : Norm := ⟨"地震工作主管部门", "会同有关部门，按照国家有关规定设置地震监测设施和地震观测环境保护标志，标明保护范围和要求", .require⟩
theorem cases_9b485d3d8e26_13 : Cases norm_9b485d3d8e26_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　项目审批部门应当将抗震设防要求纳入建设项目管理内容。 -/
def norm_9b485d3d8e26_19 : Norm := ⟨"项目审批部门", "将抗震设防要求纳入建设项目管理内容", .require⟩
theorem cases_9b485d3d8e26_19 : Cases norm_9b485d3d8e26_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当在建筑物使用说明书中明确建筑物所采用的抗震设防要求，注明建筑抗震构件、隔震装置、减震部件等抗震设施。 -/
def norm_9b485d3d8e26_22 : Norm := ⟨"建设单位", "在建筑物使用说明书中明确建筑物所采用的抗震设防要求，注明建筑抗震构件、隔震装置、减震部件等抗震设施", .require⟩
theorem cases_9b485d3d8e26_22 : Cases norm_9b485d3d8e26_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府和地震重点监视防御区的县人民政府应当组织开展地震小区划、活动断层探测和地震危险性分析、震害预测等防震减灾基础性研究工作，为城乡土地利用总体规划、工程选址、防震减灾规划编制提供科学依据。 -/
def norm_9b485d3d8e26_23 : Norm := ⟨"市人民政府和地震重点监视防御区的县人民政府", "组织开展地震小区划、活动断层探测和地震危险性分析、震害预测等防震减灾基础性研究工作，为城乡土地利用总体规划、工程选址、防震减灾规划编制提供科学依据", .require⟩
theorem cases_9b485d3d8e26_23 : Cases norm_9b485d3d8e26_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地震工作主管部门应当会同有关部门，根据上一级人民政府地震应急预案，编制本级人民政府的地震应急预案，经本级人民政府批准后，报上一级人民政府和地震工作主管部门备案。 -/
def norm_9b485d3d8e26_28 : Norm := ⟨"地震工作主管部门", "会同有关部门，根据上一级人民政府地震应急预案，编制本级人民政府的地震应急预案，经本级人民政府批准后，报上一级人民政府和地震工作主管部门备案", .require⟩
theorem cases_9b485d3d8e26_28 : Cases norm_9b485d3d8e26_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　地震灾区人民政府应当做好受灾群众的过渡性安置工作，组织受灾群众和企业开展生产自救。 -/
def norm_9b485d3d8e26_36 : Norm := ⟨"地震灾区人民政府", "做好受灾群众的过渡性安置工作，组织受灾群众和企业开展生产自救", .require⟩
theorem cases_9b485d3d8e26_36 : Cases norm_9b485d3d8e26_36 .aligned .opposed := obligation _ _

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
-/
/- 原文节选　第八条　食品行业协会应当加强行业自律，建立健全行业规范和奖惩机制，组织开展行业诚信建设，引导和督促食品生产经营者依法生产经营。 -/
def norm_7eb974fe22eb_8 : Norm := ⟨"食品行业协会", "加强行业自律，建立健全行业规范和奖惩机制，组织开展行业诚信建设，引导和督促食品生产经营者依法生产经营", .require⟩
theorem cases_7eb974fe22eb_8 : Cases norm_7eb974fe22eb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　食品生产经营者应当依法建立食品安全追溯体系，记录并保存进货、生产、加工、包装、运输、贮存、销售、检验、召回和停止经营等信息，保证食品可追溯。 -/
def norm_7eb974fe22eb_12 : Norm := ⟨"食品生产经营者", "依法建立食品安全追溯体系，记录并保存进货、生产、加工、包装、运输、贮存、销售、检验、召回和停止经营等信息，保证食品可追溯", .require⟩
theorem cases_7eb974fe22eb_12 : Cases norm_7eb974fe22eb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　食品生产经营者应当在其生产经营场所的显著位置标明其真实名称和标记。 -/
def norm_7eb974fe22eb_14 : Norm := ⟨"食品生产经营者", "在其生产经营场所的显著位置标明其真实名称和标记", .require⟩
theorem cases_7eb974fe22eb_14 : Cases norm_7eb974fe22eb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　食品生产经营者应当建立并执行食品从业人员健康管理制度，在生产经营场所显著位置公示从业人员健康证明。 -/
def norm_7eb974fe22eb_15 : Norm := ⟨"食品生产经营者", "建立并执行食品从业人员健康管理制度，在生产经营场所显著位置公示从业人员健康证明", .require⟩
theorem cases_7eb974fe22eb_15 : Cases norm_7eb974fe22eb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市场监督管理部门应当加强校外托管机构食品安全监督管理。 -/
def norm_7eb974fe22eb_18 : Norm := ⟨"市场监督管理部门", "加强校外托管机构食品安全监督管理", .require⟩
theorem cases_7eb974fe22eb_18 : Cases norm_7eb974fe22eb_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监督管理部门应当督促网络餐饮服务第三方平台提供者、入网餐饮服务提供者遵守法律、法规和食品安全标准，落实网络订餐配送环节食品安全责任。 -/
def norm_7eb974fe22eb_35 : Norm := ⟨"市场监督管理部门", "督促网络餐饮服务第三方平台提供者、入网餐饮服务提供者遵守法律、法规和食品安全标准，落实网络订餐配送环节食品安全责任", .require⟩
theorem cases_7eb974fe22eb_35 : Cases norm_7eb974fe22eb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县市场监督管理部门应当对食品小作坊、小餐饮、小食杂店申请人提交的材料进行审核，必要时进行现场核查。 -/
def norm_7eb974fe22eb_37 : Norm := ⟨"县市场监督管理部门", "对食品小作坊、小餐饮、小食杂店申请人提交的材料进行审核，必要时进行现场核查", .require⟩
theorem cases_7eb974fe22eb_37 : Cases norm_7eb974fe22eb_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县人民政府应当统筹考虑交通、环保、市容、周边环境、历史沿革、群众需求等因素，按照保障安全、合理布局、方便群众的原则，划定食品摊贩从事食品经营活动的区域、确定经营时段，并向社会公布。 -/
def norm_7eb974fe22eb_50 : Norm := ⟨"县人民政府", "统筹考虑交通、环保、市容、周边环境、历史沿革、群众需求等因素，按照保障安全、合理布局、方便群众的原则，划定食品摊贩从事食品经营活动的区域、确定经营时段，并向社会公布", .require⟩
theorem cases_7eb974fe22eb_50 : Cases norm_7eb974fe22eb_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县人民政府应当明确食品摊贩经营场地管理者。 -/
def norm_7eb974fe22eb_51 : Norm := ⟨"县人民政府", "明确食品摊贩经营场地管理者", .require⟩
theorem cases_7eb974fe22eb_51 : Cases norm_7eb974fe22eb_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市场监督管理部门应当根据食品安全状况以及食品安全监督管理工作需要，制定并组织实施食品安全抽样检验计划，对食品生产经营者生产经营的食品进行定期或者不定期抽样检验。 -/
def norm_7eb974fe22eb_58 : Norm := ⟨"市场监督管理部门", "根据食品安全状况以及食品安全监督管理工作需要，制定并组织实施食品安全抽样检验计划，对食品生产经营者生产经营的食品进行定期或者不定期抽样检验", .require⟩
theorem cases_7eb974fe22eb_58 : Cases norm_7eb974fe22eb_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市场监督管理等部门应当加强对学校和托幼机构周边食品安全的监督管理，及时处置风险隐患和突发事件。 -/
def norm_7eb974fe22eb_62 : Norm := ⟨"市场监督管理等部门", "加强对学校和托幼机构周边食品安全的监督管理，及时处置风险隐患和突发事件", .require⟩
theorem cases_7eb974fe22eb_62 : Cases norm_7eb974fe22eb_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市场监督管理等部门应当加强对执法人员在法律、法规、食品安全标准和专业知识与执法能力等方面的培训。 -/
def norm_7eb974fe22eb_65 : Norm := ⟨"市场监督管理等部门", "加强对执法人员在法律、法规、食品安全标准和专业知识与执法能力等方面的培训", .require⟩
theorem cases_7eb974fe22eb_65 : Cases norm_7eb974fe22eb_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　发生食品安全事故的单位应当立即采取措施，防止事故扩大，封存造成食品安全事故或者可能导致食品安全事故的食品及其原料、工具、设备，保护现场，并向事故发生地县市场监督管理部门报告。 -/
def norm_7eb974fe22eb_69 : Norm := ⟨"发生食品安全事故的单位", "立即采取措施，防止事故扩大，封存造成食品安全事故或者可能导致食品安全事故的食品及其原料、工具、设备，保护现场，并向事故发生地县市场监督管理部门报告", .require⟩
theorem cases_7eb974fe22eb_69 : Cases norm_7eb974fe22eb_69 .aligned .opposed := obligation _ _

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
-/
/- 原文节选　第五条　省交通行政管理部门应当制定全省地震、泥石流、雨雪冰冻灾害等损毁高速公路的突发事件应急预案，报省人民政府批准后组织实施。 -/
def norm_8f1a263e830b_5 : Norm := ⟨"省交通行政管理部门", "制定全省地震、泥石流、雨雪冰冻灾害等损毁高速公路的突发事件应急预案，报省人民政府批准后组织实施", .require⟩
theorem cases_8f1a263e830b_5 : Cases norm_8f1a263e830b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　高速公路管理部门应当依据高速公路的养护标准，加强对高速公路及其设施的养护和维修，保持高速公路及其设施处于良好状态。 -/
def norm_8f1a263e830b_6 : Norm := ⟨"高速公路管理部门", "依据高速公路的养护标准，加强对高速公路及其设施的养护和维修，保持高速公路及其设施处于良好状态", .require⟩
theorem cases_8f1a263e830b_6 : Cases norm_8f1a263e830b_6 .aligned .opposed := obligation _ _

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
-/
/- 原文节选　第九条　各级人民政府应当加强黑土地保护宣传教育，引导和鼓励社会各界积极参与黑土地保护工作，提高全社会的黑土地保护意识。 -/
def norm_84b33b841b09_9 : Norm := ⟨"各级人民政府", "加强黑土地保护宣传教育，引导和鼓励社会各界积极参与黑土地保护工作，提高全社会的黑土地保护意识", .require⟩
theorem cases_84b33b841b09_9 : Cases norm_84b33b841b09_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省农业农村部门应当会同有关部门，加强与黑龙江省、吉林省、内蒙古自治区人民政府有关部门合作，完善黑土地保护区域协同工作机制，推动黑土地保护政策协调、信息共享、技术交流、执法协作，促进东北三省一区黑土地保护协调发展。 -/
def norm_84b33b841b09_10 : Norm := ⟨"省农业农村部门", "会同有关部门，加强与黑龙江省、吉林省、内蒙古自治区人民政府有关部门合作，完善黑土地保护区域协同工作机制，推动黑土地保护政策协调、信息共享、技术交流、执法协作，促进东北三省一区黑土地保护协调发展", .require⟩
theorem cases_84b33b841b09_10 : Cases norm_84b33b841b09_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当根据黑土地分布和类型状况，采取有针对性措施，对黑土地进行保护、治理、修复和利用。 -/
def norm_84b33b841b09_13 : Norm := ⟨"省人民政府", "根据黑土地分布和类型状况，采取有针对性措施，对黑土地进行保护、治理、修复和利用", .require⟩
theorem cases_84b33b841b09_13 : Cases norm_84b33b841b09_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　农业农村部门应当根据高标准农田建设规划，按照量质并重、系统推进、永续利用的要求，建设黑土地保护标准化示范区，优先把黑土地建成高标准农田。 -/
def norm_84b33b841b09_14 : Norm := ⟨"农业农村部门", "根据高标准农田建设规划，按照量质并重、系统推进、永续利用的要求，建设黑土地保护标准化示范区，优先把黑土地建成高标准农田", .require⟩
theorem cases_84b33b841b09_14 : Cases norm_84b33b841b09_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县人民政府应当制定并组织实施黑土地质量提升计划，因地制宜合理采取保护、治理、修复和利用的精细化措施。 -/
def norm_84b33b841b09_15 : Norm := ⟨"县人民政府", "制定并组织实施黑土地质量提升计划，因地制宜合理采取保护、治理、修复和利用的精细化措施", .require⟩
theorem cases_84b33b841b09_15 : Cases norm_84b33b841b09_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
