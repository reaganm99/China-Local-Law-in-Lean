import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
-/
/- 原文节选　第八条　各级人民政府应当依照有关法律规定和上一级人民政府的基本农田保护区规划编制本行政区域内的基本农田保护区规划，报上一级人民政府批准。 -/
def norm_057d1334abd3_8 : Norm := ⟨"各级人民政府", "依照有关法律规定和上一级人民政府的基本农田保护区规划编制本行政区域内的基本农田保护区规划，报上一级人民政府批准", .require⟩
theorem cases_057d1334abd3_8 : Cases norm_057d1334abd3_8 .aligned .opposed := obligation _ _

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
-/
/- 原文节选　第十五条　志愿服务组织应当向志愿者公布志愿服务活动项目的内容，告知在志愿服务过程中可能出现的风险，对志愿者进行相关培训等。 -/
def norm_b4b6f1ff7d0c_15 : Norm := ⟨"志愿服务组织", "向志愿者公布志愿服务活动项目的内容，告知在志愿服务过程中可能出现的风险，对志愿者进行相关培训等", .require⟩
theorem cases_b4b6f1ff7d0c_15 : Cases norm_b4b6f1ff7d0c_15 .aligned .opposed := obligation _ _

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
-/
/- 原文节选　第九条　退役军人事务主管部门应当提出划定烈士纪念设施保护范围的方案，报同级人民政府批准和公布。 -/
def norm_25cd46befd3f_9 : Norm := ⟨"退役军人事务主管部门", "提出划定烈士纪念设施保护范围的方案，报同级人民政府批准和公布", .require⟩
theorem cases_25cd46befd3f_9 : Cases norm_25cd46befd3f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源规划主管部门应当依法为烈士纪念设施保护单位办理土地使用权属文件，并按照有关规定减免相关费用。 -/
def norm_25cd46befd3f_10 : Norm := ⟨"自然资源规划主管部门", "依法为烈士纪念设施保护单位办理土地使用权属文件，并按照有关规定减免相关费用", .require⟩
theorem cases_25cd46befd3f_10 : Cases norm_25cd46befd3f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　烈士纪念设施保护单位应当开展烈士史料、遗物征集工作，做好保护、陈列展示工作。 -/
def norm_25cd46befd3f_12 : Norm := ⟨"烈士纪念设施保护单位", "开展烈士史料、遗物征集工作，做好保护、陈列展示工作", .require⟩
theorem cases_25cd46befd3f_12 : Cases norm_25cd46befd3f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　烈士纪念设施保护单位应当组织各类烈士纪念活动，并制定专门宣传计划，宣传烈士英雄事迹、献身精神和高尚品质，弘扬英烈精神。 -/
def norm_25cd46befd3f_13 : Norm := ⟨"烈士纪念设施保护单位", "组织各类烈士纪念活动，并制定专门宣传计划，宣传烈士英雄事迹、献身精神和高尚品质，弘扬英烈精神", .require⟩
theorem cases_25cd46befd3f_13 : Cases norm_25cd46befd3f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　烈士纪念设施保护单位应当积极推动符合条件的烈士纪念设施纳入红色旅游等相关发展规划、各级爱国主义教育基地、国防教育基地和红色旅游景点，相关单位应予支持配合。 -/
def norm_25cd46befd3f_14 : Norm := ⟨"烈士纪念设施保护单位", "积极推动符合条件的烈士纪念设施纳入红色旅游等相关发展规划、各级爱国主义教育基地、国防教育基地和红色旅游景点，相关单位应予支持配合", .require⟩
theorem cases_25cd46befd3f_14 : Cases norm_25cd46befd3f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　烈士纪念设施保护单位应当健全瞻仰凭吊服务、讲解接待、岗位责任、安全管理等管理制度和工作规范，维护烈士纪念设施的安全以及纪念、瞻仰、悼念烈士活动秩序。 -/
def norm_25cd46befd3f_15 : Norm := ⟨"烈士纪念设施保护单位", "健全瞻仰凭吊服务、讲解接待、岗位责任、安全管理等管理制度和工作规范，维护烈士纪念设施的安全以及纪念、瞻仰、悼念烈士活动秩序", .require⟩
theorem cases_25cd46befd3f_15 : Cases norm_25cd46befd3f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　烈士纪念设施保护单位应当引入志愿者服务，鼓励社会各界志愿者、退役军人、烈士近亲属、专家学者和青年学生担任义务讲解员、文明引导员，参与烈士纪念设施保护工作，相关单位应予支持配合。 -/
def norm_25cd46befd3f_16 : Norm := ⟨"烈士纪念设施保护单位", "引入志愿者服务，鼓励社会各界志愿者、退役军人、烈士近亲属、专家学者和青年学生担任义务讲解员、文明引导员，参与烈士纪念设施保护工作，相关单位应予支持配合", .require⟩
theorem cases_25cd46befd3f_16 : Cases norm_25cd46befd3f_16 .aligned .opposed := obligation _ _

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
-/
/- 原文节选　第十二条　企业应当接纳职业院校学生实习和教师实践，安排专业人员对上岗实习的学生、实践的教师进行安全培训，并在实习、实践期间给予指导。 -/
def norm_68c7473b2872_12 : Norm := ⟨"企业", "接纳职业院校学生实习和教师实践，安排专业人员对上岗实习的学生、实践的教师进行安全培训，并在实习、实践期间给予指导", .require⟩
theorem cases_68c7473b2872_12 : Cases norm_68c7473b2872_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　行业组织应当引导和鼓励本行业企业与职业院校开展校企合作，并发挥行业资源、技术、信息等优势，参与校企合作项目的评估、职业技能鉴定及相关管理工作。 -/
def norm_68c7473b2872_14 : Norm := ⟨"行业组织", "引导和鼓励本行业企业与职业院校开展校企合作，并发挥行业资源、技术、信息等优势，参与校企合作项目的评估、职业技能鉴定及相关管理工作", .require⟩
theorem cases_68c7473b2872_14 : Cases norm_68c7473b2872_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　教育行政部门应当引导和鼓励本行政区域内的职业院校与相关企业开展职业教育校企合作，并通过宣传职业教育发展政策、建立信息资源共享网络等形式，为职业教育校企合作提供指导、帮助等服务。 -/
def norm_68c7473b2872_17 : Norm := ⟨"教育行政部门", "引导和鼓励本行政区域内的职业院校与相关企业开展职业教育校企合作，并通过宣传职业教育发展政策、建立信息资源共享网络等形式，为职业教育校企合作提供指导、帮助等服务", .require⟩
theorem cases_68c7473b2872_17 : Cases norm_68c7473b2872_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　人力资源和社会保障行政部门应当加强人力资源开发公共信息网络建设，建立人力资源市场信息服务体系，为职业院校和企业提供人才培养、就业指导等服务。 -/
def norm_68c7473b2872_18 : Norm := ⟨"人力资源和社会保障行政部门", "加强人力资源开发公共信息网络建设，建立人力资源市场信息服务体系，为职业院校和企业提供人才培养、就业指导等服务", .require⟩
theorem cases_68c7473b2872_18 : Cases norm_68c7473b2872_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　科学技术行政部门应当对经评估认定为校企合作良好的企业，在科学研究和技术开发等方面优先给予资金支持。 -/
def norm_68c7473b2872_20 : Norm := ⟨"科学技术行政部门", "对经评估认定为校企合作良好的企业，在科学研究和技术开发等方面优先给予资金支持", .require⟩
theorem cases_68c7473b2872_20 : Cases norm_68c7473b2872_20 .aligned .opposed := obligation _ _

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
-/
/- 原文节选　第六条　传统地方戏剧有关行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，为传统地方戏剧院团和从业人员提供创作表演、宣传培训、权益保障等服务。 -/
def norm_16727c12d46f_6 : Norm := ⟨"传统地方戏剧有关行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，为传统地方戏剧院团和从业人员提供创作表演、宣传培训、权益保障等服务", .require⟩
theorem cases_16727c12d46f_6 : Cases norm_16727c12d46f_6 .aligned .opposed := obligation _ _

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
-/
/- 原文节选　第五条　公安部门应当开展依法养犬、文明养犬的宣传教育，公布养犬管理和服务的有关信息，受理公众咨询、求助，为公众提供养犬信息服务，建立养犬管理和服务的电子信息系统，与其他相关行政管理部门实行养犬登记、免疫和处罚等信息共享。 -/
def norm_4695495632b4_5 : Norm := ⟨"公安部门", "开展依法养犬、文明养犬的宣传教育，公布养犬管理和服务的有关信息，受理公众咨询、求助，为公众提供养犬信息服务，建立养犬管理和服务的电子信息系统，与其他相关行政管理部门实行养犬登记、免疫和处罚等信息共享", .require⟩
theorem cases_4695495632b4_5 : Cases norm_4695495632b4_5 .aligned .opposed := obligation _ _

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当落实党对立法工作的全面领导，紧扣全市中心工作，统筹协调开展立法工作，坚持立法重大事项向市委报告制度，确保立法工作充分体现党的主张、反映人民意志。 -/
def norm_578ea3df8164_5 : Norm := ⟨"市人民代表大会及其常务委员会", "落实党对立法工作的全面领导，紧扣全市中心工作，统筹协调开展立法工作，坚持立法重大事项向市委报告制度，确保立法工作充分体现党的主张、反映人民意志", .require⟩
theorem cases_578ea3df8164_5 : Cases norm_578ea3df8164_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_578ea3df8164_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_578ea3df8164_6 : Cases norm_578ea3df8164_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民代表大会常务委员会法制工作委员会应当会同市人民代表大会专门委员会、常务委员会有关工作机构和市司法行政机关进行征询、调研、评估、论证，拟定立法规划和立法计划项目，征求省人民代表大会常务委员会有关工作机构的意见，形成立法规划和立法计划草案。 -/
def norm_578ea3df8164_14 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "会同市人民代表大会专门委员会、常务委员会有关工作机构和市司法行政机关进行征询、调研、评估、论证，拟定立法规划和立法计划项目，征求省人民代表大会常务委员会有关工作机构的意见，形成立法规划和立法计划草案", .require⟩
theorem cases_578ea3df8164_14 : Cases norm_578ea3df8164_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　有关机关和部门应当按照立法计划，做好地方性法规的起草工作。 -/
def norm_578ea3df8164_15 : Norm := ⟨"有关机关和部门", "按照立法计划，做好地方性法规的起草工作", .require⟩
theorem cases_578ea3df8164_15 : Cases norm_578ea3df8164_15 .aligned .opposed := obligation _ _

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
-/
/- 原文节选　第六条　城乡规划主管部门应当开展规划研究，鼓励采用先进的科学技术，加强地理信息和各类城乡规划数据库的建设和管理，加强城乡规划档案管理，提高城乡规划实施及监督管理的效能。 -/
def norm_9bed9089730c_6 : Norm := ⟨"城乡规划主管部门", "开展规划研究，鼓励采用先进的科学技术，加强地理信息和各类城乡规划数据库的建设和管理，加强城乡规划档案管理，提高城乡规划实施及监督管理的效能", .require⟩
theorem cases_9bed9089730c_6 : Cases norm_9bed9089730c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城乡规划主管部门应当依据国家和省有关技术规定，组织制定城乡规划管理技术规定，报市人民政府批准后公布实施。 -/
def norm_9bed9089730c_9 : Norm := ⟨"市城乡规划主管部门", "依据国家和省有关技术规定，组织制定城乡规划管理技术规定，报市人民政府批准后公布实施", .require⟩
theorem cases_9bed9089730c_9 : Cases norm_9bed9089730c_9 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　城乡规划主管部门应当建立城乡规划监督检查和信息公开、查询制度，依法公布建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的核发及规划核实等情况，方便利害关系人和公众查阅和监督。 -/
def norm_9bed9089730c_65 : Norm := ⟨"城乡规划主管部门", "建立城乡规划监督检查和信息公开、查询制度，依法公布建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的核发及规划核实等情况，方便利害关系人和公众查阅和监督", .require⟩
theorem cases_9bed9089730c_65 : Cases norm_9bed9089730c_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　建设单位应当制作建设项目公示牌，在施工现场和房屋销售场所向社会公示建设工程规划许可证及经审定的修建性详细规划、建设工程设计方案总平面图，接受社会监督。 -/
def norm_9bed9089730c_66 : Norm := ⟨"建设单位", "制作建设项目公示牌，在施工现场和房屋销售场所向社会公示建设工程规划许可证及经审定的修建性详细规划、建设工程设计方案总平面图，接受社会监督", .require⟩
theorem cases_9bed9089730c_66 : Cases norm_9bed9089730c_66 .aligned .opposed := obligation _ _

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
-/
/- 原文节选　第五条　城市人民政府应当将发展城市供水事业纳入国民经济和社会发展计划，制定有利于城市供水、节约用水的政策，城市维护建设资金要明确一定的比例专项用于管网的改造，保证城市正常供水。 -/
def norm_fa176c358cbc_5 : Norm := ⟨"城市人民政府", "将发展城市供水事业纳入国民经济和社会发展计划，制定有利于城市供水、节约用水的政策，城市维护建设资金要明确一定的比例专项用于管网的改造，保证城市正常供水", .require⟩
theorem cases_fa176c358cbc_5 : Cases norm_fa176c358cbc_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市供水企业应当设置水质检测机构，建立、健全水质检测制度。 -/
def norm_fa176c358cbc_9 : Norm := ⟨"城市供水企业", "设置水质检测机构，建立、健全水质检测制度", .require⟩
theorem cases_fa176c358cbc_9 : Cases norm_fa176c358cbc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市供水企业应当按规定在供水输配水管网上设立供水水压测压点，做好供水水压监测工作，确保供水水压符合国家标准。 -/
def norm_fa176c358cbc_19 : Norm := ⟨"城市供水企业", "按规定在供水输配水管网上设立供水水压测压点，做好供水水压监测工作，确保供水水压符合国家标准", .require⟩
theorem cases_fa176c358cbc_19 : Cases norm_fa176c358cbc_19 .aligned .opposed := obligation _ _

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
-/
/- 原文节选　第二十六条　项目建设单位应当承担其投资建设的供热设施保修期内的管理、调试、维修、更换等责任。 -/
def norm_f0c5a083d1f8_26 : Norm := ⟨"项目建设单位", "承担其投资建设的供热设施保修期内的管理、调试、维修、更换等责任", .require⟩
theorem cases_f0c5a083d1f8_26 : Cases norm_f0c5a083d1f8_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市供热主管部门应当建立供热监管信息平台，实现热源、热网、热用户室温监测数据的综合应用和数据共享。 -/
def norm_f0c5a083d1f8_33 : Norm := ⟨"城市供热主管部门", "建立供热监管信息平台，实现热源、热网、热用户室温监测数据的综合应用和数据共享", .require⟩
theorem cases_f0c5a083d1f8_33 : Cases norm_f0c5a083d1f8_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　建设单位应当与供热单位签订合同。 -/
def norm_f0c5a083d1f8_42 : Norm := ⟨"建设单位", "与供热单位签订合同", .require⟩
theorem cases_f0c5a083d1f8_42 : Cases norm_f0c5a083d1f8_42 .aligned .opposed := obligation _ _

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
-/
/- 原文节选　第二十五条　运营企业应当遵守行业服务规范，诚信经营、安全运营，制定和实施作业计划，合理调度运营车辆和从业人员，保障社会公众的正常出行。 -/
def norm_ff77a28c0f33_25 : Norm := ⟨"运营企业", "遵守行业服务规范，诚信经营、安全运营，制定和实施作业计划，合理调度运营车辆和从业人员，保障社会公众的正常出行", .require⟩
theorem cases_ff77a28c0f33_25 : Cases norm_ff77a28c0f33_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　运营企业应当制定运营安全操作规程。 -/
def norm_ff77a28c0f33_37 : Norm := ⟨"运营企业", "制定运营安全操作规程", .require⟩
theorem cases_ff77a28c0f33_37 : Cases norm_ff77a28c0f33_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　运营企业应当建立运营车辆安全管理制度和城市公共汽车客运设施、设备维护保养制度，定期对运营车辆、设施、设备进行检测、维护、更新，确保运营安全。 -/
def norm_ff77a28c0f33_38 : Norm := ⟨"运营企业", "建立运营车辆安全管理制度和城市公共汽车客运设施、设备维护保养制度，定期对运营车辆、设施、设备进行检测、维护、更新，确保运营安全", .require⟩
theorem cases_ff77a28c0f33_38 : Cases norm_ff77a28c0f33_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　运营企业应当在运营车辆和客运场站醒目位置设置安全警示标志、安全疏散示意图等，并且为运营车辆配备符合标准的灭火器、安全锤等安全应急设备，保证安全应急设备处于良好状态。 -/
def norm_ff77a28c0f33_39 : Norm := ⟨"运营企业", "在运营车辆和客运场站醒目位置设置安全警示标志、安全疏散示意图等，并且为运营车辆配备符合标准的灭火器、安全锤等安全应急设备，保证安全应急设备处于良好状态", .require⟩
theorem cases_ff77a28c0f33_39 : Cases norm_ff77a28c0f33_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市公共汽车客运管理机构应当建立定期检查和随机抽检的监督检查制度，对运营企业进行监督检查，维护正常运营秩序，保障运营服务质量。 -/
def norm_ff77a28c0f33_45 : Norm := ⟨"城市公共汽车客运管理机构", "建立定期检查和随机抽检的监督检查制度，对运营企业进行监督检查，维护正常运营秩序，保障运营服务质量", .require⟩
theorem cases_ff77a28c0f33_45 : Cases norm_ff77a28c0f33_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市公共汽车客运管理机构应当建立运营企业服务质量评价制度，每年度对运营企业的服务质量进行评价并且向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和授予线路运营权的重要依据。 -/
def norm_ff77a28c0f33_46 : Norm := ⟨"城市公共汽车客运管理机构", "建立运营企业服务质量评价制度，每年度对运营企业的服务质量进行评价并且向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和授予线路运营权的重要依据", .require⟩
theorem cases_ff77a28c0f33_46 : Cases norm_ff77a28c0f33_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　城市公共汽车客运管理机构和运营企业应当分别建立服务投诉受理制度并且向社会公布，及时核查处理投诉事项，在五个工作日内将处理结果告知投诉人。 -/
def norm_ff77a28c0f33_47 : Norm := ⟨"城市公共汽车客运管理机构和运营企业", "分别建立服务投诉受理制度并且向社会公布，及时核查处理投诉事项，在五个工作日内将处理结果告知投诉人", .require⟩
theorem cases_ff77a28c0f33_47 : Cases norm_ff77a28c0f33_47 .aligned .opposed := obligation _ _

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
-/
/- 原文节选　第四条　各级人民政府应当加强对市容和环境卫生工作的领导、组织、协调和监督。 -/
def norm_2b7615f24642_4 : Norm := ⟨"各级人民政府", "加强对市容和环境卫生工作的领导、组织、协调和监督", .require⟩
theorem cases_2b7615f24642_4 : Cases norm_2b7615f24642_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级城市管理行政主管部门应当对责任人进行业务指导，督促责任人做好责任区内的市容和环境卫生工作。 -/
def norm_2b7615f24642_16 : Norm := ⟨"各级城市管理行政主管部门", "对责任人进行业务指导，督促责任人做好责任区内的市容和环境卫生工作", .require⟩
theorem cases_2b7615f24642_16 : Cases norm_2b7615f24642_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当积极推行环境卫生作业用工制度的改革，增强环境卫生事业发展活力。 -/
def norm_2b7615f24642_44 : Norm := ⟨"各级人民政府", "积极推行环境卫生作业用工制度的改革，增强环境卫生事业发展活力", .require⟩
theorem cases_2b7615f24642_44 : Cases norm_2b7615f24642_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当有计划地改进燃料结构，发展城市燃气和其他清洁能源。 -/
def norm_2b7615f24642_45 : Norm := ⟨"各级人民政府", "有计划地改进燃料结构，发展城市燃气和其他清洁能源", .require⟩
theorem cases_2b7615f24642_45 : Cases norm_2b7615f24642_45 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　城市管理行政主管部门应当根据环境卫生专业规划及环境卫生设施设置标准，组织建设公共厕所、垃圾转运站、垃圾、粪便处理厂（场）等环境卫生设施。 -/
def norm_2b7615f24642_63 : Norm := ⟨"城市管理行政主管部门", "根据环境卫生专业规划及环境卫生设施设置标准，组织建设公共厕所、垃圾转运站、垃圾、粪便处理厂（场）等环境卫生设施", .require⟩
theorem cases_2b7615f24642_63 : Cases norm_2b7615f24642_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　环境卫生设施的管理单位或个人应当做好环境卫生设施的维修、保养工作，保持其整洁、完好。 -/
def norm_2b7615f24642_67 : Norm := ⟨"环境卫生设施的管理单位或个人", "做好环境卫生设施的维修、保养工作，保持其整洁、完好", .require⟩
theorem cases_2b7615f24642_67 : Cases norm_2b7615f24642_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　任何单位和个人不得擅自关闭、闲置、拆除、迁移、改建环境卫生设施。 -/
def norm_2b7615f24642_69 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置、拆除、迁移、改建环境卫生设施", .forbid⟩
theorem cases_2b7615f24642_69 : Cases norm_2b7615f24642_69 .opposed .aligned := prohibition _ _

