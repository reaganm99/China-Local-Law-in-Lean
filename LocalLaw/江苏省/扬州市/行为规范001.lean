import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
-/
/- 原文节选　第七条　市文化主管部门应当会同市有关部门和县（市、区）人民政府编制扬州市非物质文化遗产保护规划。 -/
def norm_c75f1b44cabf_7 : Norm := ⟨"市文化主管部门", "会同市有关部门和县（市、区）人民政府编制扬州市非物质文化遗产保护规划", .require⟩
theorem cases_c75f1b44cabf_7 : Cases norm_c75f1b44cabf_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　文化主管部门应当建立具有较高学术水平和良好职业素养的非物质文化遗产保护工作专家库，组织开展非物质文化遗产文献、典籍、资料的整理和研究等工作。 -/
def norm_c75f1b44cabf_8 : Norm := ⟨"文化主管部门", "建立具有较高学术水平和良好职业素养的非物质文化遗产保护工作专家库，组织开展非物质文化遗产文献、典籍、资料的整理和研究等工作", .require⟩
theorem cases_c75f1b44cabf_8 : Cases norm_c75f1b44cabf_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　文化主管部门应当组织认定非物质文化遗产代表性项目的保护单位、代表性传承人，并向社会公布。 -/
def norm_c75f1b44cabf_9 : Norm := ⟨"文化主管部门", "组织认定非物质文化遗产代表性项目的保护单位、代表性传承人，并向社会公布", .require⟩
theorem cases_c75f1b44cabf_9 : Cases norm_c75f1b44cabf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　文化主管部门应当建立保护单位和代表性传承人保护工作档案，每二年对保护单位、代表性传承人进行一次评估。 -/
def norm_c75f1b44cabf_10 : Norm := ⟨"文化主管部门", "建立保护单位和代表性传承人保护工作档案，每二年对保护单位、代表性传承人进行一次评估", .require⟩
theorem cases_c75f1b44cabf_10 : Cases norm_c75f1b44cabf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　文化主管部门应当组织制定数字化保护业务规范，运用数字化采集、储存技术，对非物质文化遗产代表性项目的内容与表现形式、演变过程，以及代表性传承人的核心技艺和传承实践情况，进行全面、真实、系统的记录，并建立数据库和网络平台进行展示、传播，实行数字化保护。 -/
def norm_c75f1b44cabf_13 : Norm := ⟨"文化主管部门", "组织制定数字化保护业务规范，运用数字化采集、储存技术，对非物质文化遗产代表性项目的内容与表现形式、演变过程，以及代表性传承人的核心技艺和传承实践情况，进行全面、真实、系统的记录，并建立数据库和网络平台进行展示、传播，实行数字化保护", .require⟩
theorem cases_c75f1b44cabf_13 : Cases norm_c75f1b44cabf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　文化主管部门应当加强非物质文化遗产保护人才队伍建设，培养和引进非物质文化遗产研究、传承、保护、管理等专门人才。 -/
def norm_c75f1b44cabf_16 : Norm := ⟨"文化主管部门", "加强非物质文化遗产保护人才队伍建设，培养和引进非物质文化遗产研究、传承、保护、管理等专门人才", .require⟩
theorem cases_c75f1b44cabf_16 : Cases norm_c75f1b44cabf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　教育主管部门应当会同文化主管部门将非物质文化遗产代表性项目列为中小学特色教育的内容，在有条件的学校将非物质文化遗产代表性项目开发为校本教材。 -/
def norm_c75f1b44cabf_17 : Norm := ⟨"教育主管部门", "会同文化主管部门将非物质文化遗产代表性项目列为中小学特色教育的内容，在有条件的学校将非物质文化遗产代表性项目开发为校本教材", .require⟩
theorem cases_c75f1b44cabf_17 : Cases norm_c75f1b44cabf_17 .aligned .opposed := obligation _ _

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
-/
/- 原文节选　第十一条　市人民政府应当每年向市人民代表大会常务委员会报告扬州古城保护工作，依法接受监督。 -/
def norm_234192e19514_11 : Norm := ⟨"市人民政府", "每年向市人民代表大会常务委员会报告扬州古城保护工作，依法接受监督", .require⟩
theorem cases_234192e19514_11 : Cases norm_234192e19514_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当建立扬州古城保护名录制度。 -/
def norm_234192e19514_19 : Norm := ⟨"市人民政府", "建立扬州古城保护名录制度", .require⟩
theorem cases_234192e19514_19 : Cases norm_234192e19514_19 .aligned .opposed := obligation _ _

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
-/
/- 原文节选　第八条　市人民政府应当组织发展和改革、教育、人力资源和社会保障、科技、工业和信息化、数据等部门建立产教融合公共服务信息平台，推动产业人才需求、技术攻关项目、教育资源供给、就业创业服务、成果转化对接等信息共建共享。 -/
def norm_ff80da77009e_8 : Norm := ⟨"市人民政府", "组织发展和改革、教育、人力资源和社会保障、科技、工业和信息化、数据等部门建立产教融合公共服务信息平台，推动产业人才需求、技术攻关项目、教育资源供给、就业创业服务、成果转化对接等信息共建共享", .require⟩
theorem cases_ff80da77009e_8 : Cases norm_ff80da77009e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　职业学校与企业应当发挥在产教融合中的主体作用，健全德技并修、工学结合育人机制，在资源统筹与共享、人才培养与交流、技术创新与服务、学生实习实训与就业等方面开展合作。 -/
def norm_ff80da77009e_10 : Norm := ⟨"职业学校与企业", "发挥在产教融合中的主体作用，健全德技并修、工学结合育人机制，在资源统筹与共享、人才培养与交流、技术创新与服务、学生实习实训与就业等方面开展合作", .require⟩
theorem cases_ff80da77009e_10 : Cases norm_ff80da77009e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　职业学校应当健全学生到企业实习实训制度，注重开展生产性实习实训教学。 -/
def norm_ff80da77009e_19 : Norm := ⟨"职业学校", "健全学生到企业实习实训制度，注重开展生产性实习实训教学", .require⟩
theorem cases_ff80da77009e_19 : Cases norm_ff80da77009e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　职业学校和企业应当按照三方协议的约定为实习学生投保实习责任保险。 -/
def norm_ff80da77009e_23 : Norm := ⟨"职业学校和企业", "按照三方协议的约定为实习学生投保实习责任保险", .require⟩
theorem cases_ff80da77009e_23 : Cases norm_ff80da77009e_23 .aligned .opposed := obligation _ _

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
-/
/- 原文节选　第四条　本市各级人民政府应当加强对优化营商环境工作的组织领导，建立健全统筹推进工作机制，不断完善优化营商环境政策措施，及时协调解决优化营商环境工作中的重大问题。 -/
def norm_e58a39aaac9d_4 : Norm := ⟨"本市各级人民政府", "加强对优化营商环境工作的组织领导，建立健全统筹推进工作机制，不断完善优化营商环境政策措施，及时协调解决优化营商环境工作中的重大问题", .require⟩
theorem cases_e58a39aaac9d_4 : Cases norm_e58a39aaac9d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　本市各级人民政府和有关部门应当结合实际，充分运用现行法律制度、政策资源，探索创新优化营商环境的改革举措。 -/
def norm_e58a39aaac9d_5 : Norm := ⟨"本市各级人民政府和有关部门", "结合实际，充分运用现行法律制度、政策资源，探索创新优化营商环境的改革举措", .require⟩
theorem cases_e58a39aaac9d_5 : Cases norm_e58a39aaac9d_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　本市各级人民政府及其有关部门应当坚持以公开为常态、不公开为例外，遵循公正、公平、合法、便民的原则，及时依法公开政府信息。 -/
def norm_e58a39aaac9d_26 : Norm := ⟨"本市各级人民政府及其有关部门", "坚持以公开为常态、不公开为例外，遵循公正、公平、合法、便民的原则，及时依法公开政府信息", .require⟩
theorem cases_e58a39aaac9d_26 : Cases norm_e58a39aaac9d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　本市各级人民政府和有关部门应当实施政务服务“好差评”制度，为市场主体办事提供线上服务一事一评、线下服务一次一评的便捷渠道。 -/
def norm_e58a39aaac9d_30 : Norm := ⟨"本市各级人民政府和有关部门", "实施政务服务“好差评”制度，为市场主体办事提供线上服务一事一评、线下服务一次一评的便捷渠道", .require⟩
theorem cases_e58a39aaac9d_30 : Cases norm_e58a39aaac9d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　税务机关应当按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税资料和流程。 -/
def norm_e58a39aaac9d_34 : Norm := ⟨"税务机关", "按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税资料和流程", .require⟩
theorem cases_e58a39aaac9d_34 : Cases norm_e58a39aaac9d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　不动产登记机构应当加强与住房和城乡建设、税务等部门的信息共享和业务协作，按照规定优化办理流程，压缩登记时间，实施不动产交易、纳税、登记一窗受理、集成办理。 -/
def norm_e58a39aaac9d_36 : Norm := ⟨"不动产登记机构", "加强与住房和城乡建设、税务等部门的信息共享和业务协作，按照规定优化办理流程，压缩登记时间，实施不动产交易、纳税、登记一窗受理、集成办理", .require⟩
theorem cases_e58a39aaac9d_36 : Cases norm_e58a39aaac9d_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　行政执法机关应当全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，促进严格规范公正文明执法，维护行政相对人合法权益。 -/
def norm_e58a39aaac9d_43 : Norm := ⟨"行政执法机关", "全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，促进严格规范公正文明执法，维护行政相对人合法权益", .require⟩
theorem cases_e58a39aaac9d_43 : Cases norm_e58a39aaac9d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　有关部门应当按照国家和省有关规定以及权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等。 -/
def norm_e58a39aaac9d_44 : Norm := ⟨"有关部门", "按照国家和省有关规定以及权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等", .require⟩
theorem cases_e58a39aaac9d_44 : Cases norm_e58a39aaac9d_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　本市各级人民政府应当按照产业科创名城、文化旅游名城、生态宜居名城的建设要求，全力打造生态环境优美、社会平安稳定、公共服务完善，有利于大众创业、万众创新，有利于市场主体发展的宜居宜业城市环境。 -/
def norm_e58a39aaac9d_53 : Norm := ⟨"本市各级人民政府", "按照产业科创名城、文化旅游名城、生态宜居名城的建设要求，全力打造生态环境优美、社会平安稳定、公共服务完善，有利于大众创业、万众创新，有利于市场主体发展的宜居宜业城市环境", .require⟩
theorem cases_e58a39aaac9d_53 : Cases norm_e58a39aaac9d_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　本市各级人民政府和有关部门应当建立多渠道政企沟通机制，构建企业诉求收集、处置、反馈的响应机制和跟踪、督查、考核的工作机制，依法帮助市场主体协调解决生产经营中遇到的困难和问题。 -/
def norm_e58a39aaac9d_55 : Norm := ⟨"本市各级人民政府和有关部门", "建立多渠道政企沟通机制，构建企业诉求收集、处置、反馈的响应机制和跟踪、督查、考核的工作机制，依法帮助市场主体协调解决生产经营中遇到的困难和问题", .require⟩
theorem cases_e58a39aaac9d_55 : Cases norm_e58a39aaac9d_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　本市各级人民政府应当按照“无事不扰、有求快应”原则，强化市县乡三级中小企业服务中心建设，为企业提供精准、便捷、优质服务。 -/
def norm_e58a39aaac9d_57 : Norm := ⟨"本市各级人民政府", "按照“无事不扰、有求快应”原则，强化市县乡三级中小企业服务中心建设，为企业提供精准、便捷、优质服务", .require⟩
theorem cases_e58a39aaac9d_57 : Cases norm_e58a39aaac9d_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　本市各级人民政府应当根据营商环境评价结果，以市场主体和社会公众满意度为导向，及时制定、调整和完善优化营商环境政策措施。 -/
def norm_e58a39aaac9d_59 : Norm := ⟨"本市各级人民政府", "根据营商环境评价结果，以市场主体和社会公众满意度为导向，及时制定、调整和完善优化营商环境政策措施", .require⟩
theorem cases_e58a39aaac9d_59 : Cases norm_e58a39aaac9d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　本市各级人民政府和有关部门应当落实营商环境投诉举报和查处回应制度，并向当事人反馈调查处理结果。 -/
def norm_e58a39aaac9d_60 : Norm := ⟨"本市各级人民政府和有关部门", "落实营商环境投诉举报和查处回应制度，并向当事人反馈调查处理结果", .require⟩
theorem cases_e58a39aaac9d_60 : Cases norm_e58a39aaac9d_60 .aligned .opposed := obligation _ _

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
-/
/- 原文节选　第十二条　业主委员会应当按照业主大会议事规则和业主大会决定召开业主委员会会议。 -/
def norm_e2d6534afc19_12 : Norm := ⟨"业主委员会", "按照业主大会议事规则和业主大会决定召开业主委员会会议", .require⟩
theorem cases_e2d6534afc19_12 : Cases norm_e2d6534afc19_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设单位应当按照国家有关规定和房屋买卖合同的约定，交付权属明确、资料完整、质量合格、功能完备、配套齐全的物业。 -/
def norm_e2d6534afc19_24 : Norm := ⟨"建设单位", "按照国家有关规定和房屋买卖合同的约定，交付权属明确、资料完整、质量合格、功能完备、配套齐全的物业", .require⟩
theorem cases_e2d6534afc19_24 : Cases norm_e2d6534afc19_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　业主应当按照《江苏省物业管理条例》有关规定交存住宅专项维修资金，用于在国家规定的物业保修期届满后，物业共有部分、共用设施设备保修期满后的维修、更新和改造。 -/
def norm_e2d6534afc19_40 : Norm := ⟨"业主", "按照《江苏省物业管理条例》有关规定交存住宅专项维修资金，用于在国家规定的物业保修期届满后，物业共有部分、共用设施设备保修期满后的维修、更新和改造", .require⟩
theorem cases_e2d6534afc19_40 : Cases norm_e2d6534afc19_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　业主应当按照约定向物业服务企业给付物业费。 -/
def norm_e2d6534afc19_50 : Norm := ⟨"业主", "按照约定向物业服务企业给付物业费", .require⟩
theorem cases_e2d6534afc19_50 : Cases norm_e2d6534afc19_50 .aligned .opposed := obligation _ _

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
-/
/- 原文节选　第五条　电梯行业协会应当根据协会章程建立行业自律机制，推进行业诚信经营，维护公平竞争，提高行业服务水平。 -/
def norm_a3a0b2eb69ac_5 : Norm := ⟨"电梯行业协会", "根据协会章程建立行业自律机制，推进行业诚信经营，维护公平竞争，提高行业服务水平", .require⟩
theorem cases_a3a0b2eb69ac_5 : Cases norm_a3a0b2eb69ac_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当为新安装的电梯配备电梯运行远程监测装置。 -/
def norm_a3a0b2eb69ac_9 : Norm := ⟨"建设单位", "为新安装的电梯配备电梯运行远程监测装置", .require⟩
theorem cases_a3a0b2eb69ac_9 : Cases norm_a3a0b2eb69ac_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　电梯维护保养单位应当将本单位维护保养实施情况等信息上传市场监督管理部门网络平台，并保证信息的真实性。 -/
def norm_a3a0b2eb69ac_31 : Norm := ⟨"电梯维护保养单位", "将本单位维护保养实施情况等信息上传市场监督管理部门网络平台，并保证信息的真实性", .require⟩
theorem cases_a3a0b2eb69ac_31 : Cases norm_a3a0b2eb69ac_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市场监督管理部门应当建立电梯安全信息化系统，采集、统计、分析电梯故障等有关数据，实现数字化监管。 -/
def norm_a3a0b2eb69ac_38 : Norm := ⟨"市场监督管理部门", "建立电梯安全信息化系统，采集、统计、分析电梯故障等有关数据，实现数字化监管", .require⟩
theorem cases_a3a0b2eb69ac_38 : Cases norm_a3a0b2eb69ac_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市场监督管理部门以及其他相关部门和单位应当建立电梯安全投诉和举报制度，公布投诉、举报电话。 -/
def norm_a3a0b2eb69ac_40 : Norm := ⟨"市场监督管理部门以及其他相关部门和单位", "建立电梯安全投诉和举报制度，公布投诉、举报电话", .require⟩
theorem cases_a3a0b2eb69ac_40 : Cases norm_a3a0b2eb69ac_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市场监督管理部门应当对电梯维护保养单位工作质量进行评价，并向社会公布评价结果。 -/
def norm_a3a0b2eb69ac_42 : Norm := ⟨"市场监督管理部门", "对电梯维护保养单位工作质量进行评价，并向社会公布评价结果", .require⟩
theorem cases_a3a0b2eb69ac_42 : Cases norm_a3a0b2eb69ac_42 .aligned .opposed := obligation _ _

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
-/
/- 原文节选　第十九条　体育部门应当在设置专（兼）职教练员、传授体育知识技能、组织体育训练、举办体育赛事活动、管理体育场地设施等方面为学校提供指导和帮助，并配合教育部门推进学校运动队和体育社团建设。 -/
def norm_f52c6c48e12c_19 : Norm := ⟨"体育部门", "在设置专（兼）职教练员、传授体育知识技能、组织体育训练、举办体育赛事活动、管理体育场地设施等方面为学校提供指导和帮助，并配合教育部门推进学校运动队和体育社团建设", .require⟩
theorem cases_f52c6c48e12c_19 : Cases norm_f52c6c48e12c_19 .aligned .opposed := obligation _ _

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
-/
/- 原文节选　第六条　各级人民政府应当将公园事业发展纳入国民经济和社会发展规划、计划，保证公园规划、建设和管理所必需的经费。 -/
def norm_8f2a63b7cb35_6 : Norm := ⟨"各级人民政府", "将公园事业发展纳入国民经济和社会发展规划、计划，保证公园规划、建设和管理所必需的经费", .require⟩
theorem cases_8f2a63b7cb35_6 : Cases norm_8f2a63b7cb35_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城乡规划主管部门应当会同市公园行政主管部门、县（市、区）人民政府，依照国民经济和社会发展规划、国土空间规划，编制市公园体系发展和保护规划。 -/
def norm_8f2a63b7cb35_7 : Norm := ⟨"市城乡规划主管部门", "会同市公园行政主管部门、县（市、区）人民政府，依照国民经济和社会发展规划、国土空间规划，编制市公园体系发展和保护规划", .require⟩
theorem cases_8f2a63b7cb35_7 : Cases norm_8f2a63b7cb35_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得侵占公园用地或者擅自改变公园用地的使用性质。 -/
def norm_8f2a63b7cb35_9 : Norm := ⟨"任何单位和个人", "侵占公园用地或者擅自改变公园用地的使用性质", .forbid⟩
theorem cases_8f2a63b7cb35_9 : Cases norm_8f2a63b7cb35_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　市人民政府应当根据国家公园设计规范，制定符合本市实际、体现本地特色的市公园设计规范和技术标准。 -/
def norm_8f2a63b7cb35_11 : Norm := ⟨"市人民政府", "根据国家公园设计规范，制定符合本市实际、体现本地特色的市公园设计规范和技术标准", .require⟩
theorem cases_8f2a63b7cb35_11 : Cases norm_8f2a63b7cb35_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当确定公园管护单位，并报公园行政主管部门备案。 -/
def norm_8f2a63b7cb35_21 : Norm := ⟨"建设单位", "确定公园管护单位，并报公园行政主管部门备案", .require⟩
theorem cases_8f2a63b7cb35_21 : Cases norm_8f2a63b7cb35_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公园管护单位应当制定安全管理制度，明确安全管理责任人并予以公布。 -/
def norm_8f2a63b7cb35_23 : Norm := ⟨"公园管护单位", "制定安全管理制度，明确安全管理责任人并予以公布", .require⟩
theorem cases_8f2a63b7cb35_23 : Cases norm_8f2a63b7cb35_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公园管护单位应当制定公园设施管护制度，加强公园内建（构）筑物以及各类设施的日常维护和安全管理，保持设施完好、安全。 -/
def norm_8f2a63b7cb35_24 : Norm := ⟨"公园管护单位", "制定公园设施管护制度，加强公园内建（构）筑物以及各类设施的日常维护和安全管理，保持设施完好、安全", .require⟩
theorem cases_8f2a63b7cb35_24 : Cases norm_8f2a63b7cb35_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公园管护单位应当按照园林绿化养护技术规范管理养护公园内的植物，加强植物病虫害防治。 -/
def norm_8f2a63b7cb35_25 : Norm := ⟨"公园管护单位", "按照园林绿化养护技术规范管理养护公园内的植物，加强植物病虫害防治", .require⟩
theorem cases_8f2a63b7cb35_25 : Cases norm_8f2a63b7cb35_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园管护单位应当制定公园卫生保洁制度，保持公园环境优美、整洁。 -/
def norm_8f2a63b7cb35_27 : Norm := ⟨"公园管护单位", "制定公园卫生保洁制度，保持公园环境优美、整洁", .require⟩
theorem cases_8f2a63b7cb35_27 : Cases norm_8f2a63b7cb35_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市公园行政主管部门应当建立公园名录信息系统，便于公众查询。 -/
def norm_8f2a63b7cb35_32 : Norm := ⟨"市公园行政主管部门", "建立公园名录信息系统，便于公众查询", .require⟩
theorem cases_8f2a63b7cb35_32 : Cases norm_8f2a63b7cb35_32 .aligned .opposed := obligation _ _

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
-/
/- 原文节选　第十七条　消费者应当自觉遵守农贸市场管理规定，在指定的区域停放车辆。 -/
def norm_033bdbfc7ceb_17 : Norm := ⟨"消费者", "自觉遵守农贸市场管理规定，在指定的区域停放车辆", .require⟩
theorem cases_033bdbfc7ceb_17 : Cases norm_033bdbfc7ceb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　负有农贸市场监督管理职责的部门应当按照各自职责，对农贸市场进行监督检查，形成常态化监督管理机制。 -/
def norm_033bdbfc7ceb_18 : Norm := ⟨"负有农贸市场监督管理职责的部门", "按照各自职责，对农贸市场进行监督检查，形成常态化监督管理机制", .require⟩
theorem cases_033bdbfc7ceb_18 : Cases norm_033bdbfc7ceb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场监督管理部门应当对市场经营秩序、食品安全等进行监督管理。 -/
def norm_033bdbfc7ceb_19 : Norm := ⟨"市场监督管理部门", "对市场经营秩序、食品安全等进行监督管理", .require⟩
theorem cases_033bdbfc7ceb_19 : Cases norm_033bdbfc7ceb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理部门应当对农贸市场及其周边市容和环境卫生进行监督管理，将农贸市场及其周边纳入数字化城管监督范围，实行实时动态监管，依法查处有关违法行为。 -/
def norm_033bdbfc7ceb_20 : Norm := ⟨"城市管理部门", "对农贸市场及其周边市容和环境卫生进行监督管理，将农贸市场及其周边纳入数字化城管监督范围，实行实时动态监管，依法查处有关违法行为", .require⟩
theorem cases_033bdbfc7ceb_20 : Cases norm_033bdbfc7ceb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关应当对农贸市场及其周边治安秩序、农贸市场周边道路停车行为进行监督管理，依法查处有关违法行为。 -/
def norm_033bdbfc7ceb_21 : Norm := ⟨"公安机关", "对农贸市场及其周边治安秩序、农贸市场周边道路停车行为进行监督管理，依法查处有关违法行为", .require⟩
theorem cases_033bdbfc7ceb_21 : Cases norm_033bdbfc7ceb_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　卫生健康部门应当对农贸市场的传染病预防控制、病媒生物预防控制工作进行指导、监督检查，依法查处有关违法行为。 -/
def norm_033bdbfc7ceb_22 : Norm := ⟨"卫生健康部门", "对农贸市场的传染病预防控制、病媒生物预防控制工作进行指导、监督检查，依法查处有关违法行为", .require⟩
theorem cases_033bdbfc7ceb_22 : Cases norm_033bdbfc7ceb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业农村部门应当对经营动物、动物产品的农贸市场的动物防疫条件进行监督检查，依法查处有关违法行为。 -/
def norm_033bdbfc7ceb_24 : Norm := ⟨"农业农村部门", "对经营动物、动物产品的农贸市场的动物防疫条件进行监督检查，依法查处有关违法行为", .require⟩
theorem cases_033bdbfc7ceb_24 : Cases norm_033bdbfc7ceb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境等部门应当按照法定职责对农贸市场大气、噪声和水污染的防治工作进行监督管理，依法查处有关违法行为。 -/
def norm_033bdbfc7ceb_25 : Norm := ⟨"生态环境等部门", "按照法定职责对农贸市场大气、噪声和水污染的防治工作进行监督管理，依法查处有关违法行为", .require⟩
theorem cases_033bdbfc7ceb_25 : Cases norm_033bdbfc7ceb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市场主体登记机关应当依法对农贸市场开办者和场内经营者进行登记注册。 -/
def norm_033bdbfc7ceb_26 : Norm := ⟨"市场主体登记机关", "依法对农贸市场开办者和场内经营者进行登记注册", .require⟩
theorem cases_033bdbfc7ceb_26 : Cases norm_033bdbfc7ceb_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市场监督管理部门应当会同其他相关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划、检查重点、方式和频次。 -/
def norm_033bdbfc7ceb_27 : Norm := ⟨"市场监督管理部门", "会同其他相关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划、检查重点、方式和频次", .require⟩
theorem cases_033bdbfc7ceb_27 : Cases norm_033bdbfc7ceb_27 .aligned .opposed := obligation _ _

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
-/
/- 原文节选　第九条　市文化广电和旅游（文物）部门应当会同有关部门根据国家和省相关规划，编制扬州市大运河文化遗产保护规划，报经市人民政府批准后实施。 -/
def norm_cf5176a3d232_9 : Norm := ⟨"市文化广电和旅游（文物）部门", "会同有关部门根据国家和省相关规划，编制扬州市大运河文化遗产保护规划，报经市人民政府批准后实施", .require⟩
theorem cases_cf5176a3d232_9 : Cases norm_cf5176a3d232_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立大运河文化遗产保护名录制度，做好保护名录的编制、公布、调整工作。 -/
def norm_cf5176a3d232_11 : Norm := ⟨"市人民政府", "建立大运河文化遗产保护名录制度，做好保护名录的编制、公布、调整工作", .require⟩
theorem cases_cf5176a3d232_11 : Cases norm_cf5176a3d232_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　文化广电和旅游（文物）部门应当以文字、图片、录音、录像、口述史等方式，记录非物质文化遗产代表性项目和代表性传承人的相关技艺，做好大运河非物质文化遗产成果保存工作。 -/
def norm_cf5176a3d232_22 : Norm := ⟨"文化广电和旅游（文物）部门", "以文字、图片、录音、录像、口述史等方式，记录非物质文化遗产代表性项目和代表性传承人的相关技艺，做好大运河非物质文化遗产成果保存工作", .require⟩
theorem cases_cf5176a3d232_22 : Cases norm_cf5176a3d232_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　文化广电和旅游（文物）等部门应当推动大运河全域旅游规划建设，依托大运河文化旅游资源，整合相关水系以及沿线盐商、漕运、水工、园林、邮驿、码头、古渡、传统村落、独特物产、非物质文化遗产代表性项目等资源，开发、推广大运河特色旅游项目和旅游产品。 -/
def norm_cf5176a3d232_35 : Norm := ⟨"文化广电和旅游（文物）等部门", "推动大运河全域旅游规划建设，依托大运河文化旅游资源，整合相关水系以及沿线盐商、漕运、水工、园林、邮驿、码头、古渡、传统村落、独特物产、非物质文化遗产代表性项目等资源，开发、推广大运河特色旅游项目和旅游产品", .require⟩
theorem cases_cf5176a3d232_35 : Cases norm_cf5176a3d232_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　文化广电和旅游（文物）部门应当会同有关部门，重点扶持和培养大运河非物质文化遗产代表性项目的代表性传承人和后继人才。 -/
def norm_cf5176a3d232_37 : Norm := ⟨"文化广电和旅游（文物）部门", "会同有关部门，重点扶持和培养大运河非物质文化遗产代表性项目的代表性传承人和后继人才", .require⟩
theorem cases_cf5176a3d232_37 : Cases norm_cf5176a3d232_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　文化广电和旅游（文物）部门应当会同有关部门制定大运河文化遗产保护应急预案，报本级人民政府批准后实施。 -/
def norm_cf5176a3d232_38 : Norm := ⟨"文化广电和旅游（文物）部门", "会同有关部门制定大运河文化遗产保护应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_cf5176a3d232_38 : Cases norm_cf5176a3d232_38 .aligned .opposed := obligation _ _

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
-/
/- 原文节选　第八条　村（居）民委员会应当广泛宣传居家养老服务相关法律、法规和政策，教育和引导村（居）民依法履行赡养和扶养义务，协助乡镇人民政府、街道办事处做好居家养老服务工作。 -/
def norm_4c8ef561e37f_8 : Norm := ⟨"村（居）民委员会", "广泛宣传居家养老服务相关法律、法规和政策，教育和引导村（居）民依法履行赡养和扶养义务，协助乡镇人民政府、街道办事处做好居家养老服务工作", .require⟩
theorem cases_4c8ef561e37f_8 : Cases norm_4c8ef561e37f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　养老服务机构应当按照居家养老服务规范开展服务，并将服务项目、服务内容以及收费标准等在显著位置公示，接受服务对象和社会公众监督。 -/
def norm_4c8ef561e37f_16 : Norm := ⟨"养老服务机构", "按照居家养老服务规范开展服务，并将服务项目、服务内容以及收费标准等在显著位置公示，接受服务对象和社会公众监督", .require⟩
theorem cases_4c8ef561e37f_16 : Cases norm_4c8ef561e37f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公办医疗机构应当为行动不便确有需要的老年人优先落实家庭医生签约服务，依据需求提供上门诊疗、护理和家庭病床服务。 -/
def norm_4c8ef561e37f_18 : Norm := ⟨"公办医疗机构", "为行动不便确有需要的老年人优先落实家庭医生签约服务，依据需求提供上门诊疗、护理和家庭病床服务", .require⟩
theorem cases_4c8ef561e37f_18 : Cases norm_4c8ef561e37f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　村（居）民委员会应当登记居家老年人健康状况、家庭情况等基本信息，建立老年人基本信息档案，调查反映老年人的服务需求，收集处理村（居）民对居家养老服务的意见建议。 -/
def norm_4c8ef561e37f_19 : Norm := ⟨"村（居）民委员会", "登记居家老年人健康状况、家庭情况等基本信息，建立老年人基本信息档案，调查反映老年人的服务需求，收集处理村（居）民对居家养老服务的意见建议", .require⟩
theorem cases_4c8ef561e37f_19 : Cases norm_4c8ef561e37f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当加强老年大学以及乡镇（街道）、社区老年文化活动中心建设，开展符合老年人特点的文化娱乐活动。 -/
def norm_4c8ef561e37f_21 : Norm := ⟨"各级人民政府", "加强老年大学以及乡镇（街道）、社区老年文化活动中心建设，开展符合老年人特点的文化娱乐活动", .require⟩
theorem cases_4c8ef561e37f_21 : Cases norm_4c8ef561e37f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民政部门应当会同自然资源和规划部门、卫生健康部门，根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照医养结合、就近便利、相对集中的原则，编制社区养老服务设施专项规划，经本级人民政府批准后组织实施。 -/
def norm_4c8ef561e37f_22 : Norm := ⟨"民政部门", "会同自然资源和规划部门、卫生健康部门，根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照医养结合、就近便利、相对集中的原则，编制社区养老服务设施专项规划，经本级人民政府批准后组织实施", .require⟩
theorem cases_4c8ef561e37f_22 : Cases norm_4c8ef561e37f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得将社区养老服务用房等设施挪作他用。 -/
def norm_4c8ef561e37f_27 : Norm := ⟨"任何单位和个人", "将社区养老服务用房等设施挪作他用", .forbid⟩
theorem cases_4c8ef561e37f_27 : Cases norm_4c8ef561e37f_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　财政部门应当会同相关部门对居家养老财政资金的使用情况进行监督管理。 -/
def norm_4c8ef561e37f_37 : Norm := ⟨"财政部门", "会同相关部门对居家养老财政资金的使用情况进行监督管理", .require⟩
theorem cases_4c8ef561e37f_37 : Cases norm_4c8ef561e37f_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市场监督管理部门应当加强养老服务广告、食品药品、价格等领域的监督管理，依法查处违法行为。 -/
def norm_4c8ef561e37f_38 : Norm := ⟨"市场监督管理部门", "加强养老服务广告、食品药品、价格等领域的监督管理，依法查处违法行为", .require⟩
theorem cases_4c8ef561e37f_38 : Cases norm_4c8ef561e37f_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　民政部门应当会同市场监督管理等有关部门，组织对养老服务机构的服务队伍、设施设备条件、管理水平、服务质量等进行综合评估，评估结果向社会公开。 -/
def norm_4c8ef561e37f_39 : Norm := ⟨"民政部门", "会同市场监督管理等有关部门，组织对养老服务机构的服务队伍、设施设备条件、管理水平、服务质量等进行综合评估，评估结果向社会公开", .require⟩
theorem cases_4c8ef561e37f_39 : Cases norm_4c8ef561e37f_39 .aligned .opposed := obligation _ _

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
-/
/- 原文节选　第五条　市人民政府应当加强停车场建设和管理的领导工作，建立停车场建设和管理联席会议制度，明确联席会议成员单位职责分工，研究制定相关政策，协调解决市区停车场建设和管理的重大问题。 -/
def norm_0512061ac914_5 : Norm := ⟨"市人民政府", "加强停车场建设和管理的领导工作，建立停车场建设和管理联席会议制度，明确联席会议成员单位职责分工，研究制定相关政策，协调解决市区停车场建设和管理的重大问题", .require⟩
theorem cases_0512061ac914_5 : Cases norm_0512061ac914_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公安机关交通管理部门应当在道路停车泊位使用十日前，将施划地点、停车时段、停车种类以及其他规定事项向社会公告，并在该路段以显著标志公示。 -/
def norm_0512061ac914_29 : Norm := ⟨"公安机关交通管理部门", "在道路停车泊位使用十日前，将施划地点、停车时段、停车种类以及其他规定事项向社会公告，并在该路段以显著标志公示", .require⟩
theorem cases_0512061ac914_29 : Cases norm_0512061ac914_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市管理主管部门应当会同有关部门单位在公共场所合理设置非机动车停放区（点），加强对非机动车的停放管理。 -/
def norm_0512061ac914_35 : Norm := ⟨"城市管理主管部门", "会同有关部门单位在公共场所合理设置非机动车停放区（点），加强对非机动车的停放管理", .require⟩
theorem cases_0512061ac914_35 : Cases norm_0512061ac914_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　互联网租赁非机动车经营单位应当加强所属车辆的停放管理，制定巡查制度和违规停放车辆清理制度，及时清理违规停放车辆。 -/
def norm_0512061ac914_38 : Norm := ⟨"互联网租赁非机动车经营单位", "加强所属车辆的停放管理，制定巡查制度和违规停放车辆清理制度，及时清理违规停放车辆", .require⟩
theorem cases_0512061ac914_38 : Cases norm_0512061ac914_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市公安机关应当会同市工业和信息化等有关部门、单位组织建设停车信息综合管理服务平台，实现停车引导与互联网融合。 -/
def norm_0512061ac914_39 : Norm := ⟨"市公安机关", "会同市工业和信息化等有关部门、单位组织建设停车信息综合管理服务平台，实现停车引导与互联网融合", .require⟩
theorem cases_0512061ac914_39 : Cases norm_0512061ac914_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市公安机关应当会同市工业和信息化等有关部门、单位组织实施公共停车场、企业事业单位收费专用停车场、道路停车泊位信息化改造，加强指导和服务，满足停车信息综合管理服务平台数据接驳要求。 -/
def norm_0512061ac914_40 : Norm := ⟨"市公安机关", "会同市工业和信息化等有关部门、单位组织实施公共停车场、企业事业单位收费专用停车场、道路停车泊位信息化改造，加强指导和服务，满足停车信息综合管理服务平台数据接驳要求", .require⟩
theorem cases_0512061ac914_40 : Cases norm_0512061ac914_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市公安机关应当会同市发展和改革、自然资源和规划、市场监管、住房和城乡建设、城市管理、工业和信息化等主管部门建立停车信息互通共享机制，定期通报停车场规划、建设、使用、管理等信息。 -/
def norm_0512061ac914_42 : Norm := ⟨"市公安机关", "会同市发展和改革、自然资源和规划、市场监管、住房和城乡建设、城市管理、工业和信息化等主管部门建立停车信息互通共享机制，定期通报停车场规划、建设、使用、管理等信息", .require⟩
theorem cases_0512061ac914_42 : Cases norm_0512061ac914_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　发展和改革主管部门应当按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则，对实行政府定价、政府指导价管理的停车场制定差别化的收费标准，经履行法定程序，报市人民政府批准后，向社会公布。 -/
def norm_0512061ac914_43 : Norm := ⟨"发展和改革主管部门", "按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则，对实行政府定价、政府指导价管理的停车场制定差别化的收费标准，经履行法定程序，报市人民政府批准后，向社会公布", .require⟩
theorem cases_0512061ac914_43 : Cases norm_0512061ac914_43 .aligned .opposed := obligation _ _

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
-/
/- 原文节选　第七条　本市各级人民政府以及有关部门应当加强扬尘污染防治的宣传普及，增强全社会扬尘污染防治意识。 -/
def norm_6a78c034ec17_7 : Norm := ⟨"本市各级人民政府以及有关部门", "加强扬尘污染防治的宣传普及，增强全社会扬尘污染防治意识", .require⟩
theorem cases_6a78c034ec17_7 : Cases norm_6a78c034ec17_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　工程监理单位应当将扬尘污染防治纳入工程监理范围。 -/
def norm_6a78c034ec17_12 : Norm := ⟨"工程监理单位", "将扬尘污染防治纳入工程监理范围", .require⟩
theorem cases_6a78c034ec17_12 : Cases norm_6a78c034ec17_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　负有扬尘污染防治监督管理职责的部门应当建立扬尘污染投诉举报制度，公布投诉举报方式。 -/
def norm_6a78c034ec17_28 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立扬尘污染投诉举报制度，公布投诉举报方式", .require⟩
theorem cases_6a78c034ec17_28 : Cases norm_6a78c034ec17_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　负有扬尘污染防治监督管理职责的部门应当将企业事业单位和其他生产经营者关于扬尘污染的违法信息依法记入信用记录。 -/
def norm_6a78c034ec17_29 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "将企业事业单位和其他生产经营者关于扬尘污染的违法信息依法记入信用记录", .require⟩
theorem cases_6a78c034ec17_29 : Cases norm_6a78c034ec17_29 .aligned .opposed := obligation _ _

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
-/
/- 原文节选　第七条　公民应当爱国、敬业、诚信、友善，自觉遵守文明公约，自觉践行“扬州文明有礼二十四条”，自觉维护社会公德、职业道德、家庭美德，提升个人品德，积极参与文明行为促进工作。 -/
def norm_8833c3937c2f_7 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，自觉遵守文明公约，自觉践行“扬州文明有礼二十四条”，自觉维护社会公德、职业道德、家庭美德，提升个人品德，积极参与文明行为促进工作", .require⟩
theorem cases_8833c3937c2f_7 : Cases norm_8833c3937c2f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　精神文明建设工作机构应当建立文明行为评估工作机制，定期组织开展文明指数测评、文明行为促进情况社会调查等工作，测评、调查结果向社会公布。 -/
def norm_8833c3937c2f_25 : Norm := ⟨"精神文明建设工作机构", "建立文明行为评估工作机制，定期组织开展文明指数测评、文明行为促进情况社会调查等工作，测评、调查结果向社会公布", .require⟩
theorem cases_8833c3937c2f_25 : Cases norm_8833c3937c2f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　精神文明建设工作机构应当按照治理方案，协调相关行政执法部门，建立健全综合治理工作机制和查处协调联动机制，开展联合执法、重点监管等工作。 -/
def norm_8833c3937c2f_27 : Norm := ⟨"精神文明建设工作机构", "按照治理方案，协调相关行政执法部门，建立健全综合治理工作机制和查处协调联动机制，开展联合执法、重点监管等工作", .require⟩
theorem cases_8833c3937c2f_27 : Cases norm_8833c3937c2f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　负有文明行为促进工作职责的部门应当互通信息，密切配合，建立文明行为促进工作信息共享机制。 -/
def norm_8833c3937c2f_29 : Norm := ⟨"负有文明行为促进工作职责的部门", "互通信息，密切配合，建立文明行为促进工作信息共享机制", .require⟩
theorem cases_8833c3937c2f_29 : Cases norm_8833c3937c2f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　企业事业单位和其他组织应当对其工作场所、营业场所或者服务区域范围内的不文明行为进行劝阻。 -/
def norm_8833c3937c2f_35 : Norm := ⟨"企业事业单位和其他组织", "对其工作场所、营业场所或者服务区域范围内的不文明行为进行劝阻", .require⟩
theorem cases_8833c3937c2f_35 : Cases norm_8833c3937c2f_35 .aligned .opposed := obligation _ _

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
-/
/- 原文节选　第八条　市人民政府应当对扬州古城、大运河扬州段、蜀冈-瘦西湖风景名胜区等适宜整体保护和利用的旅游资源，组织编制旅游专项规划。 -/
def norm_b96a6069c042_8 : Norm := ⟨"市人民政府", "对扬州古城、大运河扬州段、蜀冈-瘦西湖风景名胜区等适宜整体保护和利用的旅游资源，组织编制旅游专项规划", .require⟩
theorem cases_b96a6069c042_8 : Cases norm_b96a6069c042_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织对本市旅游资源进行调查，建立、更新旅游资源数据库，并向社会公布旅游资源信息。 -/
def norm_b96a6069c042_11 : Norm := ⟨"市人民政府", "组织对本市旅游资源进行调查，建立、更新旅游资源数据库，并向社会公布旅游资源信息", .require⟩
theorem cases_b96a6069c042_11 : Cases norm_b96a6069c042_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当积极促进全域旅游发展，培植、整合、利用旅游资源，推进产业融合，优化公共服务，加强综合管理，将扬州全域建设成为完整旅游目的地。 -/
def norm_b96a6069c042_14 : Norm := ⟨"市人民政府", "积极促进全域旅游发展，培植、整合、利用旅游资源，推进产业融合，优化公共服务，加强综合管理，将扬州全域建设成为完整旅游目的地", .require⟩
theorem cases_b96a6069c042_14 : Cases norm_b96a6069c042_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市旅游主管部门应当会同市市场监督管理部门，依据国家标准、行业标准、地方标准，研究制定具有地方特色的旅游业标准，加强旅游标准化国际合作，形成完善的旅游标准体系。 -/
def norm_b96a6069c042_35 : Norm := ⟨"市旅游主管部门", "会同市市场监督管理部门，依据国家标准、行业标准、地方标准，研究制定具有地方特色的旅游业标准，加强旅游标准化国际合作，形成完善的旅游标准体系", .require⟩
theorem cases_b96a6069c042_35 : Cases norm_b96a6069c042_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旅游主管部门应当根据本行政区域内旅游状况，制定、发布和宣传文明旅游行为规范。 -/
def norm_b96a6069c042_42 : Norm := ⟨"旅游主管部门", "根据本行政区域内旅游状况，制定、发布和宣传文明旅游行为规范", .require⟩
theorem cases_b96a6069c042_42 : Cases norm_b96a6069c042_42 .aligned .opposed := obligation _ _

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
-/
/- 原文节选　第五条　各级人民政府应当将河道整治、运行、维修、养护、保洁等管理经费纳入财政预算。 -/
def norm_dbd6dfd775c8_5 : Norm := ⟨"各级人民政府", "将河道整治、运行、维修、养护、保洁等管理经费纳入财政预算", .require⟩
theorem cases_dbd6dfd775c8_5 : Cases norm_dbd6dfd775c8_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强河道管理宣传教育，引导公众自觉遵守河道管理相关法律法规。 -/
def norm_dbd6dfd775c8_7 : Norm := ⟨"各级人民政府", "加强河道管理宣传教育，引导公众自觉遵守河道管理相关法律法规", .require⟩
theorem cases_dbd6dfd775c8_7 : Cases norm_dbd6dfd775c8_7 .aligned .opposed := obligation _ _

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
-/
/- 原文节选　第八条　市住房和城乡建设部门应当会同自然资源和规划、生态环境、水利、城市管理等部门，编制海绵城市建设技术导则，经征求社会公众和专家意见后向社会公布，为海绵城市的建设和运行维护提供技术指导。 -/
def norm_1085ac98ba93_8 : Norm := ⟨"市住房和城乡建设部门", "会同自然资源和规划、生态环境、水利、城市管理等部门，编制海绵城市建设技术导则，经征求社会公众和专家意见后向社会公布，为海绵城市的建设和运行维护提供技术指导", .require⟩
theorem cases_1085ac98ba93_8 : Cases norm_1085ac98ba93_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当在勘察、设计、施工、监理等招标文件和合同中载明建设项目海绵城市建设工程的相关要求，并组织勘察、设计、施工、监理等单位落实。 -/
def norm_1085ac98ba93_13 : Norm := ⟨"建设单位", "在勘察、设计、施工、监理等招标文件和合同中载明建设项目海绵城市建设工程的相关要求，并组织勘察、设计、施工、监理等单位落实", .require⟩
theorem cases_1085ac98ba93_13 : Cases norm_1085ac98ba93_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　运行维护单位应当建立健全海绵城市设施运行维护制度和操作规程，配备专业维护人员和设备，定期开展巡查、养护和维护，设置必要的警示标识，确保海绵城市设施正常安全运行。 -/
def norm_1085ac98ba93_18 : Norm := ⟨"运行维护单位", "建立健全海绵城市设施运行维护制度和操作规程，配备专业维护人员和设备，定期开展巡查、养护和维护，设置必要的警示标识，确保海绵城市设施正常安全运行", .require⟩
theorem cases_1085ac98ba93_18 : Cases norm_1085ac98ba93_18 .aligned .opposed := obligation _ _

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
-/
/- 原文节选　第八条　本市各级人民政府及其有关部门应当加强消防安全宣传教育，发挥公益性消防宣传教育场所作用，提高公民的消防安全意识和防火、灭火、避难、逃生技能。 -/
def norm_7479e7864e22_8 : Norm := ⟨"本市各级人民政府及其有关部门", "加强消防安全宣传教育，发挥公益性消防宣传教育场所作用，提高公民的消防安全意识和防火、灭火、避难、逃生技能", .require⟩
theorem cases_7479e7864e22_8 : Cases norm_7479e7864e22_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　本市各级人民政府应当将智慧消防建设纳入智慧城市总体布局，统一规划、建设和管理，推动大数据、物联网、云计算、人工智能等先进技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用，提升火灾防控和应急救援水平。 -/
def norm_7479e7864e22_19 : Norm := ⟨"本市各级人民政府", "将智慧消防建设纳入智慧城市总体布局，统一规划、建设和管理，推动大数据、物联网、云计算、人工智能等先进技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用，提升火灾防控和应急救援水平", .require⟩
theorem cases_7479e7864e22_19 : Cases norm_7479e7864e22_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当组织消防救援机构、发展和改革、自然资源和规划、住房和城乡建设、文化广电和旅游（文物）、交通运输、应急管理等有关部门，按照统筹兼顾、科学规划、保障安全、合理利用的原则，编制扬州古城消防专项规划，并将涉及空间利用的内容统筹纳入国土空间规划。 -/
def norm_7479e7864e22_21 : Norm := ⟨"市人民政府", "组织消防救援机构、发展和改革、自然资源和规划、住房和城乡建设、文化广电和旅游（文物）、交通运输、应急管理等有关部门，按照统筹兼顾、科学规划、保障安全、合理利用的原则，编制扬州古城消防专项规划，并将涉及空间利用的内容统筹纳入国土空间规划", .require⟩
theorem cases_7479e7864e22_21 : Cases norm_7479e7864e22_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　消防救援机构应当规范优化调度指挥机制，将单位专职消防队、微型消防站和社会应急力量统一纳入调度体系，建立与森林防火、化工园区、水上等专业应急救援队伍、志愿队伍共训共练、救援合作机制。 -/
def norm_7479e7864e22_37 : Norm := ⟨"消防救援机构", "规范优化调度指挥机制，将单位专职消防队、微型消防站和社会应急力量统一纳入调度体系，建立与森林防火、化工园区、水上等专业应急救援队伍、志愿队伍共训共练、救援合作机制", .require⟩
theorem cases_7479e7864e22_37 : Cases norm_7479e7864e22_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　消防救援机构应当按照分级监督管理要求，依法对机关、团体、企业、事业等单位遵守消防法律、法规、规章的情况进行监督检查，定期向社会公布消防监督检查结果和影响公共安全的火灾隐患。 -/
def norm_7479e7864e22_41 : Norm := ⟨"消防救援机构", "按照分级监督管理要求，依法对机关、团体、企业、事业等单位遵守消防法律、法规、规章的情况进行监督检查，定期向社会公布消防监督检查结果和影响公共安全的火灾隐患", .require⟩
theorem cases_7479e7864e22_41 : Cases norm_7479e7864e22_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市消防救援机构应当会同有关部门建立消防专家智库与人才储备库。 -/
def norm_7479e7864e22_42 : Norm := ⟨"市消防救援机构", "会同有关部门建立消防专家智库与人才储备库", .require⟩
theorem cases_7479e7864e22_42 : Cases norm_7479e7864e22_42 .aligned .opposed := obligation _ _

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
-/
/- 原文节选　第八条　单位和个人应当积极践行绿色低碳生活，减少生活垃圾产生，履行生活垃圾分类投放义务。 -/
def norm_de53272b50a8_8 : Norm := ⟨"单位和个人", "积极践行绿色低碳生活，减少生活垃圾产生，履行生活垃圾分类投放义务", .require⟩
theorem cases_de53272b50a8_8 : Cases norm_de53272b50a8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市城市管理部门应当会同发展和改革、自然资源和规划、住房和城乡建设等部门，编制建设工程配套生活垃圾分类收集设施建设规范。 -/
def norm_de53272b50a8_12 : Norm := ⟨"市城市管理部门", "会同发展和改革、自然资源和规划、住房和城乡建设等部门，编制建设工程配套生活垃圾分类收集设施建设规范", .require⟩
theorem cases_de53272b50a8_12 : Cases norm_de53272b50a8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处置设施、场所。 -/
def norm_de53272b50a8_15 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处置设施、场所", .forbid⟩
theorem cases_de53272b50a8_15 : Cases norm_de53272b50a8_15 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　城市管理部门应当组织建设生活垃圾分类示范教育基地，组织生活垃圾收集、运输、处置设施对公众有序开放。 -/
def norm_de53272b50a8_36 : Norm := ⟨"城市管理部门", "组织建设生活垃圾分类示范教育基地，组织生活垃圾收集、运输、处置设施对公众有序开放", .require⟩
theorem cases_de53272b50a8_36 : Cases norm_de53272b50a8_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　城市管理部门应当利用信息化手段，采集生活垃圾分类投放、收集、运输、处置与再生资源利用等信息，实现生活垃圾分类全过程监管。 -/
def norm_de53272b50a8_41 : Norm := ⟨"城市管理部门", "利用信息化手段，采集生活垃圾分类投放、收集、运输、处置与再生资源利用等信息，实现生活垃圾分类全过程监管", .require⟩
theorem cases_de53272b50a8_41 : Cases norm_de53272b50a8_41 .aligned .opposed := obligation _ _

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
-/
/- 原文节选　第十一条　市生态环境主管部门及其派出机构应当会同市、县（市、区）农业农村主管部门组织编制畜禽养殖污染防治规划，报本级人民政府批准实施。 -/
def norm_71acaa7a4db3_11 : Norm := ⟨"市生态环境主管部门及其派出机构", "会同市、县（市、区）农业农村主管部门组织编制畜禽养殖污染防治规划，报本级人民政府批准实施", .require⟩
theorem cases_71acaa7a4db3_11 : Cases norm_71acaa7a4db3_11 .aligned .opposed := obligation _ _

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
-/
/- 原文节选　第十三条　公办养老机构应当发挥提供基本养老服务的基础作用，在满足特困供养老年人集中供养需求的前提下，优先收住经济困难的高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人以及老年优抚对象、为社会作出重要贡献的老年人。 -/
def norm_cf29c02bb1a5_13 : Norm := ⟨"公办养老机构", "发挥提供基本养老服务的基础作用，在满足特困供养老年人集中供养需求的前提下，优先收住经济困难的高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人以及老年优抚对象、为社会作出重要贡献的老年人", .require⟩
theorem cases_cf29c02bb1a5_13 : Cases norm_cf29c02bb1a5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民政部门应当会同发展和改革、商务、人力资源和社会保障等部门，建立健全养老服务人才培养、使用、评价和激励制度。 -/
def norm_cf29c02bb1a5_14 : Norm := ⟨"民政部门", "会同发展和改革、商务、人力资源和社会保障等部门，建立健全养老服务人才培养、使用、评价和激励制度", .require⟩
theorem cases_cf29c02bb1a5_14 : Cases norm_cf29c02bb1a5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市医疗保障部门应当建立并完善符合老年病种特点、重点为老年人服务的医疗卫生机构的医疗保险结算方式，强化对家庭病床、家庭医生签约服务的支持，对符合规定的家庭病床的医疗服务费用纳入基本医疗保险基金支付范围。 -/
def norm_cf29c02bb1a5_19 : Norm := ⟨"市医疗保障部门", "建立并完善符合老年病种特点、重点为老年人服务的医疗卫生机构的医疗保险结算方式，强化对家庭病床、家庭医生签约服务的支持，对符合规定的家庭病床的医疗服务费用纳入基本医疗保险基金支付范围", .require⟩
theorem cases_cf29c02bb1a5_19 : Cases norm_cf29c02bb1a5_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公安机关应当建立健全走失老年人紧急查找机制。 -/
def norm_cf29c02bb1a5_30 : Norm := ⟨"公安机关", "建立健全走失老年人紧急查找机制", .require⟩
theorem cases_cf29c02bb1a5_30 : Cases norm_cf29c02bb1a5_30 .aligned .opposed := obligation _ _

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
-/
/- 原文节选　第四条　市人民政府应当加强对风景名胜区保护工作的领导，将风景名胜区的保护、建设、利用、管理纳入全市国民经济和社会发展规划，建立健全重大事项协调机制。 -/
def norm_d20a6d265fb1_4 : Norm := ⟨"市人民政府", "加强对风景名胜区保护工作的领导，将风景名胜区的保护、建设、利用、管理纳入全市国民经济和社会发展规划，建立健全重大事项协调机制", .require⟩
theorem cases_d20a6d265fb1_4 : Cases norm_d20a6d265fb1_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织有关部门定期对风景名胜区的保护、建设、利用、管理情况进行检查，并向市人民代表大会常务委员会报告。 -/
def norm_d20a6d265fb1_6 : Norm := ⟨"市人民政府", "组织有关部门定期对风景名胜区的保护、建设、利用、管理情况进行检查，并向市人民代表大会常务委员会报告", .require⟩
theorem cases_d20a6d265fb1_6 : Cases norm_d20a6d265fb1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源和规划部门应当将天际线保护纳入本条例第十二条规定的范围内新建建筑的审批条件，采用升放气球视觉实地校验、计算机模拟高度等办法，确保达到高度控制的要求。 -/
def norm_d20a6d265fb1_13 : Norm := ⟨"自然资源和规划部门", "将天际线保护纳入本条例第十二条规定的范围内新建建筑的审批条件，采用升放气球视觉实地校验、计算机模拟高度等办法，确保达到高度控制的要求", .require⟩
theorem cases_d20a6d265fb1_13 : Cases norm_d20a6d265fb1_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当建立风景名胜区水环境保护长效管理机制，统筹对风景名胜区水系及上下游河流、湖泊等水体和湿地的保护。 -/
def norm_d20a6d265fb1_20 : Norm := ⟨"市人民政府", "建立风景名胜区水环境保护长效管理机制，统筹对风景名胜区水系及上下游河流、湖泊等水体和湿地的保护", .require⟩
theorem cases_d20a6d265fb1_20 : Cases norm_d20a6d265fb1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当加强风景名胜区文化遗产保护和传承工作，统一协调文化遗产的动态保护、活化利用和创新表达。 -/
def norm_d20a6d265fb1_25 : Norm := ⟨"市人民政府", "加强风景名胜区文化遗产保护和传承工作，统一协调文化遗产的动态保护、活化利用和创新表达", .require⟩
theorem cases_d20a6d265fb1_25 : Cases norm_d20a6d265fb1_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
