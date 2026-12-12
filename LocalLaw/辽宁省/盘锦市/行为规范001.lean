import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
-/
/- 原文节选　第十三条　城乡容貌和环境卫生行政主管部门应当制作《盘锦市城乡容貌和环境卫生管理责任书》。 -/
def norm_7431e7d7edf4_13 : Norm := ⟨"城乡容貌和环境卫生行政主管部门", "制作《盘锦市城乡容貌和环境卫生管理责任书》", .require⟩
theorem cases_7431e7d7edf4_13 : Cases norm_7431e7d7edf4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城乡容貌和环境卫生行政主管部门应当会同有关部门，根据国家的城市容貌标准，结合实际制定本市的城市容貌和环境卫生标准，报市人民政府批准后实施。 -/
def norm_7431e7d7edf4_14 : Norm := ⟨"城乡容貌和环境卫生行政主管部门", "会同有关部门，根据国家的城市容貌标准，结合实际制定本市的城市容貌和环境卫生标准，报市人民政府批准后实施", .require⟩
theorem cases_7431e7d7edf4_14 : Cases norm_7431e7d7edf4_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县（区）人民政府应当编制和完善本区域的乡村容貌和环境卫生专项规划，按照美丽乡村建设的要求，合理确定乡村容貌和环境卫生的基础设施和公共服务设施的项目与建设标准，明确不同区位、不同类型乡村容貌和环境卫生改善的重点和时间安排，经市人民政府批准后实施。 -/
def norm_7431e7d7edf4_41 : Norm := ⟨"县（区）人民政府", "编制和完善本区域的乡村容貌和环境卫生专项规划，按照美丽乡村建设的要求，合理确定乡村容貌和环境卫生的基础设施和公共服务设施的项目与建设标准，明确不同区位、不同类型乡村容貌和环境卫生改善的重点和时间安排，经市人民政府批准后实施", .require⟩
theorem cases_7431e7d7edf4_41 : Cases norm_7431e7d7edf4_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　村民委员会应当根据乡村容貌和环境卫生专项规划，组织制定实施维护本区域容貌和环境卫生的村规民约，组织村民开展自律管理，规范垃圾收集、清运、污水排放、清雪除冰、道路的清扫和保洁等行为，推进实施新能源建设。 -/
def norm_7431e7d7edf4_43 : Norm := ⟨"村民委员会", "根据乡村容貌和环境卫生专项规划，组织制定实施维护本区域容貌和环境卫生的村规民约，组织村民开展自律管理，规范垃圾收集、清运、污水排放、清雪除冰、道路的清扫和保洁等行为，推进实施新能源建设", .require⟩
theorem cases_7431e7d7edf4_43 : Cases norm_7431e7d7edf4_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当每年对县（区）人民政府城乡容貌和环境卫生工作情况进行考核，并将考核结果向社会公布。 -/
def norm_7431e7d7edf4_51 : Norm := ⟨"市人民政府", "每年对县（区）人民政府城乡容貌和环境卫生工作情况进行考核，并将考核结果向社会公布", .require⟩
theorem cases_7431e7d7edf4_51 : Cases norm_7431e7d7edf4_51 .aligned .opposed := obligation _ _

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
-/
/- 原文节选　第九条　建设单位应当按照经批准的建设项目附属绿化工程设计方案组织施工，接受住房和城乡建设行政主管部门的监督、检查和指导。 -/
def norm_31bcd5be220a_9 : Norm := ⟨"建设单位", "按照经批准的建设项目附属绿化工程设计方案组织施工，接受住房和城乡建设行政主管部门的监督、检查和指导", .require⟩
theorem cases_31bcd5be220a_9 : Cases norm_31bcd5be220a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　养护单位应当按照相关绿地、树木养护规范，对绿地、树木进行养护并做好防火工作。 -/
def norm_31bcd5be220a_15 : Norm := ⟨"养护单位", "按照相关绿地、树木养护规范，对绿地、树木进行养护并做好防火工作", .require⟩
theorem cases_31bcd5be220a_15 : Cases norm_31bcd5be220a_15 .aligned .opposed := obligation _ _

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
-/
/- 原文节选　第七条　企业事业单位和其他生产经营者应当建立环境保护和责任清单制度，落实岗位责任制，自觉接受监督，采取有效措施防止和减少大气污染，对所造成的损害依法承担责任。 -/
def norm_cd7a6bbd4b11_7 : Norm := ⟨"企业事业单位和其他生产经营者", "建立环境保护和责任清单制度，落实岗位责任制，自觉接受监督，采取有效措施防止和减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_cd7a6bbd4b11_7 : Cases norm_cd7a6bbd4b11_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立大气污染防治考核问责制度。 -/
def norm_cd7a6bbd4b11_17 : Norm := ⟨"市人民政府", "建立大气污染防治考核问责制度", .require⟩
theorem cases_cd7a6bbd4b11_17 : Cases norm_cd7a6bbd4b11_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当按照国家和省规定的标准划定和公布高污染燃料禁燃区并依法备案。 -/
def norm_cd7a6bbd4b11_21 : Norm := ⟨"市人民政府", "按照国家和省规定的标准划定和公布高污染燃料禁燃区并依法备案", .require⟩
theorem cases_cd7a6bbd4b11_21 : Cases norm_cd7a6bbd4b11_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_cd7a6bbd4b11_38 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_cd7a6bbd4b11_38 : Cases norm_cd7a6bbd4b11_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市生态环境主管部门应当会同市气象主管机构等有关部门，建立重污染天气监测预警机制和会商机制，对大气环境质量进行公开预报。 -/
def norm_cd7a6bbd4b11_41 : Norm := ⟨"市生态环境主管部门", "会同市气象主管机构等有关部门，建立重污染天气监测预警机制和会商机制，对大气环境质量进行公开预报", .require⟩
theorem cases_cd7a6bbd4b11_41 : Cases norm_cd7a6bbd4b11_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　企业事业单位应当对发生或者可能发生的大气污染突发事件立即采取措施，控制污染扩大，及时向可能受到危害的区域、单位和群体通报，并向所在地生态环境主管部门和其他有关部门报告。 -/
def norm_cd7a6bbd4b11_44 : Norm := ⟨"企业事业单位", "对发生或者可能发生的大气污染突发事件立即采取措施，控制污染扩大，及时向可能受到危害的区域、单位和群体通报，并向所在地生态环境主管部门和其他有关部门报告", .require⟩
theorem cases_cd7a6bbd4b11_44 : Cases norm_cd7a6bbd4b11_44 .aligned .opposed := obligation _ _

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
-/
/- 原文节选　第十三条　预拌混凝土生产单位应当具备相应资质，依法对预拌混凝土的生产质量负责。 -/
def norm_8dc7d9afe504_13 : Norm := ⟨"预拌混凝土生产单位", "具备相应资质，依法对预拌混凝土的生产质量负责", .require⟩
theorem cases_8dc7d9afe504_13 : Cases norm_8dc7d9afe504_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当在工程质量验收合格后，按照有关规定及时申请工程联合验收。 -/
def norm_8dc7d9afe504_17 : Norm := ⟨"建设单位", "在工程质量验收合格后，按照有关规定及时申请工程联合验收", .require⟩
theorem cases_8dc7d9afe504_17 : Cases norm_8dc7d9afe504_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当在工程质量保修范围和保修期限内对所有权人履行质量保修义务。 -/
def norm_8dc7d9afe504_21 : Norm := ⟨"建设单位", "在工程质量保修范围和保修期限内对所有权人履行质量保修义务", .require⟩
theorem cases_8dc7d9afe504_21 : Cases norm_8dc7d9afe504_21 .aligned .opposed := obligation _ _

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
-/
/- 原文节选　第八条　单位和个人应当遵守宪法和法律、法规，遵守市民文明公约、村规民约、行业规范、学生守则及其他行为规范，自觉践行文明行为。 -/
def norm_94ed7415319b_8 : Norm := ⟨"单位和个人", "遵守宪法和法律、法规，遵守市民文明公约、村规民约、行业规范、学生守则及其他行为规范，自觉践行文明行为", .require⟩
theorem cases_94ed7415319b_8 : Cases norm_94ed7415319b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　单位应当制定文明行为规范引导措施，并将文明行为培训纳入任职培训、岗位培训内容。 -/
def norm_94ed7415319b_22 : Norm := ⟨"单位", "制定文明行为规范引导措施，并将文明行为培训纳入任职培训、岗位培训内容", .require⟩
theorem cases_94ed7415319b_22 : Cases norm_94ed7415319b_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立文明行为信用信息记录制度。 -/
def norm_94ed7415319b_31 : Norm := ⟨"市人民政府", "建立文明行为信用信息记录制度", .require⟩
theorem cases_94ed7415319b_31 : Cases norm_94ed7415319b_31 .aligned .opposed := obligation _ _

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
-/
/- 原文节选　第六条　城市管理行政执法部门应当会同公安机关交通管理、自然资源、住房和城乡建设等部门根据国土空间规划，编制机动车停放设施专项规划和配建标准，报人民政府批准后实施。 -/
def norm_0fe9c2265cb7_6 : Norm := ⟨"城市管理行政执法部门", "会同公安机关交通管理、自然资源、住房和城乡建设等部门根据国土空间规划，编制机动车停放设施专项规划和配建标准，报人民政府批准后实施", .require⟩
theorem cases_0fe9c2265cb7_6 : Cases norm_0fe9c2265cb7_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得在道路、广场等公共区域或者公共停放设施内停放废弃机动车。 -/
def norm_0fe9c2265cb7_20 : Norm := ⟨"任何单位和个人", "在道路、广场等公共区域或者公共停放设施内停放废弃机动车", .forbid⟩
theorem cases_0fe9c2265cb7_20 : Cases norm_0fe9c2265cb7_20 .opposed .aligned := prohibition _ _

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
-/
/- 原文节选　第五条　殡葬行业组织应当协助民政部门做好有关殡葬管理工作，按照组织章程发挥协调和自律作用，引导合法活动、公平竞争和诚信经营，提高殡葬行业服务水平，促进殡葬事业健康发展。 -/
def norm_dad7e0fe9aa0_5 : Norm := ⟨"殡葬行业组织", "协助民政部门做好有关殡葬管理工作，按照组织章程发挥协调和自律作用，引导合法活动、公平竞争和诚信经营，提高殡葬行业服务水平，促进殡葬事业健康发展", .require⟩
theorem cases_dad7e0fe9aa0_5 : Cases norm_dad7e0fe9aa0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市民政部门应当遵循国土空间规划，根据本行政区域内的殡葬需要，按照有利于殡葬改革、方便群众的原则，制定殡葬设施的建设数量及布局规划，报市人民政府批准后实施。 -/
def norm_dad7e0fe9aa0_7 : Norm := ⟨"市民政部门", "遵循国土空间规划，根据本行政区域内的殡葬需要，按照有利于殡葬改革、方便群众的原则，制定殡葬设施的建设数量及布局规划，报市人民政府批准后实施", .require⟩
theorem cases_dad7e0fe9aa0_7 : Cases norm_dad7e0fe9aa0_7 .aligned .opposed := obligation _ _

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
-/
/- 原文节选　第三十条　学校应当在教育部门、气象主管机构的指导下，将气象灾害防御知识纳入安全教育内容，定期开展气象灾害防御知识宣传、应急演练等活动，培养和提高教职员工、学生的气象灾害防范意识，提高避险避灾、自救互救的应急能力。 -/
def norm_5f91d40d7d95_30 : Norm := ⟨"学校", "在教育部门、气象主管机构的指导下，将气象灾害防御知识纳入安全教育内容，定期开展气象灾害防御知识宣传、应急演练等活动，培养和提高教职员工、学生的气象灾害防范意识，提高避险避灾、自救互救的应急能力", .require⟩
theorem cases_5f91d40d7d95_30 : Cases norm_5f91d40d7d95_30 .aligned .opposed := obligation _ _

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
-/
/- 原文节选　第十三条　市林业行政主管部门应当会同有关部门根据省湿地保护规划，组织编制本行政区域内的湿地保护规划，经市人民政府批准后实施。 -/
def norm_5cacc39e9402_13 : Norm := ⟨"市林业行政主管部门", "会同有关部门根据省湿地保护规划，组织编制本行政区域内的湿地保护规划，经市人民政府批准后实施", .require⟩
theorem cases_5cacc39e9402_13 : Cases norm_5cacc39e9402_13 .aligned .opposed := obligation _ _

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
-/
/- 原文节选　第六条　业主应当按照法律、法规等相关规定，实名参加住宅小区物业自治管理活动，行使权利、履行义务。 -/
def norm_7ec2117abf3f_6 : Norm := ⟨"业主", "按照法律、法规等相关规定，实名参加住宅小区物业自治管理活动，行使权利、履行义务", .require⟩
theorem cases_7ec2117abf3f_6 : Cases norm_7ec2117abf3f_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　业主应当按照物业服务合同约定按时交纳物业服务费。 -/
def norm_7ec2117abf3f_23 : Norm := ⟨"业主", "按照物业服务合同约定按时交纳物业服务费", .require⟩
theorem cases_7ec2117abf3f_23 : Cases norm_7ec2117abf3f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　实行酬金制的物业服务企业应当于每年第一季度向业主委员会书面报告上一年度物业服务合同履行情况和物业服务费等物业项目收支情况，并在物业管理区域内显著位置进行不少于三十日的公示。 -/
def norm_7ec2117abf3f_24 : Norm := ⟨"实行酬金制的物业服务企业", "于每年第一季度向业主委员会书面报告上一年度物业服务合同履行情况和物业服务费等物业项目收支情况，并在物业管理区域内显著位置进行不少于三十日的公示", .require⟩
theorem cases_7ec2117abf3f_24 : Cases norm_7ec2117abf3f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　物业服务企业应当按照物业服务合同中关于安全防范的约定，制定物业管理区域内的安全防范和突发事件应急预案，做好公共秩序维护工作。 -/
def norm_7ec2117abf3f_25 : Norm := ⟨"物业服务企业", "按照物业服务合同中关于安全防范的约定，制定物业管理区域内的安全防范和突发事件应急预案，做好公共秩序维护工作", .require⟩
theorem cases_7ec2117abf3f_25 : Cases norm_7ec2117abf3f_25 .aligned .opposed := obligation _ _

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
-/
/- 原文节选　第二十五条　市住房和城乡建设行政主管部门应当建立和完善生活垃圾分类全过程监管制度，组织建设全市统一的生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处置等信息，定期向社会公布，接受社会监督。 -/
def norm_89320eefb500_25 : Norm := ⟨"市住房和城乡建设行政主管部门", "建立和完善生活垃圾分类全过程监管制度，组织建设全市统一的生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处置等信息，定期向社会公布，接受社会监督", .require⟩
theorem cases_89320eefb500_25 : Cases norm_89320eefb500_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　单位和个人应当减少使用或者不使用一次性用品。 -/
def norm_89320eefb500_27 : Norm := ⟨"单位和个人", "减少使用或者不使用一次性用品", .require⟩
theorem cases_89320eefb500_27 : Cases norm_89320eefb500_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育行政管理部门应当开展垃圾分类知识的教育教学活动，普及生活垃圾分类知识，培养生活垃圾分类习惯。 -/
def norm_89320eefb500_28 : Norm := ⟨"教育行政管理部门", "开展垃圾分类知识的教育教学活动，普及生活垃圾分类知识，培养生活垃圾分类习惯", .require⟩
theorem cases_89320eefb500_28 : Cases norm_89320eefb500_28 .aligned .opposed := obligation _ _

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
-/
/- 原文节选　第五条　市节约用水主管部门应当会同有关部门，根据经济社会发展实际需要、水资源状况、水资源综合规划和水量分配方案，编制本行政区域节约用水规划，报市人民政府批准后执行。 -/
def norm_53638b5fc022_5 : Norm := ⟨"市节约用水主管部门", "会同有关部门，根据经济社会发展实际需要、水资源状况、水资源综合规划和水量分配方案，编制本行政区域节约用水规划，报市人民政府批准后执行", .require⟩
theorem cases_53638b5fc022_5 : Cases norm_53638b5fc022_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　节约用水主管部门应当在计划用水户中确定本行政区域重点监控用水户并制作名录。 -/
def norm_53638b5fc022_15 : Norm := ⟨"节约用水主管部门", "在计划用水户中确定本行政区域重点监控用水户并制作名录", .require⟩
theorem cases_53638b5fc022_15 : Cases norm_53638b5fc022_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业企业应当进行用水单耗考核，采用先进节水技术、工艺，减少用水消耗，降低单位产品用水量，减少污水排放量。 -/
def norm_53638b5fc022_19 : Norm := ⟨"工业企业", "进行用水单耗考核，采用先进节水技术、工艺，减少用水消耗，降低单位产品用水量，减少污水排放量", .require⟩
theorem cases_53638b5fc022_19 : Cases norm_53638b5fc022_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty
