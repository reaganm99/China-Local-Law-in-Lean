import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
-/
/- 原文节选　第八条　各级人民政府和有关部门应当加强安全生产法律法规和安全生产知识的宣传，并将其纳入干部培训内容和国民教育体系，开展安全生产警示教育，增强全社会的安全生产意识和安全防范能力。 -/
def norm_95956739203e_8 : Norm := ⟨"各级人民政府和有关部门", "加强安全生产法律法规和安全生产知识的宣传，并将其纳入干部培训内容和国民教育体系，开展安全生产警示教育，增强全社会的安全生产意识和安全防范能力", .require⟩
theorem cases_95956739203e_8 : Cases norm_95956739203e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　有关行业协会应当依照法律法规和章程，加强行业自律和诚信建设，建立健全行业规范，为生产经营单位提供安全生产方面的信息、培训等服务，促进生产经营单位加强安全生产管理，并接受有关部门的指导和监督。 -/
def norm_95956739203e_10 : Norm := ⟨"有关行业协会", "依照法律法规和章程，加强行业自律和诚信建设，建立健全行业规范，为生产经营单位提供安全生产方面的信息、培训等服务，促进生产经营单位加强安全生产管理，并接受有关部门的指导和监督", .require⟩
theorem cases_95956739203e_10 : Cases norm_95956739203e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位应当建立健全全员安全生产责任制，明确全体从业人员的安全生产责任范围和考核标准等内容，编制全员安全生产责任清单，并严格落实和考核。 -/
def norm_95956739203e_13 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确全体从业人员的安全生产责任范围和考核标准等内容，编制全员安全生产责任清单，并严格落实和考核", .require⟩
theorem cases_95956739203e_13 : Cases norm_95956739203e_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位应当制定本单位安全生产规章制度，并负责组织实施。 -/
def norm_95956739203e_21 : Norm := ⟨"生产经营单位", "制定本单位安全生产规章制度，并负责组织实施", .require⟩
theorem cases_95956739203e_21 : Cases norm_95956739203e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位应当保障安全生产资金投入，并将其纳入年度生产经营计划和财务预算。 -/
def norm_95956739203e_22 : Norm := ⟨"生产经营单位", "保障安全生产资金投入，并将其纳入年度生产经营计划和财务预算", .require⟩
theorem cases_95956739203e_22 : Cases norm_95956739203e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生产经营单位应当明确本单位从业人员配备劳动防护用品的种类和型号，为从业人员无偿提供符合标准的劳动防护用品，监督指导从业人员正确佩戴和使用。 -/
def norm_95956739203e_24 : Norm := ⟨"生产经营单位", "明确本单位从业人员配备劳动防护用品的种类和型号，为从业人员无偿提供符合标准的劳动防护用品，监督指导从业人员正确佩戴和使用", .require⟩
theorem cases_95956739203e_24 : Cases norm_95956739203e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生产经营单位应当按照规定对从业人员进行安全生产教育和培训，建立健全从业人员安全生产教育和培训档案。 -/
def norm_95956739203e_25 : Norm := ⟨"生产经营单位", "按照规定对从业人员进行安全生产教育和培训，建立健全从业人员安全生产教育和培训档案", .require⟩
theorem cases_95956739203e_25 : Cases norm_95956739203e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生产经营单位应当加强安全风险管控，按照规定进行风险点排查、风险评价、风险等级评定，编制风险分级管控清单，列明管控重点、管控机构、责任人员和监督管理、安全防护、应急处置等安全风险管控措施。 -/
def norm_95956739203e_28 : Norm := ⟨"生产经营单位", "加强安全风险管控，按照规定进行风险点排查、风险评价、风险等级评定，编制风险分级管控清单，列明管控重点、管控机构、责任人员和监督管理、安全防护、应急处置等安全风险管控措施", .require⟩
theorem cases_95956739203e_28 : Cases norm_95956739203e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　生产经营单位应当加强安全生产标准化建设，实现安全管理、操作行为、设备设施和作业环境等的标准化，提升安全生产管理水平。 -/
def norm_95956739203e_30 : Norm := ⟨"生产经营单位", "加强安全生产标准化建设，实现安全管理、操作行为、设备设施和作业环境等的标准化，提升安全生产管理水平", .require⟩
theorem cases_95956739203e_30 : Cases norm_95956739203e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　高危生产经营单位应当加强安全生产信息化管理，建立安全生产管理信息系统，运用数字化技术开展安全风险管控、事故隐患排查治理、重大危险源监控等工作，按照规定向负有安全生产监督管理职责的部门报送安全生产数据信息。 -/
def norm_95956739203e_31 : Norm := ⟨"高危生产经营单位", "加强安全生产信息化管理，建立安全生产管理信息系统，运用数字化技术开展安全风险管控、事故隐患排查治理、重大危险源监控等工作，按照规定向负有安全生产监督管理职责的部门报送安全生产数据信息", .require⟩
theorem cases_95956739203e_31 : Cases norm_95956739203e_31 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　生产经营单位应当根据本单位可能发生的生产安全事故的特点和危害，进行事故风险辨识、评估和应急资源调查，建立健全本单位的生产安全事故应急救援预案，依法制定综合应急救援预案、专项应急救援预案和现场处置方案，并向本单位从业人员公布。 -/
def norm_95956739203e_56 : Norm := ⟨"生产经营单位", "根据本单位可能发生的生产安全事故的特点和危害，进行事故风险辨识、评估和应急资源调查，建立健全本单位的生产安全事故应急救援预案，依法制定综合应急救援预案、专项应急救援预案和现场处置方案，并向本单位从业人员公布", .require⟩
theorem cases_95956739203e_56 : Cases norm_95956739203e_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　高危生产经营单位和人员密集场所经营单位应当每半年至少组织一次综合或者专项应急救援预案演练，每两年对所有专项应急救援预案至少组织一次演练，每半年对所有现场处置方案至少组织一次演练。 -/
def norm_95956739203e_57 : Norm := ⟨"高危生产经营单位和人员密集场所经营单位", "每半年至少组织一次综合或者专项应急救援预案演练，每两年对所有专项应急救援预案至少组织一次演练，每半年对所有现场处置方案至少组织一次演练", .require⟩
theorem cases_95956739203e_57 : Cases norm_95956739203e_57 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
-/
/- 原文节选　第九条　各级人民政府和有关部门应当对妇女权益保障工作成绩突出的组织和个人给予表彰奖励。 -/
def norm_aecad8dee743_9 : Norm := ⟨"各级人民政府和有关部门", "对妇女权益保障工作成绩突出的组织和个人给予表彰奖励", .require⟩
theorem cases_aecad8dee743_9 : Cases norm_aecad8dee743_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当根据女性青少年的特点，对女学生进行生理、心理和自我保护等方面的教育。 -/
def norm_aecad8dee743_15 : Norm := ⟨"学校", "根据女性青少年的特点，对女学生进行生理、心理和自我保护等方面的教育", .require⟩
theorem cases_aecad8dee743_15 : Cases norm_aecad8dee743_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当将流动人口同住适龄子女教育纳入当地教育规划。 -/
def norm_aecad8dee743_16 : Norm := ⟨"各级人民政府", "将流动人口同住适龄子女教育纳入当地教育规划", .require⟩
theorem cases_aecad8dee743_16 : Cases norm_aecad8dee743_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　用人单位不得以性别、婚姻、怀孕或者生育情况为由，直接或者变相在薪酬待遇、职务任免、职务升降、评定专业技术职务任职资格等方面，歧视女职工。 -/
def norm_aecad8dee743_21 : Norm := ⟨"用人单位", "以性别、婚姻、怀孕或者生育情况为由，直接或者变相在薪酬待遇、职务任免、职务升降、评定专业技术职务任职资格等方面，歧视女职工", .forbid⟩
theorem cases_aecad8dee743_21 : Cases norm_aecad8dee743_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　用人单位应当严格执行有关女职工劳动保护的法律、法规和规章，确定人员负责女职工劳动保护工作，并根据女职工的生理特点和职业特点，对女职工进行劳动保护教育。 -/
def norm_aecad8dee743_22 : Norm := ⟨"用人单位", "严格执行有关女职工劳动保护的法律、法规和规章，确定人员负责女职工劳动保护工作，并根据女职工的生理特点和职业特点，对女职工进行劳动保护教育", .require⟩
theorem cases_aecad8dee743_22 : Cases norm_aecad8dee743_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用人单位不得违法延长女职工的工作时间或者占用休息日、法定节假日和带薪年休假日。 -/
def norm_aecad8dee743_23 : Norm := ⟨"用人单位", "违法延长女职工的工作时间或者占用休息日、法定节假日和带薪年休假日", .forbid⟩
theorem cases_aecad8dee743_23 : Cases norm_aecad8dee743_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　用人单位应当依法参加生育保险，及时足额缴纳生育保险费。 -/
def norm_aecad8dee743_24 : Norm := ⟨"用人单位", "依法参加生育保险，及时足额缴纳生育保险费", .require⟩
theorem cases_aecad8dee743_24 : Cases norm_aecad8dee743_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当对农村医疗卫生机构给予扶持，改善农村妇女医疗卫生保健条件。 -/
def norm_aecad8dee743_25 : Norm := ⟨"各级人民政府", "对农村医疗卫生机构给予扶持，改善农村妇女医疗卫生保健条件", .require⟩
theorem cases_aecad8dee743_25 : Cases norm_aecad8dee743_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　用人单位应当建立女职工健康档案，每年至少组织女职工进行一次妇科病、乳腺病筛查。 -/
def norm_aecad8dee743_26 : Norm := ⟨"用人单位", "建立女职工健康档案，每年至少组织女职工进行一次妇科病、乳腺病筛查", .require⟩
theorem cases_aecad8dee743_26 : Cases norm_aecad8dee743_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何组织和个人不得以结婚、离婚、丧偶为由，强迫或者阻挠农村妇女迁移户口，侵害妇女在农村集体经济组织中的权益。 -/
def norm_aecad8dee743_31 : Norm := ⟨"任何组织和个人", "以结婚、离婚、丧偶为由，强迫或者阻挠农村妇女迁移户口，侵害妇女在农村集体经济组织中的权益", .forbid⟩
theorem cases_aecad8dee743_31 : Cases norm_aecad8dee743_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　各级人民政府和有关部门应当对生活困难的单身母亲提供必要的救助。 -/
def norm_aecad8dee743_37 : Norm := ⟨"各级人民政府和有关部门", "对生活困难的单身母亲提供必要的救助", .require⟩
theorem cases_aecad8dee743_37 : Cases norm_aecad8dee743_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　民政部门应当为遭受家庭暴力、虐待、遗弃等暂时不能归家的妇女提供庇护和其他必要的临时性救助，并会同有关部门为接受庇护的妇女提供法律服务、医疗救治、心理咨询。 -/
def norm_aecad8dee743_44 : Norm := ⟨"民政部门", "为遭受家庭暴力、虐待、遗弃等暂时不能归家的妇女提供庇护和其他必要的临时性救助，并会同有关部门为接受庇护的妇女提供法律服务、医疗救治、心理咨询", .require⟩
theorem cases_aecad8dee743_44 : Cases norm_aecad8dee743_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　法律援助机构应当依法为符合法律援助条件的受害妇女提供法律援助。 -/
def norm_aecad8dee743_46 : Norm := ⟨"法律援助机构", "依法为符合法律援助条件的受害妇女提供法律援助", .require⟩
theorem cases_aecad8dee743_46 : Cases norm_aecad8dee743_46 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
-/
/- 原文节选　第六条　设立民办学校应当符合当地教育需求和教育事业发展规划。 -/
def norm_05729b110018_6 : Norm := ⟨"设立民办学校", "符合当地教育需求和教育事业发展规划", .require⟩
theorem cases_05729b110018_6 : Cases norm_05729b110018_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　民办学校应当依法建立财务管理制度和资产管理制度，对举办者投入的办学资产、国有资产、受赠资产、收取的费用以及办学积累分别登记建账，并在每个会计年度结束时制作财务会计报告，接受审批机关和其他有关部门的监督。 -/
def norm_05729b110018_10 : Norm := ⟨"民办学校", "依法建立财务管理制度和资产管理制度，对举办者投入的办学资产、国有资产、受赠资产、收取的费用以及办学积累分别登记建账，并在每个会计年度结束时制作财务会计报告，接受审批机关和其他有关部门的监督", .require⟩
theorem cases_05729b110018_10 : Cases norm_05729b110018_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　民办学校应当聘任专职校长。 -/
def norm_05729b110018_11 : Norm := ⟨"民办学校", "聘任专职校长", .require⟩
theorem cases_05729b110018_11 : Cases norm_05729b110018_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　民办学校应当按照国家课程标准、学校招生简章和招生广告的承诺，开齐课程开足课时。 -/
def norm_05729b110018_17 : Norm := ⟨"民办学校", "按照国家课程标准、学校招生简章和招生广告的承诺，开齐课程开足课时", .require⟩
theorem cases_05729b110018_17 : Cases norm_05729b110018_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民办学校应当建立健全校内安全、卫生管理制度和突发事件应急机制，维护教职工和学生的人身安全和身体健康。 -/
def norm_05729b110018_27 : Norm := ⟨"民办学校", "建立健全校内安全、卫生管理制度和突发事件应急机制，维护教职工和学生的人身安全和身体健康", .require⟩
theorem cases_05729b110018_27 : Cases norm_05729b110018_27 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
-/
/- 原文节选　第五条　公安消防机构应当会同供水行政管理部门定期对公共消防供水设施进行联合检查。 -/
def norm_bccc837d1042_5 : Norm := ⟨"公安消防机构", "会同供水行政管理部门定期对公共消防供水设施进行联合检查", .require⟩
theorem cases_bccc837d1042_5 : Cases norm_bccc837d1042_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　建筑工程设计单位应当建立防火设计责任制,并对工程防火设计负责。 -/
def norm_bccc837d1042_6 : Norm := ⟨"建筑工程设计单位", "建立防火设计责任制,并对工程防火设计负责", .require⟩
theorem cases_bccc837d1042_6 : Cases norm_bccc837d1042_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育行政管理部门应当将消防法规和消防知识纳入教学内容。 -/
def norm_bccc837d1042_20 : Norm := ⟨"教育行政管理部门", "将消防法规和消防知识纳入教学内容", .require⟩
theorem cases_bccc837d1042_20 : Cases norm_bccc837d1042_20 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
-/
/- 原文节选　第十条　市卫生健康行政部门应当会同自然资源和规划等部门和区（市）人民政府，组织编制献血屋设置规划，报市人民政府批准后实施。 -/
def norm_64e46ae96f62_10 : Norm := ⟨"市卫生健康行政部门", "会同自然资源和规划等部门和区（市）人民政府，组织编制献血屋设置规划，报市人民政府批准后实施", .require⟩
theorem cases_64e46ae96f62_10 : Cases norm_64e46ae96f62_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生健康行政部门应当会同公安机关交通管理、城市管理、住房城乡建设等部门确定年度流动献血车采血停放的地点、时间，并向社会公布。 -/
def norm_64e46ae96f62_11 : Norm := ⟨"卫生健康行政部门", "会同公安机关交通管理、城市管理、住房城乡建设等部门确定年度流动献血车采血停放的地点、时间，并向社会公布", .require⟩
theorem cases_64e46ae96f62_11 : Cases norm_64e46ae96f62_11 .aligned .opposed := obligation _ _

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
-/
/- 原文节选　第八条　审计机关应当在每一预算年度终了后，对本级预算执行情况和其他财政收支情况进行审计，向本级人民政府和上一级审计机关提出审计结果报告。 -/
def norm_f4da8b1917eb_8 : Norm := ⟨"审计机关", "在每一预算年度终了后，对本级预算执行情况和其他财政收支情况进行审计，向本级人民政府和上一级审计机关提出审计结果报告", .require⟩
theorem cases_f4da8b1917eb_8 : Cases norm_f4da8b1917eb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　审计机关应当按照国家和国际公认的审计准则，对国际组织和外国政府援助、贷款项目的财务收支情况依法进行审计监督。 -/
def norm_f4da8b1917eb_13 : Norm := ⟨"审计机关", "按照国家和国际公认的审计准则，对国际组织和外国政府援助、贷款项目的财务收支情况依法进行审计监督", .require⟩
theorem cases_f4da8b1917eb_13 : Cases norm_f4da8b1917eb_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　审计机关应当建立健全绩效审计评价体系，依照有关法律、法规以及行业标准、绩效目标等，确定评价标准。 -/
def norm_f4da8b1917eb_29 : Norm := ⟨"审计机关", "建立健全绩效审计评价体系，依照有关法律、法规以及行业标准、绩效目标等，确定评价标准", .require⟩
theorem cases_f4da8b1917eb_29 : Cases norm_f4da8b1917eb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　审计机关应当将绩效审计的审计结果向本级人民政府报告。 -/
def norm_f4da8b1917eb_30 : Norm := ⟨"审计机关", "将绩效审计的审计结果向本级人民政府报告", .require⟩
theorem cases_f4da8b1917eb_30 : Cases norm_f4da8b1917eb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　审计机关应当根据法定的审计职责和审计管辖范围，按照本级人民政府和上级审计机关的要求，确定年度审计工作重点，编制年度审计项目计划。 -/
def norm_f4da8b1917eb_35 : Norm := ⟨"审计机关", "根据法定的审计职责和审计管辖范围，按照本级人民政府和上级审计机关的要求，确定年度审计工作重点，编制年度审计项目计划", .require⟩
theorem cases_f4da8b1917eb_35 : Cases norm_f4da8b1917eb_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　被审计单位应当根据审计报告、审计决定规定的期限和要求，对审计中发现的问题进行整改，并向审计机关报送审计整改报告。 -/
def norm_f4da8b1917eb_42 : Norm := ⟨"被审计单位", "根据审计报告、审计决定规定的期限和要求，对审计中发现的问题进行整改，并向审计机关报送审计整改报告", .require⟩
theorem cases_f4da8b1917eb_42 : Cases norm_f4da8b1917eb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市和区（市）人民政府应当建立审计整改联动机制，将重要审计事项的整改情况纳入本级人民政府督查范围，督促审计结果落实，并根据问题性质的不同，实施行政问责或者追究相应责任。 -/
def norm_f4da8b1917eb_45 : Norm := ⟨"市和区（市）人民政府", "建立审计整改联动机制，将重要审计事项的整改情况纳入本级人民政府督查范围，督促审计结果落实，并根据问题性质的不同，实施行政问责或者追究相应责任", .require⟩
theorem cases_f4da8b1917eb_45 : Cases norm_f4da8b1917eb_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　人民代表大会常务委员会应当加强对审计整改和处理情况的监督检查，每年听取和审议本级人民政府关于审计工作报告中提出问题的纠正情况和处理结果的报告。 -/
def norm_f4da8b1917eb_46 : Norm := ⟨"人民代表大会常务委员会", "加强对审计整改和处理情况的监督检查，每年听取和审议本级人民政府关于审计工作报告中提出问题的纠正情况和处理结果的报告", .require⟩
theorem cases_f4da8b1917eb_46 : Cases norm_f4da8b1917eb_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　审计机关应当建立健全审计结果通报和公布制度，按照国家有关规定向有关部门通报或者向社会公布审计结果。 -/
def norm_f4da8b1917eb_47 : Norm := ⟨"审计机关", "建立健全审计结果通报和公布制度，按照国家有关规定向有关部门通报或者向社会公布审计结果", .require⟩
theorem cases_f4da8b1917eb_47 : Cases norm_f4da8b1917eb_47 .aligned .opposed := obligation _ _

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
-/
/- 原文节选　第三条　市人民政府应当将客运出租汽车行业纳入综合交通运输体系发展规划，优先发展公共交通，适度发展出租汽车。 -/
def norm_ad6801cd932a_3 : Norm := ⟨"市人民政府", "将客运出租汽车行业纳入综合交通运输体系发展规划，优先发展公共交通，适度发展出租汽车", .require⟩
theorem cases_ad6801cd932a_3 : Cases norm_ad6801cd932a_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市交通运输主管部门应当会同有关部门，编制出租汽车综合服务区、候客泊位、停靠点、充（换）电设施等服务设施规划，纳入城市基础设施建设规划。 -/
def norm_ad6801cd932a_5 : Norm := ⟨"市交通运输主管部门", "会同有关部门，编制出租汽车综合服务区、候客泊位、停靠点、充（换）电设施等服务设施规划，纳入城市基础设施建设规划", .require⟩
theorem cases_ad6801cd932a_5 : Cases norm_ad6801cd932a_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　出租汽车行业协会应当加强行业自律，化解行业纠纷，教育和督促会员遵守法律、法规和行业规范，提升服务质量，促进行业健康发展。 -/
def norm_ad6801cd932a_8 : Norm := ⟨"出租汽车行业协会", "加强行业自律，化解行业纠纷，教育和督促会员遵守法律、法规和行业规范，提升服务质量，促进行业健康发展", .require⟩
theorem cases_ad6801cd932a_8 : Cases norm_ad6801cd932a_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　网约车经营者应当保持网络服务平台安全运行，提供不间断营运服务，依法收集、存储、处理和利用网络数据，做好数据安全保护和管理。 -/
def norm_ad6801cd932a_23 : Norm := ⟨"网约车经营者", "保持网络服务平台安全运行，提供不间断营运服务，依法收集、存储、处理和利用网络数据，做好数据安全保护和管理", .require⟩
theorem cases_ad6801cd932a_23 : Cases norm_ad6801cd932a_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　交通运输主管部门应当依法对出租汽车经营活动实施监督检查。 -/
def norm_ad6801cd932a_30 : Norm := ⟨"交通运输主管部门", "依法对出租汽车经营活动实施监督检查", .require⟩
theorem cases_ad6801cd932a_30 : Cases norm_ad6801cd932a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通运输主管部门应当按照规定，对出租汽车经营者和驾驶员的经营行为、服务质量、安全生产等情况实施信用评价，并将评价结果向社会公布。 -/
def norm_ad6801cd932a_33 : Norm := ⟨"交通运输主管部门", "按照规定，对出租汽车经营者和驾驶员的经营行为、服务质量、安全生产等情况实施信用评价，并将评价结果向社会公布", .require⟩
theorem cases_ad6801cd932a_33 : Cases norm_ad6801cd932a_33 .aligned .opposed := obligation _ _

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
-/
/- 原文节选　第九条　崂山风景名胜区管理委员会应当组织风景区管理机构、有关部门和相关区人民政府，根据风景区总体规划和详细规划，编制重要系统和重点区域的实施规划，报市人民政府批准后组织实施。 -/
def norm_2825c2053589_9 : Norm := ⟨"崂山风景名胜区管理委员会", "组织风景区管理机构、有关部门和相关区人民政府，根据风景区总体规划和详细规划，编制重要系统和重点区域的实施规划，报市人民政府批准后组织实施", .require⟩
theorem cases_2825c2053589_9 : Cases norm_2825c2053589_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　风景区管理机构应当依法将批准的风景区规划向社会公布，任何单位和个人有权查阅。 -/
def norm_2825c2053589_10 : Norm := ⟨"风景区管理机构", "依法将批准的风景区规划向社会公布，任何单位和个人有权查阅", .require⟩
theorem cases_2825c2053589_10 : Cases norm_2825c2053589_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　风景区管理机构应当对风景名胜资源进行调查、评价、登记，对风景名胜资源实行动态监测、管理。 -/
def norm_2825c2053589_22 : Norm := ⟨"风景区管理机构", "对风景名胜资源进行调查、评价、登记，对风景名胜资源实行动态监测、管理", .require⟩
theorem cases_2825c2053589_22 : Cases norm_2825c2053589_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　风景区管理机构应当会同有关部门，制定风景区内大气、水体、土壤等环境保护的具体措施，明确保护要求，防治环境污染。 -/
def norm_2825c2053589_25 : Norm := ⟨"风景区管理机构", "会同有关部门，制定风景区内大气、水体、土壤等环境保护的具体措施，明确保护要求，防治环境污染", .require⟩
theorem cases_2825c2053589_25 : Cases norm_2825c2053589_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　风景区管理机构应当会同有关部门，做好风景区封闭育林、林相更新等植树绿化和植物病虫害防治工作，并采取有关生态保护和恢复治理措施，保护风景区生物多样性。 -/
def norm_2825c2053589_26 : Norm := ⟨"风景区管理机构", "会同有关部门，做好风景区封闭育林、林相更新等植树绿化和植物病虫害防治工作，并采取有关生态保护和恢复治理措施，保护风景区生物多样性", .require⟩
theorem cases_2825c2053589_26 : Cases norm_2825c2053589_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　相关区人民政府应当制定政策，鼓励风景区内的集体经济组织、村（居）民以集体财产、家庭财产通过股份合作、联合经营等方式，参与景区旅游发展。 -/
def norm_2825c2053589_35 : Norm := ⟨"相关区人民政府", "制定政策，鼓励风景区内的集体经济组织、村（居）民以集体财产、家庭财产通过股份合作、联合经营等方式，参与景区旅游发展", .require⟩
theorem cases_2825c2053589_35 : Cases norm_2825c2053589_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市和相关区人民政府应当采取培训、资金扶持等措施，提高风景区内村（居）民的职业技能和创业能力。 -/
def norm_2825c2053589_37 : Norm := ⟨"市和相关区人民政府", "采取培训、资金扶持等措施，提高风景区内村（居）民的职业技能和创业能力", .require⟩
theorem cases_2825c2053589_37 : Cases norm_2825c2053589_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　风景区管理机构应当与所在地的街道办事处、社区（村庄）、集体经济组织以及村（居）民代表等，建立风景区保护与管理协商机制。 -/
def norm_2825c2053589_38 : Norm := ⟨"风景区管理机构", "与所在地的街道办事处、社区（村庄）、集体经济组织以及村（居）民代表等，建立风景区保护与管理协商机制", .require⟩
theorem cases_2825c2053589_38 : Cases norm_2825c2053589_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　风景区管理机构应当根据风景区规划，合理利用风景名胜资源，完善交通、住宿、餐饮、购物等方面的旅游配套设施，改善游览条件。 -/
def norm_2825c2053589_39 : Norm := ⟨"风景区管理机构", "根据风景区规划，合理利用风景名胜资源，完善交通、住宿、餐饮、购物等方面的旅游配套设施，改善游览条件", .require⟩
theorem cases_2825c2053589_39 : Cases norm_2825c2053589_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　风景区管理机构应当合理确定游览路线，设置规范的地名标志、路标以及景点、景物说明标识，在景区险要部位设置符合要求的安全设施和警示标志。 -/
def norm_2825c2053589_40 : Norm := ⟨"风景区管理机构", "合理确定游览路线，设置规范的地名标志、路标以及景点、景物说明标识，在景区险要部位设置符合要求的安全设施和警示标志", .require⟩
theorem cases_2825c2053589_40 : Cases norm_2825c2053589_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　相关区人民政府应当依法将风景区旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游突发事件应对机制。 -/
def norm_2825c2053589_43 : Norm := ⟨"相关区人民政府", "依法将风景区旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游突发事件应对机制", .require⟩
theorem cases_2825c2053589_43 : Cases norm_2825c2053589_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　相关区人民政府应当按照规定配备风景区内治安、消防等的人员、装备。 -/
def norm_2825c2053589_44 : Norm := ⟨"相关区人民政府", "按照规定配备风景区内治安、消防等的人员、装备", .require⟩
theorem cases_2825c2053589_44 : Cases norm_2825c2053589_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　进入风景区的旅游者和其他人员应当遵守风景区旅游秩序、安全保障、设施管理等有关制度。 -/
def norm_2825c2053589_47 : Norm := ⟨"进入风景区的旅游者和其他人员", "遵守风景区旅游秩序、安全保障、设施管理等有关制度", .require⟩
theorem cases_2825c2053589_47 : Cases norm_2825c2053589_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　风景区管理机构应当建立信息平台，发布风景区保护、管理以及公共服务信息。 -/
def norm_2825c2053589_48 : Norm := ⟨"风景区管理机构", "建立信息平台，发布风景区保护、管理以及公共服务信息", .require⟩
theorem cases_2825c2053589_48 : Cases norm_2825c2053589_48 .aligned .opposed := obligation _ _

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
-/
/- 原文节选　第五条　居（村）民委员会应当协助街道办事处、镇人民政府开展市容和环境卫生工作，动员居民维护市容和环境卫生，组织居民建设整洁、优美、文明社区。 -/
def norm_eabe4aa2086b_5 : Norm := ⟨"居（村）民委员会", "协助街道办事处、镇人民政府开展市容和环境卫生工作，动员居民维护市容和环境卫生，组织居民建设整洁、优美、文明社区", .require⟩
theorem cases_eabe4aa2086b_5 : Cases norm_eabe4aa2086b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得妨碍、阻挠环境卫生工人正常作业。 -/
def norm_eabe4aa2086b_7 : Norm := ⟨"任何单位和个人", "妨碍、阻挠环境卫生工人正常作业", .forbid⟩
theorem cases_eabe4aa2086b_7 : Cases norm_eabe4aa2086b_7 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　市市容和环境卫生主管部门应当制定市容和环境卫生责任区范围划分办法。 -/
def norm_eabe4aa2086b_13 : Norm := ⟨"市市容和环境卫生主管部门", "制定市容和环境卫生责任区范围划分办法", .require⟩
theorem cases_eabe4aa2086b_13 : Cases norm_eabe4aa2086b_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　互联网租赁自行车等租赁交通工具的经营者应当保持车辆整洁完好，并在规定的地点停放。 -/
def norm_eabe4aa2086b_32 : Norm := ⟨"互联网租赁自行车等租赁交通工具的经营者", "保持车辆整洁完好，并在规定的地点停放", .require⟩
theorem cases_eabe4aa2086b_32 : Cases norm_eabe4aa2086b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　自然资源和规划主管部门应当根据国土空间规划，会同有关部门编制户外广告设置规划，报本级人民政府批准后公布实施。 -/
def norm_eabe4aa2086b_33 : Norm := ⟨"自然资源和规划主管部门", "根据国土空间规划，会同有关部门编制户外广告设置规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_eabe4aa2086b_33 : Cases norm_eabe4aa2086b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市市容和环境卫生主管部门应当会同市自然资源和规划主管部门组织编制城市景观照明专项规划，报市人民政府批准后组织实施。 -/
def norm_eabe4aa2086b_37 : Norm := ⟨"市市容和环境卫生主管部门", "会同市自然资源和规划主管部门组织编制城市景观照明专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_eabe4aa2086b_37 : Cases norm_eabe4aa2086b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市市容和环境卫生主管部门应当会同有关部门，组织编制环境卫生事业发展规划和环境卫生设施设置标准，报市人民政府批准后公布实施。 -/
def norm_eabe4aa2086b_41 : Norm := ⟨"市市容和环境卫生主管部门", "会同有关部门，组织编制环境卫生事业发展规划和环境卫生设施设置标准，报市人民政府批准后公布实施", .require⟩
theorem cases_eabe4aa2086b_41 : Cases norm_eabe4aa2086b_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市容和环境卫生主管部门以及相关执法部门应当加强对市容和环境卫生的监督管理，综合运用物联网、大数据等现代信息技术，建立网格化管理机制和常态化巡查机制，及时发现、处置违法行为。 -/
def norm_eabe4aa2086b_58 : Norm := ⟨"市容和环境卫生主管部门以及相关执法部门", "加强对市容和环境卫生的监督管理，综合运用物联网、大数据等现代信息技术，建立网格化管理机制和常态化巡查机制，及时发现、处置违法行为", .require⟩
theorem cases_eabe4aa2086b_58 : Cases norm_eabe4aa2086b_58 .aligned .opposed := obligation _ _

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
-/
/- 原文节选　第七条　建设单位应当在新建、改建、扩建工程施工前，编制建筑废弃物资源化利用方案，报送市、县级市住房城乡建设主管部门备案。 -/
def norm_47a0a6bebe7d_7 : Norm := ⟨"建设单位", "在新建、改建、扩建工程施工前，编制建筑废弃物资源化利用方案，报送市、县级市住房城乡建设主管部门备案", .require⟩
theorem cases_47a0a6bebe7d_7 : Cases norm_47a0a6bebe7d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建筑废弃物资源化利用企业应当划定专门区域，用于存放建筑废弃物，并采取措施，防止建筑废弃物污染周边环境。 -/
def norm_47a0a6bebe7d_12 : Norm := ⟨"建筑废弃物资源化利用企业", "划定专门区域，用于存放建筑废弃物，并采取措施，防止建筑废弃物污染周边环境", .require⟩
theorem cases_47a0a6bebe7d_12 : Cases norm_47a0a6bebe7d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市住房城乡建设主管部门应当建立信息平台，每年预测并公布建筑废弃物产生量和种类，公布建筑废弃物资源化利用企业的名称、地址、消纳建筑废弃物的种类和所生产建筑废弃物再生产品的品种、数量。 -/
def norm_47a0a6bebe7d_17 : Norm := ⟨"市住房城乡建设主管部门", "建立信息平台，每年预测并公布建筑废弃物产生量和种类，公布建筑废弃物资源化利用企业的名称、地址、消纳建筑废弃物的种类和所生产建筑废弃物再生产品的品种、数量", .require⟩
theorem cases_47a0a6bebe7d_17 : Cases norm_47a0a6bebe7d_17 .aligned .opposed := obligation _ _

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
-/
/- 原文节选　第二十一条　鉴定单位应当根据相关专业规范、标准和规程进行房屋安全鉴定。 -/
def norm_967f3f687f43_21 : Norm := ⟨"鉴定单位", "根据相关专业规范、标准和规程进行房屋安全鉴定", .require⟩
theorem cases_967f3f687f43_21 : Cases norm_967f3f687f43_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　区（市）人民政府应当组织房屋行政主管部门、镇人民政府、街道办事处建立房屋使用安全的监督检查制度，及时处理发现的影响房屋使用安全的违法行为。 -/
def norm_967f3f687f43_33 : Norm := ⟨"区（市）人民政府", "组织房屋行政主管部门、镇人民政府、街道办事处建立房屋使用安全的监督检查制度，及时处理发现的影响房屋使用安全的违法行为", .require⟩
theorem cases_967f3f687f43_33 : Cases norm_967f3f687f43_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　房屋行政主管部门应当建立房屋使用安全管理信息系统，与相关管理部门、镇人民政府、街道办事处实现互联互通、信息共享，并提供查询服务。 -/
def norm_967f3f687f43_35 : Norm := ⟨"房屋行政主管部门", "建立房屋使用安全管理信息系统，与相关管理部门、镇人民政府、街道办事处实现互联互通、信息共享，并提供查询服务", .require⟩
theorem cases_967f3f687f43_35 : Cases norm_967f3f687f43_35 .aligned .opposed := obligation _ _

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
-/
/- 原文节选　第五条　市爱国卫生运动委员会应当组织对全市控制吸烟工作进行监测和评估，并定期向社会公布。 -/
def norm_21266bedeb7d_5 : Norm := ⟨"市爱国卫生运动委员会", "组织对全市控制吸烟工作进行监测和评估，并定期向社会公布", .require⟩
theorem cases_21266bedeb7d_5 : Cases norm_21266bedeb7d_5 .aligned .opposed := obligation _ _

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
-/
/- 原文节选　第六条　教育督导机构应当加强教育督导信息化建设，完善教育督导信息化管理平台，加强对教育督导数据的归集、管理和应用，并向公众提供信息查询等服务。 -/
def norm_b1ab4f580d0f_6 : Norm := ⟨"教育督导机构", "加强教育督导信息化建设，完善教育督导信息化管理平台，加强对教育督导数据的归集、管理和应用，并向公众提供信息查询等服务", .require⟩
theorem cases_b1ab4f580d0f_6 : Cases norm_b1ab4f580d0f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育督导机构应当建立督学培训制度，定期对督学进行教育督导专业培训。 -/
def norm_b1ab4f580d0f_13 : Norm := ⟨"教育督导机构", "建立督学培训制度，定期对督学进行教育督导专业培训", .require⟩
theorem cases_b1ab4f580d0f_13 : Cases norm_b1ab4f580d0f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育督导机构应当加强对督学实施教育督导活动的管理，建立督学动态调整和退出机制。 -/
def norm_b1ab4f580d0f_14 : Norm := ⟨"教育督导机构", "加强对督学实施教育督导活动的管理，建立督学动态调整和退出机制", .require⟩
theorem cases_b1ab4f580d0f_14 : Cases norm_b1ab4f580d0f_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育督导机构应当根据本行政区域内的学校布局设立教育督导责任区，指派督学对责任区内学校的教育教学工作实施经常性督导。 -/
def norm_b1ab4f580d0f_22 : Norm := ⟨"教育督导机构", "根据本行政区域内的学校布局设立教育督导责任区，指派督学对责任区内学校的教育教学工作实施经常性督导", .require⟩
theorem cases_b1ab4f580d0f_22 : Cases norm_b1ab4f580d0f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育督导机构应当根据督导小组的初步督导意见，综合分析被督导单位的申辩意见和证明材料，向被督导单位发出督导意见书。 -/
def norm_b1ab4f580d0f_27 : Norm := ⟨"教育督导机构", "根据督导小组的初步督导意见，综合分析被督导单位的申辩意见和证明材料，向被督导单位发出督导意见书", .require⟩
theorem cases_b1ab4f580d0f_27 : Cases norm_b1ab4f580d0f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　被督导单位应当按照教育督导机构的整改意见和期限进行整改，在规定时限内将整改情况书面报告教育督导机构并向社会公布。 -/
def norm_b1ab4f580d0f_28 : Norm := ⟨"被督导单位", "按照教育督导机构的整改意见和期限进行整改，在规定时限内将整改情况书面报告教育督导机构并向社会公布", .require⟩
theorem cases_b1ab4f580d0f_28 : Cases norm_b1ab4f580d0f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当建立自我督导工作机制，从熟悉教育督导工作的学校管理人员中选聘学校视导员，对学校的教育教学质量、师德师风、校园安全等情况开展内部监督。 -/
def norm_b1ab4f580d0f_30 : Norm := ⟨"学校", "建立自我督导工作机制，从熟悉教育督导工作的学校管理人员中选聘学校视导员，对学校的教育教学质量、师德师风、校园安全等情况开展内部监督", .require⟩
theorem cases_b1ab4f580d0f_30 : Cases norm_b1ab4f580d0f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　教育督导机构应当建立教育督导员制度，选聘热爱教育事业、具备一定专业知识、身心健康、能够正常履职的人员担任教育督导员，参与教育督导工作。 -/
def norm_b1ab4f580d0f_31 : Norm := ⟨"教育督导机构", "建立教育督导员制度，选聘热爱教育事业、具备一定专业知识、身心健康、能够正常履职的人员担任教育督导员，参与教育督导工作", .require⟩
theorem cases_b1ab4f580d0f_31 : Cases norm_b1ab4f580d0f_31 .aligned .opposed := obligation _ _

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
-/
/- 原文节选　第五条　文化和旅游主管部门应当发挥综合协调职能，负责本行政区域内旅游业的统筹协调、规划编制实施、产业促进和监督管理等工作。 -/
def norm_bf7935d78eee_5 : Norm := ⟨"文化和旅游主管部门", "发挥综合协调职能，负责本行政区域内旅游业的统筹协调、规划编制实施、产业促进和监督管理等工作", .require⟩
theorem cases_bf7935d78eee_5 : Cases norm_bf7935d78eee_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旅游行业组织应当按照法律法规和章程开展活动，发挥协调和自律作用，促进诚信经营和公平竞争，依法维护会员合法权益。 -/
def norm_bf7935d78eee_8 : Norm := ⟨"旅游行业组织", "按照法律法规和章程开展活动，发挥协调和自律作用，促进诚信经营和公平竞争，依法维护会员合法权益", .require⟩
theorem cases_bf7935d78eee_8 : Cases norm_bf7935d78eee_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当加强全域统筹和旅游资源整合，提高旅游资源利用集约化水平，防止无序开发和重复建设。 -/
def norm_bf7935d78eee_9 : Norm := ⟨"市人民政府", "加强全域统筹和旅游资源整合，提高旅游资源利用集约化水平，防止无序开发和重复建设", .require⟩
theorem cases_bf7935d78eee_9 : Cases norm_bf7935d78eee_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　文化和旅游主管部门应当会同有关部门，对旅游资源进行调查、分类、评价，建立旅游资源数据库，并实行动态管理。 -/
def norm_bf7935d78eee_10 : Norm := ⟨"文化和旅游主管部门", "会同有关部门，对旅游资源进行调查、分类、评价，建立旅游资源数据库，并实行动态管理", .require⟩
theorem cases_bf7935d78eee_10 : Cases norm_bf7935d78eee_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文化和旅游主管部门应当会同有关部门组织编制本行政区域旅游发展规划，征求上一级文化和旅游主管部门意见后，报本级人民政府批准，并向社会公布。 -/
def norm_bf7935d78eee_11 : Norm := ⟨"文化和旅游主管部门", "会同有关部门组织编制本行政区域旅游发展规划，征求上一级文化和旅游主管部门意见后，报本级人民政府批准，并向社会公布", .require⟩
theorem cases_bf7935d78eee_11 : Cases norm_bf7935d78eee_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　文化和旅游主管部门应当会同有关部门统筹推进游客服务中心、旅游驿站等旅游公共服务设施建设。 -/
def norm_bf7935d78eee_13 : Norm := ⟨"文化和旅游主管部门", "会同有关部门统筹推进游客服务中心、旅游驿站等旅游公共服务设施建设", .require⟩
theorem cases_bf7935d78eee_13 : Cases norm_bf7935d78eee_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　文化和旅游主管部门应当会同公安、交通运输、住房城乡建设等部门，按照相关标准和规范在景区和通往主要景区的道路设置中文、外文旅游指示标识。 -/
def norm_bf7935d78eee_16 : Norm := ⟨"文化和旅游主管部门", "会同公安、交通运输、住房城乡建设等部门，按照相关标准和规范在景区和通往主要景区的道路设置中文、外文旅游指示标识", .require⟩
theorem cases_bf7935d78eee_16 : Cases norm_bf7935d78eee_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　文化和旅游主管部门应当支持依托自然资源、文化遗产资源、红色教育资源以及高等学校、科研机构、文化馆、科技馆、博物馆等，建设研学旅游基地（营地），开发研学旅游线路和精品课程。 -/
def norm_bf7935d78eee_25 : Norm := ⟨"文化和旅游主管部门", "支持依托自然资源、文化遗产资源、红色教育资源以及高等学校、科研机构、文化馆、科技馆、博物馆等，建设研学旅游基地（营地），开发研学旅游线路和精品课程", .require⟩
theorem cases_bf7935d78eee_25 : Cases norm_bf7935d78eee_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　文化和旅游主管部门应当推动旅游标准实施应用，提升旅游服务质量。 -/
def norm_bf7935d78eee_41 : Norm := ⟨"文化和旅游主管部门", "推动旅游标准实施应用，提升旅游服务质量", .require⟩
theorem cases_bf7935d78eee_41 : Cases norm_bf7935d78eee_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旅游经营者应当承担旅游安全主体责任，建立健全全员安全生产责任制和安全生产管理制度，开展安全生产教育和培训，制定突发事件应急预案并定期组织演练。 -/
def norm_bf7935d78eee_42 : Norm := ⟨"旅游经营者", "承担旅游安全主体责任，建立健全全员安全生产责任制和安全生产管理制度，开展安全生产教育和培训，制定突发事件应急预案并定期组织演练", .require⟩
theorem cases_bf7935d78eee_42 : Cases norm_bf7935d78eee_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市文化和旅游主管部门应当会同有关部门根据国土空间规划和海洋旅游发展需要，按照生态优先、陆海统筹、立体用海的原则，编制海洋旅游发展规划，报市人民政府批准后向社会公布。 -/
def norm_bf7935d78eee_44 : Norm := ⟨"市文化和旅游主管部门", "会同有关部门根据国土空间规划和海洋旅游发展需要，按照生态优先、陆海统筹、立体用海的原则，编制海洋旅游发展规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_bf7935d78eee_44 : Cases norm_bf7935d78eee_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当综合考虑海域资源、岸线资源、交通状况和安全条件等因素，统筹规划海洋旅游基础设施，组织交通运输、体育、自然资源和规划等部门协同推进旅游码头、停靠站点、浮动设施和下水点的建设。 -/
def norm_bf7935d78eee_45 : Norm := ⟨"市人民政府", "综合考虑海域资源、岸线资源、交通状况和安全条件等因素，统筹规划海洋旅游基础设施，组织交通运输、体育、自然资源和规划等部门协同推进旅游码头、停靠站点、浮动设施和下水点的建设", .require⟩
theorem cases_bf7935d78eee_45 : Cases norm_bf7935d78eee_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　沿海区（市）人民政府应当发挥海岛资源优势，组织编制相关海岛旅游开发方案，经依法批准后有序推进海岛旅游开发。 -/
def norm_bf7935d78eee_47 : Norm := ⟨"沿海区（市）人民政府", "发挥海岛资源优势，组织编制相关海岛旅游开发方案，经依法批准后有序推进海岛旅游开发", .require⟩
theorem cases_bf7935d78eee_47 : Cases norm_bf7935d78eee_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市文化和旅游主管部门应当会同有关部门建立全市旅游综合管理服务平台，整合发布景区、线路、交通、气象、住宿、安全、医疗急救等旅游服务信息，提升旅游管理与服务的信息化、数字化、智能化水平。 -/
def norm_bf7935d78eee_53 : Norm := ⟨"市文化和旅游主管部门", "会同有关部门建立全市旅游综合管理服务平台，整合发布景区、线路、交通、气象、住宿、安全、医疗急救等旅游服务信息，提升旅游管理与服务的信息化、数字化、智能化水平", .require⟩
theorem cases_bf7935d78eee_53 : Cases norm_bf7935d78eee_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　公安机关交通管理部门应当加强主要景区周边道路交通管理，及时发布周边道路通行状况，并根据道路和交通流量的具体情况，采取分流、单行等措施调控车流。 -/
def norm_bf7935d78eee_54 : Norm := ⟨"公安机关交通管理部门", "加强主要景区周边道路交通管理，及时发布周边道路通行状况，并根据道路和交通流量的具体情况，采取分流、单行等措施调控车流", .require⟩
theorem cases_bf7935d78eee_54 : Cases norm_bf7935d78eee_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　文化和旅游主管部门应当会同有关部门、单位建立旅游志愿服务体系，加强旅游志愿者队伍建设。 -/
def norm_bf7935d78eee_59 : Norm := ⟨"文化和旅游主管部门", "会同有关部门、单位建立旅游志愿服务体系，加强旅游志愿者队伍建设", .require⟩
theorem cases_bf7935d78eee_59 : Cases norm_bf7935d78eee_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　文化和旅游主管部门应当加强旅游市场信用管理，健全旅游经营者和旅游从业人员的信用档案，实行信用分级分类监管，依法落实信用评价、信用修复、守信激励和失信惩戒等工作机制。 -/
def norm_bf7935d78eee_66 : Norm := ⟨"文化和旅游主管部门", "加强旅游市场信用管理，健全旅游经营者和旅游从业人员的信用档案，实行信用分级分类监管，依法落实信用评价、信用修复、守信激励和失信惩戒等工作机制", .require⟩
theorem cases_bf7935d78eee_66 : Cases norm_bf7935d78eee_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　文化和旅游主管部门应当会同有关部门建立完善旅游市场社会监督机制，建立由人大代表、政协委员、市民代表、媒体记者等组成的监督员队伍，加强旅游市场社会监督。 -/
def norm_bf7935d78eee_67 : Norm := ⟨"文化和旅游主管部门", "会同有关部门建立完善旅游市场社会监督机制，建立由人大代表、政协委员、市民代表、媒体记者等组成的监督员队伍，加强旅游市场社会监督", .require⟩
theorem cases_bf7935d78eee_67 : Cases norm_bf7935d78eee_67 .aligned .opposed := obligation _ _

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
-/
/- 原文节选　第九条　海洋主管部门应当根据海岛保护专项规划和可利用无居民海岛保护和利用规划，具体确定无居民海岛自然资源与生态环境的保护标准、保护措施，并组织实施。 -/
def norm_73d64131dfb5_9 : Norm := ⟨"海洋主管部门", "根据海岛保护专项规划和可利用无居民海岛保护和利用规划，具体确定无居民海岛自然资源与生态环境的保护标准、保护措施，并组织实施", .require⟩
theorem cases_73d64131dfb5_9 : Cases norm_73d64131dfb5_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　海洋主管部门应当建立无居民海岛管理信息系统，对无居民海岛的资源与环境变化、保护与利用状况进行动态监测。 -/
def norm_73d64131dfb5_21 : Norm := ⟨"海洋主管部门", "建立无居民海岛管理信息系统，对无居民海岛的资源与环境变化、保护与利用状况进行动态监测", .require⟩
theorem cases_73d64131dfb5_21 : Cases norm_73d64131dfb5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　海洋主管部门应当加强对无居民海岛保护与利用的监督检查工作，建立并实施定期巡查制度。 -/
def norm_73d64131dfb5_22 : Norm := ⟨"海洋主管部门", "加强对无居民海岛保护与利用的监督检查工作，建立并实施定期巡查制度", .require⟩
theorem cases_73d64131dfb5_22 : Cases norm_73d64131dfb5_22 .aligned .opposed := obligation _ _

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
-/
/- 原文节选　第十五条　兽医主管部门应当按照国家、省的有关规定，组织实施动物疫病强制免疫计划。 -/
def norm_628777519e11_15 : Norm := ⟨"兽医主管部门", "按照国家、省的有关规定，组织实施动物疫病强制免疫计划", .require⟩
theorem cases_628777519e11_15 : Cases norm_628777519e11_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　兽医主管部门应当按照国家有关规定，组织开展本行政区域的动物疫病消毒灭原工作。 -/
def norm_628777519e11_17 : Norm := ⟨"兽医主管部门", "按照国家有关规定，组织开展本行政区域的动物疫病消毒灭原工作", .require⟩
theorem cases_628777519e11_17 : Cases norm_628777519e11_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　动物卫生监督机构应当加强对动物疫病强制免疫和消毒灭原工作的宣传和监督检查。 -/
def norm_628777519e11_18 : Norm := ⟨"动物卫生监督机构", "加强对动物疫病强制免疫和消毒灭原工作的宣传和监督检查", .require⟩
theorem cases_628777519e11_18 : Cases norm_628777519e11_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市兽医主管部门应当根据国家和省的动物疫病监测计划，制定本市动物疫病监测计划。 -/
def norm_628777519e11_19 : Norm := ⟨"市兽医主管部门", "根据国家和省的动物疫病监测计划，制定本市动物疫病监测计划", .require⟩
theorem cases_628777519e11_19 : Cases norm_628777519e11_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　饲养动物的单位和个人应当使用符合国家标准的兽药和饲料药物添加剂，遵守国家禁用药物和休药期规定。 -/
def norm_628777519e11_21 : Norm := ⟨"饲养动物的单位和个人", "使用符合国家标准的兽药和饲料药物添加剂，遵守国家禁用药物和休药期规定", .require⟩
theorem cases_628777519e11_21 : Cases norm_628777519e11_21 .aligned .opposed := obligation _ _

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
-/
/- 原文节选　第四条　市交通运输行政主管部门应当根据经济社会发展需要和机动车驾驶员培训市场发展状况，按照统筹规划、合理布局的原则，编制机动车驾驶员培训行业发展规划。 -/
def norm_9b9ed1827e16_4 : Norm := ⟨"市交通运输行政主管部门", "根据经济社会发展需要和机动车驾驶员培训市场发展状况，按照统筹规划、合理布局的原则，编制机动车驾驶员培训行业发展规划", .require⟩
theorem cases_9b9ed1827e16_4 : Cases norm_9b9ed1827e16_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　机动车驾驶员培训行业协会应当按照其章程规定，规范行业行为，加强行业自律，做好行业服务。 -/
def norm_9b9ed1827e16_6 : Norm := ⟨"机动车驾驶员培训行业协会", "按照其章程规定，规范行业行为，加强行业自律，做好行业服务", .require⟩
theorem cases_9b9ed1827e16_6 : Cases norm_9b9ed1827e16_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　道路运输管理机构应当对申请人提交的申请材料进行审查，对教学场地、教学车辆以及各类设施、设备进行查验。 -/
def norm_9b9ed1827e16_10 : Norm := ⟨"道路运输管理机构", "对申请人提交的申请材料进行审查，对教学场地、教学车辆以及各类设施、设备进行查验", .require⟩
theorem cases_9b9ed1827e16_10 : Cases norm_9b9ed1827e16_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　道路运输管理机构应当建立信息发布制度，及时向社会公布机动车驾驶员培训、从业资格培训以及教练场经营等经营者的设立、变更、注销及其经营项目、经营范围、经营场所等信息。 -/
def norm_9b9ed1827e16_17 : Norm := ⟨"道路运输管理机构", "建立信息发布制度，及时向社会公布机动车驾驶员培训、从业资格培训以及教练场经营等经营者的设立、变更、注销及其经营项目、经营范围、经营场所等信息", .require⟩
theorem cases_9b9ed1827e16_17 : Cases norm_9b9ed1827e16_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　培训经营者应当按照经批准的经营项目、范围从事经营活动。 -/
def norm_9b9ed1827e16_18 : Norm := ⟨"培训经营者", "按照经批准的经营项目、范围从事经营活动", .require⟩
theorem cases_9b9ed1827e16_18 : Cases norm_9b9ed1827e16_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　培训经营者应当与参加培训的学员签订书面培训协议，明确双方的权利义务。 -/
def norm_9b9ed1827e16_19 : Norm := ⟨"培训经营者", "与参加培训的学员签订书面培训协议，明确双方的权利义务", .require⟩
theorem cases_9b9ed1827e16_19 : Cases norm_9b9ed1827e16_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　培训经营者应当按照国家教学大纲规定的教学项目、教学内容、教学目标和学时安排实施培训，按照规定填写教学日志和培训记录。 -/
def norm_9b9ed1827e16_20 : Norm := ⟨"培训经营者", "按照国家教学大纲规定的教学项目、教学内容、教学目标和学时安排实施培训，按照规定填写教学日志和培训记录", .require⟩
theorem cases_9b9ed1827e16_20 : Cases norm_9b9ed1827e16_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　培训经营者应当按照规定将培训记录报送道路运输管理机构。 -/
def norm_9b9ed1827e16_23 : Norm := ⟨"培训经营者", "按照规定将培训记录报送道路运输管理机构", .require⟩
theorem cases_9b9ed1827e16_23 : Cases norm_9b9ed1827e16_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　培训经营者应当建立预收费培训、计时培训计时收费或者先培训后付费的收费方式，供培训学员自主选择。 -/
def norm_9b9ed1827e16_25 : Norm := ⟨"培训经营者", "建立预收费培训、计时培训计时收费或者先培训后付费的收费方式，供培训学员自主选择", .require⟩
theorem cases_9b9ed1827e16_25 : Cases norm_9b9ed1827e16_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　培训经营者应当建立学员档案，并自学员结业之日起保存不少于四年。 -/
def norm_9b9ed1827e16_26 : Norm := ⟨"培训经营者", "建立学员档案，并自学员结业之日起保存不少于四年", .require⟩
theorem cases_9b9ed1827e16_26 : Cases norm_9b9ed1827e16_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　培训经营者应当聘用符合规定条件的人员从事培训教学工作，并将聘用或者解聘教练员的名单报道路运输管理机构备案。 -/
def norm_9b9ed1827e16_27 : Norm := ⟨"培训经营者", "聘用符合规定条件的人员从事培训教学工作，并将聘用或者解聘教练员的名单报道路运输管理机构备案", .require⟩
theorem cases_9b9ed1827e16_27 : Cases norm_9b9ed1827e16_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　培训经营者应当对教学车辆进行定期维护保养，按照规定参加车辆综合性能检测、安全技术检验和排气检测，保持车辆达到二级以上技术等级标准，满足教学和安全行车的要求，并按照国家有关规定及时更新。 -/
def norm_9b9ed1827e16_30 : Norm := ⟨"培训经营者", "对教学车辆进行定期维护保养，按照规定参加车辆综合性能检测、安全技术检验和排气检测，保持车辆达到二级以上技术等级标准，满足教学和安全行车的要求，并按照国家有关规定及时更新", .require⟩
theorem cases_9b9ed1827e16_30 : Cases norm_9b9ed1827e16_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　道路运输管理机构和交通稽查机构应当加强对机动车驾驶员培训经营、从业资格培训经营以及教练场经营活动的监督检查，按照规定的职责及时纠正、查处违法行为。 -/
def norm_9b9ed1827e16_34 : Norm := ⟨"道路运输管理机构和交通稽查机构", "加强对机动车驾驶员培训经营、从业资格培训经营以及教练场经营活动的监督检查，按照规定的职责及时纠正、查处违法行为", .require⟩
theorem cases_9b9ed1827e16_34 : Cases norm_9b9ed1827e16_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　道路运输管理机构和公安机关交通管理部门应当加强工作衔接，建立机动车驾驶员培训、考试的信息共享制度。 -/
def norm_9b9ed1827e16_37 : Norm := ⟨"道路运输管理机构和公安机关交通管理部门", "加强工作衔接，建立机动车驾驶员培训、考试的信息共享制度", .require⟩
theorem cases_9b9ed1827e16_37 : Cases norm_9b9ed1827e16_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　道路运输管理机构应当建立经营者质量信誉考核制度，定期向社会公布考核结果。 -/
def norm_9b9ed1827e16_38 : Norm := ⟨"道路运输管理机构", "建立经营者质量信誉考核制度，定期向社会公布考核结果", .require⟩
theorem cases_9b9ed1827e16_38 : Cases norm_9b9ed1827e16_38 .aligned .opposed := obligation _ _

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
-/
/- 原文节选　第四条　各级人民政府应当加强对档案事业的领导,把档案事业的建设列入本地区国民经济和社会发展计划,保证档案机构、人员编制和发展档案事业所需经费的落实。 -/
def norm_51c366a4ef51_4 : Norm := ⟨"各级人民政府", "加强对档案事业的领导,把档案事业的建设列入本地区国民经济和社会发展计划,保证档案机构、人员编制和发展档案事业所需经费的落实", .require⟩
theorem cases_51c366a4ef51_4 : Cases norm_51c366a4ef51_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各单位应当加强对档案的管理,明确档案管理机构,配备档案管理人员,为档案的管理提供必需的条件。 -/
def norm_51c366a4ef51_5 : Norm := ⟨"各单位", "加强对档案的管理,明确档案管理机构,配备档案管理人员,为档案的管理提供必需的条件", .require⟩
theorem cases_51c366a4ef51_5 : Cases norm_51c366a4ef51_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各单位应当选配忠于职守、遵守纪律、具备专业知识的人员从事档案工作并保持相对稳定。 -/
def norm_51c366a4ef51_11 : Norm := ⟨"各单位", "选配忠于职守、遵守纪律、具备专业知识的人员从事档案工作并保持相对稳定", .require⟩
theorem cases_51c366a4ef51_11 : Cases norm_51c366a4ef51_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　单位应当根据有关规定,制定文件材料的归档制度。 -/
def norm_51c366a4ef51_12 : Norm := ⟨"单位", "根据有关规定,制定文件材料的归档制度", .require⟩
theorem cases_51c366a4ef51_12 : Cases norm_51c366a4ef51_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各单位应当按规定向综合档案馆报送大事记,移交其编印的各种政策法规汇编、文集、志书、年鉴、报刊等资料。 -/
def norm_51c366a4ef51_17 : Norm := ⟨"各单位", "按规定向综合档案馆报送大事记,移交其编印的各种政策法规汇编、文集、志书、年鉴、报刊等资料", .require⟩
theorem cases_51c366a4ef51_17 : Cases norm_51c366a4ef51_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　档案馆和各单位档案机构应当为档案的利用创造条件,简化手续,提供方便。 -/
def norm_51c366a4ef51_33 : Norm := ⟨"档案馆和各单位档案机构", "为档案的利用创造条件,简化手续,提供方便", .require⟩
theorem cases_51c366a4ef51_33 : Cases norm_51c366a4ef51_33 .aligned .opposed := obligation _ _

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
-/
/- 原文节选　第十条　市建设主管部门应当会同市发展和改革部门，根据国家和省有关规定，结合本市实际，适时发布民用建筑节能推广使用的技术、工艺、材料和设备目录。 -/
def norm_f571ba7bf12b_10 : Norm := ⟨"市建设主管部门", "会同市发展和改革部门，根据国家和省有关规定，结合本市实际，适时发布民用建筑节能推广使用的技术、工艺、材料和设备目录", .require⟩
theorem cases_f571ba7bf12b_10 : Cases norm_f571ba7bf12b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市建设主管部门应当结合本市实际，制定民用建筑节能的技术规定，编制相关图集，并组织实施。 -/
def norm_f571ba7bf12b_11 : Norm := ⟨"市建设主管部门", "结合本市实际，制定民用建筑节能的技术规定，编制相关图集，并组织实施", .require⟩
theorem cases_f571ba7bf12b_11 : Cases norm_f571ba7bf12b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市发展和改革部门应当会同市建设主管部门确定本市公共建筑重点用能单位及其年度用能限额。 -/
def norm_f571ba7bf12b_26 : Norm := ⟨"市发展和改革部门", "会同市建设主管部门确定本市公共建筑重点用能单位及其年度用能限额", .require⟩
theorem cases_f571ba7bf12b_26 : Cases norm_f571ba7bf12b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供热单位应当对热源、热网、换热站及建筑物（热力入口）供热量进行计量和统计，并将数据如实报告城市供热管理机构。 -/
def norm_f571ba7bf12b_30 : Norm := ⟨"供热单位", "对热源、热网、换热站及建筑物（热力入口）供热量进行计量和统计，并将数据如实报告城市供热管理机构", .require⟩
theorem cases_f571ba7bf12b_30 : Cases norm_f571ba7bf12b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　建设主管部门应当加强对民用建筑工程用能评估、设计、施工、监理、竣工验收、能效测评及商品房销售等环节节能标准执行情况的监督。 -/
def norm_f571ba7bf12b_37 : Norm := ⟨"建设主管部门", "加强对民用建筑工程用能评估、设计、施工、监理、竣工验收、能效测评及商品房销售等环节节能标准执行情况的监督", .require⟩
theorem cases_f571ba7bf12b_37 : Cases norm_f571ba7bf12b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设主管部门应当逐步建立民用建筑能耗监测系统，对民用建筑的用能情况进行调查统计和评价分析，并定期公布，接受社会监督。 -/
def norm_f571ba7bf12b_39 : Norm := ⟨"建设主管部门", "逐步建立民用建筑能耗监测系统，对民用建筑的用能情况进行调查统计和评价分析，并定期公布，接受社会监督", .require⟩
theorem cases_f571ba7bf12b_39 : Cases norm_f571ba7bf12b_39 .aligned .opposed := obligation _ _

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
-/
/- 原文节选　第七条　各级人民政府以及有关部门应当向社会宣传普及气象灾害防御知识，提高公众的防灾减灾意识和能力。 -/
def norm_b8060134f688_7 : Norm := ⟨"各级人民政府以及有关部门", "向社会宣传普及气象灾害防御知识，提高公众的防灾减灾意识和能力", .require⟩
theorem cases_b8060134f688_7 : Cases norm_b8060134f688_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　气象主管机构应当组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。 -/
def norm_b8060134f688_11 : Norm := ⟨"气象主管机构", "组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证", .require⟩
theorem cases_b8060134f688_11 : Cases norm_b8060134f688_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城镇排水主管部门应当会同气象主管机构、水文机构定期修编城市暴雨强度公式，建设城市内涝气象监测预警系统，增强城市气候适应性和气象灾害防控能力。 -/
def norm_b8060134f688_14 : Norm := ⟨"城镇排水主管部门", "会同气象主管机构、水文机构定期修编城市暴雨强度公式，建设城市内涝气象监测预警系统，增强城市气候适应性和气象灾害防控能力", .require⟩
theorem cases_b8060134f688_14 : Cases norm_b8060134f688_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　气象主管机构应当会同有关部门，在气象灾害易发区域、人口密集区、农牧渔业主产区、产业聚集区、重要海岛和机场、港口（码头）、高速公路、航道、河道、水库等气象灾害监测的重点区域，统一规划设置气象灾害监测设施，根据需要建设移动气象灾害监测设施。 -/
def norm_b8060134f688_21 : Norm := ⟨"气象主管机构", "会同有关部门，在气象灾害易发区域、人口密集区、农牧渔业主产区、产业聚集区、重要海岛和机场、港口（码头）、高速公路、航道、河道、水库等气象灾害监测的重点区域，统一规划设置气象灾害监测设施，根据需要建设移动气象灾害监测设施", .require⟩
theorem cases_b8060134f688_21 : Cases norm_b8060134f688_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　气象主管机构应当会同有关部门建立气象灾害监测信息共享平台，按照职责组织所属的气象台站以及与灾害性天气监测、预报有关的单位，及时、准确、无偿地向气象灾害监测信息共享平台提供与气象灾害有关的监测信息。 -/
def norm_b8060134f688_22 : Norm := ⟨"气象主管机构", "会同有关部门建立气象灾害监测信息共享平台，按照职责组织所属的气象台站以及与灾害性天气监测、预报有关的单位，及时、准确、无偿地向气象灾害监测信息共享平台提供与气象灾害有关的监测信息", .require⟩
theorem cases_b8060134f688_22 : Cases norm_b8060134f688_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　有关部门应当根据气象灾害预警信息或者应急响应决定，按照各自职责和应急预案确定的分工，做好气象灾害应急处置工作。 -/
def norm_b8060134f688_31 : Norm := ⟨"有关部门", "根据气象灾害预警信息或者应急响应决定，按照各自职责和应急预案确定的分工，做好气象灾害应急处置工作", .require⟩
theorem cases_b8060134f688_31 : Cases norm_b8060134f688_31 .aligned .opposed := obligation _ _

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
-/
/- 原文节选　第十条　河道主管机关应当会同有关部门根据河道整治规划，制定河道整治年度计划，报本级人民政府批准后组织实施。 -/
def norm_a4849ce809c9_10 : Norm := ⟨"河道主管机关", "会同有关部门根据河道整治规划，制定河道整治年度计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_a4849ce809c9_10 : Cases norm_a4849ce809c9_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　河道主管机关应当按照河道管理权限清理河道管理范围内的漂浮物和垃圾等。 -/
def norm_a4849ce809c9_32 : Norm := ⟨"河道主管机关", "按照河道管理权限清理河道管理范围内的漂浮物和垃圾等", .require⟩
theorem cases_a4849ce809c9_32 : Cases norm_a4849ce809c9_32 .aligned .opposed := obligation _ _

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
-/
/- 原文节选　第五条　市人民政府应当统筹浮山和太平山公园的保护管理工作，协调解决保护管理工作中的重大问题。 -/
def norm_a10912f5ae98_5 : Norm := ⟨"市人民政府", "统筹浮山和太平山公园的保护管理工作，协调解决保护管理工作中的重大问题", .require⟩
theorem cases_a10912f5ae98_5 : Cases norm_a10912f5ae98_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市园林和林业主管部门应当组织编制浮山森林公园总体规划和太平山中央公园总体规划（以下简称浮山和太平山公园总体规划），确定浮山和太平山公园总体布局、功能分区、各类设施的布局与规模用途、保护管理措施等内容，经市人民政府批准后，报市人民代表大会常务委员会备案，并向社会公布。 -/
def norm_a10912f5ae98_9 : Norm := ⟨"市园林和林业主管部门", "组织编制浮山森林公园总体规划和太平山中央公园总体规划（以下简称浮山和太平山公园总体规划），确定浮山和太平山公园总体布局、功能分区、各类设施的布局与规模用途、保护管理措施等内容，经市人民政府批准后，报市人民代表大会常务委员会备案，并向社会公布", .require⟩
theorem cases_a10912f5ae98_9 : Cases norm_a10912f5ae98_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　浮山和太平山公园管理机构应当采取植树造林、景观营造、草坪轮换养护等措施，提高浮山和太平山公园生态价值。 -/
def norm_a10912f5ae98_20 : Norm := ⟨"浮山和太平山公园管理机构", "采取植树造林、景观营造、草坪轮换养护等措施，提高浮山和太平山公园生态价值", .require⟩
theorem cases_a10912f5ae98_20 : Cases norm_a10912f5ae98_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　浮山和太平山公园管理机构应当按照绿化养护技术标准进行绿化养护管理，建立健全绿化养护档案。 -/
def norm_a10912f5ae98_21 : Norm := ⟨"浮山和太平山公园管理机构", "按照绿化养护技术标准进行绿化养护管理，建立健全绿化养护档案", .require⟩
theorem cases_a10912f5ae98_21 : Cases norm_a10912f5ae98_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　园林和林业主管部门应当按照规定对浮山和太平山公园内的古树名木实施分级保护，并对古树后续资源采取相应的保护措施。 -/
def norm_a10912f5ae98_22 : Norm := ⟨"园林和林业主管部门", "按照规定对浮山和太平山公园内的古树名木实施分级保护，并对古树后续资源采取相应的保护措施", .require⟩
theorem cases_a10912f5ae98_22 : Cases norm_a10912f5ae98_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市园林和林业主管部门应当组织开展浮山和太平山公园病虫害防治工作，发布病虫害预报，并提出防治方案。 -/
def norm_a10912f5ae98_24 : Norm := ⟨"市园林和林业主管部门", "组织开展浮山和太平山公园病虫害防治工作，发布病虫害预报，并提出防治方案", .require⟩
theorem cases_a10912f5ae98_24 : Cases norm_a10912f5ae98_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　浮山和太平山公园管理机构应当依据浮山和太平山公园总体规划并结合公园实际情况，完善休憩、科普、健身、标志标识、环境卫生、自动售卖等配套设施，按照规定配备无障碍设施和医疗急救设备，提升浮山和太平山公园服务功能。 -/
def norm_a10912f5ae98_29 : Norm := ⟨"浮山和太平山公园管理机构", "依据浮山和太平山公园总体规划并结合公园实际情况，完善休憩、科普、健身、标志标识、环境卫生、自动售卖等配套设施，按照规定配备无障碍设施和医疗急救设备，提升浮山和太平山公园服务功能", .require⟩
theorem cases_a10912f5ae98_29 : Cases norm_a10912f5ae98_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　浮山和太平山公园管理机构应当建立健全公园服务与管理制度，做好园区日常维护，保持园容园貌整洁，保障设施设备完好。 -/
def norm_a10912f5ae98_33 : Norm := ⟨"浮山和太平山公园管理机构", "建立健全公园服务与管理制度，做好园区日常维护，保持园容园貌整洁，保障设施设备完好", .require⟩
theorem cases_a10912f5ae98_33 : Cases norm_a10912f5ae98_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　浮山和太平山公园管理机构应当建立健全安全生产责任制，加强隐患排查治理，制定突发事件应急预案，定期开展演练，做好应急处置。 -/
def norm_a10912f5ae98_34 : Norm := ⟨"浮山和太平山公园管理机构", "建立健全安全生产责任制，加强隐患排查治理，制定突发事件应急预案，定期开展演练，做好应急处置", .require⟩
theorem cases_a10912f5ae98_34 : Cases norm_a10912f5ae98_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市自然资源和规划主管部门应当会同市园林和林业主管部门自本条例施行之日起六个月内，按照本条例规定的程序完成太平山绿线的划定、报批工作。 -/
def norm_a10912f5ae98_47 : Norm := ⟨"市自然资源和规划主管部门", "会同市园林和林业主管部门自本条例施行之日起六个月内，按照本条例规定的程序完成太平山绿线的划定、报批工作", .require⟩
theorem cases_a10912f5ae98_47 : Cases norm_a10912f5ae98_47 .aligned .opposed := obligation _ _

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
-/
/- 原文节选　第十条　市自然资源和规划主管部门应当根据海岸带资源环境状况和承载能力、开发利用适宜性评价结果，组织编制海岸带综合保护与利用专项规划，经市城乡规划委员会审议后，报市人民政府批准并报市人民代表大会常务委员会备案。 -/
def norm_c4af96de9cfd_10 : Norm := ⟨"市自然资源和规划主管部门", "根据海岸带资源环境状况和承载能力、开发利用适宜性评价结果，组织编制海岸带综合保护与利用专项规划，经市城乡规划委员会审议后，报市人民政府批准并报市人民代表大会常务委员会备案", .require⟩
theorem cases_c4af96de9cfd_10 : Cases norm_c4af96de9cfd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立完善军地联合协调机制和平战结合的规划管理机制。 -/
def norm_c4af96de9cfd_18 : Norm := ⟨"市人民政府", "建立完善军地联合协调机制和平战结合的规划管理机制", .require⟩
theorem cases_c4af96de9cfd_18 : Cases norm_c4af96de9cfd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　自然资源和规划主管部门应当按照国家、省海岸带相关规划和保护要求，科学合理划定海岸线的建筑退线距离。 -/
def norm_c4af96de9cfd_26 : Norm := ⟨"自然资源和规划主管部门", "按照国家、省海岸带相关规划和保护要求，科学合理划定海岸线的建筑退线距离", .require⟩
theorem cases_c4af96de9cfd_26 : Cases norm_c4af96de9cfd_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　自然资源和规划主管部门应当划定海岸带范围内河道蓝线两侧的建筑退线距离。 -/
def norm_c4af96de9cfd_27 : Norm := ⟨"自然资源和规划主管部门", "划定海岸带范围内河道蓝线两侧的建筑退线距离", .require⟩
theorem cases_c4af96de9cfd_27 : Cases norm_c4af96de9cfd_27 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　行使海岸带管理职权的部门应当依法公开海岸带资源、保护、利用和管理等信息，并按照规定将有关单位和个人的违法信息记入公共信用信息平台。 -/
def norm_c4af96de9cfd_50 : Norm := ⟨"行使海岸带管理职权的部门", "依法公开海岸带资源、保护、利用和管理等信息，并按照规定将有关单位和个人的违法信息记入公共信用信息平台", .require⟩
theorem cases_c4af96de9cfd_50 : Cases norm_c4af96de9cfd_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民代表大会常务委员会应当通过听取专项工作报告或者执法检查等方式，对市人民政府海岸带保护工作情况开展监督。 -/
def norm_c4af96de9cfd_52 : Norm := ⟨"市人民代表大会常务委员会", "通过听取专项工作报告或者执法检查等方式，对市人民政府海岸带保护工作情况开展监督", .require⟩
theorem cases_c4af96de9cfd_52 : Cases norm_c4af96de9cfd_52 .aligned .opposed := obligation _ _

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
-/
/- 原文节选　第四条　市和区（市）人民政府应当把海洋渔业生产纳入国民经济和社会发展计划,加强海域的统一规划和环境保护,鼓励海洋渔业科学技术研究与推广,保护及合理利用海洋渔业资源,促进海洋渔业的可持续发展。 -/
def norm_0072a0012f50_4 : Norm := ⟨"市和区（市）人民政府", "把海洋渔业生产纳入国民经济和社会发展计划,加强海域的统一规划和环境保护,鼓励海洋渔业科学技术研究与推广,保护及合理利用海洋渔业资源,促进海洋渔业的可持续发展", .require⟩
theorem cases_0072a0012f50_4 : Cases norm_0072a0012f50_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和区（市）渔业行政主管部门应当会同规划、土地、水务、生态环境等部门编制海域、滩涂的养殖规划,并按照规定程序报请批准后实施。 -/
def norm_0072a0012f50_5 : Norm := ⟨"市和区（市）渔业行政主管部门", "会同规划、土地、水务、生态环境等部门编制海域、滩涂的养殖规划,并按照规定程序报请批准后实施", .require⟩
theorem cases_0072a0012f50_5 : Cases norm_0072a0012f50_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和区（市）人民政府应当加快渔业结构调整,发展高科技渔业、休闲渔业,鼓励、扶持远洋捕捞业的发展,引导从事近海捕捞作业的渔民转产转业。 -/
def norm_0072a0012f50_23 : Norm := ⟨"市和区（市）人民政府", "加快渔业结构调整,发展高科技渔业、休闲渔业,鼓励、扶持远洋捕捞业的发展,引导从事近海捕捞作业的渔民转产转业", .require⟩
theorem cases_0072a0012f50_23 : Cases norm_0072a0012f50_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　渔业行政主管部门及其工作人员不得参与和从事渔业生产经营活动。 -/
def norm_0072a0012f50_46 : Norm := ⟨"渔业行政主管部门及其工作人员", "参与和从事渔业生产经营活动", .forbid⟩
theorem cases_0072a0012f50_46 : Cases norm_0072a0012f50_46 .opposed .aligned := prohibition _ _

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
-/
/- 原文节选　第八条　市渔业行政主管部门应当会同有关部门编制全市海洋牧场规划并负责组织实施。 -/
def norm_639bd327ba7c_8 : Norm := ⟨"市渔业行政主管部门", "会同有关部门编制全市海洋牧场规划并负责组织实施", .require⟩
theorem cases_639bd327ba7c_8 : Cases norm_639bd327ba7c_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市渔业行政主管部门应当加强对海洋牧场渔业资源增殖养护、生态环境改善修复等的效果评估，优化海洋牧场发展结构和布局。 -/
def norm_639bd327ba7c_30 : Norm := ⟨"市渔业行政主管部门", "加强对海洋牧场渔业资源增殖养护、生态环境改善修复等的效果评估，优化海洋牧场发展结构和布局", .require⟩
theorem cases_639bd327ba7c_30 : Cases norm_639bd327ba7c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　相关区（市）人民政府应当落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查。 -/
def norm_639bd327ba7c_33 : Norm := ⟨"相关区（市）人民政府", "落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查", .require⟩
theorem cases_639bd327ba7c_33 : Cases norm_639bd327ba7c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　渔业行政主管部门应当建立海洋牧场信息库，实行海洋牧场管理信息公开制度。 -/
def norm_639bd327ba7c_34 : Norm := ⟨"渔业行政主管部门", "建立海洋牧场信息库，实行海洋牧场管理信息公开制度", .require⟩
theorem cases_639bd327ba7c_34 : Cases norm_639bd327ba7c_34 .aligned .opposed := obligation _ _

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
-/
/- 原文节选　第五条　市和沿海区（市）人民政府应当加强对海洋环境保护工作的领导，将海洋环境保护纳入环境保护责任目标，实行责任考核与追究制度。 -/
def norm_aaa49c3aa5b6_5 : Norm := ⟨"市和沿海区（市）人民政府", "加强对海洋环境保护工作的领导，将海洋环境保护纳入环境保护责任目标，实行责任考核与追究制度", .require⟩
theorem cases_aaa49c3aa5b6_5 : Cases norm_aaa49c3aa5b6_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和沿海区（市）人民政府及其有关部门应当加强海洋环境保护法律、法规的宣传教育，依法及时公开有关海洋管理信息，支持单位和个人参与海洋环境保护的监督工作。 -/
def norm_aaa49c3aa5b6_6 : Norm := ⟨"市和沿海区（市）人民政府及其有关部门", "加强海洋环境保护法律、法规的宣传教育，依法及时公开有关海洋管理信息，支持单位和个人参与海洋环境保护的监督工作", .require⟩
theorem cases_aaa49c3aa5b6_6 : Cases norm_aaa49c3aa5b6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当加强与相邻沿海市人民政府的协商，做好跨行政区域的海洋环境保护工作。 -/
def norm_aaa49c3aa5b6_7 : Norm := ⟨"市人民政府", "加强与相邻沿海市人民政府的协商，做好跨行政区域的海洋环境保护工作", .require⟩
theorem cases_aaa49c3aa5b6_7 : Cases norm_aaa49c3aa5b6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和沿海区（市）人民政府应当建立海陆联动、部门协作的海洋环境保护协调机制，定期组织海洋与渔业、生态环境、海事等部门研究海洋环境保护监督管理工作，及时协调解决海洋环境保护工作中的重大问题。 -/
def norm_aaa49c3aa5b6_8 : Norm := ⟨"市和沿海区（市）人民政府", "建立海陆联动、部门协作的海洋环境保护协调机制，定期组织海洋与渔业、生态环境、海事等部门研究海洋环境保护监督管理工作，及时协调解决海洋环境保护工作中的重大问题", .require⟩
theorem cases_aaa49c3aa5b6_8 : Cases norm_aaa49c3aa5b6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　跨区（市）入海河流的相关区（市）人民政府应当采取措施，确保跨区（市）入海河流水质达标。 -/
def norm_aaa49c3aa5b6_10 : Norm := ⟨"跨区（市）入海河流的相关区（市）人民政府", "采取措施，确保跨区（市）入海河流水质达标", .require⟩
theorem cases_aaa49c3aa5b6_10 : Cases norm_aaa49c3aa5b6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　环境卫生主管部门应当加强对城市规划区内岸边海域的环境卫生管理工作，建立临海单位环境卫生责任区制度。 -/
def norm_aaa49c3aa5b6_13 : Norm := ⟨"环境卫生主管部门", "加强对城市规划区内岸边海域的环境卫生管理工作，建立临海单位环境卫生责任区制度", .require⟩
theorem cases_aaa49c3aa5b6_13 : Cases norm_aaa49c3aa5b6_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　沿海地方各级人民政府应当结合当地自然环境的特点，建设海岸防护设施、沿海防护林、沿海城镇园林和绿地，对海岸侵蚀和海水入侵地区进行综合治理。 -/
def norm_aaa49c3aa5b6_23 : Norm := ⟨"沿海地方各级人民政府", "结合当地自然环境的特点，建设海岸防护设施、沿海防护林、沿海城镇园林和绿地，对海岸侵蚀和海水入侵地区进行综合治理", .require⟩
theorem cases_aaa49c3aa5b6_23 : Cases norm_aaa49c3aa5b6_23 .aligned .opposed := obligation _ _

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
-/
/- 原文节选　第九条　市人民政府应当构建陆海统筹、全域联动、资源融通的海洋经济总体布局，优化和拓展海洋经济发展空间，推动形成体系完整、特色鲜明、集约高效的产业格局。 -/
def norm_911482436ee2_9 : Norm := ⟨"市人民政府", "构建陆海统筹、全域联动、资源融通的海洋经济总体布局，优化和拓展海洋经济发展空间，推动形成体系完整、特色鲜明、集约高效的产业格局", .require⟩
theorem cases_911482436ee2_9 : Cases norm_911482436ee2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市海洋发展部门应当会同有关部门组织编制海洋经济发展规划，报市人民政府批准后向社会公布。 -/
def norm_911482436ee2_10 : Norm := ⟨"市海洋发展部门", "会同有关部门组织编制海洋经济发展规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_911482436ee2_10 : Cases norm_911482436ee2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　科技行政部门应当推进实施蓝色药库开发计划，支持海洋创新药物研发，推动海洋药物关键技术攻关，提升自主创新能力。 -/
def norm_911482436ee2_13 : Norm := ⟨"科技行政部门", "推进实施蓝色药库开发计划，支持海洋创新药物研发，推动海洋药物关键技术攻关，提升自主创新能力", .require⟩
theorem cases_911482436ee2_13 : Cases norm_911482436ee2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　海洋发展部门应当推动海洋渔业向信息化、智能化、现代化转型升级，优化提升近海养殖，全产业链布局深远海养殖，发展现代设施渔业和远洋渔业，提升海洋食物安全稳定供给能力，培育知名渔业品牌。 -/
def norm_911482436ee2_16 : Norm := ⟨"海洋发展部门", "推动海洋渔业向信息化、智能化、现代化转型升级，优化提升近海养殖，全产业链布局深远海养殖，发展现代设施渔业和远洋渔业，提升海洋食物安全稳定供给能力，培育知名渔业品牌", .require⟩
theorem cases_911482436ee2_16 : Cases norm_911482436ee2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　工业和信息化部门应当完善化工产业布局，推动化工园区建设，引导海洋化工企业集聚发展，支持海洋化工涂料、海洋化工新材料等产业发展。 -/
def norm_911482436ee2_17 : Norm := ⟨"工业和信息化部门", "完善化工产业布局，推动化工园区建设，引导海洋化工企业集聚发展，支持海洋化工涂料、海洋化工新材料等产业发展", .require⟩
theorem cases_911482436ee2_17 : Cases norm_911482436ee2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当推进国际航运中心建设，支持有条件的区（市）培育现代航运服务机构，建设现代航运服务集聚区，发展航运总部经济。 -/
def norm_911482436ee2_18 : Norm := ⟨"市人民政府", "推进国际航运中心建设，支持有条件的区（市）培育现代航运服务机构，建设现代航运服务集聚区，发展航运总部经济", .require⟩
theorem cases_911482436ee2_18 : Cases norm_911482436ee2_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化和旅游部门应当推动海洋文化产业发展，深入发掘海上丝绸之路、琅琊文化、海防文化、水下文化遗产等海洋文化资源，推进海洋特色科技馆、博物馆、展览馆等文化设施建设。 -/
def norm_911482436ee2_19 : Norm := ⟨"文化和旅游部门", "推动海洋文化产业发展，深入发掘海上丝绸之路、琅琊文化、海防文化、水下文化遗产等海洋文化资源，推进海洋特色科技馆、博物馆、展览馆等文化设施建设", .require⟩
theorem cases_911482436ee2_19 : Cases norm_911482436ee2_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当推进海洋领域增汇减排，建立海洋碳汇监测核算体系，探索推进海洋碳汇价值转化。 -/
def norm_911482436ee2_35 : Norm := ⟨"市人民政府", "推进海洋领域增汇减排，建立海洋碳汇监测核算体系，探索推进海洋碳汇价值转化", .require⟩
theorem cases_911482436ee2_35 : Cases norm_911482436ee2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当建立海洋经济融入国家区域重大战略机制，服务和融入黄河流域生态保护和高质量发展战略，推动建立区域合作平台，推进海洋产业合作、协同创新、资源共享。 -/
def norm_911482436ee2_37 : Norm := ⟨"市人民政府", "建立海洋经济融入国家区域重大战略机制，服务和融入黄河流域生态保护和高质量发展战略，推动建立区域合作平台，推进海洋产业合作、协同创新、资源共享", .require⟩
theorem cases_911482436ee2_37 : Cases norm_911482436ee2_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当探索建立涉海重大项目跨区域利益分享机制，支持项目落户利益关联方在统计指标核算、重大项目评价、生产要素保障等方面互利共赢。 -/
def norm_911482436ee2_39 : Norm := ⟨"市人民政府", "探索建立涉海重大项目跨区域利益分享机制，支持项目落户利益关联方在统计指标核算、重大项目评价、生产要素保障等方面互利共赢", .require⟩
theorem cases_911482436ee2_39 : Cases norm_911482436ee2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市海洋发展部门应当完善海洋经济运行监测评估体系，开展海洋经济统计与核算，定期开展海洋经济运行监测分析，为海洋经济促进工作提供决策支撑。 -/
def norm_911482436ee2_49 : Norm := ⟨"市海洋发展部门", "完善海洋经济运行监测评估体系，开展海洋经济统计与核算，定期开展海洋经济运行监测分析，为海洋经济促进工作提供决策支撑", .require⟩
theorem cases_911482436ee2_49 : Cases norm_911482436ee2_49 .aligned .opposed := obligation _ _

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
-/
/- 原文节选　第六条　市住房和城乡建设主管部门应当会同城市管理、自然资源和规划等部门，组织编制全市燃气设施专项规划，报市人民政府批准后组织实施。 -/
def norm_802428894222_6 : Norm := ⟨"市住房和城乡建设主管部门", "会同城市管理、自然资源和规划等部门，组织编制全市燃气设施专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_802428894222_6 : Cases norm_802428894222_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设主管部门应当根据燃气设施专项规划，统筹考虑管道燃气经营者提出的燃气设施建设项目，编制燃气设施年度建设计划，并征求城市管理部门的意见。 -/
def norm_802428894222_8 : Norm := ⟨"住房和城乡建设主管部门", "根据燃气设施专项规划，统筹考虑管道燃气经营者提出的燃气设施建设项目，编制燃气设施年度建设计划，并征求城市管理部门的意见", .require⟩
theorem cases_802428894222_8 : Cases norm_802428894222_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理部门应当会同有关部门对燃气供求状况实施监测、预测和预警，发现供求状况严重失衡时，及时向本级人民政府报告。 -/
def norm_802428894222_14 : Norm := ⟨"城市管理部门", "会同有关部门对燃气供求状况实施监测、预测和预警，发现供求状况严重失衡时，及时向本级人民政府报告", .require⟩
theorem cases_802428894222_14 : Cases norm_802428894222_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　燃气经营者应当与用户（包括居民用户、非居民用户，下同）签订供用气合同，建立用户档案和台账，指导用户安全使用燃气。 -/
def norm_802428894222_16 : Norm := ⟨"燃气经营者", "与用户（包括居民用户、非居民用户，下同）签订供用气合同，建立用户档案和台账，指导用户安全使用燃气", .require⟩
theorem cases_802428894222_16 : Cases norm_802428894222_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　燃气经营者应当依照价格管理的有关规定，将燃气价格、服务项目、收费标准、服务规范等向燃气用户明示并向社会公开。 -/
def norm_802428894222_17 : Norm := ⟨"燃气经营者", "依照价格管理的有关规定，将燃气价格、服务项目、收费标准、服务规范等向燃气用户明示并向社会公开", .require⟩
theorem cases_802428894222_17 : Cases norm_802428894222_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　燃气经营者应当向燃气用户持续、稳定地供应燃气。 -/
def norm_802428894222_18 : Norm := ⟨"燃气经营者", "向燃气用户持续、稳定地供应燃气", .require⟩
theorem cases_802428894222_18 : Cases norm_802428894222_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　瓶装燃气经营者应当使用符合技术规范要求的气瓶，建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、定期检验。 -/
def norm_802428894222_20 : Norm := ⟨"瓶装燃气经营者", "使用符合技术规范要求的气瓶，建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、定期检验", .require⟩
theorem cases_802428894222_20 : Cases norm_802428894222_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　机动车加气经营者应当按照规定存放槽车或者储气瓶组等储气设施，在规定场地内对车用气瓶加气，并在加气前对气瓶状况和装置进行检查。 -/
def norm_802428894222_21 : Norm := ⟨"机动车加气经营者", "按照规定存放槽车或者储气瓶组等储气设施，在规定场地内对车用气瓶加气，并在加气前对气瓶状况和装置进行检查", .require⟩
theorem cases_802428894222_21 : Cases norm_802428894222_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理部门应当加强对燃气经营者经营、服务活动的监督检查，督促燃气经营者对存在的问题进行限期整改。 -/
def norm_802428894222_23 : Norm := ⟨"城市管理部门", "加强对燃气经营者经营、服务活动的监督检查，督促燃气经营者对存在的问题进行限期整改", .require⟩
theorem cases_802428894222_23 : Cases norm_802428894222_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　燃气经营者应当按照居民用户每年不少于一次、非居民用户每半年不少于一次的频次，免费进行用户燃气设施安全检查，并将检查结果告知用户。 -/
def norm_802428894222_28 : Norm := ⟨"燃气经营者", "按照居民用户每年不少于一次、非居民用户每半年不少于一次的频次，免费进行用户燃气设施安全检查，并将检查结果告知用户", .require⟩
theorem cases_802428894222_28 : Cases norm_802428894222_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和运行维护，及时更换老化、损坏、国家明令淘汰的燃气设施。 -/
def norm_802428894222_32 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和运行维护，及时更换老化、损坏、国家明令淘汰的燃气设施", .require⟩
theorem cases_802428894222_32 : Cases norm_802428894222_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　燃气经营者应当加强安全生产管理，承担安全生产主体责任，建立安全管理制度，按照规定设置安全管理机构或者配备安全管理人员，保证安全生产投入，配备必要的应急装备、器材，定期对职工进行安全教育和培训。 -/
def norm_802428894222_40 : Norm := ⟨"燃气经营者", "加强安全生产管理，承担安全生产主体责任，建立安全管理制度，按照规定设置安全管理机构或者配备安全管理人员，保证安全生产投入，配备必要的应急装备、器材，定期对职工进行安全教育和培训", .require⟩
theorem cases_802428894222_40 : Cases norm_802428894222_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　燃气经营者应当向社会公布抢险抢修电话，实行二十四小时值班制度。 -/
def norm_802428894222_42 : Norm := ⟨"燃气经营者", "向社会公布抢险抢修电话，实行二十四小时值班制度", .require⟩
theorem cases_802428894222_42 : Cases norm_802428894222_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　燃气经营者应当按照规定在作业场所设置燃气泄漏报警装置，并保证处于适用状态。 -/
def norm_802428894222_43 : Norm := ⟨"燃气经营者", "按照规定在作业场所设置燃气泄漏报警装置，并保证处于适用状态", .require⟩
theorem cases_802428894222_43 : Cases norm_802428894222_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市管理部门应当会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度。 -/
def norm_802428894222_46 : Norm := ⟨"城市管理部门", "会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度", .require⟩
theorem cases_802428894222_46 : Cases norm_802428894222_46 .aligned .opposed := obligation _ _

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
-/
/- 原文节选　第四十二条　业主委员会应当自换届小组成立后十日内，将其保管的有关财务凭证、会议纪要等档案资料、印章以及其他属于业主大会所有的文件、财物全部移交换届小组。 -/
def norm_8eaa158c8689_42 : Norm := ⟨"业主委员会", "自换届小组成立后十日内，将其保管的有关财务凭证、会议纪要等档案资料、印章以及其他属于业主大会所有的文件、财物全部移交换届小组", .require⟩
theorem cases_8eaa158c8689_42 : Cases norm_8eaa158c8689_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　住宅物业（含同一物业管理区域内的非住宅物业）的建设单位应当通过招投标的方式，选聘物业服务企业实施前期物业管理。 -/
def norm_8eaa158c8689_44 : Norm := ⟨"住宅物业（含同一物业管理区域内的非住宅物业）的建设单位", "通过招投标的方式，选聘物业服务企业实施前期物业管理", .require⟩
theorem cases_8eaa158c8689_44 : Cases norm_8eaa158c8689_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　建设单位应当与其选聘的物业服务企业签订书面前期物业服务合同。 -/
def norm_8eaa158c8689_45 : Norm := ⟨"建设单位", "与其选聘的物业服务企业签订书面前期物业服务合同", .require⟩
theorem cases_8eaa158c8689_45 : Cases norm_8eaa158c8689_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　建设单位应当在销售物业之前，制定临时管理规约。 -/
def norm_8eaa158c8689_46 : Norm := ⟨"建设单位", "在销售物业之前，制定临时管理规约", .require⟩
theorem cases_8eaa158c8689_46 : Cases norm_8eaa158c8689_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　建设单位应当在办理商品房预售许可或者商品房现售备案前，将前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料报区（市）物业主管部门备案，并在商品房销售时将上述资料作为买卖合同约定内容。 -/
def norm_8eaa158c8689_47 : Norm := ⟨"建设单位", "在办理商品房预售许可或者商品房现售备案前，将前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料报区（市）物业主管部门备案，并在商品房销售时将上述资料作为买卖合同约定内容", .require⟩
theorem cases_8eaa158c8689_47 : Cases norm_8eaa158c8689_47 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　业主应当按照物业服务合同约定的付费方式和标准，按时足额支付物业费。 -/
def norm_8eaa158c8689_62 : Norm := ⟨"业主", "按照物业服务合同约定的付费方式和标准，按时足额支付物业费", .require⟩
theorem cases_8eaa158c8689_62 : Cases norm_8eaa158c8689_62 .aligned .opposed := obligation _ _

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
-/
/- 原文节选　第六条　市人民政府应当组织畜牧兽医、环境保护等有关部门，按照合理布局、保护环境、方便流通、相对集中的原则，制定畜禽屠宰厂设置规划。 -/
def norm_9e90c60df0fb_6 : Norm := ⟨"市人民政府", "组织畜牧兽医、环境保护等有关部门，按照合理布局、保护环境、方便流通、相对集中的原则，制定畜禽屠宰厂设置规划", .require⟩
theorem cases_9e90c60df0fb_6 : Cases norm_9e90c60df0fb_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得采购、加工、储存、运输、销售无畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）的畜禽产品。 -/
def norm_9e90c60df0fb_20 : Norm := ⟨"任何单位和个人", "采购、加工、储存、运输、销售无畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）的畜禽产品", .forbid⟩
theorem cases_9e90c60df0fb_20 : Cases norm_9e90c60df0fb_20 .opposed .aligned := prohibition _ _

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
-/
/- 原文节选　第九条　科技行政部门应当会同种业主管部门设立种业科研项目，重点扶持本地优势特色品种选育，对育种周期长以及具有重大经济或者社会价值的项目予以长期稳定支持。 -/
def norm_1136f1144e33_9 : Norm := ⟨"科技行政部门", "会同种业主管部门设立种业科研项目，重点扶持本地优势特色品种选育，对育种周期长以及具有重大经济或者社会价值的项目予以长期稳定支持", .require⟩
theorem cases_1136f1144e33_9 : Cases norm_1136f1144e33_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和相关区（市）人民政府应当规划建设规模适当、集中稳定的种业科研试验和良种繁育基地。 -/
def norm_1136f1144e33_12 : Norm := ⟨"市和相关区（市）人民政府", "规划建设规模适当、集中稳定的种业科研试验和良种繁育基地", .require⟩
theorem cases_1136f1144e33_12 : Cases norm_1136f1144e33_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　种业主管部门应当做好本地适种适栽适养优良品种的示范推广工作，促进优良品种推广应用。 -/
def norm_1136f1144e33_13 : Norm := ⟨"种业主管部门", "做好本地适种适栽适养优良品种的示范推广工作，促进优良品种推广应用", .require⟩
theorem cases_1136f1144e33_13 : Cases norm_1136f1144e33_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　种业主管部门应当依托基层农业技术推广体系、高素质农民培育体系和农业科技社会化服务组织等，加强种业主推技术的宣传、指导和推广应用，促进良种良法配套、农机农艺融合、绿色节本增效。 -/
def norm_1136f1144e33_14 : Norm := ⟨"种业主管部门", "依托基层农业技术推广体系、高素质农民培育体系和农业科技社会化服务组织等，加强种业主推技术的宣传、指导和推广应用，促进良种良法配套、农机农艺融合、绿色节本增效", .require⟩
theorem cases_1136f1144e33_14 : Cases norm_1136f1144e33_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市种业主管部门应当会同有关部门对种业企业实行梯度培育、分类指导，推动不同层次和规模的种业企业协调发展，重点培育具有核心研发能力和产业带动能力的领军企业、育繁推一体化企业以及具有资源、品种和模式优势的企业。 -/
def norm_1136f1144e33_16 : Norm := ⟨"市种业主管部门", "会同有关部门对种业企业实行梯度培育、分类指导，推动不同层次和规模的种业企业协调发展，重点培育具有核心研发能力和产业带动能力的领军企业、育繁推一体化企业以及具有资源、品种和模式优势的企业", .require⟩
theorem cases_1136f1144e33_16 : Cases norm_1136f1144e33_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当发挥海洋资源禀赋和水产种业科研优势，加强资源统筹，科学规划海洋水产种业发展空间布局，促进海洋水产种业规模化发展。 -/
def norm_1136f1144e33_21 : Norm := ⟨"市人民政府", "发挥海洋资源禀赋和水产种业科研优势，加强资源统筹，科学规划海洋水产种业发展空间布局，促进海洋水产种业规模化发展", .require⟩
theorem cases_1136f1144e33_21 : Cases norm_1136f1144e33_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市农业农村主管部门应当会同渔业、林业、发展改革、大数据等有关部门建设种业信息化服务平台，促进全市种业数据信息整合与开放共享。 -/
def norm_1136f1144e33_31 : Norm := ⟨"市农业农村主管部门", "会同渔业、林业、发展改革、大数据等有关部门建设种业信息化服务平台，促进全市种业数据信息整合与开放共享", .require⟩
theorem cases_1136f1144e33_31 : Cases norm_1136f1144e33_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　种业主管部门和有关行政执法部门应当按照各自职责，强化种业监管执法，依法查处种业领域各种违法行为，维护良好种业发展环境。 -/
def norm_1136f1144e33_32 : Norm := ⟨"种业主管部门和有关行政执法部门", "按照各自职责，强化种业监管执法，依法查处种业领域各种违法行为，维护良好种业发展环境", .require⟩
theorem cases_1136f1144e33_32 : Cases norm_1136f1144e33_32 .aligned .opposed := obligation _ _

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
-/
/- 原文节选　第八条　各级人民政府和有关部门应当弘扬追求真理、崇尚创新、实事求是的科学精神，营造敢为人先、鼓励创新、宽容失败的创新创业氛围，保障各类创新主体的合法权益。 -/
def norm_ab0717cf7995_8 : Norm := ⟨"各级人民政府和有关部门", "弘扬追求真理、崇尚创新、实事求是的科学精神，营造敢为人先、鼓励创新、宽容失败的创新创业氛围，保障各类创新主体的合法权益", .require⟩
theorem cases_ab0717cf7995_8 : Cases norm_ab0717cf7995_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当统筹规划、布局建设重大科技基础设施，发挥设施的聚集与辐射作用，吸引国内外科技创新资源，开展交叉前沿技术研究和关键技术攻关等工作。 -/
def norm_ab0717cf7995_11 : Norm := ⟨"市人民政府", "统筹规划、布局建设重大科技基础设施，发挥设施的聚集与辐射作用，吸引国内外科技创新资源，开展交叉前沿技术研究和关键技术攻关等工作", .require⟩
theorem cases_ab0717cf7995_11 : Cases norm_ab0717cf7995_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　国有企业应当根据经营状况，加大研究开发和技术创新投入，提升科技创新能力。 -/
def norm_ab0717cf7995_31 : Norm := ⟨"国有企业", "根据经营状况，加大研究开发和技术创新投入，提升科技创新能力", .require⟩
theorem cases_ab0717cf7995_31 : Cases norm_ab0717cf7995_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　利用财政性资金设立的科研机构应当以国家重大战略和省、市重大发展需求为导向，开展基础前沿、社会公益、重大共性和关键核心技术研究等战略性、公共性科学技术活动。 -/
def norm_ab0717cf7995_34 : Norm := ⟨"利用财政性资金设立的科研机构", "以国家重大战略和省、市重大发展需求为导向，开展基础前沿、社会公益、重大共性和关键核心技术研究等战略性、公共性科学技术活动", .require⟩
theorem cases_ab0717cf7995_34 : Cases norm_ab0717cf7995_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　人才工作主管部门以及有关部门应当完善科技创新人才引进政策，采取全职引进、柔性引进等措施，重点引进急需紧缺的科技创新人才和创新团队。 -/
def norm_ab0717cf7995_42 : Norm := ⟨"人才工作主管部门以及有关部门", "完善科技创新人才引进政策，采取全职引进、柔性引进等措施，重点引进急需紧缺的科技创新人才和创新团队", .require⟩
theorem cases_ab0717cf7995_42 : Cases norm_ab0717cf7995_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　人才工作主管部门应当会同有关部门建立完善科技创新人才服务制度，建立一站式人才服务平台，在落户、住房、就医、子女入学以及政策咨询、项目申报、服务申请等方面，为科技创新人才和用人单位提供便利高效服务。 -/
def norm_ab0717cf7995_45 : Norm := ⟨"人才工作主管部门", "会同有关部门建立完善科技创新人才服务制度，建立一站式人才服务平台，在落户、住房、就医、子女入学以及政策咨询、项目申报、服务申请等方面，为科技创新人才和用人单位提供便利高效服务", .require⟩
theorem cases_ab0717cf7995_45 : Cases norm_ab0717cf7995_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　科学技术行政部门应当会同地方金融工作部门与金融机构建立科技创新政策、信息沟通机制，鼓励、引导金融机构设立为科技型企业服务的分支机构或者专营部门，提高科技金融服务效率。 -/
def norm_ab0717cf7995_51 : Norm := ⟨"科学技术行政部门", "会同地方金融工作部门与金融机构建立科技创新政策、信息沟通机制，鼓励、引导金融机构设立为科技型企业服务的分支机构或者专营部门，提高科技金融服务效率", .require⟩
theorem cases_ab0717cf7995_51 : Cases norm_ab0717cf7995_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当建立区域科技创新合作机制，鼓励开展跨区域的科技创新合作，推动区域创新资源整合与开放共享。 -/
def norm_ab0717cf7995_52 : Norm := ⟨"市人民政府", "建立区域科技创新合作机制，鼓励开展跨区域的科技创新合作，推动区域创新资源整合与开放共享", .require⟩
theorem cases_ab0717cf7995_52 : Cases norm_ab0717cf7995_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市和相关区（市）人民政府应当支持国家高新技术产业开发区的建设与发展，构筑以胶州湾北部主园区为核心、多园区联动的空间格局，推动各园区优势互补、特色化发展。 -/
def norm_ab0717cf7995_54 : Norm := ⟨"市和相关区（市）人民政府", "支持国家高新技术产业开发区的建设与发展，构筑以胶州湾北部主园区为核心、多园区联动的空间格局，推动各园区优势互补、特色化发展", .require⟩
theorem cases_ab0717cf7995_54 : Cases norm_ab0717cf7995_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　科学技术行政部门应当根据科技创新规划和经济社会发展需要，聚焦重大战略和产业需求，设立科学技术计划，实施技术攻关项目，重点支持基础研究、社会公益、关键共性技术开发和转化应用等公共科学技术活动。 -/
def norm_ab0717cf7995_59 : Norm := ⟨"科学技术行政部门", "根据科技创新规划和经济社会发展需要，聚焦重大战略和产业需求，设立科学技术计划，实施技术攻关项目，重点支持基础研究、社会公益、关键共性技术开发和转化应用等公共科学技术活动", .require⟩
theorem cases_ab0717cf7995_59 : Cases norm_ab0717cf7995_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　科学技术行政部门应当会同财政、人力资源社会保障等部门完善科技创新评价制度，构建多元化评价体系和标准，对科技项目、科研机构、科学技术人员和科技成果等进行分类评价。 -/
def norm_ab0717cf7995_61 : Norm := ⟨"科学技术行政部门", "会同财政、人力资源社会保障等部门完善科技创新评价制度，构建多元化评价体系和标准，对科技项目、科研机构、科学技术人员和科技成果等进行分类评价", .require⟩
theorem cases_ab0717cf7995_61 : Cases norm_ab0717cf7995_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市科学技术行政主管部门应当整合科技研发资源，建立科技创新资源共享机制，建设综合性科技公共服务平台，为科技创新活动提供科研基础设施和大型科学仪器、科技信息、科学数据等开放共享以及科技成果转化应用等服务。 -/
def norm_ab0717cf7995_62 : Norm := ⟨"市科学技术行政主管部门", "整合科技研发资源，建立科技创新资源共享机制，建设综合性科技公共服务平台，为科技创新活动提供科研基础设施和大型科学仪器、科技信息、科学数据等开放共享以及科技成果转化应用等服务", .require⟩
theorem cases_ab0717cf7995_62 : Cases norm_ab0717cf7995_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　知识产权主管部门应当会同有关部门加强知识产权公共服务平台建设，完善知识产权公共服务体系，为科研机构、高等学校、企业以及科学技术人员提供知识产权信息、培训和侵权风险预警、维权援助等服务。 -/
def norm_ab0717cf7995_64 : Norm := ⟨"知识产权主管部门", "会同有关部门加强知识产权公共服务平台建设，完善知识产权公共服务体系，为科研机构、高等学校、企业以及科学技术人员提供知识产权信息、培训和侵权风险预警、维权援助等服务", .require⟩
theorem cases_ab0717cf7995_64 : Cases norm_ab0717cf7995_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　各级人民政府和有关部门应当发展科学技术普及事业，加强科学普及资源开发和基础设施建设，开展科学技术普及活动，提高全民特别是青少年的科学素质。 -/
def norm_ab0717cf7995_66 : Norm := ⟨"各级人民政府和有关部门", "发展科学技术普及事业，加强科学普及资源开发和基础设施建设，开展科学技术普及活动，提高全民特别是青少年的科学素质", .require⟩
theorem cases_ab0717cf7995_66 : Cases norm_ab0717cf7995_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　统计部门应当会同科学技术行政部门建立健全科技创新统计制度，对本地区科技创新发展状况进行监测、分析和评价。 -/
def norm_ab0717cf7995_67 : Norm := ⟨"统计部门", "会同科学技术行政部门建立健全科技创新统计制度，对本地区科技创新发展状况进行监测、分析和评价", .require⟩
theorem cases_ab0717cf7995_67 : Cases norm_ab0717cf7995_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　科学技术行政部门应当会同有关部门完善科技伦理制度，加强科研诚信建设。 -/
def norm_ab0717cf7995_69 : Norm := ⟨"科学技术行政部门", "会同有关部门完善科技伦理制度，加强科研诚信建设", .require⟩
theorem cases_ab0717cf7995_69 : Cases norm_ab0717cf7995_69 .aligned .opposed := obligation _ _

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
-/
/- 原文节选　第十七条　市人民政府应当将红十字应急救护培训纳入政府购买服务指导性目录。 -/
def norm_f178e0000861_17 : Norm := ⟨"市人民政府", "将红十字应急救护培训纳入政府购买服务指导性目录", .require⟩
theorem cases_f178e0000861_17 : Cases norm_f178e0000861_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　教育部门应当将红十字青少年工作纳入未成年人思想道德建设体系，鼓励和支持各级各类学校建立学校红十字会，开展生命教育、卫生健康知识普及、应急救护技能培训等符合青少年特点、体现红十字精神的教育和实践活动。 -/
def norm_f178e0000861_21 : Norm := ⟨"教育部门", "将红十字青少年工作纳入未成年人思想道德建设体系，鼓励和支持各级各类学校建立学校红十字会，开展生命教育、卫生健康知识普及、应急救护技能培训等符合青少年特点、体现红十字精神的教育和实践活动", .require⟩
theorem cases_f178e0000861_21 : Cases norm_f178e0000861_21 .aligned .opposed := obligation _ _

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
-/
/- 原文节选　第四条　市人民政府应当统筹全市职业教育发展，优化职业教育结构和布局，推动城乡职业教育协调发展。 -/
def norm_7b4a8b7eb0a5_4 : Norm := ⟨"市人民政府", "统筹全市职业教育发展，优化职业教育结构和布局，推动城乡职业教育协调发展", .require⟩
theorem cases_7b4a8b7eb0a5_4 : Cases norm_7b4a8b7eb0a5_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　行业组织应当根据本行业的人才需求情况，指导本行业职业教育工作。 -/
def norm_7b4a8b7eb0a5_7 : Norm := ⟨"行业组织", "根据本行业的人才需求情况，指导本行业职业教育工作", .require⟩
theorem cases_7b4a8b7eb0a5_7 : Cases norm_7b4a8b7eb0a5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　举办职业学校应当符合法律、法规规定的条件。 -/
def norm_7b4a8b7eb0a5_9 : Norm := ⟨"举办职业学校", "符合法律、法规规定的条件", .require⟩
theorem cases_7b4a8b7eb0a5_9 : Cases norm_7b4a8b7eb0a5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　职业学校应当依据法律、法规和学校章程，建立行业、企业、科研机构、社会组织等参与的治理机制，健全现代职业学校制度。 -/
def norm_7b4a8b7eb0a5_10 : Norm := ⟨"职业学校", "依据法律、法规和学校章程，建立行业、企业、科研机构、社会组织等参与的治理机制，健全现代职业学校制度", .require⟩
theorem cases_7b4a8b7eb0a5_10 : Cases norm_7b4a8b7eb0a5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　职业学校应当对学生进行思想政治教育和职业道德教育，培养学生的人文素养、职业素养、职业技能和创新创业意识，为学生的就业创业、职业生涯发展等提供指导和服务。 -/
def norm_7b4a8b7eb0a5_11 : Norm := ⟨"职业学校", "对学生进行思想政治教育和职业道德教育，培养学生的人文素养、职业素养、职业技能和创新创业意识，为学生的就业创业、职业生涯发展等提供指导和服务", .require⟩
theorem cases_7b4a8b7eb0a5_11 : Cases norm_7b4a8b7eb0a5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　职业学校应当配备相应的设施设备，建设与教学规模相适应的实习实训基地，推动信息技术与教育教学融合，提高信息技术应用水平。 -/
def norm_7b4a8b7eb0a5_14 : Norm := ⟨"职业学校", "配备相应的设施设备，建设与教学规模相适应的实习实训基地，推动信息技术与教育教学融合，提高信息技术应用水平", .require⟩
theorem cases_7b4a8b7eb0a5_14 : Cases norm_7b4a8b7eb0a5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　职业学校应当根据教育、人力资源社会保障部门制定的教师培训规划，落实教师培训进修、实践锻炼等制度。 -/
def norm_7b4a8b7eb0a5_18 : Norm := ⟨"职业学校", "根据教育、人力资源社会保障部门制定的教师培训规划，落实教师培训进修、实践锻炼等制度", .require⟩
theorem cases_7b4a8b7eb0a5_18 : Cases norm_7b4a8b7eb0a5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　职业学校应当在收费前公示收费项目、标准、范围、依据等内容。 -/
def norm_7b4a8b7eb0a5_25 : Norm := ⟨"职业学校", "在收费前公示收费项目、标准、范围、依据等内容", .require⟩
theorem cases_7b4a8b7eb0a5_25 : Cases norm_7b4a8b7eb0a5_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　职业学校应当按照有关规定安排学生实习实训，并保证学生的实习实训时间。 -/
def norm_7b4a8b7eb0a5_31 : Norm := ⟨"职业学校", "按照有关规定安排学生实习实训，并保证学生的实习实训时间", .require⟩
theorem cases_7b4a8b7eb0a5_31 : Cases norm_7b4a8b7eb0a5_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　企业事业单位应当建立职工培训制度，有计划地组织职工参加职业学校教育和职业培训。 -/
def norm_7b4a8b7eb0a5_40 : Norm := ⟨"企业事业单位", "建立职工培训制度，有计划地组织职工参加职业学校教育和职业培训", .require⟩
theorem cases_7b4a8b7eb0a5_40 : Cases norm_7b4a8b7eb0a5_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市人民政府应当加强职业教育研究支撑体系和队伍建设，统筹组织协调本市职业教育科研教研工作。 -/
def norm_7b4a8b7eb0a5_53 : Norm := ⟨"市人民政府", "加强职业教育研究支撑体系和队伍建设，统筹组织协调本市职业教育科研教研工作", .require⟩
theorem cases_7b4a8b7eb0a5_53 : Cases norm_7b4a8b7eb0a5_53 .aligned .opposed := obligation _ _

end LocalLaw.Duty