/- 原文节选　第七十条　任何单位和个人不得盗窃、损坏环境卫生设施及其附属设施。 -/
def norm_2b7615f24642_70 : Norm := ⟨"任何单位和个人", "盗窃、损坏环境卫生设施及其附属设施", .forbid⟩
theorem cases_2b7615f24642_70 : Cases norm_2b7615f24642_70 .opposed .aligned := prohibition _ _

/- 原文节选　第八十条　城市管理行政主管部门应当建立举报制度，实行执法责任制度和执法过错责任追究制度，受理对城市管理行政执法人员违法失职行为的投诉，追究行政执法人员的违法行政责任，保护举报人的人身权利和其他合法权益。 -/
def norm_2b7615f24642_80 : Norm := ⟨"城市管理行政主管部门", "建立举报制度，实行执法责任制度和执法过错责任追究制度，受理对城市管理行政执法人员违法失职行为的投诉，追究行政执法人员的违法行政责任，保护举报人的人身权利和其他合法权益", .require⟩
theorem cases_2b7615f24642_80 : Cases norm_2b7615f24642_80 .aligned .opposed := obligation _ _

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
-/
/- 原文节选　第十八条　排水单位和个人应当依法按月足额缴纳污水处理费。 -/
def norm_b6fa0ff1c522_18 : Norm := ⟨"排水单位和个人", "依法按月足额缴纳污水处理费", .require⟩
theorem cases_b6fa0ff1c522_18 : Cases norm_b6fa0ff1c522_18 .aligned .opposed := obligation _ _

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
-/
/- 原文节选　第十四条　市住房城乡建设部门应当会同有关部门建立市级城市更新项目库。 -/
def norm_6e7ba13f4f1d_14 : Norm := ⟨"市住房城乡建设部门", "会同有关部门建立市级城市更新项目库", .require⟩
theorem cases_6e7ba13f4f1d_14 : Cases norm_6e7ba13f4f1d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市住房城乡建设部门应当会同市有关部门编制市级城市更新年度实施计划，经市城市更新专家委员会论证后，报市人民政府批准后公布实施。 -/
def norm_6e7ba13f4f1d_15 : Norm := ⟨"市住房城乡建设部门", "会同市有关部门编制市级城市更新年度实施计划，经市城市更新专家委员会论证后，报市人民政府批准后公布实施", .require⟩
theorem cases_6e7ba13f4f1d_15 : Cases norm_6e7ba13f4f1d_15 .aligned .opposed := obligation _ _

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
-/
/- 原文节选　第五条　城市人民政府应当把城市绿化作为城市建设的重要组成部分，纳入国民经济和社会发展计划。 -/
def norm_1639ddf492bc_5 : Norm := ⟨"城市人民政府", "把城市绿化作为城市建设的重要组成部分，纳入国民经济和社会发展计划", .require⟩
theorem cases_1639ddf492bc_5 : Cases norm_1639ddf492bc_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自占用城市绿化用地，已被占用的由城市人民政府城市绿化行政主管部门责令限期归还。 -/
def norm_1639ddf492bc_19 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地，已被占用的由城市人民政府城市绿化行政主管部门责令限期归还", .forbid⟩
theorem cases_1639ddf492bc_19 : Cases norm_1639ddf492bc_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得擅自砍伐或移植城市树木。 -/
def norm_1639ddf492bc_20 : Norm := ⟨"任何单位和个人", "擅自砍伐或移植城市树木", .forbid⟩
theorem cases_1639ddf492bc_20 : Cases norm_1639ddf492bc_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　城市的绿化管理单位应当建立健全管理制度，定期维护绿化设施，做好病虫害的防治工作，保持树木、花草繁茂和绿化设施完好。 -/
def norm_1639ddf492bc_21 : Norm := ⟨"城市的绿化管理单位", "建立健全管理制度，定期维护绿化设施，做好病虫害的防治工作，保持树木、花草繁茂和绿化设施完好", .require⟩
theorem cases_1639ddf492bc_21 : Cases norm_1639ddf492bc_21 .aligned .opposed := obligation _ _

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
-/
/- 原文节选　第十一条　市生态环境主管部门应当会同有关部门、行业协会，制定化工、工业涂装、包装印刷、家具制造等重点行业的挥发性有机物污染防治技术规范，引导企业逐步采用低挥发性有机物含量的产品，控制气态污染物的排放。 -/
def norm_fe6e45bc579f_11 : Norm := ⟨"市生态环境主管部门", "会同有关部门、行业协会，制定化工、工业涂装、包装印刷、家具制造等重点行业的挥发性有机物污染防治技术规范，引导企业逐步采用低挥发性有机物含量的产品，控制气态污染物的排放", .require⟩
theorem cases_fe6e45bc579f_11 : Cases norm_fe6e45bc579f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照标准和要求在施工工地安装远程视频监控和扬尘在线监测设施，与建设、生态环境等主管部门的监控系统联网并保持正常运行。 -/
def norm_fe6e45bc579f_15 : Norm := ⟨"建设单位", "按照标准和要求在施工工地安装远程视频监控和扬尘在线监测设施，与建设、生态环境等主管部门的监控系统联网并保持正常运行", .require⟩
theorem cases_fe6e45bc579f_15 : Cases norm_fe6e45bc579f_15 .aligned .opposed := obligation _ _

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
-/
/- 原文节选　第九条　高等学校及中等规模以上学校应当设立专门的安全保卫机构，配备专门的安全保卫人员和设备。 -/
def norm_a968ed3179a0_9 : Norm := ⟨"高等学校及中等规模以上学校", "设立专门的安全保卫机构，配备专门的安全保卫人员和设备", .require⟩
theorem cases_a968ed3179a0_9 : Cases norm_a968ed3179a0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　学校应当制定学期、学年安全教育计划，开设安全教育课，配备必要的安全教育教材，每学期安全教育课时折合不少于8课时。 -/
def norm_a968ed3179a0_11 : Norm := ⟨"学校", "制定学期、学年安全教育计划，开设安全教育课，配备必要的安全教育教材，每学期安全教育课时折合不少于8课时", .require⟩
theorem cases_a968ed3179a0_11 : Cases norm_a968ed3179a0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育行政部门应当制定学校安全工作考核目标，建立学校安全工作责任制和事故责任追究制，对学校安全工作进行检查指导，督促学校建立健全并落实安全管理制度。 -/
def norm_a968ed3179a0_13 : Norm := ⟨"教育行政部门", "制定学校安全工作考核目标，建立学校安全工作责任制和事故责任追究制，对学校安全工作进行检查指导，督促学校建立健全并落实安全管理制度", .require⟩
theorem cases_a968ed3179a0_13 : Cases norm_a968ed3179a0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育行政部门应当将安全教育列入教育教学计划，定期开展学校安全保卫人员的培训教育活动，根据学校安全教育需要,聘请公安、消防、地震、电力等有关专家组成学校安全教育专家库,定期组织专家对学校开展专业安全教育，指导学校对学生进行安全教育。 -/
def norm_a968ed3179a0_14 : Norm := ⟨"教育行政部门", "将安全教育列入教育教学计划，定期开展学校安全保卫人员的培训教育活动，根据学校安全教育需要,聘请公安、消防、地震、电力等有关专家组成学校安全教育专家库,定期组织专家对学校开展专业安全教育，指导学校对学生进行安全教育", .require⟩
theorem cases_a968ed3179a0_14 : Cases norm_a968ed3179a0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校举办者和学校不得采购、使用无生产许可证或者无相关安全性能证明的教育教学设备和生活用品、用具。 -/
def norm_a968ed3179a0_17 : Norm := ⟨"学校举办者和学校", "采购、使用无生产许可证或者无相关安全性能证明的教育教学设备和生活用品、用具", .forbid⟩
theorem cases_a968ed3179a0_17 : Cases norm_a968ed3179a0_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　有寄宿生的学校应当制定住宿学生安全管理措施，指定教职工专门负责住宿学生的生活管理和安全保卫工作。 -/
def norm_a968ed3179a0_22 : Norm := ⟨"有寄宿生的学校", "制定住宿学生安全管理措施，指定教职工专门负责住宿学生的生活管理和安全保卫工作", .require⟩
theorem cases_a968ed3179a0_22 : Cases norm_a968ed3179a0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当协助学校建立联防机制，把学校及周边地区作为重点治安巡逻区域，在情况复杂的学校周边设立治安岗亭或者执勤点，对发生在校园及周边侵害师生人身、财产权利的刑事和治安案件实行专案专人责任制。 -/
def norm_a968ed3179a0_26 : Norm := ⟨"公安机关", "协助学校建立联防机制，把学校及周边地区作为重点治安巡逻区域，在情况复杂的学校周边设立治安岗亭或者执勤点，对发生在校园及周边侵害师生人身、财产权利的刑事和治安案件实行专案专人责任制", .require⟩
theorem cases_a968ed3179a0_26 : Cases norm_a968ed3179a0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　食品药品监督行政部门应当对学校食堂的食品安全状况进行监督检查，并实施监督抽验。 -/
def norm_a968ed3179a0_28 : Norm := ⟨"食品药品监督行政部门", "对学校食堂的食品安全状况进行监督检查，并实施监督抽验", .require⟩
theorem cases_a968ed3179a0_28 : Cases norm_a968ed3179a0_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　卫生行政部门应当对学校的生活饮用水卫生状况进行监督检查，指导学校保障生活饮用水卫生，对学校传染病防控工作进行监督检查，督促学校落实各项防控措施。 -/
def norm_a968ed3179a0_29 : Norm := ⟨"卫生行政部门", "对学校的生活饮用水卫生状况进行监督检查，指导学校保障生活饮用水卫生，对学校传染病防控工作进行监督检查，督促学校落实各项防控措施", .require⟩
theorem cases_a968ed3179a0_29 : Cases norm_a968ed3179a0_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学校应当投保校方责任保险。 -/
def norm_a968ed3179a0_42 : Norm := ⟨"学校", "投保校方责任保险", .require⟩
theorem cases_a968ed3179a0_42 : Cases norm_a968ed3179a0_42 .aligned .opposed := obligation _ _

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
-/
/- 原文节选　第十五条　市政设施行政主管部门应当会同规划行政主管部门组织编制桥下空间利用规划，报人民政府批准后组织实施。 -/
def norm_5357dddde63f_15 : Norm := ⟨"市政设施行政主管部门", "会同规划行政主管部门组织编制桥下空间利用规划，报人民政府批准后组织实施", .require⟩
theorem cases_5357dddde63f_15 : Cases norm_5357dddde63f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市政设施管理单位应当严格执行市政设施养护维修的技术规范，定期养护和及时维修，保障市政设施处于正常的使用状态。 -/
def norm_5357dddde63f_17 : Norm := ⟨"市政设施管理单位", "严格执行市政设施养护维修的技术规范，定期养护和及时维修，保障市政设施处于正常的使用状态", .require⟩
theorem cases_5357dddde63f_17 : Cases norm_5357dddde63f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市政设施管理单位应当加强城市道路、道路照明、桥涵设施的养护、维修和管理，定期监测、检查，保障市政设施完好。 -/
def norm_5357dddde63f_23 : Norm := ⟨"市政设施管理单位", "加强城市道路、道路照明、桥涵设施的养护、维修和管理，定期监测、检查，保障市政设施完好", .require⟩
theorem cases_5357dddde63f_23 : Cases norm_5357dddde63f_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市人民政府应当严格控制占用城市道路作为集贸市场。 -/
def norm_5357dddde63f_35 : Norm := ⟨"城市人民政府", "严格控制占用城市道路作为集贸市场", .require⟩
theorem cases_5357dddde63f_35 : Cases norm_5357dddde63f_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市政设施行政主管部门及市政设施管理单位应当对移交资料进行审核，并且对工程实体进行查验。 -/
def norm_5357dddde63f_44 : Norm := ⟨"市政设施行政主管部门及市政设施管理单位", "对移交资料进行审核，并且对工程实体进行查验", .require⟩
theorem cases_5357dddde63f_44 : Cases norm_5357dddde63f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市政设施行政主管部门应当在市政设施完成移交十五个工作日内，向社会公示接收的市政设施管理范围和管理单位，接受公众监督。 -/
def norm_5357dddde63f_47 : Norm := ⟨"市政设施行政主管部门", "在市政设施完成移交十五个工作日内，向社会公示接收的市政设施管理范围和管理单位，接受公众监督", .require⟩
theorem cases_5357dddde63f_47 : Cases norm_5357dddde63f_47 .aligned .opposed := obligation _ _

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
-/
/- 原文节选　第八条　城市管理主管部门应当会同相关部门建立建筑垃圾监管信息服务平台，实现信息共享，促进建筑垃圾处置全过程管理。 -/
def norm_72e9a35c3025_8 : Norm := ⟨"城市管理主管部门", "会同相关部门建立建筑垃圾监管信息服务平台，实现信息共享，促进建筑垃圾处置全过程管理", .require⟩
theorem cases_72e9a35c3025_8 : Cases norm_72e9a35c3025_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并报城市管理主管部门备案。 -/
def norm_72e9a35c3025_10 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并报城市管理主管部门备案", .require⟩
theorem cases_72e9a35c3025_10 : Cases norm_72e9a35c3025_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　工程施工单位应当及时清运工程施工过程中产生的建筑垃圾，并按照城市管理主管部门的规定进行利用或者处置。 -/
def norm_72e9a35c3025_11 : Norm := ⟨"工程施工单位", "及时清运工程施工过程中产生的建筑垃圾，并按照城市管理主管部门的规定进行利用或者处置", .require⟩
theorem cases_72e9a35c3025_11 : Cases norm_72e9a35c3025_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工单位不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输。 -/
def norm_72e9a35c3025_17 : Norm := ⟨"施工单位", "将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输", .forbid⟩
theorem cases_72e9a35c3025_17 : Cases norm_72e9a35c3025_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　城市管理主管部门应当根据工程建设单位的施工需求，统筹制定建筑垃圾调剂使用的处置计划。 -/
def norm_72e9a35c3025_27 : Norm := ⟨"城市管理主管部门", "根据工程建设单位的施工需求，统筹制定建筑垃圾调剂使用的处置计划", .require⟩
theorem cases_72e9a35c3025_27 : Cases norm_72e9a35c3025_27 .aligned .opposed := obligation _ _

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
-/
/- 原文节选　第五条　市建设行政主管部门应当制定全市新型墙体材料和建筑节能技术与产品应用的总体规划和年度计划，总体规划报市人民政府批准后实施。 -/
def norm_7c5832d1aa36_5 : Norm := ⟨"市建设行政主管部门", "制定全市新型墙体材料和建筑节能技术与产品应用的总体规划和年度计划，总体规划报市人民政府批准后实施", .require⟩
theorem cases_7c5832d1aa36_5 : Cases norm_7c5832d1aa36_5 .aligned .opposed := obligation _ _

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
-/
/- 原文节选　第三十条　乡（镇）人民政府应当对村庄建设中形成的有保存价值的文件、图纸、影音文件等资料及时整理归档，并且确定专人负责保管。 -/
def norm_77217e2e99d3_30 : Norm := ⟨"乡（镇）人民政府", "对村庄建设中形成的有保存价值的文件、图纸、影音文件等资料及时整理归档，并且确定专人负责保管", .require⟩
theorem cases_77217e2e99d3_30 : Cases norm_77217e2e99d3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　村民委员会应当加强对村庄基础设施、公共设施的后期管理，指定专人负责管护工作，明确管护责任，确保建筑和设施的正常使用。 -/
def norm_77217e2e99d3_32 : Norm := ⟨"村民委员会", "加强对村庄基础设施、公共设施的后期管理，指定专人负责管护工作，明确管护责任，确保建筑和设施的正常使用", .require⟩
theorem cases_77217e2e99d3_32 : Cases norm_77217e2e99d3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村民委员会应当建立村庄保洁制度，就村庄保洁事项与提供清洁服务的单位和个人进行约定，向其支付劳务报酬，并且对其工作情况进行监督。 -/
def norm_77217e2e99d3_33 : Norm := ⟨"村民委员会", "建立村庄保洁制度，就村庄保洁事项与提供清洁服务的单位和个人进行约定，向其支付劳务报酬，并且对其工作情况进行监督", .require⟩
theorem cases_77217e2e99d3_33 : Cases norm_77217e2e99d3_33 .aligned .opposed := obligation _ _

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
-/
/- 原文节选　第六条　市人民政府应当组织开展全市气象灾害风险区域调查，建立气象灾害数据库，编制气象灾害防御规划并负责组织实施。 -/
def norm_f1b305a135e4_6 : Norm := ⟨"市人民政府", "组织开展全市气象灾害风险区域调查，建立气象灾害数据库，编制气象灾害防御规划并负责组织实施", .require⟩
theorem cases_f1b305a135e4_6 : Cases norm_f1b305a135e4_6 .aligned .opposed := obligation _ _

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
-/
/- 原文节选　第六条　各级人民政府应当逐年增加对水利工程建设的投入。 -/
def norm_5c1e708df34f_6 : Norm := ⟨"各级人民政府", "逐年增加对水利工程建设的投入", .require⟩
theorem cases_5c1e708df34f_6 : Cases norm_5c1e708df34f_6 .aligned .opposed := obligation _ _

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
-/
/- 原文节选　第七条　市人民政府水行政主管部门应当根据本行政区域国民经济、社会发展需要和水资源的承载能力，会同有关部门编制水资源综合规划，报本级人民政府批准，并报省人民政府水行政主管部门备案。 -/
def norm_f0d16e0372f3_7 : Norm := ⟨"市人民政府水行政主管部门", "根据本行政区域国民经济、社会发展需要和水资源的承载能力，会同有关部门编制水资源综合规划，报本级人民政府批准，并报省人民政府水行政主管部门备案", .require⟩
theorem cases_f0d16e0372f3_7 : Cases norm_f0d16e0372f3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　纳入计划管理的用水单位应当于每年12月10日前向水行政主管部门申请下一年度用水计划。 -/
def norm_f0d16e0372f3_15 : Norm := ⟨"纳入计划管理的用水单位", "于每年12月10日前向水行政主管部门申请下一年度用水计划", .require⟩
theorem cases_f0d16e0372f3_15 : Cases norm_f0d16e0372f3_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　取水单位应当指定部门或者人员，负责节约用水工作，制定节约用水计划，建立节约用水责任制，完善用水记录和用水统计，定期进行水平衡测试。 -/
def norm_f0d16e0372f3_23 : Norm := ⟨"取水单位", "指定部门或者人员，负责节约用水工作，制定节约用水计划，建立节约用水责任制，完善用水记录和用水统计，定期进行水平衡测试", .require⟩
theorem cases_f0d16e0372f3_23 : Cases norm_f0d16e0372f3_23 .aligned .opposed := obligation _ _

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
-/
/- 原文节选　第五条　市和沿河县（区）人民政府应当逐步加大对滏阳河河道建设和管理的投入。 -/
def norm_f146e5a771be_5 : Norm := ⟨"市和沿河县（区）人民政府", "逐步加大对滏阳河河道建设和管理的投入", .require⟩
theorem cases_f146e5a771be_5 : Cases norm_f146e5a771be_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和县（区）人民政府水行政主管部门应当建立对滏阳河沿线定期巡视排查制度，及时发现并查处各类危及滏阳河水体、设施的行为。 -/
def norm_f146e5a771be_6 : Norm := ⟨"市和县（区）人民政府水行政主管部门", "建立对滏阳河沿线定期巡视排查制度，及时发现并查处各类危及滏阳河水体、设施的行为", .require⟩
theorem cases_f146e5a771be_6 : Cases norm_f146e5a771be_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府水行政主管部门应当做好滏阳河水质的动态监测，发现问题及时报告市人民政府采取治理措施，并通报市人民政府环境保护行政主管部门。 -/
def norm_f146e5a771be_22 : Norm := ⟨"市人民政府水行政主管部门", "做好滏阳河水质的动态监测，发现问题及时报告市人民政府采取治理措施，并通报市人民政府环境保护行政主管部门", .require⟩
theorem cases_f146e5a771be_22 : Cases norm_f146e5a771be_22 .aligned .opposed := obligation _ _

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
-/
/- 原文节选　第二十二条　燃气经营者应当在营业厅、企业网站公示业务流程、服务承诺、办理时限、收费标准和服务热线等信息。 -/
def norm_d2e797ab5d2c_22 : Norm := ⟨"燃气经营者", "在营业厅、企业网站公示业务流程、服务承诺、办理时限、收费标准和服务热线等信息", .require⟩
theorem cases_d2e797ab5d2c_22 : Cases norm_d2e797ab5d2c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　燃气经营者应当与燃气用户签订供气用气合同，明确双方的权利和义务，并建立燃气用户档案。 -/
def norm_d2e797ab5d2c_24 : Norm := ⟨"燃气经营者", "与燃气用户签订供气用气合同，明确双方的权利和义务，并建立燃气用户档案", .require⟩
theorem cases_d2e797ab5d2c_24 : Cases norm_d2e797ab5d2c_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　燃气行政主管部门应当会同有关部门制定燃气安全事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报本级人民政府批准。 -/
def norm_d2e797ab5d2c_34 : Norm := ⟨"燃气行政主管部门", "会同有关部门制定燃气安全事故应急预案，明确应急机构的组成、职责、应急行动方案等内容，报本级人民政府批准", .require⟩
theorem cases_d2e797ab5d2c_34 : Cases norm_d2e797ab5d2c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营者应当成立专门安全管理机构，建立安全教育、风险管控、隐患排查、安全防护、维修保养、事故抢险抢修等制度。 -/
def norm_d2e797ab5d2c_36 : Norm := ⟨"燃气经营者", "成立专门安全管理机构，建立安全教育、风险管控、隐患排查、安全防护、维修保养、事故抢险抢修等制度", .require⟩
theorem cases_d2e797ab5d2c_36 : Cases norm_d2e797ab5d2c_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，在重要燃气设施显著位置、地下燃气管道上方（地面）设置明显的安全警示标志，并配备专职人员定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_d2e797ab5d2c_40 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，在重要燃气设施显著位置、地下燃气管道上方（地面）设置明显的安全警示标志，并配备专职人员定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_d2e797ab5d2c_40 : Cases norm_d2e797ab5d2c_40 .aligned .opposed := obligation _ _

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
-/
/- 原文节选　第十七条　电动自行车安全管理相关部门应当建立电动自行车安全投诉和举报制度，公布投诉、举报电话，对接到的投诉、举报在七个工作日内给予答复。 -/
def norm_780e22bf05d0_17 : Norm := ⟨"电动自行车安全管理相关部门", "建立电动自行车安全投诉和举报制度，公布投诉、举报电话，对接到的投诉、举报在七个工作日内给予答复", .require⟩
theorem cases_780e22bf05d0_17 : Cases norm_780e22bf05d0_17 .aligned .opposed := obligation _ _

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
-/
/- 原文节选　第九条　建设单位应当委托具有相应资质的建筑设计单位对电梯安装、运行所涉及的建筑结构进行设计。 -/
def norm_27b225a0a9f6_9 : Norm := ⟨"建设单位", "委托具有相应资质的建筑设计单位对电梯安装、运行所涉及的建筑结构进行设计", .require⟩
theorem cases_27b225a0a9f6_9 : Cases norm_27b225a0a9f6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　电梯销售单位应当建立并且执行检查验收和销售记录制度，随附其产品质量合格证明、安装以及使用维护保养说明等相关技术资料。 -/
def norm_27b225a0a9f6_10 : Norm := ⟨"电梯销售单位", "建立并且执行检查验收和销售记录制度，随附其产品质量合格证明、安装以及使用维护保养说明等相关技术资料", .require⟩
theorem cases_27b225a0a9f6_10 : Cases norm_27b225a0a9f6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电梯使用管理单位应当在电梯投入使用前或者投入使用后三十日内，向电梯所在地负责特种设备使用登记的部门办理使用登记。 -/
def norm_27b225a0a9f6_18 : Norm := ⟨"电梯使用管理单位", "在电梯投入使用前或者投入使用后三十日内，向电梯所在地负责特种设备使用登记的部门办理使用登记", .require⟩
theorem cases_27b225a0a9f6_18 : Cases norm_27b225a0a9f6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　电梯使用管理单位应当设置安全管理机构或者配备专职安全管理人员。 -/
def norm_27b225a0a9f6_21 : Norm := ⟨"电梯使用管理单位", "设置安全管理机构或者配备专职安全管理人员", .require⟩
theorem cases_27b225a0a9f6_21 : Cases norm_27b225a0a9f6_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　电梯使用管理单位和维护保养单位应当制定电梯事故应急预案，每年至少组织一次救援演练。 -/
def norm_27b225a0a9f6_38 : Norm := ⟨"电梯使用管理单位和维护保养单位", "制定电梯事故应急预案，每年至少组织一次救援演练", .require⟩
theorem cases_27b225a0a9f6_38 : Cases norm_27b225a0a9f6_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　特种设备安全监督管理部门应当依法实施监督检查，发现违法行为或者事故隐患的，及时处理。 -/
def norm_27b225a0a9f6_43 : Norm := ⟨"特种设备安全监督管理部门", "依法实施监督检查，发现违法行为或者事故隐患的，及时处理", .require⟩
theorem cases_27b225a0a9f6_43 : Cases norm_27b225a0a9f6_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市级特种设备安全监督管理部门应当建立电梯安全信息化系统，采集、统计、分析电梯困人故障等有关数据，运用大数据、物联网等信息技术，建立以故障率、使用寿命为主要指标的电梯质量安全评价和电梯全生命周期质量安全追溯体系，开展电梯全生命周期大数据风险监测，及时发布预警信息。 -/
def norm_27b225a0a9f6_45 : Norm := ⟨"市级特种设备安全监督管理部门", "建立电梯安全信息化系统，采集、统计、分析电梯困人故障等有关数据，运用大数据、物联网等信息技术，建立以故障率、使用寿命为主要指标的电梯质量安全评价和电梯全生命周期质量安全追溯体系，开展电梯全生命周期大数据风险监测，及时发布预警信息", .require⟩
theorem cases_27b225a0a9f6_45 : Cases norm_27b225a0a9f6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市特种设备安全监督管理部门和有关部门应当建立电梯安全约谈制度和企业安全信用制度。 -/
def norm_27b225a0a9f6_46 : Norm := ⟨"市特种设备安全监督管理部门和有关部门", "建立电梯安全约谈制度和企业安全信用制度", .require⟩
theorem cases_27b225a0a9f6_46 : Cases norm_27b225a0a9f6_46 .aligned .opposed := obligation _ _

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
-/
/- 原文节选　第五条　市和相关县级人民政府应当加强对磁州窑文化保护传承利用工作的组织领导，将磁州窑文化保护传承利用工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，并积极争取专项资金。 -/
def norm_d3dc80683c58_5 : Norm := ⟨"市和相关县级人民政府", "加强对磁州窑文化保护传承利用工作的组织领导，将磁州窑文化保护传承利用工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，并积极争取专项资金", .require⟩
theorem cases_d3dc80683c58_5 : Cases norm_d3dc80683c58_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和相关县级人民政府文化和旅游主管部门应当会同自然资源和规划、发展改革等部门，组织编制磁州窑文化保护发展专项规划，报本级人民政府批准实施。 -/
def norm_d3dc80683c58_7 : Norm := ⟨"市和相关县级人民政府文化和旅游主管部门", "会同自然资源和规划、发展改革等部门，组织编制磁州窑文化保护发展专项规划，报本级人民政府批准实施", .require⟩
theorem cases_d3dc80683c58_7 : Cases norm_d3dc80683c58_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立磁州窑文化资源保护名录制度。 -/
def norm_d3dc80683c58_9 : Norm := ⟨"市人民政府", "建立磁州窑文化资源保护名录制度", .require⟩
theorem cases_d3dc80683c58_9 : Cases norm_d3dc80683c58_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当对列入保护名录的不可移动磁州窑文化资源设立保护标志。 -/
def norm_d3dc80683c58_15 : Norm := ⟨"市人民政府", "对列入保护名录的不可移动磁州窑文化资源设立保护标志", .require⟩
theorem cases_d3dc80683c58_15 : Cases norm_d3dc80683c58_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和相关县级人民政府应当组织开展磁州窑文化资源的普查、整理、建档和更新等工作，建立磁州窑文化资源数据库和数字化保护系统平台，进行数字化保护管理。 -/
def norm_d3dc80683c58_16 : Norm := ⟨"市和相关县级人民政府", "组织开展磁州窑文化资源的普查、整理、建档和更新等工作，建立磁州窑文化资源数据库和数字化保护系统平台，进行数字化保护管理", .require⟩
theorem cases_d3dc80683c58_16 : Cases norm_d3dc80683c58_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和相关县级人民政府应当根据磁州窑文化保护传承利用工作需要，加强磁州窑文化博物馆和传承场所等公共文化设施建设，开展馆藏文物和传承技艺数字化应用。 -/
def norm_d3dc80683c58_17 : Norm := ⟨"市和相关县级人民政府", "根据磁州窑文化保护传承利用工作需要，加强磁州窑文化博物馆和传承场所等公共文化设施建设，开展馆藏文物和传承技艺数字化应用", .require⟩
theorem cases_d3dc80683c58_17 : Cases norm_d3dc80683c58_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和相关县级人民政府应当加强对本行政区域内陶瓷原材料资源的勘察和保护，通过采取总量控制、限量开采、明确适用范围、提高利用效率等措施，实现资源效益、环境效益、经济效益和社会效益的统一。 -/
def norm_d3dc80683c58_18 : Norm := ⟨"市和相关县级人民政府", "加强对本行政区域内陶瓷原材料资源的勘察和保护，通过采取总量控制、限量开采、明确适用范围、提高利用效率等措施，实现资源效益、环境效益、经济效益和社会效益的统一", .require⟩
theorem cases_d3dc80683c58_18 : Cases norm_d3dc80683c58_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和相关县级人民政府及其有关主管部门应当加强和组织磁州窑文化的综合研究，建立磁州窑文化专家库，鼓励和支持各类学校、研究机构和个人等开展磁州窑文化相关文物保护、古法烧制技艺、历史贡献、传播影响、文化创意、技术创新等有关科学研究、创新实践，编撰、出版磁州窑文化专著、刊物、论文、视听作品等研究成果。 -/
def norm_d3dc80683c58_20 : Norm := ⟨"市和相关县级人民政府及其有关主管部门", "加强和组织磁州窑文化的综合研究，建立磁州窑文化专家库，鼓励和支持各类学校、研究机构和个人等开展磁州窑文化相关文物保护、古法烧制技艺、历史贡献、传播影响、文化创意、技术创新等有关科学研究、创新实践，编撰、出版磁州窑文化专著、刊物、论文、视听作品等研究成果", .require⟩
theorem cases_d3dc80683c58_20 : Cases norm_d3dc80683c58_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和相关县级人民政府应当利用报刊、广播、电视、网络及新媒体等，采取多种形式，宣传磁州窑文化。 -/
def norm_d3dc80683c58_21 : Norm := ⟨"市和相关县级人民政府", "利用报刊、广播、电视、网络及新媒体等，采取多种形式，宣传磁州窑文化", .require⟩
theorem cases_d3dc80683c58_21 : Cases norm_d3dc80683c58_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和相关县级人民政府应当通过举办、参与陶瓷博览会、陶瓷文化论坛、陶瓷文化产品交易会等形式，建立对外交流平台，促进磁州窑文化对外传播、交流与合作。 -/
def norm_d3dc80683c58_22 : Norm := ⟨"市和相关县级人民政府", "通过举办、参与陶瓷博览会、陶瓷文化论坛、陶瓷文化产品交易会等形式，建立对外交流平台，促进磁州窑文化对外传播、交流与合作", .require⟩
theorem cases_d3dc80683c58_22 : Cases norm_d3dc80683c58_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和相关县级人民政府应当发挥市场主导作用，制定支持磁州窑文化产业集聚发展的措施，优化磁州窑产业布局，支持磁州窑文化产业园区、磁州窑原材料储备基地、陶瓷技术创新研发基地等建设，加快发展磁州窑文化产业新质生产力。 -/
def norm_d3dc80683c58_24 : Norm := ⟨"市和相关县级人民政府", "发挥市场主导作用，制定支持磁州窑文化产业集聚发展的措施，优化磁州窑产业布局，支持磁州窑文化产业园区、磁州窑原材料储备基地、陶瓷技术创新研发基地等建设，加快发展磁州窑文化产业新质生产力", .require⟩
theorem cases_d3dc80683c58_24 : Cases norm_d3dc80683c58_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和相关县级人民政府应当系统梳理本行政区域内陶瓷工业企业的分布和规模，科学、精准制定和落实监督管理措施，监督、引导和推动陶瓷工业企业依法履行生态环境保护主体责任。 -/
def norm_d3dc80683c58_25 : Norm := ⟨"市和相关县级人民政府", "系统梳理本行政区域内陶瓷工业企业的分布和规模，科学、精准制定和落实监督管理措施，监督、引导和推动陶瓷工业企业依法履行生态环境保护主体责任", .require⟩
theorem cases_d3dc80683c58_25 : Cases norm_d3dc80683c58_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和相关县级人民政府应当加强磁州窑文化产业知识产权的保护工作，引导、鼓励和支持磁州窑文化企业申请注册商标，保护创新性制瓷工艺、技艺和器型设计等方面的专利权、著作权等知识产权，进行优质品牌培育和推广，创建具有核心竞争力的自主品牌。 -/
def norm_d3dc80683c58_27 : Norm := ⟨"市和相关县级人民政府", "加强磁州窑文化产业知识产权的保护工作，引导、鼓励和支持磁州窑文化企业申请注册商标，保护创新性制瓷工艺、技艺和器型设计等方面的专利权、著作权等知识产权，进行优质品牌培育和推广，创建具有核心竞争力的自主品牌", .require⟩
theorem cases_d3dc80683c58_27 : Cases norm_d3dc80683c58_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和相关县级人民政府及其相关主管部门应当支持磁州窑文化相关地理标志保护申请，支持符合条件的陶瓷生产企业围绕地理标志保护开展产品技术标准制定、产品质量管控等知识产权规范管理工作。 -/
def norm_d3dc80683c58_28 : Norm := ⟨"市和相关县级人民政府及其相关主管部门", "支持磁州窑文化相关地理标志保护申请，支持符合条件的陶瓷生产企业围绕地理标志保护开展产品技术标准制定、产品质量管控等知识产权规范管理工作", .require⟩
theorem cases_d3dc80683c58_28 : Cases norm_d3dc80683c58_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市和相关县级人民政府应当制定完善磁州窑文化人才培养、引进政策，通过项目合作、实践基地、学术交流等方式培养和引进高层次、技能型人才，推行人才奖励、激励制度，开展相关专业职称评审评价工作，支持陶瓷文化人才职业发展。 -/
def norm_d3dc80683c58_30 : Norm := ⟨"市和相关县级人民政府", "制定完善磁州窑文化人才培养、引进政策，通过项目合作、实践基地、学术交流等方式培养和引进高层次、技能型人才，推行人才奖励、激励制度，开展相关专业职称评审评价工作，支持陶瓷文化人才职业发展", .require⟩
theorem cases_d3dc80683c58_30 : Cases norm_d3dc80683c58_30 .aligned .opposed := obligation _ _

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
-/
/- 原文节选　第三十四条　见义勇为工作协会应当建立健全基金管理制度，依照有关法律法规和章程的规定筹集、管理、使用见义勇为基金，按照合法、安全、有效的原则实现基金的保值增值。 -/
def norm_4c1e339b97ca_34 : Norm := ⟨"见义勇为工作协会", "建立健全基金管理制度，依照有关法律法规和章程的规定筹集、管理、使用见义勇为基金，按照合法、安全、有效的原则实现基金的保值增值", .require⟩
theorem cases_4c1e339b97ca_34 : Cases norm_4c1e339b97ca_34 .aligned .opposed := obligation _ _

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
-/
/- 原文节选　第四条　市人民政府应当加强对跃峰渠保护工作的领导，建立健全由市级河长、沿线县级河长和相关部门组成的联席会议机制，研究解决跃峰渠保护工作中的重大问题，建立健全年度考核机制，对不作为、乱作为、慢作为的行为，责成有关部门依法追究相关单位和人员的责任。 -/
def norm_caa4d2abf55d_4 : Norm := ⟨"市人民政府", "加强对跃峰渠保护工作的领导，建立健全由市级河长、沿线县级河长和相关部门组成的联席会议机制，研究解决跃峰渠保护工作中的重大问题，建立健全年度考核机制，对不作为、乱作为、慢作为的行为，责成有关部门依法追究相关单位和人员的责任", .require⟩
theorem cases_caa4d2abf55d_4 : Cases norm_caa4d2abf55d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　地方各级人民政府应当将本行政区域内跃峰渠的保护工作纳入当地国民经济和社会发展规划，健全跃峰渠河长管护责任机制，所需经费列入本级财政预算。 -/
def norm_caa4d2abf55d_5 : Norm := ⟨"地方各级人民政府", "将本行政区域内跃峰渠的保护工作纳入当地国民经济和社会发展规划，健全跃峰渠河长管护责任机制，所需经费列入本级财政预算", .require⟩
theorem cases_caa4d2abf55d_5 : Cases norm_caa4d2abf55d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市水行政主管部门应当与市、县级人民政府有关部门建立健全跃峰渠地质灾害、水旱灾害、气象灾害等安全隐患的监测预警机制，及时发现和处置影响渠道安全的问题。 -/
def norm_caa4d2abf55d_16 : Norm := ⟨"市水行政主管部门", "与市、县级人民政府有关部门建立健全跃峰渠地质灾害、水旱灾害、气象灾害等安全隐患的监测预警机制，及时发现和处置影响渠道安全的问题", .require⟩
theorem cases_caa4d2abf55d_16 : Cases norm_caa4d2abf55d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市水行政主管部门应当与市应急管理主管部门、县级水行政主管部门等共同建立健全渠道安全信息通报制度和协调处理机制，组织编制跃峰渠供水运行应急预案。 -/
def norm_caa4d2abf55d_17 : Norm := ⟨"市水行政主管部门", "与市应急管理主管部门、县级水行政主管部门等共同建立健全渠道安全信息通报制度和协调处理机制，组织编制跃峰渠供水运行应急预案", .require⟩
theorem cases_caa4d2abf55d_17 : Cases norm_caa4d2abf55d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　跃峰渠管理机构应当在跃峰渠重要区域、重点部位安装视频监控系统，加强视频监控和水位监测，建立健全与县级人民政府及其有关部门、乡镇人民政府、街道办事处联合预警防范、应急处置等工作机制。 -/
def norm_caa4d2abf55d_18 : Norm := ⟨"跃峰渠管理机构", "在跃峰渠重要区域、重点部位安装视频监控系统，加强视频监控和水位监测，建立健全与县级人民政府及其有关部门、乡镇人民政府、街道办事处联合预警防范、应急处置等工作机制", .require⟩
theorem cases_caa4d2abf55d_18 : Cases norm_caa4d2abf55d_18 .aligned .opposed := obligation _ _

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
-/
/- 原文节选　第十条　各级人民政府应当按照安全第一，兴利除害并重的原则，采取蓄、泄、滞、引、补、调相结合的措施，组织有关部门制定雨洪资源利用规划和实施方案，鼓励和支持集体或者个人兴建集雨蓄洪工程。 -/
def norm_2870ed6439a8_10 : Norm := ⟨"各级人民政府", "按照安全第一，兴利除害并重的原则，采取蓄、泄、滞、引、补、调相结合的措施，组织有关部门制定雨洪资源利用规划和实施方案，鼓励和支持集体或者个人兴建集雨蓄洪工程", .require⟩
theorem cases_2870ed6439a8_10 : Cases norm_2870ed6439a8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何部门和单位必须执行经批准的防洪预案和防汛指挥机构的防汛调度指令。 -/
def norm_2870ed6439a8_14 : Norm := ⟨"任何部门和单位", "执行经批准的防洪预案和防汛指挥机构的防汛调度指令", .require⟩
theorem cases_2870ed6439a8_14 : Cases norm_2870ed6439a8_14 .aligned .opposed := obligation _ _

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
-/
/- 原文节选　第十条　司法行政机关应当结合预防职务犯罪工作，开展普法宣传教育。 -/
def norm_a6cfcb8bb40d_10 : Norm := ⟨"司法行政机关", "结合预防职务犯罪工作，开展普法宣传教育", .require⟩
theorem cases_a6cfcb8bb40d_10 : Cases norm_a6cfcb8bb40d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　国家工作人员应当自觉接受预防职务犯罪的教育和监督，忠实履行法定职责，做到公正执法、廉洁从政。 -/
def norm_a6cfcb8bb40d_12 : Norm := ⟨"国家工作人员", "自觉接受预防职务犯罪的教育和监督，忠实履行法定职责，做到公正执法、廉洁从政", .require⟩
theorem cases_a6cfcb8bb40d_12 : Cases norm_a6cfcb8bb40d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政机关应当坚持依法行政、政务公开、从严治政。 -/
def norm_a6cfcb8bb40d_13 : Norm := ⟨"行政机关", "坚持依法行政、政务公开、从严治政", .require⟩
theorem cases_a6cfcb8bb40d_13 : Cases norm_a6cfcb8bb40d_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　司法机关应当依法加强对贪污贿赂、渎职、侵权等职务犯罪的打击力度，并将此项工作列入年度工作报告，接受监督。 -/
def norm_a6cfcb8bb40d_20 : Norm := ⟨"司法机关", "依法加强对贪污贿赂、渎职、侵权等职务犯罪的打击力度，并将此项工作列入年度工作报告，接受监督", .require⟩
theorem cases_a6cfcb8bb40d_20 : Cases norm_a6cfcb8bb40d_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
