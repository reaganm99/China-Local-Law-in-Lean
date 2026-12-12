import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
-/
/- 原文节选　第七条　县级以上人民政府应当推动禁毒示范城市创建活动，提升禁毒工作治理水平。 -/
def norm_71629d58bdc4_7 : Norm := ⟨"县级以上人民政府", "推动禁毒示范城市创建活动，提升禁毒工作治理水平", .require⟩
theorem cases_71629d58bdc4_7 : Cases norm_71629d58bdc4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关应当结合禁毒工作实际，加强区域协作，开展禁毒信息和涉毒线索的收集、使用、交流和研判工作，构建联查联防联控立体化防控体系。 -/
def norm_71629d58bdc4_9 : Norm := ⟨"公安机关", "结合禁毒工作实际，加强区域协作，开展禁毒信息和涉毒线索的收集、使用、交流和研判工作，构建联查联防联控立体化防控体系", .require⟩
theorem cases_71629d58bdc4_9 : Cases norm_71629d58bdc4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立毒品违法犯罪行为举报奖励制度，公布举报方式，依法保护和奖励举报人。 -/
def norm_71629d58bdc4_10 : Norm := ⟨"县级以上人民政府", "建立毒品违法犯罪行为举报奖励制度，公布举报方式，依法保护和奖励举报人", .require⟩
theorem cases_71629d58bdc4_10 : Cases norm_71629d58bdc4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当建立健全由禁毒委员会组织、成员单位配合、社会各界广泛参与的禁毒宣传和毒品预防教育体系。 -/
def norm_71629d58bdc4_12 : Norm := ⟨"县级以上人民政府", "建立健全由禁毒委员会组织、成员单位配合、社会各界广泛参与的禁毒宣传和毒品预防教育体系", .require⟩
theorem cases_71629d58bdc4_12 : Cases norm_71629d58bdc4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府教育行政部门应当落实毒品预防教育教学计划，将禁毒知识纳入教学内容，每学期不少于两课时，推动禁毒示范学校创建。 -/
def norm_71629d58bdc4_15 : Norm := ⟨"县级以上人民政府教育行政部门", "落实毒品预防教育教学计划，将禁毒知识纳入教学内容，每学期不少于两课时，推动禁毒示范学校创建", .require⟩
theorem cases_71629d58bdc4_15 : Cases norm_71629d58bdc4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得研发、生产、经营、购买、进出口新精神活性物质。 -/
def norm_71629d58bdc4_21 : Norm := ⟨"任何单位和个人", "研发、生产、经营、购买、进出口新精神活性物质", .forbid⟩
theorem cases_71629d58bdc4_21 : Cases norm_71629d58bdc4_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得发布、传播、转载有关种毒、制毒、贩毒、吸毒的方法、技术、工艺、经验以及第一类易制毒化学品制造方法等涉毒信息。 -/
def norm_71629d58bdc4_29 : Norm := ⟨"任何单位和个人", "发布、传播、转载有关种毒、制毒、贩毒、吸毒的方法、技术、工艺、经验以及第一类易制毒化学品制造方法等涉毒信息", .forbid⟩
theorem cases_71629d58bdc4_29 : Cases norm_71629d58bdc4_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　各级人民政府应当对吸毒人员进行分类评估、分级管理、综合干预，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。 -/
def norm_71629d58bdc4_32 : Norm := ⟨"各级人民政府", "对吸毒人员进行分类评估、分级管理、综合干预，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员", .require⟩
theorem cases_71629d58bdc4_32 : Cases norm_71629d58bdc4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府卫生健康行政部门应当根据戒毒治疗服务需求，加强自愿戒毒医疗机构建设，引导、支持精神病专科医院、综合医院普遍开设戒毒治疗科（室）。 -/
def norm_71629d58bdc4_38 : Norm := ⟨"县级以上人民政府卫生健康行政部门", "根据戒毒治疗服务需求，加强自愿戒毒医疗机构建设，引导、支持精神病专科医院、综合医院普遍开设戒毒治疗科（室）", .require⟩
theorem cases_71629d58bdc4_38 : Cases norm_71629d58bdc4_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府卫生健康行政部门应当指导、支持公立医院与强制隔离戒毒场所内设医疗机构建立医疗联合体，完善戒毒医疗资质，提升戒毒治疗能力。 -/
def norm_71629d58bdc4_40 : Norm := ⟨"县级以上人民政府卫生健康行政部门", "指导、支持公立医院与强制隔离戒毒场所内设医疗机构建立医疗联合体，完善戒毒医疗资质，提升戒毒治疗能力", .require⟩
theorem cases_71629d58bdc4_40 : Cases norm_71629d58bdc4_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当推进禁毒信息化建设，汇聚整合政府部门基础数据、管理数据和公共服务机构业务数据、互联网相关数据，提升禁毒工作水平。 -/
def norm_71629d58bdc4_42 : Norm := ⟨"县级以上人民政府", "推进禁毒信息化建设，汇聚整合政府部门基础数据、管理数据和公共服务机构业务数据、互联网相关数据，提升禁毒工作水平", .require⟩
theorem cases_71629d58bdc4_42 : Cases norm_71629d58bdc4_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　医疗保障部门应当引导戒毒康复人员参加医疗保险。 -/
def norm_71629d58bdc4_44 : Norm := ⟨"医疗保障部门", "引导戒毒康复人员参加医疗保险", .require⟩
theorem cases_71629d58bdc4_44 : Cases norm_71629d58bdc4_44 .aligned .opposed := obligation _ _

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
-/
/- 原文节选　第四条　县级以上人民政府应当加强对禁牧、轮牧、休牧工作的领导，将其纳入国民经济和社会发展规划，所需经费按照事权划分原则列入预算。 -/
def norm_7b8bf3112d48_4 : Norm := ⟨"县级以上人民政府", "加强对禁牧、轮牧、休牧工作的领导，将其纳入国民经济和社会发展规划，所需经费按照事权划分原则列入预算", .require⟩
theorem cases_7b8bf3112d48_4 : Cases norm_7b8bf3112d48_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级人民政府林业草原主管部门应当依据国家草原载畜量标准，定期核定并公布本行政区域内草地载畜量。 -/
def norm_7b8bf3112d48_9 : Norm := ⟨"县级人民政府林业草原主管部门", "依据国家草原载畜量标准，定期核定并公布本行政区域内草地载畜量", .require⟩
theorem cases_7b8bf3112d48_9 : Cases norm_7b8bf3112d48_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级人民政府林业草原主管部门应当在禁牧区、轮牧区、休牧区的主要路口和牲畜活动频繁的区域，设置界桩、围栏、标识等设施，载明区域名称、范围和期限。 -/
def norm_7b8bf3112d48_12 : Norm := ⟨"县级人民政府林业草原主管部门", "在禁牧区、轮牧区、休牧区的主要路口和牲畜活动频繁的区域，设置界桩、围栏、标识等设施，载明区域名称、范围和期限", .require⟩
theorem cases_7b8bf3112d48_12 : Cases norm_7b8bf3112d48_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级人民政府林业草原主管部门应当建立巡查制度，并通报巡查结果。 -/
def norm_7b8bf3112d48_13 : Norm := ⟨"县级人民政府林业草原主管部门", "建立巡查制度，并通报巡查结果", .require⟩
theorem cases_7b8bf3112d48_13 : Cases norm_7b8bf3112d48_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府林业草原主管部门应当对禁牧、轮牧、休牧区域林地、草地生态植被恢复情况进行动态监测和评估，并定期向本级人民政府和上一级人民政府林业草原主管部门报告。 -/
def norm_7b8bf3112d48_14 : Norm := ⟨"县级以上人民政府林业草原主管部门", "对禁牧、轮牧、休牧区域林地、草地生态植被恢复情况进行动态监测和评估，并定期向本级人民政府和上一级人民政府林业草原主管部门报告", .require⟩
theorem cases_7b8bf3112d48_14 : Cases norm_7b8bf3112d48_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立健全生态保护补偿制度，对禁牧、轮牧、休牧区域内相关组织和个人给予补偿。 -/
def norm_7b8bf3112d48_16 : Norm := ⟨"县级以上人民政府", "建立健全生态保护补偿制度，对禁牧、轮牧、休牧区域内相关组织和个人给予补偿", .require⟩
theorem cases_7b8bf3112d48_16 : Cases norm_7b8bf3112d48_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当引导、扶持适宜禁牧、轮牧、休牧区域内的乡村特色产业发展，结合乡村振兴战略等有关政策，统筹资金在产业发展等方面给予补助。 -/
def norm_7b8bf3112d48_17 : Norm := ⟨"县级以上人民政府", "引导、扶持适宜禁牧、轮牧、休牧区域内的乡村特色产业发展，结合乡村振兴战略等有关政策，统筹资金在产业发展等方面给予补助", .require⟩
theorem cases_7b8bf3112d48_17 : Cases norm_7b8bf3112d48_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强禁牧、轮牧、休牧工作的宣传教育。 -/
def norm_7b8bf3112d48_18 : Norm := ⟨"各级人民政府", "加强禁牧、轮牧、休牧工作的宣传教育", .require⟩
theorem cases_7b8bf3112d48_18 : Cases norm_7b8bf3112d48_18 .aligned .opposed := obligation _ _

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
-/
/- 原文节选　第四条　县级以上人民政府应当将科学技术进步工作纳入国民经济和社会发展规划，保障科学技术进步与经济建设、社会发展相协调。 -/
def norm_ffcac9ec235b_4 : Norm := ⟨"县级以上人民政府", "将科学技术进步工作纳入国民经济和社会发展规划，保障科学技术进步与经济建设、社会发展相协调", .require⟩
theorem cases_ffcac9ec235b_4 : Cases norm_ffcac9ec235b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，提高科技安全治理能力，防范和化解科技领域安全风险。 -/
def norm_ffcac9ec235b_6 : Norm := ⟨"县级以上人民政府", "健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，提高科技安全治理能力，防范和化解科技领域安全风险", .require⟩
theorem cases_ffcac9ec235b_6 : Cases norm_ffcac9ec235b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立科学技术普及工作协调制度，加强科学技术普及基础设施和基地能力建设，发展科学技术普及事业，弘扬科学精神和科学家精神，提高全体公民特别是青少年的科学文化素质。 -/
def norm_ffcac9ec235b_7 : Norm := ⟨"县级以上人民政府", "建立科学技术普及工作协调制度，加强科学技术普及基础设施和基地能力建设，发展科学技术普及事业，弘扬科学精神和科学家精神，提高全体公民特别是青少年的科学文化素质", .require⟩
theorem cases_ffcac9ec235b_7 : Cases norm_ffcac9ec235b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当统筹规划基础研究、应用研究和成果转化工作，推动基础研究、应用研究与成果转化有效衔接，促进科技创新与产业创新融合发展。 -/
def norm_ffcac9ec235b_9 : Norm := ⟨"省人民政府", "统筹规划基础研究、应用研究和成果转化工作，推动基础研究、应用研究与成果转化有效衔接，促进科技创新与产业创新融合发展", .require⟩
theorem cases_ffcac9ec235b_9 : Cases norm_ffcac9ec235b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当建立稳定支持基础研究的投入机制。 -/
def norm_ffcac9ec235b_10 : Norm := ⟨"省人民政府", "建立稳定支持基础研究的投入机制", .require⟩
theorem cases_ffcac9ec235b_10 : Cases norm_ffcac9ec235b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当推动基础研究目标导向和自由探索有机结合，建立符合基础研究规律的资源配置、人才培养、科学技术评价、激励保障等制度体系，支持科学技术人员投身基础研究。 -/
def norm_ffcac9ec235b_11 : Norm := ⟨"省人民政府", "推动基础研究目标导向和自由探索有机结合，建立符合基础研究规律的资源配置、人才培养、科学技术评价、激励保障等制度体系，支持科学技术人员投身基础研究", .require⟩
theorem cases_ffcac9ec235b_11 : Cases norm_ffcac9ec235b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当加强关键核心技术攻关统筹协调，统一调配和组织科技资源，系统布局省级科学技术项目，争取国家科学技术重大任务。 -/
def norm_ffcac9ec235b_14 : Norm := ⟨"省人民政府", "加强关键核心技术攻关统筹协调，统一调配和组织科技资源，系统布局省级科学技术项目，争取国家科学技术重大任务", .require⟩
theorem cases_ffcac9ec235b_14 : Cases norm_ffcac9ec235b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设区的市和有条件的县级人民政府应当聚焦本地特色和优势，自主或者与上级人民政府联合支持关键核心技术攻关。 -/
def norm_ffcac9ec235b_15 : Norm := ⟨"设区的市和有条件的县级人民政府", "聚焦本地特色和优势，自主或者与上级人民政府联合支持关键核心技术攻关", .require⟩
theorem cases_ffcac9ec235b_15 : Cases norm_ffcac9ec235b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当推动建设科技成果转化应用场景，开展新技术、新产品、新服务、新模式应用试验，依法向企业、高等学校、科学技术研究开发机构提供数据开放、技术验证、检验检测、示范应用等服务。 -/
def norm_ffcac9ec235b_20 : Norm := ⟨"县级以上人民政府及其有关部门", "推动建设科技成果转化应用场景，开展新技术、新产品、新服务、新模式应用试验，依法向企业、高等学校、科学技术研究开发机构提供数据开放、技术验证、检验检测、示范应用等服务", .require⟩
theorem cases_ffcac9ec235b_20 : Cases norm_ffcac9ec235b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当建立以企业为主体，以市场为导向，企业与高等学校、科学技术研究开发机构紧密合作的科技创新体系，促进各类创新要素向企业聚集，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体。 -/
def norm_ffcac9ec235b_22 : Norm := ⟨"县级以上人民政府", "建立以企业为主体，以市场为导向，企业与高等学校、科学技术研究开发机构紧密合作的科技创新体系，促进各类创新要素向企业聚集，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体", .require⟩
theorem cases_ffcac9ec235b_22 : Cases norm_ffcac9ec235b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立健全科技型企业梯次培育机制，加大对科技型中小企业、高新技术企业、专精特新企业等的孵化和扶持力度，培育具有核心竞争力的科技领军企业。 -/
def norm_ffcac9ec235b_23 : Norm := ⟨"县级以上人民政府", "建立健全科技型企业梯次培育机制，加大对科技型中小企业、高新技术企业、专精特新企业等的孵化和扶持力度，培育具有核心竞争力的科技领军企业", .require⟩
theorem cases_ffcac9ec235b_23 : Cases norm_ffcac9ec235b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当采取直接补助、后补助、以奖代补等多种投入方式，支持企业建立研发准备金制度，增加研究开发和技术创新投入，牵头承担科技攻关任务。 -/
def norm_ffcac9ec235b_24 : Norm := ⟨"县级以上人民政府", "采取直接补助、后补助、以奖代补等多种投入方式，支持企业建立研发准备金制度，增加研究开发和技术创新投入，牵头承担科技攻关任务", .require⟩
theorem cases_ffcac9ec235b_24 : Cases norm_ffcac9ec235b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　国有企业应当建立研发投入增长机制，健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_ffcac9ec235b_25 : Norm := ⟨"国有企业", "建立研发投入增长机制，健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_ffcac9ec235b_25 : Cases norm_ffcac9ec235b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当支持和保障民营企业承担科学技术计划项目、建设创新平台、开展科技成果转移转化。 -/
def norm_ffcac9ec235b_26 : Norm := ⟨"县级以上人民政府及其有关部门", "支持和保障民营企业承担科学技术计划项目、建设创新平台、开展科技成果转移转化", .require⟩
theorem cases_ffcac9ec235b_26 : Cases norm_ffcac9ec235b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当推动国家级和省级技术创新中心、制造业创新中心等技术创新类平台建设和运行，促进优势传统产业和战略性新兴产业技术创新。 -/
def norm_ffcac9ec235b_28 : Norm := ⟨"省人民政府", "推动国家级和省级技术创新中心、制造业创新中心等技术创新类平台建设和运行，促进优势传统产业和战略性新兴产业技术创新", .require⟩
theorem cases_ffcac9ec235b_28 : Cases norm_ffcac9ec235b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当支持概念验证中心、中试基地等成果转化与产业化类平台建设，开展科技成果的技术验证、中试熟化、创业孵化、示范推广等。 -/
def norm_ffcac9ec235b_29 : Norm := ⟨"省人民政府", "支持概念验证中心、中试基地等成果转化与产业化类平台建设，开展科技成果的技术验证、中试熟化、创业孵化、示范推广等", .require⟩
theorem cases_ffcac9ec235b_29 : Cases norm_ffcac9ec235b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当支持以支撑保障全链条科技创新为目标的条件保障类平台建设，开展重大科技基础设施建设与运行、野外科学观测、资源共享服务等活动。 -/
def norm_ffcac9ec235b_30 : Norm := ⟨"省人民政府", "支持以支撑保障全链条科技创新为目标的条件保障类平台建设，开展重大科技基础设施建设与运行、野外科学观测、资源共享服务等活动", .require⟩
theorem cases_ffcac9ec235b_30 : Cases norm_ffcac9ec235b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当支持新型研究开发机构等新型创新主体建设发展，引导新型创新主体聚焦科学研究、技术创新和研发服务。 -/
def norm_ffcac9ec235b_31 : Norm := ⟨"省人民政府", "支持新型研究开发机构等新型创新主体建设发展，引导新型创新主体聚焦科学研究、技术创新和研发服务", .require⟩
theorem cases_ffcac9ec235b_31 : Cases norm_ffcac9ec235b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府应当建立和完善利用财政性资金设立的科学技术研究开发机构的评估制度，将科学技术研发、成果转化、产学研合作和科技资源开放共享等情况纳入评估范围，评估结果作为机构设立和终止、完善政策、改进管理、经费支持的依据。 -/
def norm_ffcac9ec235b_34 : Norm := ⟨"省人民政府", "建立和完善利用财政性资金设立的科学技术研究开发机构的评估制度，将科学技术研发、成果转化、产学研合作和科技资源开放共享等情况纳入评估范围，评估结果作为机构设立和终止、完善政策、改进管理、经费支持的依据", .require⟩
theorem cases_ffcac9ec235b_34 : Cases norm_ffcac9ec235b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当制定和实施科学技术人才发展规划，建立健全科技创新人才培养、引进、使用、评价、交流、激励、保障等制度，营造尊重人才、公正平等、保障有力的环境。 -/
def norm_ffcac9ec235b_35 : Norm := ⟨"县级以上人民政府", "制定和实施科学技术人才发展规划，建立健全科技创新人才培养、引进、使用、评价、交流、激励、保障等制度，营造尊重人才、公正平等、保障有力的环境", .require⟩
theorem cases_ffcac9ec235b_35 : Cases norm_ffcac9ec235b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府及其有关部门应当加强战略科学家、科技领军人才、青年科技人才、卓越工程师、高技能人才等各类科学技术人才和创新团队的培养和引进。 -/
def norm_ffcac9ec235b_36 : Norm := ⟨"省人民政府及其有关部门", "加强战略科学家、科技领军人才、青年科技人才、卓越工程师、高技能人才等各类科学技术人才和创新团队的培养和引进", .require⟩
theorem cases_ffcac9ec235b_36 : Cases norm_ffcac9ec235b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当编制急需紧缺人才目录，制定急需紧缺人才引进计划，加大对急需紧缺人才的引进力度。 -/
def norm_ffcac9ec235b_37 : Norm := ⟨"县级以上人民政府", "编制急需紧缺人才目录，制定急需紧缺人才引进计划，加大对急需紧缺人才的引进力度", .require⟩
theorem cases_ffcac9ec235b_37 : Cases norm_ffcac9ec235b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当建立科学技术人员双向流动机制，引导科学技术人员在企业、事业单位、社会组织之间以及不同地区之间合理流动。 -/
def norm_ffcac9ec235b_39 : Norm := ⟨"县级以上人民政府", "建立科学技术人员双向流动机制，引导科学技术人员在企业、事业单位、社会组织之间以及不同地区之间合理流动", .require⟩
theorem cases_ffcac9ec235b_39 : Cases norm_ffcac9ec235b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及其有关部门应当完善科学技术人员服务保障制度，为科学技术人员在企业设立、项目申报、科研保障、职称评聘、成果转化等方面提供支持，在随迁子女就学、配偶安置、安居出行、医疗养老等方面提供便利。 -/
def norm_ffcac9ec235b_41 : Norm := ⟨"县级以上人民政府及其有关部门", "完善科学技术人员服务保障制度，为科学技术人员在企业设立、项目申报、科研保障、职称评聘、成果转化等方面提供支持，在随迁子女就学、配偶安置、安居出行、医疗养老等方面提供便利", .require⟩
theorem cases_ffcac9ec235b_41 : Cases norm_ffcac9ec235b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府有关部门应当提高青年科学技术人员在基础研究、应用研究、成果转化、平台基地等方面的项目承担比例，支持青年科技人才组建科研团队。 -/
def norm_ffcac9ec235b_42 : Norm := ⟨"县级以上人民政府有关部门", "提高青年科学技术人员在基础研究、应用研究、成果转化、平台基地等方面的项目承担比例，支持青年科技人才组建科研团队", .require⟩
theorem cases_ffcac9ec235b_42 : Cases norm_ffcac9ec235b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当对接中部地区崛起、黄河流域生态保护和高质量发展等重大国家战略，承接东部产业技术转移，推动与京津冀、长三角、粤港澳大湾区等区域科技创新合作。 -/
def norm_ffcac9ec235b_43 : Norm := ⟨"省人民政府", "对接中部地区崛起、黄河流域生态保护和高质量发展等重大国家战略，承接东部产业技术转移，推动与京津冀、长三角、粤港澳大湾区等区域科技创新合作", .require⟩
theorem cases_ffcac9ec235b_43 : Cases norm_ffcac9ec235b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府应当健全科学技术重大任务协同机制，加强与国家级科学技术研究开发机构、高水平大学、中央企业等合作。 -/
def norm_ffcac9ec235b_44 : Norm := ⟨"省人民政府", "健全科学技术重大任务协同机制，加强与国家级科学技术研究开发机构、高水平大学、中央企业等合作", .require⟩
theorem cases_ffcac9ec235b_44 : Cases norm_ffcac9ec235b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当完善开放包容、互惠共享的国际科学技术合作与交流机制，营造有利于创新要素跨境流动的环境，加强全方位、多层次和宽领域的国际科技创新交流合作。 -/
def norm_ffcac9ec235b_45 : Norm := ⟨"省人民政府", "完善开放包容、互惠共享的国际科学技术合作与交流机制，营造有利于创新要素跨境流动的环境，加强全方位、多层次和宽领域的国际科技创新交流合作", .require⟩
theorem cases_ffcac9ec235b_45 : Cases norm_ffcac9ec235b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府科学技术行政部门应当加强与设区的市、县级人民政府科技创新协调联动，建设重大科技创新基地与平台，共同实施科学技术重大项目，培育创新创业载体。 -/
def norm_ffcac9ec235b_46 : Norm := ⟨"省人民政府科学技术行政部门", "加强与设区的市、县级人民政府科技创新协调联动，建设重大科技创新基地与平台，共同实施科学技术重大项目，培育创新创业载体", .require⟩
theorem cases_ffcac9ec235b_46 : Cases norm_ffcac9ec235b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当完善相关社会服务和保障措施，吸引外籍科学技术人员和在国外工作的科学技术人员到本省从事科学技术研究开发工作。 -/
def norm_ffcac9ec235b_47 : Norm := ⟨"县级以上人民政府", "完善相关社会服务和保障措施，吸引外籍科学技术人员和在国外工作的科学技术人员到本省从事科学技术研究开发工作", .require⟩
theorem cases_ffcac9ec235b_47 : Cases norm_ffcac9ec235b_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当建立与科技创新发展需要相适应的财政科学技术投入增长机制，逐步提高财政科学技术投入的总体水平，确保财政科学技术投入只增不减。 -/
def norm_ffcac9ec235b_48 : Norm := ⟨"县级以上人民政府", "建立与科技创新发展需要相适应的财政科学技术投入增长机制，逐步提高财政科学技术投入的总体水平，确保财政科学技术投入只增不减", .require⟩
theorem cases_ffcac9ec235b_48 : Cases norm_ffcac9ec235b_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　省人民政府应当设立省级科学技术计划，重点支持基础研究、社会公益性技术研究、关键共性技术研究开发和转化应用等公共科学技术活动。 -/
def norm_ffcac9ec235b_49 : Norm := ⟨"省人民政府", "设立省级科学技术计划，重点支持基础研究、社会公益性技术研究、关键共性技术研究开发和转化应用等公共科学技术活动", .require⟩
theorem cases_ffcac9ec235b_49 : Cases norm_ffcac9ec235b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府及其有关部门应当完善科学技术计划项目管理信息系统，健全项目评审制度，优化项目申报和过程管理，扩大财政科研经费包干制范围，加强项目经费负面清单管理。 -/
def norm_ffcac9ec235b_50 : Norm := ⟨"县级以上人民政府及其有关部门", "完善科学技术计划项目管理信息系统，健全项目评审制度，优化项目申报和过程管理，扩大财政科研经费包干制范围，加强项目经费负面清单管理", .require⟩
theorem cases_ffcac9ec235b_50 : Cases norm_ffcac9ec235b_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　省人民政府应当设立科技创新类投资基金。 -/
def norm_ffcac9ec235b_51 : Norm := ⟨"省人民政府", "设立科技创新类投资基金", .require⟩
theorem cases_ffcac9ec235b_51 : Cases norm_ffcac9ec235b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当支持金融机构建立科技型企业评价体系和信贷机制，支持保险机构、融资担保公司为科技型企业提供保险和融资担保服务，支持科技型企业通过上市挂牌、发行债券等方式融资。 -/
def norm_ffcac9ec235b_52 : Norm := ⟨"县级以上人民政府", "支持金融机构建立科技型企业评价体系和信贷机制，支持保险机构、融资担保公司为科技型企业提供保险和融资担保服务，支持科技型企业通过上市挂牌、发行债券等方式融资", .require⟩
theorem cases_ffcac9ec235b_52 : Cases norm_ffcac9ec235b_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省人民政府应当将重大科技基础设施的建设纳入年度基本建设投资计划，支持科技基础设施和基础条件平台的建设、运行、改造和维护。 -/
def norm_ffcac9ec235b_53 : Norm := ⟨"省人民政府", "将重大科技基础设施的建设纳入年度基本建设投资计划，支持科技基础设施和基础条件平台的建设、运行、改造和维护", .require⟩
theorem cases_ffcac9ec235b_53 : Cases norm_ffcac9ec235b_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省人民政府科学技术行政部门应当会同其他有关部门，建立全省科学技术资源信息系统，提供信息查询、需求发布、预约使用等服务。 -/
def norm_ffcac9ec235b_56 : Norm := ⟨"省人民政府科学技术行政部门", "会同其他有关部门，建立全省科学技术资源信息系统，提供信息查询、需求发布、预约使用等服务", .require⟩
theorem cases_ffcac9ec235b_56 : Cases norm_ffcac9ec235b_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　省人民政府应当完善科学技术项目、科研经费全过程监督管理机制和科技监督跨部门、跨区域联动机制。 -/
def norm_ffcac9ec235b_57 : Norm := ⟨"省人民政府", "完善科学技术项目、科研经费全过程监督管理机制和科技监督跨部门、跨区域联动机制", .require⟩
theorem cases_ffcac9ec235b_57 : Cases norm_ffcac9ec235b_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　省人民政府科学技术行政部门应当加强科学技术计划项目的监督管理，创新项目管理模式，优化完善项目管理信息系统和科技报告制度。 -/
def norm_ffcac9ec235b_58 : Norm := ⟨"省人民政府科学技术行政部门", "加强科学技术计划项目的监督管理，创新项目管理模式，优化完善项目管理信息系统和科技报告制度", .require⟩
theorem cases_ffcac9ec235b_58 : Cases norm_ffcac9ec235b_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　省人民政府应当完善科技伦理治理规范，健全科技伦理审查、评估、监管体系，加强科技伦理教育，引导科学技术人员遵守科技伦理要求。 -/
def norm_ffcac9ec235b_61 : Norm := ⟨"省人民政府", "完善科技伦理治理规范，健全科技伦理审查、评估、监管体系，加强科技伦理教育，引导科学技术人员遵守科技伦理要求", .require⟩
theorem cases_ffcac9ec235b_61 : Cases norm_ffcac9ec235b_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府科学技术行政部门应当加强财政性科学技术资金的监督管理，建立完善财政性科学技术资金使用机制和绩效管理制度。 -/
def norm_ffcac9ec235b_62 : Norm := ⟨"县级以上人民政府科学技术行政部门", "加强财政性科学技术资金的监督管理，建立完善财政性科学技术资金使用机制和绩效管理制度", .require⟩
theorem cases_ffcac9ec235b_62 : Cases norm_ffcac9ec235b_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府科学技术行政部门应当建立评审专家库，完善专家的遴选、使用等管理制度。 -/
def norm_ffcac9ec235b_63 : Norm := ⟨"县级以上人民政府科学技术行政部门", "建立评审专家库，完善专家的遴选、使用等管理制度", .require⟩
theorem cases_ffcac9ec235b_63 : Cases norm_ffcac9ec235b_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府应当加强科学技术保密能力建设。 -/
def norm_ffcac9ec235b_64 : Norm := ⟨"县级以上人民政府", "加强科学技术保密能力建设", .require⟩
theorem cases_ffcac9ec235b_64 : Cases norm_ffcac9ec235b_64 .aligned .opposed := obligation _ _

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
-/
/- 原文节选　第八条　县级以上人民政府应当加强耕地保护，建立耕地种植用途监测网络，严格控制各类占用耕地行为，依法落实占用耕地补偿制度。 -/
def norm_1921ee1cca1e_8 : Norm := ⟨"县级以上人民政府", "加强耕地保护，建立耕地种植用途监测网络，严格控制各类占用耕地行为，依法落实占用耕地补偿制度", .require⟩
theorem cases_1921ee1cca1e_8 : Cases norm_1921ee1cca1e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强高标准农田建设，健全保障机制，加大投入和管护力度，明确管护主体，落实管护责任，完善管护措施。 -/
def norm_1921ee1cca1e_9 : Norm := ⟨"各级人民政府", "加强高标准农田建设，健全保障机制，加大投入和管护力度，明确管护主体，落实管护责任，完善管护措施", .require⟩
theorem cases_1921ee1cca1e_9 : Cases norm_1921ee1cca1e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当采取农用地整理、整沟治理、土地复垦等措施加强耕地生态保护，实施水土流失综合治理、土壤污染防治、盐碱地综合改造、旱作梯田建设和老旧梯田提升改造，增强土壤肥力和水源涵养能力。 -/
def norm_1921ee1cca1e_10 : Norm := ⟨"各级人民政府", "采取农用地整理、整沟治理、土地复垦等措施加强耕地生态保护，实施水土流失综合治理、土壤污染防治、盐碱地综合改造、旱作梯田建设和老旧梯田提升改造，增强土壤肥力和水源涵养能力", .require⟩
theorem cases_1921ee1cca1e_10 : Cases norm_1921ee1cca1e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当组织开展撂荒地摸底调查，因地制宜、分类推进撂荒地治理。 -/
def norm_1921ee1cca1e_11 : Norm := ⟨"县级以上人民政府", "组织开展撂荒地摸底调查，因地制宜、分类推进撂荒地治理", .require⟩
theorem cases_1921ee1cca1e_11 : Cases norm_1921ee1cca1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当扶持谷子、高粱、荞麦、莜麦、绿豆、豌豆、马铃薯等特色杂粮农作物的品种选育和种子生产，推广符合产业发展需求的优良品种，优化杂粮生产布局，发展规模化种植。 -/
def norm_1921ee1cca1e_12 : Norm := ⟨"县级以上人民政府", "扶持谷子、高粱、荞麦、莜麦、绿豆、豌豆、马铃薯等特色杂粮农作物的品种选育和种子生产，推广符合产业发展需求的优良品种，优化杂粮生产布局，发展规模化种植", .require⟩
theorem cases_1921ee1cca1e_12 : Cases norm_1921ee1cca1e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当加强农业机械化作业基础条件建设，提高对农业机械化的资金投入，促进粮食生产全程机械化，提高粮食生产效率。 -/
def norm_1921ee1cca1e_14 : Norm := ⟨"各级人民政府", "加强农业机械化作业基础条件建设，提高对农业机械化的资金投入，促进粮食生产全程机械化，提高粮食生产效率", .require⟩
theorem cases_1921ee1cca1e_14 : Cases norm_1921ee1cca1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当支持科研院所、高等学校根据耕种条件，开展适用于小麦、玉米、杂粮等粮食生产技术以及先进农业机械的研发创新和推广应用。 -/
def norm_1921ee1cca1e_15 : Norm := ⟨"县级以上人民政府及其有关部门", "支持科研院所、高等学校根据耕种条件，开展适用于小麦、玉米、杂粮等粮食生产技术以及先进农业机械的研发创新和推广应用", .require⟩
theorem cases_1921ee1cca1e_15 : Cases norm_1921ee1cca1e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府应当落实国家确定的地方政府粮食储备总量规模。 -/
def norm_1921ee1cca1e_17 : Norm := ⟨"省人民政府", "落实国家确定的地方政府粮食储备总量规模", .require⟩
theorem cases_1921ee1cca1e_17 : Cases norm_1921ee1cca1e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当按照政策性职能与经营性职能分开的原则，完善储备运营管理机制。 -/
def norm_1921ee1cca1e_19 : Norm := ⟨"县级以上人民政府", "按照政策性职能与经营性职能分开的原则，完善储备运营管理机制", .require⟩
theorem cases_1921ee1cca1e_19 : Cases norm_1921ee1cca1e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当整合利用现有仓储设施，统筹规划并建设与政府粮食储备任务相匹配、符合国家仓储设施建设标准的粮食仓储设施，推广应用绿色储粮技术。 -/
def norm_1921ee1cca1e_21 : Norm := ⟨"县级以上人民政府", "整合利用现有仓储设施，统筹规划并建设与政府粮食储备任务相匹配、符合国家仓储设施建设标准的粮食仓储设施，推广应用绿色储粮技术", .require⟩
theorem cases_1921ee1cca1e_21 : Cases norm_1921ee1cca1e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府粮食和储备主管部门应当加强对本行政区域政府粮食储备仓储设施保护的行业指导和监督管理，落实仓储设施淘汰、更新以及保护措施。 -/
def norm_1921ee1cca1e_22 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "加强对本行政区域政府粮食储备仓储设施保护的行业指导和监督管理，落实仓储设施淘汰、更新以及保护措施", .require⟩
theorem cases_1921ee1cca1e_22 : Cases norm_1921ee1cca1e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府粮食和储备主管部门应当加强粮食储备管理信息化建设，支持承储政府粮食储备的企业或者其他组织应用信息化、智能化等仓储管理技术，对政府粮食储备的储存状况实行动态远程监管、实时在线监测。 -/
def norm_1921ee1cca1e_23 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "加强粮食储备管理信息化建设，支持承储政府粮食储备的企业或者其他组织应用信息化、智能化等仓储管理技术，对政府粮食储备的储存状况实行动态远程监管、实时在线监测", .require⟩
theorem cases_1921ee1cca1e_23 : Cases norm_1921ee1cca1e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当坚持市场调节与宏观调控相结合，加强粮食流通管理，保持粮食市场基本稳定。 -/
def norm_1921ee1cca1e_25 : Norm := ⟨"县级以上人民政府", "坚持市场调节与宏观调控相结合，加强粮食流通管理，保持粮食市场基本稳定", .require⟩
theorem cases_1921ee1cca1e_25 : Cases norm_1921ee1cca1e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当培育和发展统一开放、竞争有序的粮食市场体系，加强市场信息发布和相关政策解读，鼓励和引导各类市场主体开展粮食经营，促进粮食有序流通。 -/
def norm_1921ee1cca1e_26 : Norm := ⟨"县级以上人民政府", "培育和发展统一开放、竞争有序的粮食市场体系，加强市场信息发布和相关政策解读，鼓励和引导各类市场主体开展粮食经营，促进粮食有序流通", .require⟩
theorem cases_1921ee1cca1e_26 : Cases norm_1921ee1cca1e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当支持粮食仓储、物流等粮食流通基础设施建设和保护，引导社会力量投资建设粮食流通基础设施。 -/
def norm_1921ee1cca1e_27 : Norm := ⟨"县级以上人民政府", "支持粮食仓储、物流等粮食流通基础设施建设和保护，引导社会力量投资建设粮食流通基础设施", .require⟩
theorem cases_1921ee1cca1e_27 : Cases norm_1921ee1cca1e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当为粮食生产经营者开展粮食产销合作提供平台和服务，引导和鼓励粮食生产经营者到小麦、稻谷、玉米、杂粮等主产区开展优质粮食种植、收购、储存和加工等业务，建立稳定的产销合作关系，调剂品种余缺，促进粮食供需平衡。 -/
def norm_1921ee1cca1e_28 : Norm := ⟨"县级以上人民政府", "为粮食生产经营者开展粮食产销合作提供平台和服务，引导和鼓励粮食生产经营者到小麦、稻谷、玉米、杂粮等主产区开展优质粮食种植、收购、储存和加工等业务，建立稳定的产销合作关系，调剂品种余缺，促进粮食供需平衡", .require⟩
theorem cases_1921ee1cca1e_28 : Cases norm_1921ee1cca1e_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当立足本地资源优势，统筹推进粮食初加工、精深加工、综合利用加工协调发展，引导粮食加工企业提升粮食加工效率和品质，优化结构、更新设备，运用数字化、智能化技术进行升级改造，增加优质、营养粮食加工产品供给。 -/
def norm_1921ee1cca1e_29 : Norm := ⟨"县级以上人民政府", "立足本地资源优势，统筹推进粮食初加工、精深加工、综合利用加工协调发展，引导粮食加工企业提升粮食加工效率和品质，优化结构、更新设备，运用数字化、智能化技术进行升级改造，增加优质、营养粮食加工产品供给", .require⟩
theorem cases_1921ee1cca1e_29 : Cases norm_1921ee1cca1e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当统筹保障粮食运输能力。 -/
def norm_1921ee1cca1e_30 : Norm := ⟨"县级以上人民政府", "统筹保障粮食运输能力", .require⟩
theorem cases_1921ee1cca1e_30 : Cases norm_1921ee1cca1e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当落实统一领导、分级负责、属地管理为主的粮食应急管理体制，依法制定粮食应急预案，组织协调本行政区域内粮食应急工作。 -/
def norm_1921ee1cca1e_34 : Norm := ⟨"县级以上人民政府", "落实统一领导、分级负责、属地管理为主的粮食应急管理体制，依法制定粮食应急预案，组织协调本行政区域内粮食应急工作", .require⟩
theorem cases_1921ee1cca1e_34 : Cases norm_1921ee1cca1e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当加强粮食应急储存、运输、加工、供应能力建设，确保具备与应急需求相适应的粮食应急能力。 -/
def norm_1921ee1cca1e_35 : Norm := ⟨"县级以上人民政府", "加强粮食应急储存、运输、加工、供应能力建设，确保具备与应急需求相适应的粮食应急能力", .require⟩
theorem cases_1921ee1cca1e_35 : Cases norm_1921ee1cca1e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府粮食和储备主管部门应当会同有关部门建立健全粮食应急保障供应体系，落实应急粮源，确定粮食应急加工、储备、运输、配送企业和应急供应网点，定期开展粮食应急演练和培训。 -/
def norm_1921ee1cca1e_36 : Norm := ⟨"县级以上人民政府粮食和储备主管部门", "会同有关部门建立健全粮食应急保障供应体系，落实应急粮源，确定粮食应急加工、储备、运输、配送企业和应急供应网点，定期开展粮食应急演练和培训", .require⟩
theorem cases_1921ee1cca1e_36 : Cases norm_1921ee1cca1e_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立健全粮食安全监督管理机制。 -/
def norm_1921ee1cca1e_40 : Norm := ⟨"县级以上人民政府", "建立健全粮食安全监督管理机制", .require⟩
theorem cases_1921ee1cca1e_40 : Cases norm_1921ee1cca1e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强粮食安全执法，配备与工作任务相适应的行政执法人员、设备，保障基层粮食安全执法力量。 -/
def norm_1921ee1cca1e_41 : Norm := ⟨"县级以上人民政府", "加强粮食安全执法，配备与工作任务相适应的行政执法人员、设备，保障基层粮食安全执法力量", .require⟩
theorem cases_1921ee1cca1e_41 : Cases norm_1921ee1cca1e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当建立粮食质量安全追溯体系，加强粮食质量安全监督管理和检验监测，开展粮食生产、收购、储备、加工、运输、销售等环节的粮食质量安全风险监测工作，实现粮食质量全程可追溯。 -/
def norm_1921ee1cca1e_43 : Norm := ⟨"县级以上人民政府", "建立粮食质量安全追溯体系，加强粮食质量安全监督管理和检验监测，开展粮食生产、收购、储备、加工、运输、销售等环节的粮食质量安全风险监测工作，实现粮食质量全程可追溯", .require⟩
theorem cases_1921ee1cca1e_43 : Cases norm_1921ee1cca1e_43 .aligned .opposed := obligation _ _

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
-/
/- 原文节选　第四条　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，支持和资助红十字会工作，保障红十字会依法履行职责，并对其活动进行监督，所需工作经费列入本级财政预算。 -/
def norm_ff18f64d3188_4 : Norm := ⟨"县级以上人民政府", "将红十字事业纳入国民经济和社会发展规划，支持和资助红十字会工作，保障红十字会依法履行职责，并对其活动进行监督，所需工作经费列入本级财政预算", .require⟩
theorem cases_ff18f64d3188_4 : Cases norm_ff18f64d3188_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　红十字会基层组织应当发展会员、志愿者，宣传普及红十字运动基本知识，开展人道救助活动，举办应急救护培训、群众性健康知识普及和其他符合红十字宗旨的活动。 -/
def norm_ff18f64d3188_19 : Norm := ⟨"红十字会基层组织", "发展会员、志愿者，宣传普及红十字运动基本知识，开展人道救助活动，举办应急救护培训、群众性健康知识普及和其他符合红十字宗旨的活动", .require⟩
theorem cases_ff18f64d3188_19 : Cases norm_ff18f64d3188_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及有关部门应当支持红十字应急救护培训基地建设，支持红十字会在容易发生意外伤害的交通运输、矿山、建筑、电力、旅游等行业，以及教育、体育、公共安全等领域，开展应急救护培训。 -/
def norm_ff18f64d3188_31 : Norm := ⟨"县级以上人民政府及有关部门", "支持红十字应急救护培训基地建设，支持红十字会在容易发生意外伤害的交通运输、矿山、建筑、电力、旅游等行业，以及教育、体育、公共安全等领域，开展应急救护培训", .require⟩
theorem cases_ff18f64d3188_31 : Cases norm_ff18f64d3188_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当按照国家和省有关规定在公共场所配置应急救护设施、设备，支持红十字会普及应急救护设施、设备使用技能。 -/
def norm_ff18f64d3188_32 : Norm := ⟨"县级以上人民政府", "按照国家和省有关规定在公共场所配置应急救护设施、设备，支持红十字会普及应急救护设施、设备使用技能", .require⟩
theorem cases_ff18f64d3188_32 : Cases norm_ff18f64d3188_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当支持红十字会依法参与、推动无偿献血、遗体和人体器官、角膜等组织捐献以及参与开展造血干细胞捐献的相关工作，制定并推动落实无偿献血者、遗体和人体器官、角膜等组织捐献者和造血干细胞捐献者及其相关人员的奖励、优待政策。 -/
def norm_ff18f64d3188_35 : Norm := ⟨"县级以上人民政府", "支持红十字会依法参与、推动无偿献血、遗体和人体器官、角膜等组织捐献以及参与开展造血干细胞捐献的相关工作，制定并推动落实无偿献血者、遗体和人体器官、角膜等组织捐献者和造血干细胞捐献者及其相关人员的奖励、优待政策", .require⟩
theorem cases_ff18f64d3188_35 : Cases norm_ff18f64d3188_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　教育行政部门应当推动学校开展红十字青少年工作，支持学校红十字会基层组织建设。 -/
def norm_ff18f64d3188_38 : Norm := ⟨"教育行政部门", "推动学校开展红十字青少年工作，支持学校红十字会基层组织建设", .require⟩
theorem cases_ff18f64d3188_38 : Cases norm_ff18f64d3188_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及有关部门应当支持红十字会依法兴办或者参与医疗、康复、养老、护理等与其宗旨相符的公益事业，并按照国家相关规定给予土地、税收等优惠政策。 -/
def norm_ff18f64d3188_39 : Norm := ⟨"县级以上人民政府及有关部门", "支持红十字会依法兴办或者参与医疗、康复、养老、护理等与其宗旨相符的公益事业，并按照国家相关规定给予土地、税收等优惠政策", .require⟩
theorem cases_ff18f64d3188_39 : Cases norm_ff18f64d3188_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当将红十字会信息化建设纳入当地信息化建设总体规划，提升红十字会的科学管理和信息公开水平，实现备灾救灾、人道救助等信息的互联互通和共享。 -/
def norm_ff18f64d3188_40 : Norm := ⟨"县级以上人民政府", "将红十字会信息化建设纳入当地信息化建设总体规划，提升红十字会的科学管理和信息公开水平，实现备灾救灾、人道救助等信息的互联互通和共享", .require⟩
theorem cases_ff18f64d3188_40 : Cases norm_ff18f64d3188_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及有关部门应当支持将红十字捐赠捐献、志愿服务等信息纳入相关主体信用记录，健全信用激励机制。 -/
def norm_ff18f64d3188_42 : Norm := ⟨"县级以上人民政府及有关部门", "支持将红十字捐赠捐献、志愿服务等信息纳入相关主体信用记录，健全信用激励机制", .require⟩
theorem cases_ff18f64d3188_42 : Cases norm_ff18f64d3188_42 .aligned .opposed := obligation _ _

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
-/
/- 原文节选　第五条　县级以上人民政府应当将红色文化遗址保护利用纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_22c37e5f6dd7_5 : Norm := ⟨"县级以上人民政府", "将红色文化遗址保护利用纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_22c37e5f6dd7_5 : Cases norm_22c37e5f6dd7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立红色文化遗址保护利用工作联席会议制度，加强统筹规划、协调指导，研究解决保护利用工作中的重大问题。 -/
def norm_22c37e5f6dd7_6 : Norm := ⟨"县级以上人民政府", "建立红色文化遗址保护利用工作联席会议制度，加强统筹规划、协调指导，研究解决保护利用工作中的重大问题", .require⟩
theorem cases_22c37e5f6dd7_6 : Cases norm_22c37e5f6dd7_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当加强对红色文化遗址保护利用法律、法规的宣传。 -/
def norm_22c37e5f6dd7_8 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对红色文化遗址保护利用法律、法规的宣传", .require⟩
theorem cases_22c37e5f6dd7_8 : Cases norm_22c37e5f6dd7_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当通过政策引导、资金扶持和公开表彰等方式鼓励社会力量参与红色文化遗址的保护。 -/
def norm_22c37e5f6dd7_24 : Norm := ⟨"县级以上人民政府", "通过政策引导、资金扶持和公开表彰等方式鼓励社会力量参与红色文化遗址的保护", .require⟩
theorem cases_22c37e5f6dd7_24 : Cases norm_22c37e5f6dd7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当加强对太行精神、吕梁精神等革命精神的挖掘，开展红色文化遗址及相关文物史料文化内涵、历史价值的研究，编纂、出版、制作红色文化知识读本、理论书籍、影视作品，推进数字化保护利用。 -/
def norm_22c37e5f6dd7_26 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对太行精神、吕梁精神等革命精神的挖掘，开展红色文化遗址及相关文物史料文化内涵、历史价值的研究，编纂、出版、制作红色文化知识读本、理论书籍、影视作品，推进数字化保护利用", .require⟩
theorem cases_22c37e5f6dd7_26 : Cases norm_22c37e5f6dd7_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当将红色文化遗址的利用纳入本行政区域旅游发展规划，加强基础设施和生态建设，发展红色旅游。 -/
def norm_22c37e5f6dd7_30 : Norm := ⟨"县级以上人民政府", "将红色文化遗址的利用纳入本行政区域旅游发展规划，加强基础设施和生态建设，发展红色旅游", .require⟩
theorem cases_22c37e5f6dd7_30 : Cases norm_22c37e5f6dd7_30 .aligned .opposed := obligation _ _

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
-/
/- 原文节选　第四条　县级以上人民政府应当加强对经济林发展工作的领导，将经济林发展纳入国民经济和社会发展规划，完善管理机制，制定发展措施，促进经济林发展。 -/
def norm_9ec36233b1da_4 : Norm := ⟨"县级以上人民政府", "加强对经济林发展工作的领导，将经济林发展纳入国民经济和社会发展规划，完善管理机制，制定发展措施，促进经济林发展", .require⟩
theorem cases_9ec36233b1da_4 : Cases norm_9ec36233b1da_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府经济林主管部门应当依法推进林权改革，完善集体林权制度。 -/
def norm_9ec36233b1da_8 : Norm := ⟨"省人民政府经济林主管部门", "依法推进林权改革，完善集体林权制度", .require⟩
theorem cases_9ec36233b1da_8 : Cases norm_9ec36233b1da_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府经济林主管部门应当组织开展全省经济林种质资源普查、收集、保护等工作，建立种质资源保存库（圃），指导开展种质资源开发利用、良种选育（引进）、区域试验和示范推广。 -/
def norm_9ec36233b1da_9 : Norm := ⟨"省人民政府经济林主管部门", "组织开展全省经济林种质资源普查、收集、保护等工作，建立种质资源保存库（圃），指导开展种质资源开发利用、良种选育（引进）、区域试验和示范推广", .require⟩
theorem cases_9ec36233b1da_9 : Cases norm_9ec36233b1da_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当支持在林业用地、退耕地、园地和荒山、荒沟、荒丘、荒滩因地制宜发展经济林，建设经济林基地。 -/
def norm_9ec36233b1da_10 : Norm := ⟨"县级以上人民政府", "支持在林业用地、退耕地、园地和荒山、荒沟、荒丘、荒滩因地制宜发展经济林，建设经济林基地", .require⟩
theorem cases_9ec36233b1da_10 : Cases norm_9ec36233b1da_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府经济林主管部门应当根据经济林发展规划和市场需求变化，发布本行政区域经济林适宜种植目录与主要栽培经营技术，引导经济林经营者分区域、分类型建设高质量高标准的经济林示范园，推广新品种、新技术、新模式。 -/
def norm_9ec36233b1da_11 : Norm := ⟨"县级以上人民政府经济林主管部门", "根据经济林发展规划和市场需求变化，发布本行政区域经济林适宜种植目录与主要栽培经营技术，引导经济林经营者分区域、分类型建设高质量高标准的经济林示范园，推广新品种、新技术、新模式", .require⟩
theorem cases_9ec36233b1da_11 : Cases norm_9ec36233b1da_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府经济林主管部门应当推广优质丰产栽培技术和绿色、有机生产管理体系，推进树种、品种改良、结构调整和树龄更新换代，实现经济林发展提质增效。 -/
def norm_9ec36233b1da_12 : Norm := ⟨"县级以上人民政府经济林主管部门", "推广优质丰产栽培技术和绿色、有机生产管理体系，推进树种、品种改良、结构调整和树龄更新换代，实现经济林发展提质增效", .require⟩
theorem cases_9ec36233b1da_12 : Cases norm_9ec36233b1da_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府经济林主管部门应当在经济林生产中推广使用生物有机肥，开展水土保持、土壤改良、测土配方施肥、生产剩余物循环利用等工作。 -/
def norm_9ec36233b1da_13 : Norm := ⟨"县级以上人民政府经济林主管部门", "在经济林生产中推广使用生物有机肥，开展水土保持、土壤改良、测土配方施肥、生产剩余物循环利用等工作", .require⟩
theorem cases_9ec36233b1da_13 : Cases norm_9ec36233b1da_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府经济林主管部门应当推广病虫害生物、物理、农业及其他综合防控技术，严格病虫害监测检疫，防治重大病虫害。 -/
def norm_9ec36233b1da_14 : Norm := ⟨"县级以上人民政府经济林主管部门", "推广病虫害生物、物理、农业及其他综合防控技术，严格病虫害监测检疫，防治重大病虫害", .require⟩
theorem cases_9ec36233b1da_14 : Cases norm_9ec36233b1da_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府经济林主管部门应当根据气象部门发布的气象灾害预警信号，指导经济林生产的防灾减灾工作。 -/
def norm_9ec36233b1da_15 : Norm := ⟨"县级以上人民政府经济林主管部门", "根据气象部门发布的气象灾害预警信号，指导经济林生产的防灾减灾工作", .require⟩
theorem cases_9ec36233b1da_15 : Cases norm_9ec36233b1da_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立预防和防治病虫害应急药剂药械储备库、气象灾害物资储备库，并及时更新储备物资。 -/
def norm_9ec36233b1da_16 : Norm := ⟨"县级以上人民政府", "建立预防和防治病虫害应急药剂药械储备库、气象灾害物资储备库，并及时更新储备物资", .require⟩
theorem cases_9ec36233b1da_16 : Cases norm_9ec36233b1da_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当安排专项保障经费，支持经济林的良种选育、良种引进、种苗繁育、基地建设、提质增效、科技开发、示范推广等。 -/
def norm_9ec36233b1da_23 : Norm := ⟨"县级以上人民政府", "安排专项保障经费，支持经济林的良种选育、良种引进、种苗繁育、基地建设、提质增效、科技开发、示范推广等", .require⟩
theorem cases_9ec36233b1da_23 : Cases norm_9ec36233b1da_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及有关部门应当加强经济林基地和示范园的水利、电力、道路等基础设施建设，为经济林发展提供便利条件。 -/
def norm_9ec36233b1da_24 : Norm := ⟨"县级以上人民政府及有关部门", "加强经济林基地和示范园的水利、电力、道路等基础设施建设，为经济林发展提供便利条件", .require⟩
theorem cases_9ec36233b1da_24 : Cases norm_9ec36233b1da_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当鼓励发展观光采摘、文化旅游、科普教育、林下经济等，打造特色植物带、植物园，拓宽经济林发展领域。 -/
def norm_9ec36233b1da_25 : Norm := ⟨"县级以上人民政府", "鼓励发展观光采摘、文化旅游、科普教育、林下经济等，打造特色植物带、植物园，拓宽经济林发展领域", .require⟩
theorem cases_9ec36233b1da_25 : Cases norm_9ec36233b1da_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当对经济林产品质量安全进行监督管理，建立经济林产品质量安全可追溯体系，规范交易行为，维护市场秩序。 -/
def norm_9ec36233b1da_27 : Norm := ⟨"县级以上人民政府", "对经济林产品质量安全进行监督管理，建立经济林产品质量安全可追溯体系，规范交易行为，维护市场秩序", .require⟩
theorem cases_9ec36233b1da_27 : Cases norm_9ec36233b1da_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当引导和扶持企业、农民专业合作社、行业协会等组织培育和创建区域公用品牌和企业品牌。 -/
def norm_9ec36233b1da_28 : Norm := ⟨"县级以上人民政府", "引导和扶持企业、农民专业合作社、行业协会等组织培育和创建区域公用品牌和企业品牌", .require⟩
theorem cases_9ec36233b1da_28 : Cases norm_9ec36233b1da_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当保护不可再生的经济林自然景观或者具有特殊历史文化价值的经济林景观的原有风貌，建立经济林公园。 -/
def norm_9ec36233b1da_29 : Norm := ⟨"县级以上人民政府", "保护不可再生的经济林自然景观或者具有特殊历史文化价值的经济林景观的原有风貌，建立经济林公园", .require⟩
theorem cases_9ec36233b1da_29 : Cases norm_9ec36233b1da_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当建立经济林发展的实训基地和培训制度，提升农技推广人员的专业水平和服务能力。 -/
def norm_9ec36233b1da_31 : Norm := ⟨"县级以上人民政府", "建立经济林发展的实训基地和培训制度，提升农技推广人员的专业水平和服务能力", .require⟩
theorem cases_9ec36233b1da_31 : Cases norm_9ec36233b1da_31 .aligned .opposed := obligation _ _

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
-/
/- 原文节选　第三条　县级以上人民政府应当加强对统计工作的组织领导，协调解决统计工作中的重大问题，将统计工作所需经费纳入财政预算。 -/
def norm_53e5fc70fc1e_3 : Norm := ⟨"县级以上人民政府", "加强对统计工作的组织领导，协调解决统计工作中的重大问题，将统计工作所需经费纳入财政预算", .require⟩
theorem cases_53e5fc70fc1e_3 : Cases norm_53e5fc70fc1e_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府统计机构和有关部门应当加强统计诚信建设。 -/
def norm_53e5fc70fc1e_5 : Norm := ⟨"县级以上人民政府统计机构和有关部门", "加强统计诚信建设", .require⟩
theorem cases_53e5fc70fc1e_5 : Cases norm_53e5fc70fc1e_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强统计信息化建设，构建安全、高效、便捷的统计公共信息系统和业务平台，推进全省统计数据与其他公共数据的互联互通、共享开放。 -/
def norm_53e5fc70fc1e_6 : Norm := ⟨"县级以上人民政府", "加强统计信息化建设，构建安全、高效、便捷的统计公共信息系统和业务平台，推进全省统计数据与其他公共数据的互联互通、共享开放", .require⟩
theorem cases_53e5fc70fc1e_6 : Cases norm_53e5fc70fc1e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府不得将统计机构作为完成地方经济社会发展目标责任单位。 -/
def norm_53e5fc70fc1e_10 : Norm := ⟨"县级以上人民政府", "将统计机构作为完成地方经济社会发展目标责任单位", .forbid⟩
theorem cases_53e5fc70fc1e_10 : Cases norm_53e5fc70fc1e_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　县级以上人民政府统计机构和统计人员应当保持稳定。 -/
def norm_53e5fc70fc1e_11 : Norm := ⟨"县级以上人民政府统计机构和统计人员", "保持稳定", .require⟩
theorem cases_53e5fc70fc1e_11 : Cases norm_53e5fc70fc1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　统计人员应当具备与其从事的统计工作相适应的专业知识、业务能力和法律素养。 -/
def norm_53e5fc70fc1e_12 : Norm := ⟨"统计人员", "具备与其从事的统计工作相适应的专业知识、业务能力和法律素养", .require⟩
theorem cases_53e5fc70fc1e_12 : Cases norm_53e5fc70fc1e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　统计人员应当依法履行职责，如实搜集、报送统计资料，对其负责搜集、审核、录入的统计资料与统计调查对象报送的统计资料的一致性负责。 -/
def norm_53e5fc70fc1e_13 : Norm := ⟨"统计人员", "依法履行职责，如实搜集、报送统计资料，对其负责搜集、审核、录入的统计资料与统计调查对象报送的统计资料的一致性负责", .require⟩
theorem cases_53e5fc70fc1e_13 : Cases norm_53e5fc70fc1e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府统计机构应当建立和完善统计基本单位名录库，并进行动态管理。 -/
def norm_53e5fc70fc1e_15 : Norm := ⟨"县级以上人民政府统计机构", "建立和完善统计基本单位名录库，并进行动态管理", .require⟩
theorem cases_53e5fc70fc1e_15 : Cases norm_53e5fc70fc1e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府统计机构和有关部门应当围绕国民经济和社会发展规划，开展统计分析和统计监测评价。 -/
def norm_53e5fc70fc1e_17 : Norm := ⟨"县级以上人民政府统计机构和有关部门", "围绕国民经济和社会发展规划，开展统计分析和统计监测评价", .require⟩
theorem cases_53e5fc70fc1e_17 : Cases norm_53e5fc70fc1e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府统计机构应当建立健全统计数据质量监控和评估制度，明确统计数据质量管理责任，加强对统计数据的监控和评估。 -/
def norm_53e5fc70fc1e_18 : Norm := ⟨"县级以上人民政府统计机构", "建立健全统计数据质量监控和评估制度，明确统计数据质量管理责任，加强对统计数据的监控和评估", .require⟩
theorem cases_53e5fc70fc1e_18 : Cases norm_53e5fc70fc1e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府统计机构应当指导和规范统计调查对象设置统计原始记录和统计台账，确保源头数据质量。 -/
def norm_53e5fc70fc1e_20 : Norm := ⟨"县级以上人民政府统计机构", "指导和规范统计调查对象设置统计原始记录和统计台账，确保源头数据质量", .require⟩
theorem cases_53e5fc70fc1e_20 : Cases norm_53e5fc70fc1e_20 .aligned .opposed := obligation _ _

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
-/
/- 原文节选　第三条　县级以上人民政府应当加强对绿色建筑发展工作的领导，将其纳入国民经济和社会发展规划，研究解决绿色建筑发展中的重大问题。 -/
def norm_604cbc00275b_3 : Norm := ⟨"县级以上人民政府", "加强对绿色建筑发展工作的领导，将其纳入国民经济和社会发展规划，研究解决绿色建筑发展中的重大问题", .require⟩
theorem cases_604cbc00275b_3 : Cases norm_604cbc00275b_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府住房和城乡建设主管部门应当建立健全绿色建筑技术标准体系，完善绿色建筑标识认定和运行管理制度。 -/
def norm_604cbc00275b_8 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "建立健全绿色建筑技术标准体系，完善绿色建筑标识认定和运行管理制度", .require⟩
theorem cases_604cbc00275b_8 : Cases norm_604cbc00275b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照绿色建筑建设指标要求进行建设，并在施工现场的显著位置公示绿色建筑建设指标相关信息。 -/
def norm_604cbc00275b_15 : Norm := ⟨"建设单位", "按照绿色建筑建设指标要求进行建设，并在施工现场的显著位置公示绿色建筑建设指标相关信息", .require⟩
theorem cases_604cbc00275b_15 : Cases norm_604cbc00275b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　设计单位应当按照绿色建筑建设指标进行建筑工程方案设计和施工图设计，编制绿色建筑专项设计文件。 -/
def norm_604cbc00275b_17 : Norm := ⟨"设计单位", "按照绿色建筑建设指标进行建筑工程方案设计和施工图设计，编制绿色建筑专项设计文件", .require⟩
theorem cases_604cbc00275b_17 : Cases norm_604cbc00275b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当支持新型建筑工业化全产业链协同发展，推广装配式建筑。 -/
def norm_604cbc00275b_21 : Norm := ⟨"县级以上人民政府", "支持新型建筑工业化全产业链协同发展，推广装配式建筑", .require⟩
theorem cases_604cbc00275b_21 : Cases norm_604cbc00275b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府有关部门应当支持绿色建材的生产、认证和推广应用。 -/
def norm_604cbc00275b_25 : Norm := ⟨"县级以上人民政府有关部门", "支持绿色建材的生产、认证和推广应用", .require⟩
theorem cases_604cbc00275b_25 : Cases norm_604cbc00275b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立健全建筑能耗监测、能耗统计、能源审计、能耗限额等节能监督管理制度，建立用水、用电、用气、用热等数据共享机制。 -/
def norm_604cbc00275b_28 : Norm := ⟨"县级以上人民政府", "建立健全建筑能耗监测、能耗统计、能源审计、能耗限额等节能监督管理制度，建立用水、用电、用气、用热等数据共享机制", .require⟩
theorem cases_604cbc00275b_28 : Cases norm_604cbc00275b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　金融机构应当按照国家有关规定，通过信贷、保险、债券等多种方式为绿色建筑发展提供金融服务。 -/
def norm_604cbc00275b_37 : Norm := ⟨"金融机构", "按照国家有关规定，通过信贷、保险、债券等多种方式为绿色建筑发展提供金融服务", .require⟩
theorem cases_604cbc00275b_37 : Cases norm_604cbc00275b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当支持企业、高等学校和科研机构研究开发绿色建筑新技术、新工艺、新材料和新设备，其成果转化等活动按照国家规定享受税收优惠。 -/
def norm_604cbc00275b_38 : Norm := ⟨"县级以上人民政府", "支持企业、高等学校和科研机构研究开发绿色建筑新技术、新工艺、新材料和新设备，其成果转化等活动按照国家规定享受税收优惠", .require⟩
theorem cases_604cbc00275b_38 : Cases norm_604cbc00275b_38 .aligned .opposed := obligation _ _

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
-/
/- 原文节选　第四条　县级以上人民政府应当加强对节水工作的组织领导，将其纳入国民经济和社会发展规划、年度计划，建立健全节水统筹协调机制，研究解决节水工作中的重大问题。 -/
def norm_5aade6f0fe33_4 : Norm := ⟨"县级以上人民政府", "加强对节水工作的组织领导，将其纳入国民经济和社会发展规划、年度计划，建立健全节水统筹协调机制，研究解决节水工作中的重大问题", .require⟩
theorem cases_5aade6f0fe33_4 : Cases norm_5aade6f0fe33_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当推进节水科学技术创新和数字化、智能化建设，引导和支持高等学校、科研院所、企业等开展节水技术、工艺、设备和产品的研发推广，促进节水科技成果转化应用。 -/
def norm_5aade6f0fe33_6 : Norm := ⟨"县级以上人民政府及其有关部门", "推进节水科学技术创新和数字化、智能化建设，引导和支持高等学校、科研院所、企业等开展节水技术、工艺、设备和产品的研发推广，促进节水科技成果转化应用", .require⟩
theorem cases_5aade6f0fe33_6 : Cases norm_5aade6f0fe33_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当组织开展节水知识和相关法律法规的宣传普及活动。 -/
def norm_5aade6f0fe33_7 : Norm := ⟨"各级人民政府及有关部门", "组织开展节水知识和相关法律法规的宣传普及活动", .require⟩
theorem cases_5aade6f0fe33_7 : Cases norm_5aade6f0fe33_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据本行政区域经济社会发展需要、水资源状况和上级节水规划，组织水行政、发展改革、工业和信息化、住房和城乡建设、农业农村、能源等主管部门，编制本行政区域节水规划。 -/
def norm_5aade6f0fe33_10 : Norm := ⟨"县级以上人民政府", "根据本行政区域经济社会发展需要、水资源状况和上级节水规划，组织水行政、发展改革、工业和信息化、住房和城乡建设、农业农村、能源等主管部门，编制本行政区域节水规划", .require⟩
theorem cases_5aade6f0fe33_10 : Cases norm_5aade6f0fe33_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当组织有关主管部门，统筹考虑水资源承载能力、经济社会发展水平、产业结构调整和技术进步等情况，按照深度节水控水要求，依法制定并适时修订本省行业用水定额。 -/
def norm_5aade6f0fe33_11 : Norm := ⟨"省人民政府", "组织有关主管部门，统筹考虑水资源承载能力、经济社会发展水平、产业结构调整和技术进步等情况，按照深度节水控水要求，依法制定并适时修订本省行业用水定额", .require⟩
theorem cases_5aade6f0fe33_11 : Cases norm_5aade6f0fe33_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府水行政主管部门应当会同统计等部门，健全节水统计调查制度，完善用水节水统计指标体系，改进和规范用水统计方法，保证节水统计数据真实、完整。 -/
def norm_5aade6f0fe33_19 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同统计等部门，健全节水统计调查制度，完善用水节水统计指标体系，改进和规范用水统计方法，保证节水统计数据真实、完整", .require⟩
theorem cases_5aade6f0fe33_19 : Cases norm_5aade6f0fe33_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当将水资源作为约束性条件，合理确定城乡经济社会发展布局和规模，优化产业结构，发展节水型农业、工业和服务业，提高水资源利用效率。 -/
def norm_5aade6f0fe33_20 : Norm := ⟨"县级以上人民政府", "将水资源作为约束性条件，合理确定城乡经济社会发展布局和规模，优化产业结构，发展节水型农业、工业和服务业，提高水资源利用效率", .require⟩
theorem cases_5aade6f0fe33_20 : Cases norm_5aade6f0fe33_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当引导农业生产经营主体合理调整种植养殖结构和用水结构，支持耐旱农作物新品种以及土壤保墒、水肥一体化、养殖废水资源化利用等节水技术的研究和推广，因地制宜发展旱作农业。 -/
def norm_5aade6f0fe33_21 : Norm := ⟨"县级以上人民政府", "引导农业生产经营主体合理调整种植养殖结构和用水结构，支持耐旱农作物新品种以及土壤保墒、水肥一体化、养殖废水资源化利用等节水技术的研究和推广，因地制宜发展旱作农业", .require⟩
theorem cases_5aade6f0fe33_21 : Cases norm_5aade6f0fe33_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当逐年增加农业节水专项资金投入，支持灌排泵站、渠道和渠系建筑物、灌溉管道技术改造等节水灌溉工程设施建设，推动采取管道或者渠道防渗方式进行输水，推广喷灌、微灌、管道输水灌溉、集雨补灌等节水灌溉技术。 -/
def norm_5aade6f0fe33_22 : Norm := ⟨"县级以上人民政府", "逐年增加农业节水专项资金投入，支持灌排泵站、渠道和渠系建筑物、灌溉管道技术改造等节水灌溉工程设施建设，推动采取管道或者渠道防渗方式进行输水，推广喷灌、微灌、管道输水灌溉、集雨补灌等节水灌溉技术", .require⟩
theorem cases_5aade6f0fe33_22 : Cases norm_5aade6f0fe33_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　工业企业应当建立节水管理制度，采用先进、适用的节水技术、工艺和设备，采取分质供水、高效冷却、循环用水等措施降低单位产品或者产值耗水量，提高水的重复利用率。 -/
def norm_5aade6f0fe33_23 : Norm := ⟨"工业企业", "建立节水管理制度，采用先进、适用的节水技术、工艺和设备，采取分质供水、高效冷却、循环用水等措施降低单位产品或者产值耗水量，提高水的重复利用率", .require⟩
theorem cases_5aade6f0fe33_23 : Cases norm_5aade6f0fe33_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公共机构应当建立健全节水管理制度，使用国家推广或者通过节水认证的技术、工艺、设备和产品，淘汰水效等级较低的用水产品，建设节水型单位。 -/
def norm_5aade6f0fe33_26 : Norm := ⟨"公共机构", "建立健全节水管理制度，使用国家推广或者通过节水认证的技术、工艺、设备和产品，淘汰水效等级较低的用水产品，建设节水型单位", .require⟩
theorem cases_5aade6f0fe33_26 : Cases norm_5aade6f0fe33_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当将矿坑（井）水、再生水、集蓄雨水等非常规水源纳入水资源供需平衡分析与配置体系，统筹推进非常规水源配置利用设施建设和提质改造，提高非常规水源利用率。 -/
def norm_5aade6f0fe33_31 : Norm := ⟨"县级以上人民政府", "将矿坑（井）水、再生水、集蓄雨水等非常规水源纳入水资源供需平衡分析与配置体系，统筹推进非常规水源配置利用设施建设和提质改造，提高非常规水源利用率", .require⟩
theorem cases_5aade6f0fe33_31 : Cases norm_5aade6f0fe33_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　采矿企业应当根据水文地质条件，科学制定水资源保护和矿坑（井）水综合利用方案，合理选择保水开采工艺和治理工艺，减少主要含水层的地下水流失，有效保护地下水。 -/
def norm_5aade6f0fe33_32 : Norm := ⟨"采矿企业", "根据水文地质条件，科学制定水资源保护和矿坑（井）水综合利用方案，合理选择保水开采工艺和治理工艺，减少主要含水层的地下水流失，有效保护地下水", .require⟩
theorem cases_5aade6f0fe33_32 : Cases norm_5aade6f0fe33_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当在城市新区建设、旧城区改造和市政基础设施建设中，因地制宜规划建设雨水滞渗、净化、利用、调蓄和处理回用设施，采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施，推进海绵城市建设，提高雨水资源化利用水平。 -/
def norm_5aade6f0fe33_35 : Norm := ⟨"县级以上人民政府", "在城市新区建设、旧城区改造和市政基础设施建设中，因地制宜规划建设雨水滞渗、净化、利用、调蓄和处理回用设施，采取雨污分流、渗透路面、地表水径流控制和雨水综合利用等措施，推进海绵城市建设，提高雨水资源化利用水平", .require⟩
theorem cases_5aade6f0fe33_35 : Cases norm_5aade6f0fe33_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当安排资金，支持节水技术和产品的研发推广、非常规水源配置利用、节水宣传培训、信息服务和表彰奖励等。 -/
def norm_5aade6f0fe33_36 : Norm := ⟨"县级以上人民政府", "安排资金，支持节水技术和产品的研发推广、非常规水源配置利用、节水宣传培训、信息服务和表彰奖励等", .require⟩
theorem cases_5aade6f0fe33_36 : Cases norm_5aade6f0fe33_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当推行水权交易制度，鼓励地区间、行业间、取用水户间按照国家和省有关规定进行水权交易。 -/
def norm_5aade6f0fe33_39 : Norm := ⟨"县级以上人民政府", "推行水权交易制度，鼓励地区间、行业间、取用水户间按照国家和省有关规定进行水权交易", .require⟩
theorem cases_5aade6f0fe33_39 : Cases norm_5aade6f0fe33_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当按照有关规定，将节水目标完成情况纳入对下级人民政府及其负责人考核范围。 -/
def norm_5aade6f0fe33_40 : Norm := ⟨"县级以上人民政府", "按照有关规定，将节水目标完成情况纳入对下级人民政府及其负责人考核范围", .require⟩
theorem cases_5aade6f0fe33_40 : Cases norm_5aade6f0fe33_40 .aligned .opposed := obligation _ _

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
-/
/- 原文节选　第四条　县级以上人民政府应当加强对节能工作的领导，将节能工作纳入国民经济和社会发展规划、年度计划，建立健全议事协调机制，研究解决节能工作中的重大问题。 -/
def norm_97994a3462b1_4 : Norm := ⟨"县级以上人民政府", "加强对节能工作的领导，将节能工作纳入国民经济和社会发展规划、年度计划，建立健全议事协调机制，研究解决节能工作中的重大问题", .require⟩
theorem cases_97994a3462b1_4 : Cases norm_97994a3462b1_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当根据省节能中长期专项规划，确定全省年度节能目标，并向设区的市人民政府下达年度节能目标。 -/
def norm_97994a3462b1_9 : Norm := ⟨"省人民政府", "根据省节能中长期专项规划，确定全省年度节能目标，并向设区的市人民政府下达年度节能目标", .require⟩
theorem cases_97994a3462b1_9 : Cases norm_97994a3462b1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府节能主管部门应当会同有关部门加强节能数字化建设，建立健全节能信息服务平台，完善能源利用状况、节能政策、节能标准等专业基础数据库，定期发布节能新技术、新产品等信息。 -/
def norm_97994a3462b1_11 : Norm := ⟨"省人民政府节能主管部门", "会同有关部门加强节能数字化建设，建立健全节能信息服务平台，完善能源利用状况、节能政策、节能标准等专业基础数据库，定期发布节能新技术、新产品等信息", .require⟩
theorem cases_97994a3462b1_11 : Cases norm_97994a3462b1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府市场监督管理部门应当加强对用能单位的能源计量器具和能源消费计量的检测与监督管理，建立健全能源计量数据的监督核查制度。 -/
def norm_97994a3462b1_15 : Norm := ⟨"县级以上人民政府市场监督管理部门", "加强对用能单位的能源计量器具和能源消费计量的检测与监督管理，建立健全能源计量数据的监督核查制度", .require⟩
theorem cases_97994a3462b1_15 : Cases norm_97994a3462b1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府统计部门应当按照有关规定，开展相关能耗调查与统计工作，定期向同级人民政府报告统计情况，并对用能单位能源统计人员开展业务培训。 -/
def norm_97994a3462b1_16 : Norm := ⟨"县级以上人民政府统计部门", "按照有关规定，开展相关能耗调查与统计工作，定期向同级人民政府报告统计情况，并对用能单位能源统计人员开展业务培训", .require⟩
theorem cases_97994a3462b1_16 : Cases norm_97994a3462b1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府节能主管部门和有关部门应当在各自的职责范围内，对节能法律、法规和节能标准执行情况进行监督检查，依法查处违法用能行为。 -/
def norm_97994a3462b1_18 : Norm := ⟨"县级以上人民政府节能主管部门和有关部门", "在各自的职责范围内，对节能法律、法规和节能标准执行情况进行监督检查，依法查处违法用能行为", .require⟩
theorem cases_97994a3462b1_18 : Cases norm_97994a3462b1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　用能单位应当完善节能管理和考核奖惩制度，建立能源管理体系，执行节能标准，控制新增能耗，加强能源消耗定额管理，分解落实节能目标和责任。 -/
def norm_97994a3462b1_21 : Norm := ⟨"用能单位", "完善节能管理和考核奖惩制度，建立能源管理体系，执行节能标准，控制新增能耗，加强能源消耗定额管理，分解落实节能目标和责任", .require⟩
theorem cases_97994a3462b1_21 : Cases norm_97994a3462b1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用能单位应当建立健全能源计量、检测管理制度，按照规定配备和使用经依法检定合格的能源计量器具。 -/
def norm_97994a3462b1_22 : Norm := ⟨"用能单位", "建立健全能源计量、检测管理制度，按照规定配备和使用经依法检定合格的能源计量器具", .require⟩
theorem cases_97994a3462b1_22 : Cases norm_97994a3462b1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　重点用能单位应当按照国家有关规定编制节能规划，制定并实施节能计划和措施，完成节能目标。 -/
def norm_97994a3462b1_24 : Norm := ⟨"重点用能单位", "按照国家有关规定编制节能规划，制定并实施节能计划和措施，完成节能目标", .require⟩
theorem cases_97994a3462b1_24 : Cases norm_97994a3462b1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　重点用能单位应当安排资金用于节能技术改造和节能新技术、新工艺、新设备的研究开发以及推广应用，淘汰高耗能落后工艺、技术和设备，调整企业产品结构和能源消费结构。 -/
def norm_97994a3462b1_25 : Norm := ⟨"重点用能单位", "安排资金用于节能技术改造和节能新技术、新工艺、新设备的研究开发以及推广应用，淘汰高耗能落后工艺、技术和设备，调整企业产品结构和能源消费结构", .require⟩
theorem cases_97994a3462b1_25 : Cases norm_97994a3462b1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　重点用能单位应当每年向节能主管部门报送上一年度的能源利用状况报告。 -/
def norm_97994a3462b1_26 : Norm := ⟨"重点用能单位", "每年向节能主管部门报送上一年度的能源利用状况报告", .require⟩
theorem cases_97994a3462b1_26 : Cases norm_97994a3462b1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　重点用能单位应当按照国家有关规定建设能耗在线监测系统，开展能耗在线监测工作。 -/
def norm_97994a3462b1_27 : Norm := ⟨"重点用能单位", "按照国家有关规定建设能耗在线监测系统，开展能耗在线监测工作", .require⟩
theorem cases_97994a3462b1_27 : Cases norm_97994a3462b1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　电网企业应当加强电网建设和改造，提高电网智能化水平，优化资源配置，降低网损，提高输供电效率。 -/
def norm_97994a3462b1_28 : Norm := ⟨"电网企业", "加强电网建设和改造，提高电网智能化水平，优化资源配置，降低网损，提高输供电效率", .require⟩
theorem cases_97994a3462b1_28 : Cases norm_97994a3462b1_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当设立节能专项资金。 -/
def norm_97994a3462b1_34 : Norm := ⟨"县级以上人民政府", "设立节能专项资金", .require⟩
theorem cases_97994a3462b1_34 : Cases norm_97994a3462b1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当按照有关规定，通过财政补贴、价格调控、落实税收优惠等方式，鼓励和支持节能活动。 -/
def norm_97994a3462b1_35 : Norm := ⟨"县级以上人民政府", "按照有关规定，通过财政补贴、价格调控、落实税收优惠等方式，鼓励和支持节能活动", .require⟩
theorem cases_97994a3462b1_35 : Cases norm_97994a3462b1_35 .aligned .opposed := obligation _ _

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
-/
/- 原文节选　第五条　行政执法机关应当建立健全行政执法责任、行政执法公示、行政执法全过程记录、重大行政执法决定法制审核、行政执法评议考核、行政执法案卷评查、行政裁量权基准、行政执法错案纠正和过错责任追究、行政执法统计等制度，并组织实施。 -/
def norm_c7eb78371378_5 : Norm := ⟨"行政执法机关", "建立健全行政执法责任、行政执法公示、行政执法全过程记录、重大行政执法决定法制审核、行政执法评议考核、行政执法案卷评查、行政裁量权基准、行政执法错案纠正和过错责任追究、行政执法统计等制度，并组织实施", .require⟩
theorem cases_c7eb78371378_5 : Cases norm_c7eb78371378_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府司法行政部门应当建立全省统一的行政执法信息系统。 -/
def norm_c7eb78371378_6 : Norm := ⟨"省人民政府司法行政部门", "建立全省统一的行政执法信息系统", .require⟩
theorem cases_c7eb78371378_6 : Cases norm_c7eb78371378_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政执法机关应当依法通过文字、音像等形式，对行政执法的启动、调查、审查、决定、送达、执行等进行全过程记录。 -/
def norm_c7eb78371378_18 : Norm := ⟨"行政执法机关", "依法通过文字、音像等形式，对行政执法的启动、调查、审查、决定、送达、执行等进行全过程记录", .require⟩
theorem cases_c7eb78371378_18 : Cases norm_c7eb78371378_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当组织所属行政执法机关对法律、法规规定的有裁量幅度的行政执法条款进行梳理，并根据经济社会发展实际，对行政执法裁量权予以细化、量化，制定行政执法裁量基准，并向社会公布。 -/
def norm_c7eb78371378_21 : Norm := ⟨"省人民政府", "组织所属行政执法机关对法律、法规规定的有裁量幅度的行政执法条款进行梳理，并根据经济社会发展实际，对行政执法裁量权予以细化、量化，制定行政执法裁量基准，并向社会公布", .require⟩
theorem cases_c7eb78371378_21 : Cases norm_c7eb78371378_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府所属行政执法机关应当制定本系统全省统一行政执法文书格式文本，并报省人民政府司法行政部门备案。 -/
def norm_c7eb78371378_22 : Norm := ⟨"省人民政府所属行政执法机关", "制定本系统全省统一行政执法文书格式文本，并报省人民政府司法行政部门备案", .require⟩
theorem cases_c7eb78371378_22 : Cases norm_c7eb78371378_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行政执法机关应当根据档案管理有关规定制作行政执法案卷，将办理完毕的行政执法事项的调查记录、证据、文书和审核签批等材料以及记录行政执法过程的音像资料等，编目装订、立卷归档、妥善管理。 -/
def norm_c7eb78371378_23 : Norm := ⟨"行政执法机关", "根据档案管理有关规定制作行政执法案卷，将办理完毕的行政执法事项的调查记录、证据、文书和审核签批等材料以及记录行政执法过程的音像资料等，编目装订、立卷归档、妥善管理", .require⟩
theorem cases_c7eb78371378_23 : Cases norm_c7eb78371378_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当加强对所属行政执法机关及下级人民政府行政执法的监督。 -/
def norm_c7eb78371378_31 : Norm := ⟨"县级以上人民政府", "加强对所属行政执法机关及下级人民政府行政执法的监督", .require⟩
theorem cases_c7eb78371378_31 : Cases norm_c7eb78371378_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强行政执法监督队伍建设，为行政执法监督工作提供必要的保障。 -/
def norm_c7eb78371378_32 : Norm := ⟨"县级以上人民政府", "加强行政执法监督队伍建设，为行政执法监督工作提供必要的保障", .require⟩
theorem cases_c7eb78371378_32 : Cases norm_c7eb78371378_32 .aligned .opposed := obligation _ _

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
-/
/- 原文节选　第十一条　公安机关和有关单位应当采取有效措施，保护见义勇为人员及其亲属的人身、财产安全。 -/
def norm_bc1593e02c5e_11 : Norm := ⟨"公安机关和有关单位", "采取有效措施，保护见义勇为人员及其亲属的人身、财产安全", .require⟩
theorem cases_bc1593e02c5e_11 : Cases norm_bc1593e02c5e_11 .aligned .opposed := obligation _ _

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
-/
/- 原文节选　第五条　县级以上人民政府应当将辅警队伍建设纳入国民经济和社会发展规划，并将所需经费列入财政预算。 -/
def norm_ffd170fc038b_5 : Norm := ⟨"县级以上人民政府", "将辅警队伍建设纳入国民经济和社会发展规划，并将所需经费列入财政预算", .require⟩
theorem cases_ffd170fc038b_5 : Cases norm_ffd170fc038b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公安机关应当根据报考资格条件对报考申请进行审查。 -/
def norm_ffd170fc038b_14 : Norm := ⟨"公安机关", "根据报考资格条件对报考申请进行审查", .require⟩
theorem cases_ffd170fc038b_14 : Cases norm_ffd170fc038b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　辅警和其所在的公安机关应当依法参加养老、医疗、失业、生育、工伤等社会保险，缴存住房公积金。 -/
def norm_ffd170fc038b_19 : Norm := ⟨"辅警和其所在的公安机关", "依法参加养老、医疗、失业、生育、工伤等社会保险，缴存住房公积金", .require⟩
theorem cases_ffd170fc038b_19 : Cases norm_ffd170fc038b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当为一线以及高危险岗位的辅警，办理人身意外伤害保险。 -/
def norm_ffd170fc038b_20 : Norm := ⟨"公安机关", "为一线以及高危险岗位的辅警，办理人身意外伤害保险", .require⟩
theorem cases_ffd170fc038b_20 : Cases norm_ffd170fc038b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府公安机关应当结合辅警工作特点，建立健全辅警分级管理、考核奖惩、薪酬调整、教育培训等管理和监督制度。 -/
def norm_ffd170fc038b_23 : Norm := ⟨"省人民政府公安机关", "结合辅警工作特点，建立健全辅警分级管理、考核奖惩、薪酬调整、教育培训等管理和监督制度", .require⟩
theorem cases_ffd170fc038b_23 : Cases norm_ffd170fc038b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当对辅警进行岗前培训、晋升培训、年度培训等专业培训和政治教育、保密教育。 -/
def norm_ffd170fc038b_24 : Norm := ⟨"公安机关", "对辅警进行岗前培训、晋升培训、年度培训等专业培训和政治教育、保密教育", .require⟩
theorem cases_ffd170fc038b_24 : Cases norm_ffd170fc038b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当对辅警的履职情况进行考核。 -/
def norm_ffd170fc038b_25 : Norm := ⟨"公安机关", "对辅警的履职情况进行考核", .require⟩
theorem cases_ffd170fc038b_25 : Cases norm_ffd170fc038b_25 .aligned .opposed := obligation _ _

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
-/
/- 原文节选　第三条　县级以上人民政府应当加强对计算机信息系统安全保护工作的领导，制定计算机信息系统安全保护规划和突发事件应急预案，保障计算机信息系统安全保护工作所需经费。 -/
def norm_8412fa87a1a9_3 : Norm := ⟨"县级以上人民政府", "加强对计算机信息系统安全保护工作的领导，制定计算机信息系统安全保护规划和突发事件应急预案，保障计算机信息系统安全保护工作所需经费", .require⟩
theorem cases_8412fa87a1a9_3 : Cases norm_8412fa87a1a9_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当对在计算机信息系统安全保护工作中做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_8412fa87a1a9_6 : Norm := ⟨"县级以上人民政府", "对在计算机信息系统安全保护工作中做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_8412fa87a1a9_6 : Cases norm_8412fa87a1a9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　提供互联网上网服务的单位应当安装并运行互联网公共上网服务场所安全管理系统。 -/
def norm_8412fa87a1a9_12 : Norm := ⟨"提供互联网上网服务的单位", "安装并运行互联网公共上网服务场所安全管理系统", .require⟩
theorem cases_8412fa87a1a9_12 : Cases norm_8412fa87a1a9_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当加强对计算机信息系统安全保护等级测评工作的监督。 -/
def norm_8412fa87a1a9_20 : Norm := ⟨"公安机关", "加强对计算机信息系统安全保护等级测评工作的监督", .require⟩
theorem cases_8412fa87a1a9_20 : Cases norm_8412fa87a1a9_20 .aligned .opposed := obligation _ _

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
-/
/- 原文节选　第五条　县级以上人民政府应当加强对计量监督管理工作的领导，协调有关部门在各自职责范围内，做好计量监督管理工作。 -/
def norm_e2127be64680_5 : Norm := ⟨"县级以上人民政府", "加强对计量监督管理工作的领导，协调有关部门在各自职责范围内，做好计量监督管理工作", .require⟩
theorem cases_e2127be64680_5 : Cases norm_e2127be64680_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级技术监督行政部门应当建立举报、投诉制度，对举报、投诉的计量违法案件及时处理，并将举报、投诉案件处理结果及时答复举报人或者投诉人。 -/
def norm_e2127be64680_25 : Norm := ⟨"各级技术监督行政部门", "建立举报、投诉制度，对举报、投诉的计量违法案件及时处理，并将举报、投诉案件处理结果及时答复举报人或者投诉人", .require⟩
theorem cases_e2127be64680_25 : Cases norm_e2127be64680_25 .aligned .opposed := obligation _ _

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
-/
/- 原文节选　第四条　县级以上人民政府应当加强通信设施建设与保护工作的领导，建立组织协调机制，制定支持通信设施建设与保护的政策措施，统筹协调解决通信设施建设与保护工作中的重大问题。 -/
def norm_c877cf91a0ca_4 : Norm := ⟨"县级以上人民政府", "加强通信设施建设与保护工作的领导，建立组织协调机制，制定支持通信设施建设与保护的政策措施，统筹协调解决通信设施建设与保护工作中的重大问题", .require⟩
theorem cases_c877cf91a0ca_4 : Cases norm_c877cf91a0ca_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电信业务经营者应当按照国家规定的标准和范围履行电信普遍服务义务，根据经济建设和群众生活需要，建设完善农村地区、偏远地区等区域的通信设施，扩大光纤网络、无线网络的覆盖范围，推进宽带网络优化提速，提升网络服务质量。 -/
def norm_c877cf91a0ca_6 : Norm := ⟨"电信业务经营者", "按照国家规定的标准和范围履行电信普遍服务义务，根据经济建设和群众生活需要，建设完善农村地区、偏远地区等区域的通信设施，扩大光纤网络、无线网络的覆盖范围，推进宽带网络优化提速，提升网络服务质量", .require⟩
theorem cases_c877cf91a0ca_6 : Cases norm_c877cf91a0ca_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省通信管理部门及其所属管理机构应当通过多种形式，向社会公众宣传通信设施建设、保护、安全等方面的法律、法规和知识。 -/
def norm_c877cf91a0ca_8 : Norm := ⟨"省通信管理部门及其所属管理机构", "通过多种形式，向社会公众宣传通信设施建设、保护、安全等方面的法律、法规和知识", .require⟩
theorem cases_c877cf91a0ca_8 : Cases norm_c877cf91a0ca_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将通信设施建设纳入本级国民经济和社会发展规划、国土空间规划。 -/
def norm_c877cf91a0ca_12 : Norm := ⟨"县级以上人民政府", "将通信设施建设纳入本级国民经济和社会发展规划、国土空间规划", .require⟩
theorem cases_c877cf91a0ca_12 : Cases norm_c877cf91a0ca_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省通信管理部门应当会同省人民政府发展改革、工业和信息化、公安、住房和城乡建设、交通运输等有关部门，建立行业间公共基础设施共建共享机制，促进资源节约集约利用。 -/
def norm_c877cf91a0ca_21 : Norm := ⟨"省通信管理部门", "会同省人民政府发展改革、工业和信息化、公安、住房和城乡建设、交通运输等有关部门，建立行业间公共基础设施共建共享机制，促进资源节约集约利用", .require⟩
theorem cases_c877cf91a0ca_21 : Cases norm_c877cf91a0ca_21 .aligned .opposed := obligation _ _

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
-/
/- 原文节选　第四条　县级以上人民政府应当根据当地经济和社会发展的需要，制定本行政区域道路运输发展规划，并组织实施。 -/
def norm_299b4f41a4cb_4 : Norm := ⟨"县级以上人民政府", "根据当地经济和社会发展的需要，制定本行政区域道路运输发展规划，并组织实施", .require⟩
theorem cases_299b4f41a4cb_4 : Cases norm_299b4f41a4cb_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将道路运输管理经费列入同级财政预算。 -/
def norm_299b4f41a4cb_5 : Norm := ⟨"县级以上人民政府", "将道路运输管理经费列入同级财政预算", .require⟩
theorem cases_299b4f41a4cb_5 : Cases norm_299b4f41a4cb_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　道路运输行业协会应当建立健全行业自律制度，规范行业经营行为，为道路运输经营者提供法律法规、政策信息咨询等服务，推动行业诚信建设，促进道路运输业健康发展。 -/
def norm_299b4f41a4cb_8 : Norm := ⟨"道路运输行业协会", "建立健全行业自律制度，规范行业经营行为，为道路运输经营者提供法律法规、政策信息咨询等服务，推动行业诚信建设，促进道路运输业健康发展", .require⟩
theorem cases_299b4f41a4cb_8 : Cases norm_299b4f41a4cb_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　交通运输主管部门应当每半年向社会公布一次本行政区域内客运运力投放、客运线路布局、主要客流流向和流量等情况。 -/
def norm_299b4f41a4cb_9 : Norm := ⟨"交通运输主管部门", "每半年向社会公布一次本行政区域内客运运力投放、客运线路布局、主要客流流向和流量等情况", .require⟩
theorem cases_299b4f41a4cb_9 : Cases norm_299b4f41a4cb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当制定农村客运优惠和政府补贴政策，改善农村客运安全通行条件，合理设置农村客运停靠站点，加强农村客运、货运、邮政快递等服务衔接，推广应用客货兼顾、经济适用的农村客运车型，保障农村客运发展。 -/
def norm_299b4f41a4cb_10 : Norm := ⟨"县级以上人民政府", "制定农村客运优惠和政府补贴政策，改善农村客运安全通行条件，合理设置农村客运停靠站点，加强农村客运、货运、邮政快递等服务衔接，推广应用客货兼顾、经济适用的农村客运车型，保障农村客运发展", .require⟩
theorem cases_299b4f41a4cb_10 : Cases norm_299b4f41a4cb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　货运经营者应当采取有效措施，防止货物脱撒、扬尘、泄漏等。 -/
def norm_299b4f41a4cb_15 : Norm := ⟨"货运经营者", "采取有效措施，防止货物脱撒、扬尘、泄漏等", .require⟩
theorem cases_299b4f41a4cb_15 : Cases norm_299b4f41a4cb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当将道路运输站（场）、物流园区的建设专项规划纳入国土空间规划，并在土地、资金等方面给予支持。 -/
def norm_299b4f41a4cb_17 : Norm := ⟨"县级以上人民政府", "将道路运输站（场）、物流园区的建设专项规划纳入国土空间规划，并在土地、资金等方面给予支持", .require⟩
theorem cases_299b4f41a4cb_17 : Cases norm_299b4f41a4cb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　交通运输主管部门应当根据客流流向和道路客运站等级、建设规模、停车面积、候车面积等指标，核定道路客运站进站车辆的范围和可容纳车辆（班次）的数量。 -/
def norm_299b4f41a4cb_19 : Norm := ⟨"交通运输主管部门", "根据客流流向和道路客运站等级、建设规模、停车面积、候车面积等指标，核定道路客运站进站车辆的范围和可容纳车辆（班次）的数量", .require⟩
theorem cases_299b4f41a4cb_19 : Cases norm_299b4f41a4cb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　机动车维修经营者应当对检测、计量仪器设备进行日常维护和校准，并按照国家和本省的规定进行周期检定。 -/
def norm_299b4f41a4cb_23 : Norm := ⟨"机动车维修经营者", "对检测、计量仪器设备进行日常维护和校准，并按照国家和本省的规定进行周期检定", .require⟩
theorem cases_299b4f41a4cb_23 : Cases norm_299b4f41a4cb_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　机动车驾驶员培训机构应当按照全国统一的教学大纲内容和学时要求开展培训，并如实填写培训记录。 -/
def norm_299b4f41a4cb_25 : Norm := ⟨"机动车驾驶员培训机构", "按照全国统一的教学大纲内容和学时要求开展培训，并如实填写培训记录", .require⟩
theorem cases_299b4f41a4cb_25 : Cases norm_299b4f41a4cb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强对本行政区域内道路运输安全工作的领导，建立健全工作协调机制，支持、督促有关部门依法履行道路运输安全监督管理职责，及时协调解决道路运输安全管理工作中存在的重大问题。 -/
def norm_299b4f41a4cb_27 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内道路运输安全工作的领导，建立健全工作协调机制，支持、督促有关部门依法履行道路运输安全监督管理职责，及时协调解决道路运输安全管理工作中存在的重大问题", .require⟩
theorem cases_299b4f41a4cb_27 : Cases norm_299b4f41a4cb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　道路运输经营者应当定期组织驾驶人员体检，关注从业人员的身体、心理状况和行为习惯，加强对从业人员的心理疏导、精神慰藉，防范从业人员行为异常导致事故发生。 -/
def norm_299b4f41a4cb_31 : Norm := ⟨"道路运输经营者", "定期组织驾驶人员体检，关注从业人员的身体、心理状况和行为习惯，加强对从业人员的心理疏导、精神慰藉，防范从业人员行为异常导致事故发生", .require⟩
theorem cases_299b4f41a4cb_31 : Cases norm_299b4f41a4cb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　道路运输经营者应当执行国家行车安全档案和安全生产事故统计报告制度，按照规定向交通运输主管部门报告道路运输安全情况。 -/
def norm_299b4f41a4cb_32 : Norm := ⟨"道路运输经营者", "执行国家行车安全档案和安全生产事故统计报告制度，按照规定向交通运输主管部门报告道路运输安全情况", .require⟩
theorem cases_299b4f41a4cb_32 : Cases norm_299b4f41a4cb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　道路客运站经营者应当建立安全检查制度，按照规定配备安全检测仪器，对进入客运站的人员和行包进行安全检查。 -/
def norm_299b4f41a4cb_33 : Norm := ⟨"道路客运站经营者", "建立安全检查制度，按照规定配备安全检测仪器，对进入客运站的人员和行包进行安全检查", .require⟩
theorem cases_299b4f41a4cb_33 : Cases norm_299b4f41a4cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当加强对本行政区域内货物运输超限超载源头治理工作的领导，落实主体责任，完善工作协调机制，建立工作目标责任制和年度评价制度。 -/
def norm_299b4f41a4cb_38 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内货物运输超限超载源头治理工作的领导，落实主体责任，完善工作协调机制，建立工作目标责任制和年度评价制度", .require⟩
theorem cases_299b4f41a4cb_38 : Cases norm_299b4f41a4cb_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当加强货物运输超限超载源头治理工作的信息化建设，完善货物装载、配载和货物运输车辆监测网络，提升源头治理工作的信息化水平。 -/
def norm_299b4f41a4cb_39 : Norm := ⟨"县级以上人民政府", "加强货物运输超限超载源头治理工作的信息化建设，完善货物装载、配载和货物运输车辆监测网络，提升源头治理工作的信息化水平", .require⟩
theorem cases_299b4f41a4cb_39 : Cases norm_299b4f41a4cb_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　交通运输主管部门应当加强对政府公布的货物运输源头单位的监督检查，通过巡查、技术监控等方式督促其落实合法装载的责任，制止违法超限超载运输车辆驶出站（场）。 -/
def norm_299b4f41a4cb_41 : Norm := ⟨"交通运输主管部门", "加强对政府公布的货物运输源头单位的监督检查，通过巡查、技术监控等方式督促其落实合法装载的责任，制止违法超限超载运输车辆驶出站（场）", .require⟩
theorem cases_299b4f41a4cb_41 : Cases norm_299b4f41a4cb_41 .aligned .opposed := obligation _ _

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
-/
/- 原文节选　第三条　省人民政府应当将邮政业发展纳入国民经济和社会发展规划，制定促进邮政业发展的政策和措施，对邮政企业提供普遍服务和特殊服务给予补贴，支持发展快递业务，保障邮政业与当地经济社会发展相适应。 -/
def norm_0a109722ec7b_3 : Norm := ⟨"省人民政府", "将邮政业发展纳入国民经济和社会发展规划，制定促进邮政业发展的政策和措施，对邮政企业提供普遍服务和特殊服务给予补贴，支持发展快递业务，保障邮政业与当地经济社会发展相适应", .require⟩
theorem cases_0a109722ec7b_3 : Cases norm_0a109722ec7b_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　邮政企业应当依法履行邮政普遍服务的义务，为用户提供不低于国家规定标准的邮政普遍服务。 -/
def norm_0a109722ec7b_5 : Norm := ⟨"邮政企业", "依法履行邮政普遍服务的义务，为用户提供不低于国家规定标准的邮政普遍服务", .require⟩
theorem cases_0a109722ec7b_5 : Cases norm_0a109722ec7b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当将邮政设施的布局与建设纳入城乡规划，并按照统筹规划、合理布局、方便用户的原则，完善邮政服务网点，保证邮政设施建设适应邮政普遍服务的需要。 -/
def norm_0a109722ec7b_7 : Norm := ⟨"各级人民政府", "将邮政设施的布局与建设纳入城乡规划，并按照统筹规划、合理布局、方便用户的原则，完善邮政服务网点，保证邮政设施建设适应邮政普遍服务的需要", .require⟩
theorem cases_0a109722ec7b_7 : Cases norm_0a109722ec7b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当按照城乡公共服务均等化的要求，重点扶持农村地区的邮政设施建设。 -/
def norm_0a109722ec7b_8 : Norm := ⟨"县级以上人民政府", "按照城乡公共服务均等化的要求，重点扶持农村地区的邮政设施建设", .require⟩
theorem cases_0a109722ec7b_8 : Cases norm_0a109722ec7b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　邮政企业应当建立健全邮件收寄验视制度。 -/
def norm_0a109722ec7b_22 : Norm := ⟨"邮政企业", "建立健全邮件收寄验视制度", .require⟩
theorem cases_0a109722ec7b_22 : Cases norm_0a109722ec7b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　邮政企业应当按照国家有关规定建立突发事件应急机制，制定应急预案，定期进行演练。 -/
def norm_0a109722ec7b_24 : Norm := ⟨"邮政企业", "按照国家有关规定建立突发事件应急机制，制定应急预案，定期进行演练", .require⟩
theorem cases_0a109722ec7b_24 : Cases norm_0a109722ec7b_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省邮政管理机构应当建立健全监督检查制度。 -/
def norm_0a109722ec7b_32 : Norm := ⟨"省邮政管理机构", "建立健全监督检查制度", .require⟩
theorem cases_0a109722ec7b_32 : Cases norm_0a109722ec7b_32 .aligned .opposed := obligation _ _

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内非物质文化遗产保护工作的领导，建立非物质文化遗产保护工作协调机制，解决工作中的重大问题，将非物质文化遗产保护工作纳入本级国民经济和社会发展规划，将保护经费列入本级财政预算。 -/
def norm_44f8e6b58630_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内非物质文化遗产保护工作的领导，建立非物质文化遗产保护工作协调机制，解决工作中的重大问题，将非物质文化遗产保护工作纳入本级国民经济和社会发展规划，将保护经费列入本级财政预算", .require⟩
theorem cases_44f8e6b58630_4 : Cases norm_44f8e6b58630_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当加强对非物质文化遗产保护的宣传，提高全社会保护非物质文化遗产意识。 -/
def norm_44f8e6b58630_7 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对非物质文化遗产保护的宣传，提高全社会保护非物质文化遗产意识", .require⟩
theorem cases_44f8e6b58630_7 : Cases norm_44f8e6b58630_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府文化和旅游主管部门应当全面了解非物质文化遗产有关情况，建立非物质文化遗产档案及相关数据库。 -/
def norm_44f8e6b58630_11 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "全面了解非物质文化遗产有关情况，建立非物质文化遗产档案及相关数据库", .require⟩
theorem cases_44f8e6b58630_11 : Cases norm_44f8e6b58630_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当建立和公布本级非物质文化遗产代表性项目名录。 -/
def norm_44f8e6b58630_12 : Norm := ⟨"县级以上人民政府", "建立和公布本级非物质文化遗产代表性项目名录", .require⟩
theorem cases_44f8e6b58630_12 : Cases norm_44f8e6b58630_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府文化和旅游主管部门应当对本级人民政府批准公布的非物质文化遗产代表性项目，按照国家和省有关规定确定代表性项目保护单位。 -/
def norm_44f8e6b58630_14 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "对本级人民政府批准公布的非物质文化遗产代表性项目，按照国家和省有关规定确定代表性项目保护单位", .require⟩
theorem cases_44f8e6b58630_14 : Cases norm_44f8e6b58630_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府文化和旅游主管部门应当建立非物质文化遗产评估机制，对代表性项目、代表性传承人、代表性传承团体（群体）、代表性项目保护单位进行评估，根据评估结果对各级名录进行动态调整。 -/
def norm_44f8e6b58630_17 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "建立非物质文化遗产评估机制，对代表性项目、代表性传承人、代表性传承团体（群体）、代表性项目保护单位进行评估，根据评估结果对各级名录进行动态调整", .require⟩
theorem cases_44f8e6b58630_17 : Cases norm_44f8e6b58630_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府文化和旅游主管部门应当对戏曲、民歌、鼓乐、皮影戏、剪纸、面食、酿造、社火、中药炮制等体现三晋文化特色的非物质文化遗产项目予以重点保护。 -/
def norm_44f8e6b58630_19 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "对戏曲、民歌、鼓乐、皮影戏、剪纸、面食、酿造、社火、中药炮制等体现三晋文化特色的非物质文化遗产项目予以重点保护", .require⟩
theorem cases_44f8e6b58630_19 : Cases norm_44f8e6b58630_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当根据非物质文化遗产保护的需要，建设和完善非物质文化遗产馆、传承体验中心（所、点）等具有传承、体验、教育、培训、旅游等功能的设施，运用数字化等现代科技手段对非物质文化遗产进行创新展示。 -/
def norm_44f8e6b58630_21 : Norm := ⟨"县级以上人民政府", "根据非物质文化遗产保护的需要，建设和完善非物质文化遗产馆、传承体验中心（所、点）等具有传承、体验、教育、培训、旅游等功能的设施，运用数字化等现代科技手段对非物质文化遗产进行创新展示", .require⟩
theorem cases_44f8e6b58630_21 : Cases norm_44f8e6b58630_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当将非物质文化遗产保护工作融入社区建设，打造社区特色文化。 -/
def norm_44f8e6b58630_22 : Norm := ⟨"县级以上人民政府及其有关部门", "将非物质文化遗产保护工作融入社区建设，打造社区特色文化", .require⟩
theorem cases_44f8e6b58630_22 : Cases norm_44f8e6b58630_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当结合传统节日、民间习俗等组织开展非物质文化遗产代表性项目的宣传、展示、展演等活动。 -/
def norm_44f8e6b58630_23 : Norm := ⟨"县级以上人民政府及其有关部门", "结合传统节日、民间习俗等组织开展非物质文化遗产代表性项目的宣传、展示、展演等活动", .require⟩
theorem cases_44f8e6b58630_23 : Cases norm_44f8e6b58630_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府文化和旅游主管部门应当开展代表性传承人教育培训，提升传承人传承水平。 -/
def norm_44f8e6b58630_28 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "开展代表性传承人教育培训，提升传承人传承水平", .require⟩
theorem cases_44f8e6b58630_28 : Cases norm_44f8e6b58630_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当推进非物质文化遗产与旅游、康养、农业、体育、研学等融合发展，促进非物质文化遗产活化利用。 -/
def norm_44f8e6b58630_30 : Norm := ⟨"县级以上人民政府", "推进非物质文化遗产与旅游、康养、农业、体育、研学等融合发展，促进非物质文化遗产活化利用", .require⟩
theorem cases_44f8e6b58630_30 : Cases norm_44f8e6b58630_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当挖掘中国民间文化艺术之乡、中国传统村落、历史文化名城名镇名村、全国乡村旅游重点村中的非物质文化遗产资源，建设非物质文化遗产特色村镇、街区。 -/
def norm_44f8e6b58630_31 : Norm := ⟨"各级人民政府", "挖掘中国民间文化艺术之乡、中国传统村落、历史文化名城名镇名村、全国乡村旅游重点村中的非物质文化遗产资源，建设非物质文化遗产特色村镇、街区", .require⟩
theorem cases_44f8e6b58630_31 : Cases norm_44f8e6b58630_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强非物质文化遗产保护人才队伍建设，培养非物质文化遗产研究、保护、管理等专门人才。 -/
def norm_44f8e6b58630_32 : Norm := ⟨"县级以上人民政府", "加强非物质文化遗产保护人才队伍建设，培养非物质文化遗产研究、保护、管理等专门人才", .require⟩
theorem cases_44f8e6b58630_32 : Cases norm_44f8e6b58630_32 .aligned .opposed := obligation _ _

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
-/
/- 原文节选　第四条　县级以上人民代表大会及其常务委员会应当加强对本级人民政府预算决算的全口径审查和全过程监管，加强对财政政策、重点支出与重大投资项目、部门（含直属单位，下同）预算、财政转移支付、政府债务等审查监督。 -/
def norm_b4b156ea0d40_4 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "加强对本级人民政府预算决算的全口径审查和全过程监管，加强对财政政策、重点支出与重大投资项目、部门（含直属单位，下同）预算、财政转移支付、政府债务等审查监督", .require⟩
theorem cases_b4b156ea0d40_4 : Cases norm_b4b156ea0d40_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民代表大会及其常务委员会应当建立预算审查监督联系人大代表工作制度，组织本级人大代表参与预算审查监督工作，听取人大代表意见，发挥人大代表在预算审查监督中的主体作用。 -/
def norm_b4b156ea0d40_5 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "建立预算审查监督联系人大代表工作制度，组织本级人大代表参与预算审查监督工作，听取人大代表意见，发挥人大代表在预算审查监督中的主体作用", .require⟩
theorem cases_b4b156ea0d40_5 : Cases norm_b4b156ea0d40_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民代表大会常务委员会应当利用现代信息技术开展预算联网监督，推动预算联网监督系统建设，实现预算审查监督的网络化、智能化，提高预算审查监督效能。 -/
def norm_b4b156ea0d40_10 : Norm := ⟨"县级以上人民代表大会常务委员会", "利用现代信息技术开展预算联网监督，推动预算联网监督系统建设，实现预算审查监督的网络化、智能化，提高预算审查监督效能", .require⟩
theorem cases_b4b156ea0d40_10 : Cases norm_b4b156ea0d40_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民代表大会常务委员会应当建立预算审查前听取意见和建议的工作机制。 -/
def norm_b4b156ea0d40_11 : Norm := ⟨"县级以上人民代表大会常务委员会", "建立预算审查前听取意见和建议的工作机制", .require⟩
theorem cases_b4b156ea0d40_11 : Cases norm_b4b156ea0d40_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府有关部门应当在本级人民代表大会会议举行的三十日前，向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告预算草案编制情况，提交本级总预算草案和本级预算草案初步方案。 -/
def norm_b4b156ea0d40_13 : Norm := ⟨"县级以上人民政府有关部门", "在本级人民代表大会会议举行的三十日前，向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告预算草案编制情况，提交本级总预算草案和本级预算草案初步方案", .require⟩
theorem cases_b4b156ea0d40_13 : Cases norm_b4b156ea0d40_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当在本级人民代表大会会议举行的七日前，向常务委员会提交本级总预算草案、本级预算草案和关于预算草案的报告等相关文件。 -/
def norm_b4b156ea0d40_18 : Norm := ⟨"县级以上人民政府", "在本级人民代表大会会议举行的七日前，向常务委员会提交本级总预算草案、本级预算草案和关于预算草案的报告等相关文件", .require⟩
theorem cases_b4b156ea0d40_18 : Cases norm_b4b156ea0d40_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府财政部门应当每半年向本级人民代表大会有关专门委员会和常务委员会有关工作机构书面报告政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况。 -/
def norm_b4b156ea0d40_26 : Norm := ⟨"县级以上人民政府财政部门", "每半年向本级人民代表大会有关专门委员会和常务委员会有关工作机构书面报告政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况", .require⟩
theorem cases_b4b156ea0d40_26 : Cases norm_b4b156ea0d40_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查批准预算调整方案的三十日前，向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告预算调整方案编制情况，提交预算调整初步方案、调整前后的预算收支对照表和平衡表。 -/
def norm_b4b156ea0d40_32 : Norm := ⟨"县级以上人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查批准预算调整方案的三十日前，向本级人民代表大会有关专门委员会和常务委员会有关工作机构报告预算调整方案编制情况，提交预算调整初步方案、调整前后的预算收支对照表和平衡表", .require⟩
theorem cases_b4b156ea0d40_32 : Cases norm_b4b156ea0d40_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准。 -/
def norm_b4b156ea0d40_35 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准", .require⟩
theorem cases_b4b156ea0d40_35 : Cases norm_b4b156ea0d40_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民代表大会常务委员会应当加强政府债务资金审查。 -/
def norm_b4b156ea0d40_39 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强政府债务资金审查", .require⟩
theorem cases_b4b156ea0d40_39 : Cases norm_b4b156ea0d40_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民代表大会常务委员会应当加强对重点支出和重大投资项目绩效目标、绩效评价结果的审查监督。 -/
def norm_b4b156ea0d40_40 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对重点支出和重大投资项目绩效目标、绩效评价结果的审查监督", .require⟩
theorem cases_b4b156ea0d40_40 : Cases norm_b4b156ea0d40_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民代表大会常务委员会应当运用听取和审议专项工作报告、专题询问、满意度测评等方式，对审计查出问题整改情况开展跟踪监督，推动建立健全整改长效机制。 -/
def norm_b4b156ea0d40_44 : Norm := ⟨"县级以上人民代表大会常务委员会", "运用听取和审议专项工作报告、专题询问、满意度测评等方式，对审计查出问题整改情况开展跟踪监督，推动建立健全整改长效机制", .require⟩
theorem cases_b4b156ea0d40_44 : Cases norm_b4b156ea0d40_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府财政部门应当按年度编制以权责发生制为基础的政府综合财务报告，并按照有关规定审计后报本级人民代表大会常务委员会备案。 -/
def norm_b4b156ea0d40_46 : Norm := ⟨"县级以上人民政府财政部门", "按年度编制以权责发生制为基础的政府综合财务报告，并按照有关规定审计后报本级人民代表大会常务委员会备案", .require⟩
theorem cases_b4b156ea0d40_46 : Cases norm_b4b156ea0d40_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及其有关部门应当在门户网站设立预算公开专栏，公开信息，并保持长期公开状态，便于社会公众查询监督。 -/
def norm_b4b156ea0d40_48 : Norm := ⟨"县级以上人民政府及其有关部门", "在门户网站设立预算公开专栏，公开信息，并保持长期公开状态，便于社会公众查询监督", .require⟩
theorem cases_b4b156ea0d40_48 : Cases norm_b4b156ea0d40_48 .aligned .opposed := obligation _ _

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
-/
/- 原文节选　第五条　县级以上人民政府应当加强预防和制止餐饮浪费工作的组织领导，统筹推进本行政区域内预防和制止餐饮浪费工作。 -/
def norm_d1ab33cc2c2b_5 : Norm := ⟨"县级以上人民政府", "加强预防和制止餐饮浪费工作的组织领导，统筹推进本行政区域内预防和制止餐饮浪费工作", .require⟩
theorem cases_d1ab33cc2c2b_5 : Cases norm_d1ab33cc2c2b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　餐饮行业协会和其他餐饮协会应当加强行业自律，制定、实施预防和制止餐饮浪费的团体标准和行业自律规范，将预防和制止餐饮浪费纳入行业评优指标体系。 -/
def norm_d1ab33cc2c2b_18 : Norm := ⟨"餐饮行业协会和其他餐饮协会", "加强行业自律，制定、实施预防和制止餐饮浪费的团体标准和行业自律规范，将预防和制止餐饮浪费纳入行业评优指标体系", .require⟩
theorem cases_d1ab33cc2c2b_18 : Cases norm_d1ab33cc2c2b_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
