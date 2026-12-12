import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
-/
/- 原文节选　第四条　旗县级以上人民政府应当把扩大就业作为经济和社会发展的重要目标，根据本地区经济和社会发展状况，制定促进就业中长期规划和年度工作计划，纳入国民经济和社会发展规划，并组织实施。 -/
def norm_2f69495977ac_4 : Norm := ⟨"旗县级以上人民政府", "把扩大就业作为经济和社会发展的重要目标，根据本地区经济和社会发展状况，制定促进就业中长期规划和年度工作计划，纳入国民经济和社会发展规划，并组织实施", .require⟩
theorem cases_2f69495977ac_4 : Cases norm_2f69495977ac_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　旗县级以上人民政府应当建立健全创业服务体系，完善和落实创业扶持政策，优化创业环境。 -/
def norm_2f69495977ac_10 : Norm := ⟨"旗县级以上人民政府", "建立健全创业服务体系，完善和落实创业扶持政策，优化创业环境", .require⟩
theorem cases_2f69495977ac_10 : Cases norm_2f69495977ac_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当统筹使用就业补助资金，提高资金使用效益。 -/
def norm_2f69495977ac_12 : Norm := ⟨"各级人民政府", "统筹使用就业补助资金，提高资金使用效益", .require⟩
theorem cases_2f69495977ac_12 : Cases norm_2f69495977ac_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旗县级以上人民政府应当制定、落实高校毕业生就业政策，拓宽就业渠道，加强就业服务，鼓励、引导其树立正确的就业观念。 -/
def norm_2f69495977ac_15 : Norm := ⟨"旗县级以上人民政府", "制定、落实高校毕业生就业政策，拓宽就业渠道，加强就业服务，鼓励、引导其树立正确的就业观念", .require⟩
theorem cases_2f69495977ac_15 : Cases norm_2f69495977ac_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当完善灵活就业人员的就业服务制度。 -/
def norm_2f69495977ac_20 : Norm := ⟨"各级人民政府", "完善灵活就业人员的就业服务制度", .require⟩
theorem cases_2f69495977ac_20 : Cases norm_2f69495977ac_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　平台企业应当按照国家有关规定参加新就业形态就业人员职业伤害保障。 -/
def norm_2f69495977ac_21 : Norm := ⟨"平台企业", "按照国家有关规定参加新就业形态就业人员职业伤害保障", .require⟩
theorem cases_2f69495977ac_21 : Cases norm_2f69495977ac_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　用人单位招用劳动者应当依法订立劳动合同，建立劳动者档案，提供安全生产保护、劳动报酬和社会保险等。 -/
def norm_2f69495977ac_27 : Norm := ⟨"用人单位招用劳动者", "依法订立劳动合同，建立劳动者档案，提供安全生产保护、劳动报酬和社会保险等", .require⟩
theorem cases_2f69495977ac_27 : Cases norm_2f69495977ac_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旗县级以上人民政府应当培育和完善统一开放、竞争有序的人力资源市场。 -/
def norm_2f69495977ac_28 : Norm := ⟨"旗县级以上人民政府", "培育和完善统一开放、竞争有序的人力资源市场", .require⟩
theorem cases_2f69495977ac_28 : Cases norm_2f69495977ac_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公共就业服务机构应当面向社会征集创业项目，组建创业项目资源库。 -/
def norm_2f69495977ac_31 : Norm := ⟨"公共就业服务机构", "面向社会征集创业项目，组建创业项目资源库", .require⟩
theorem cases_2f69495977ac_31 : Cases norm_2f69495977ac_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　企业应当建立职业教育培训制度，按照国家规定提取和使用职工教育经费。 -/
def norm_2f69495977ac_37 : Norm := ⟨"企业", "建立职业教育培训制度，按照国家规定提取和使用职工教育经费", .require⟩
theorem cases_2f69495977ac_37 : Cases norm_2f69495977ac_37 .aligned .opposed := obligation _ _

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
-/
/- 原文节选　第四条　旗县级以上人民政府应当将志愿服务事业纳入本级国民经济和社会发展规划，将志愿服务事业发展经费列入本级财政预算，引导、支持志愿服务事业发展，促进广覆盖、多层次、宽领域开展志愿服务。 -/
def norm_14c79919037a_4 : Norm := ⟨"旗县级以上人民政府", "将志愿服务事业纳入本级国民经济和社会发展规划，将志愿服务事业发展经费列入本级财政预算，引导、支持志愿服务事业发展，促进广覆盖、多层次、宽领域开展志愿服务", .require⟩
theorem cases_14c79919037a_4 : Cases norm_14c79919037a_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旗县级以上人民政府应当建立健全志愿服务组织孵化培育机制，鼓励和支持志愿服务组织启动成立、建章立制和初期运行，帮助志愿服务组织提升志愿服务能力。 -/
def norm_14c79919037a_22 : Norm := ⟨"旗县级以上人民政府", "建立健全志愿服务组织孵化培育机制，鼓励和支持志愿服务组织启动成立、建章立制和初期运行，帮助志愿服务组织提升志愿服务能力", .require⟩
theorem cases_14c79919037a_22 : Cases norm_14c79919037a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　旗县级以上人民政府民政部门应当建立志愿服务信息记录和志愿服务记录证明抽查制度，重点检查志愿服务记录与证明的真实性、合法性，抽查结果向社会公开。 -/
def norm_14c79919037a_29 : Norm := ⟨"旗县级以上人民政府民政部门", "建立志愿服务信息记录和志愿服务记录证明抽查制度，重点检查志愿服务记录与证明的真实性、合法性，抽查结果向社会公开", .require⟩
theorem cases_14c79919037a_29 : Cases norm_14c79919037a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旗县级以上人民政府民政部门应当会同有关部门和单位制定并实施对志愿服务组织负责人和志愿者的培训计划，组织开展相关法律法规、专门知识和技能等培训。 -/
def norm_14c79919037a_32 : Norm := ⟨"旗县级以上人民政府民政部门", "会同有关部门和单位制定并实施对志愿服务组织负责人和志愿者的培训计划，组织开展相关法律法规、专门知识和技能等培训", .require⟩
theorem cases_14c79919037a_32 : Cases norm_14c79919037a_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旗县级以上人民政府民政部门应当鼓励社会工作服务机构与志愿服务组织、志愿者建立联动机制，在组织策划、项目运作、供需对接、资源共享等方面进行协作。 -/
def norm_14c79919037a_43 : Norm := ⟨"旗县级以上人民政府民政部门", "鼓励社会工作服务机构与志愿服务组织、志愿者建立联动机制，在组织策划、项目运作、供需对接、资源共享等方面进行协作", .require⟩
theorem cases_14c79919037a_43 : Cases norm_14c79919037a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旗县级以上人民政府民政部门应当依照国家有关规定，做好国务院民政部门指定的志愿服务信息系统推广应用工作。 -/
def norm_14c79919037a_44 : Norm := ⟨"旗县级以上人民政府民政部门", "依照国家有关规定，做好国务院民政部门指定的志愿服务信息系统推广应用工作", .require⟩
theorem cases_14c79919037a_44 : Cases norm_14c79919037a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　旗县级以上人民政府教育行政部门应当将学生参与志愿服务活动纳入学生思想政治教育和综合素质评价体系，提高青少年的志愿服务意识。 -/
def norm_14c79919037a_45 : Norm := ⟨"旗县级以上人民政府教育行政部门", "将学生参与志愿服务活动纳入学生思想政治教育和综合素质评价体系，提高青少年的志愿服务意识", .require⟩
theorem cases_14c79919037a_45 : Cases norm_14c79919037a_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　旗县级以上精神文明建设指导机构应当会同有关部门建立志愿服务激励回馈制度，在教育培训、就业创业、享受公共服务等方面制定优惠政策。 -/
def norm_14c79919037a_51 : Norm := ⟨"旗县级以上精神文明建设指导机构", "会同有关部门建立志愿服务激励回馈制度，在教育培训、就业创业、享受公共服务等方面制定优惠政策", .require⟩
theorem cases_14c79919037a_51 : Cases norm_14c79919037a_51 .aligned .opposed := obligation _ _

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
-/
/- 原文节选　第二条　常务委员会应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，依照法定职权和法定程序举行会议、开展工作。 -/
def norm_875b7914b391_2 : Norm := ⟨"常务委员会", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，依照法定职权和法定程序举行会议、开展工作", .require⟩
theorem cases_875b7914b391_2 : Cases norm_875b7914b391_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常务委员会应当坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。 -/
def norm_875b7914b391_4 : Norm := ⟨"常务委员会", "坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益", .require⟩
theorem cases_875b7914b391_4 : Cases norm_875b7914b391_4 .aligned .opposed := obligation _ _

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
-/
/- 原文节选　第五十条　调查委员会应当向本级人民代表大会提出调查报告。 -/
def norm_b0bcb7d13d80_50 : Norm := ⟨"调查委员会", "向本级人民代表大会提出调查报告", .require⟩
theorem cases_b0bcb7d13d80_50 : Cases norm_b0bcb7d13d80_50 .aligned .opposed := obligation _ _

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
-/
/- 原文节选　第五条　旗县级以上人民政府应当加强对气象灾害防御工作的领导，建立健全气象灾害防御工作的指挥协调机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入同级人民政府财政预算，并根据社会经济发展水平，逐步增加投入。 -/
def norm_4fe28eddcb00_5 : Norm := ⟨"旗县级以上人民政府", "加强对气象灾害防御工作的领导，建立健全气象灾害防御工作的指挥协调机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入同级人民政府财政预算，并根据社会经济发展水平，逐步增加投入", .require⟩
theorem cases_4fe28eddcb00_5 : Cases norm_4fe28eddcb00_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当采取多种形式，向全社会宣传普及气象灾害防御法律、法规和气象灾害预防知识，增强社会公众防御气象灾害的意识和避险、避灾、自救、互救、应急的能力。 -/
def norm_4fe28eddcb00_8 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式，向全社会宣传普及气象灾害防御法律、法规和气象灾害预防知识，增强社会公众防御气象灾害的意识和避险、避灾、自救、互救、应急的能力", .require⟩
theorem cases_4fe28eddcb00_8 : Cases norm_4fe28eddcb00_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　旗县级以上人民政府应当组织本级气象主管机构和其他有关部门编制本辖区气象灾害防御规划，经上一级人民政府批准后实施。 -/
def norm_4fe28eddcb00_9 : Norm := ⟨"旗县级以上人民政府", "组织本级气象主管机构和其他有关部门编制本辖区气象灾害防御规划，经上一级人民政府批准后实施", .require⟩
theorem cases_4fe28eddcb00_9 : Cases norm_4fe28eddcb00_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自治区气象主管机构应当会同有关部门制定自治区气象灾害监测信息网络建设总体规划，经自治区人民政府批准后组织实施。 -/
def norm_4fe28eddcb00_11 : Norm := ⟨"自治区气象主管机构", "会同有关部门制定自治区气象灾害监测信息网络建设总体规划，经自治区人民政府批准后组织实施", .require⟩
theorem cases_4fe28eddcb00_11 : Cases norm_4fe28eddcb00_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旗县级以上人民政府应当按照气象灾害防御工作的需要，建设应急移动气象设施。 -/
def norm_4fe28eddcb00_12 : Norm := ⟨"旗县级以上人民政府", "按照气象灾害防御工作的需要，建设应急移动气象设施", .require⟩
theorem cases_4fe28eddcb00_12 : Cases norm_4fe28eddcb00_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗县级以上人民政府应当在城镇、乡村、学校等人员密集场所的显著位置设置气象灾害预警信息接收、播发设施。 -/
def norm_4fe28eddcb00_13 : Norm := ⟨"旗县级以上人民政府", "在城镇、乡村、学校等人员密集场所的显著位置设置气象灾害预警信息接收、播发设施", .require⟩
theorem cases_4fe28eddcb00_13 : Cases norm_4fe28eddcb00_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旗县级以上气象主管机构应当组织对气象灾害跨地区、跨部门的联合监测，为本级人民政府组织防御气象灾害提供决策依据。 -/
def norm_4fe28eddcb00_15 : Norm := ⟨"旗县级以上气象主管机构", "组织对气象灾害跨地区、跨部门的联合监测，为本级人民政府组织防御气象灾害提供决策依据", .require⟩
theorem cases_4fe28eddcb00_15 : Cases norm_4fe28eddcb00_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　气象主管机构应当会同气象灾害联合监测成员单位建立气象灾害信息共享平台。 -/
def norm_4fe28eddcb00_16 : Norm := ⟨"气象主管机构", "会同气象灾害联合监测成员单位建立气象灾害信息共享平台", .require⟩
theorem cases_4fe28eddcb00_16 : Cases norm_4fe28eddcb00_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旗县级以上人民政府应当根据气象灾害防御规划，组织气象主管机构和其他有关部门制定突发性气象灾害应急预案，并组织实施。 -/
def norm_4fe28eddcb00_21 : Norm := ⟨"旗县级以上人民政府", "根据气象灾害防御规划，组织气象主管机构和其他有关部门制定突发性气象灾害应急预案，并组织实施", .require⟩
theorem cases_4fe28eddcb00_21 : Cases norm_4fe28eddcb00_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旗县级以上人民政府应当根据本级气象主管机构提供的气象灾害影响区域、时间和强度等级及防灾减灾建议，决定启动和终止相应等级气象灾害应急预案。 -/
def norm_4fe28eddcb00_22 : Norm := ⟨"旗县级以上人民政府", "根据本级气象主管机构提供的气象灾害影响区域、时间和强度等级及防灾减灾建议，决定启动和终止相应等级气象灾害应急预案", .require⟩
theorem cases_4fe28eddcb00_22 : Cases norm_4fe28eddcb00_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上气象主管机构应当及时对本行政区域内发生的重大和特大气象灾害做出实时评估，并报送本级人民政府和上级气象主管机构。 -/
def norm_4fe28eddcb00_25 : Norm := ⟨"旗县级以上气象主管机构", "及时对本行政区域内发生的重大和特大气象灾害做出实时评估，并报送本级人民政府和上级气象主管机构", .require⟩
theorem cases_4fe28eddcb00_25 : Cases norm_4fe28eddcb00_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　旗县级以上人民政府应当组织气象等有关部门进行气象灾害风险评估。 -/
def norm_4fe28eddcb00_31 : Norm := ⟨"旗县级以上人民政府", "组织气象等有关部门进行气象灾害风险评估", .require⟩
theorem cases_4fe28eddcb00_31 : Cases norm_4fe28eddcb00_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　旗县级以上气象主管机构应当在同级人民政府的领导和协调下，根据干旱、冰雹等气象预报或者灾害性天气警报以及应对森林草原火灾、严重空气污染等灾害事件的需要，组织实施人工影响天气作业。 -/
def norm_4fe28eddcb00_33 : Norm := ⟨"旗县级以上气象主管机构", "在同级人民政府的领导和协调下，根据干旱、冰雹等气象预报或者灾害性天气警报以及应对森林草原火灾、严重空气污染等灾害事件的需要，组织实施人工影响天气作业", .require⟩
theorem cases_4fe28eddcb00_33 : Cases norm_4fe28eddcb00_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　旗县级以上人民政府应当组织气象主管机构及有关部门确定气象灾害防御重点单位，并向社会公布。 -/
def norm_4fe28eddcb00_38 : Norm := ⟨"旗县级以上人民政府", "组织气象主管机构及有关部门确定气象灾害防御重点单位，并向社会公布", .require⟩
theorem cases_4fe28eddcb00_38 : Cases norm_4fe28eddcb00_38 .aligned .opposed := obligation _ _

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
-/
/- 原文节选　第七条　旗县级以上人民政府应当制定普法规划，将法治宣传教育工作纳入国民经济与社会发展规划和政府公共服务体系，并组织实施。 -/
def norm_b811b8fb2bad_7 : Norm := ⟨"旗县级以上人民政府", "制定普法规划，将法治宣传教育工作纳入国民经济与社会发展规划和政府公共服务体系，并组织实施", .require⟩
theorem cases_b811b8fb2bad_7 : Cases norm_b811b8fb2bad_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旗县级以上人民政府应当按照本行政区域内公民每人每年不低于0.5元人民币的标准将法治宣传教育经费列入本级政府预算，专款专用，并随着经济社会发展水平动态调整。 -/
def norm_b811b8fb2bad_8 : Norm := ⟨"旗县级以上人民政府", "按照本行政区域内公民每人每年不低于0.5元人民币的标准将法治宣传教育经费列入本级政府预算，专款专用，并随着经济社会发展水平动态调整", .require⟩
theorem cases_b811b8fb2bad_8 : Cases norm_b811b8fb2bad_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　司法机关和行政执法部门应当结合司法和行政执法活动开展相关法律法规宣传教育。 -/
def norm_b811b8fb2bad_11 : Norm := ⟨"司法机关和行政执法部门", "结合司法和行政执法活动开展相关法律法规宣传教育", .require⟩
theorem cases_b811b8fb2bad_11 : Cases norm_b811b8fb2bad_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行政执法部门应当加强对行政执法人员的法治宣传教育，确保每人每年接受不少于30学时的法律法规培训。 -/
def norm_b811b8fb2bad_12 : Norm := ⟨"行政执法部门", "加强对行政执法人员的法治宣传教育，确保每人每年接受不少于30学时的法律法规培训", .require⟩
theorem cases_b811b8fb2bad_12 : Cases norm_b811b8fb2bad_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公务员主管部门应当将基本法律知识和与业务相关的法律知识列入公务员录用考试、初任培训、任职培训、专门业务培训和在职培训内容。 -/
def norm_b811b8fb2bad_13 : Norm := ⟨"公务员主管部门", "将基本法律知识和与业务相关的法律知识列入公务员录用考试、初任培训、任职培训、专门业务培训和在职培训内容", .require⟩
theorem cases_b811b8fb2bad_13 : Cases norm_b811b8fb2bad_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　教育行政部门应当将法治宣传教育列入各级各类学校教学内容并组织实施。 -/
def norm_b811b8fb2bad_15 : Norm := ⟨"教育行政部门", "将法治宣传教育列入各级各类学校教学内容并组织实施", .require⟩
theorem cases_b811b8fb2bad_15 : Cases norm_b811b8fb2bad_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民代表大会及其常务委员会应当通过听取和审议工作报告、执法检查以及代表视察、专题调研等形式，加强对法治宣传教育工作的监督检查。 -/
def norm_b811b8fb2bad_23 : Norm := ⟨"各级人民代表大会及其常务委员会", "通过听取和审议工作报告、执法检查以及代表视察、专题调研等形式，加强对法治宣传教育工作的监督检查", .require⟩
theorem cases_b811b8fb2bad_23 : Cases norm_b811b8fb2bad_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府司法行政部门应当会同有关部门对本级人民政府行政执法部门实施普法规划、年度普法计划和普法责任清单落实情况开展监督检查。 -/
def norm_b811b8fb2bad_25 : Norm := ⟨"旗县级以上人民政府司法行政部门", "会同有关部门对本级人民政府行政执法部门实施普法规划、年度普法计划和普法责任清单落实情况开展监督检查", .require⟩
theorem cases_b811b8fb2bad_25 : Cases norm_b811b8fb2bad_25 .aligned .opposed := obligation _ _

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。 -/
def norm_9dc84a2dd00b_6 : Norm := ⟨"企业事业单位和其他生产经营者", "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_9dc84a2dd00b_6 : Cases norm_9dc84a2dd00b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旗县级以上人民政府及有关部门应当支持生态环境保护科学技术研究、开发和应用，鼓励生态环境保护产业发展，促进生态环境保护信息化建设，提高生态环境保护科学技术水平。 -/
def norm_9dc84a2dd00b_7 : Norm := ⟨"旗县级以上人民政府及有关部门", "支持生态环境保护科学技术研究、开发和应用，鼓励生态环境保护产业发展，促进生态环境保护信息化建设，提高生态环境保护科学技术水平", .require⟩
theorem cases_9dc84a2dd00b_7 : Cases norm_9dc84a2dd00b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强生态环境保护宣传教育，普及生态环境保护知识和法律法规，倡导简约适度、绿色低碳的生活方式，营造保护生态环境人人有责的社会氛围。 -/
def norm_9dc84a2dd00b_8 : Norm := ⟨"各级人民政府及其有关部门", "加强生态环境保护宣传教育，普及生态环境保护知识和法律法规，倡导简约适度、绿色低碳的生活方式，营造保护生态环境人人有责的社会氛围", .require⟩
theorem cases_9dc84a2dd00b_8 : Cases norm_9dc84a2dd00b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旗县级以上人民政府应当按照国土空间规划要求和生态环境功能定位，优化区域、流域产业布局、产业规模和产业结构，科学规划基础设施和基础产业，合理建设工业集聚区，鼓励培育发展生态产业和绿色服务业。 -/
def norm_9dc84a2dd00b_12 : Norm := ⟨"旗县级以上人民政府", "按照国土空间规划要求和生态环境功能定位，优化区域、流域产业布局、产业规模和产业结构，科学规划基础设施和基础产业，合理建设工业集聚区，鼓励培育发展生态产业和绿色服务业", .require⟩
theorem cases_9dc84a2dd00b_12 : Cases norm_9dc84a2dd00b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗县级以上人民政府应当严格执行国家产业政策和准入标准，加快淘汰落后产能，改造提升传统产能，严格控制高耗能、高污染行业新增产能规模。 -/
def norm_9dc84a2dd00b_13 : Norm := ⟨"旗县级以上人民政府", "严格执行国家产业政策和准入标准，加快淘汰落后产能，改造提升传统产能，严格控制高耗能、高污染行业新增产能规模", .require⟩
theorem cases_9dc84a2dd00b_13 : Cases norm_9dc84a2dd00b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旗县级以上人民政府应当推动传统能源绿色开发和清洁低碳利用，优化煤炭使用方式，发展和推广使用清洁能源、可再生能源。 -/
def norm_9dc84a2dd00b_14 : Norm := ⟨"旗县级以上人民政府", "推动传统能源绿色开发和清洁低碳利用，优化煤炭使用方式，发展和推广使用清洁能源、可再生能源", .require⟩
theorem cases_9dc84a2dd00b_14 : Cases norm_9dc84a2dd00b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　旗县级以上人民政府应当加强自然保护地体系建设，强化自然保护区、自然公园等各类自然保护地的保护和管理，维护其生态功能。 -/
def norm_9dc84a2dd00b_16 : Norm := ⟨"旗县级以上人民政府", "加强自然保护地体系建设，强化自然保护区、自然公园等各类自然保护地的保护和管理，维护其生态功能", .require⟩
theorem cases_9dc84a2dd00b_16 : Cases norm_9dc84a2dd00b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旗县级以上人民政府及有关部门应当完善生物多样性保护体系，开展生态系统多样性、物种多样性和遗传多样性保护，加强生物安全管理，防范和应对外来物种入侵。 -/
def norm_9dc84a2dd00b_17 : Norm := ⟨"旗县级以上人民政府及有关部门", "完善生物多样性保护体系，开展生态系统多样性、物种多样性和遗传多样性保护，加强生物安全管理，防范和应对外来物种入侵", .require⟩
theorem cases_9dc84a2dd00b_17 : Cases norm_9dc84a2dd00b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县级以上人民政府应当统筹水资源节约、水生态保护、水环境治理，协同推进地表水和地下水保护治理，改善水生态环境质量。 -/
def norm_9dc84a2dd00b_18 : Norm := ⟨"旗县级以上人民政府", "统筹水资源节约、水生态保护、水环境治理，协同推进地表水和地下水保护治理，改善水生态环境质量", .require⟩
theorem cases_9dc84a2dd00b_18 : Cases norm_9dc84a2dd00b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当推进天然林保护，加大植树造林力度，推进防护林体系建设，优化森林结构，丰富森林资源，改善生态环境。 -/
def norm_9dc84a2dd00b_19 : Norm := ⟨"各级人民政府", "推进天然林保护，加大植树造林力度，推进防护林体系建设，优化森林结构，丰富森林资源，改善生态环境", .require⟩
theorem cases_9dc84a2dd00b_19 : Cases norm_9dc84a2dd00b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当严格落实基本草原保护、草畜平衡和禁牧休牧制度，科学开展草原生态修复和系统治理。 -/
def norm_9dc84a2dd00b_20 : Norm := ⟨"各级人民政府", "严格落实基本草原保护、草畜平衡和禁牧休牧制度，科学开展草原生态修复和系统治理", .require⟩
theorem cases_9dc84a2dd00b_20 : Cases norm_9dc84a2dd00b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旗县级以上人民政府应当加强湿地生态系统保护，依法实行分级管理、名录管理，规范引导湿地保护和利用。 -/
def norm_9dc84a2dd00b_21 : Norm := ⟨"旗县级以上人民政府", "加强湿地生态系统保护，依法实行分级管理、名录管理，规范引导湿地保护和利用", .require⟩
theorem cases_9dc84a2dd00b_21 : Cases norm_9dc84a2dd00b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　自治区人民政府应当落实生态产品调查监测机制，组织开展生态产品信息普查和动态监测，编制生态产品目录清单并动态调整，推进自然资源确权登记。 -/
def norm_9dc84a2dd00b_22 : Norm := ⟨"自治区人民政府", "落实生态产品调查监测机制，组织开展生态产品信息普查和动态监测，编制生态产品目录清单并动态调整，推进自然资源确权登记", .require⟩
theorem cases_9dc84a2dd00b_22 : Cases norm_9dc84a2dd00b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗县级以上人民政府应当落实生态产品经营开发机制，拓展生态产品价值实现模式，提高生态产品价值。 -/
def norm_9dc84a2dd00b_23 : Norm := ⟨"旗县级以上人民政府", "落实生态产品经营开发机制，拓展生态产品价值实现模式，提高生态产品价值", .require⟩
theorem cases_9dc84a2dd00b_23 : Cases norm_9dc84a2dd00b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旗县级以上人民政府应当落实生态保护补偿机制，促进对生态环境的整体保护。 -/
def norm_9dc84a2dd00b_24 : Norm := ⟨"旗县级以上人民政府", "落实生态保护补偿机制，促进对生态环境的整体保护", .require⟩
theorem cases_9dc84a2dd00b_24 : Cases norm_9dc84a2dd00b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府应当建立应对气候变化工作机制，积极稳妥推进碳达峰碳中和，采取减缓和适应行动举措，控制和减少温室气体排放，预防和减轻气候变化不利影响和风险。 -/
def norm_9dc84a2dd00b_25 : Norm := ⟨"旗县级以上人民政府", "建立应对气候变化工作机制，积极稳妥推进碳达峰碳中和，采取减缓和适应行动举措，控制和减少温室气体排放，预防和减轻气候变化不利影响和风险", .require⟩
theorem cases_9dc84a2dd00b_25 : Cases norm_9dc84a2dd00b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗县级以上人民政府应当加强绿色科技创新，推动产业数字化、智能化同绿色化深度融合，推进工业、能源、建筑、交通、农业、居民生活等重点领域以及相关传统产业绿色低碳转型，发展绿色环保产业。 -/
def norm_9dc84a2dd00b_26 : Norm := ⟨"旗县级以上人民政府", "加强绿色科技创新，推动产业数字化、智能化同绿色化深度融合，推进工业、能源、建筑、交通、农业、居民生活等重点领域以及相关传统产业绿色低碳转型，发展绿色环保产业", .require⟩
theorem cases_9dc84a2dd00b_26 : Cases norm_9dc84a2dd00b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证规定和有关标准规范，依法开展自行监测，建立管理台账，保存完整的原始监测记录和管理台账等资料，并对监测数据的真实性和准确性负责。 -/
def norm_9dc84a2dd00b_30 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证规定和有关标准规范，依法开展自行监测，建立管理台账，保存完整的原始监测记录和管理台账等资料，并对监测数据的真实性和准确性负责", .require⟩
theorem cases_9dc84a2dd00b_30 : Cases norm_9dc84a2dd00b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　产生工业固体废物的企业事业单位和其他生产经营者应当改进生产及防治污染工艺，减少工业固体废物产生量，对生产过程中产生的工业固体废物进行综合利用。 -/
def norm_9dc84a2dd00b_34 : Norm := ⟨"产生工业固体废物的企业事业单位和其他生产经营者", "改进生产及防治污染工艺，减少工业固体废物产生量，对生产过程中产生的工业固体废物进行综合利用", .require⟩
theorem cases_9dc84a2dd00b_34 : Cases norm_9dc84a2dd00b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旗县级以上人民政府应当加强危险废物环境监管能力、利用处置能力和风险防控能力建设，确保生态环境安全。 -/
def norm_9dc84a2dd00b_35 : Norm := ⟨"旗县级以上人民政府", "加强危险废物环境监管能力、利用处置能力和风险防控能力建设，确保生态环境安全", .require⟩
theorem cases_9dc84a2dd00b_35 : Cases norm_9dc84a2dd00b_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旗县级以上人民政府应当依法推行城乡生活垃圾分类制度，统筹规划建设城乡生活垃圾分类收集、运输、处理设施和资源化利用设施，建立完善分类收集和资源化利用体系，提高生活垃圾资源化利用率。 -/
def norm_9dc84a2dd00b_40 : Norm := ⟨"旗县级以上人民政府", "依法推行城乡生活垃圾分类制度，统筹规划建设城乡生活垃圾分类收集、运输、处理设施和资源化利用设施，建立完善分类收集和资源化利用体系，提高生活垃圾资源化利用率", .require⟩
theorem cases_9dc84a2dd00b_40 : Cases norm_9dc84a2dd00b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府及其农牧等有关部门应当推广生态循环农牧业发展模式，引导区域集中养殖，科学控制化肥和农药使用量，推进农牧业废弃物资源化利用和无害化处理，防止农业面源污染。 -/
def norm_9dc84a2dd00b_41 : Norm := ⟨"各级人民政府及其农牧等有关部门", "推广生态循环农牧业发展模式，引导区域集中养殖，科学控制化肥和农药使用量，推进农牧业废弃物资源化利用和无害化处理，防止农业面源污染", .require⟩
theorem cases_9dc84a2dd00b_41 : Cases norm_9dc84a2dd00b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旗县级以上人民政府应当加强重污染天气应急响应，依据重污染天气预警等级及时启动应对预案，根据需要采取差异化分级管控等应对措施。 -/
def norm_9dc84a2dd00b_43 : Norm := ⟨"旗县级以上人民政府", "加强重污染天气应急响应，依据重污染天气预警等级及时启动应对预案，根据需要采取差异化分级管控等应对措施", .require⟩
theorem cases_9dc84a2dd00b_43 : Cases norm_9dc84a2dd00b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当依法采取有效措施，预防和治理工业生产、建筑施工、交通运输和社会生活中所产生的环境噪声污染，保护和改善生产、生活环境，保障公众健康。 -/
def norm_9dc84a2dd00b_46 : Norm := ⟨"各级人民政府", "依法采取有效措施，预防和治理工业生产、建筑施工、交通运输和社会生活中所产生的环境噪声污染，保护和改善生产、生活环境，保障公众健康", .require⟩
theorem cases_9dc84a2dd00b_46 : Cases norm_9dc84a2dd00b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　旗县级以上人民政府应当加强核与辐射安全监督管理，防治电离、电磁辐射污染。 -/
def norm_9dc84a2dd00b_47 : Norm := ⟨"旗县级以上人民政府", "加强核与辐射安全监督管理，防治电离、电磁辐射污染", .require⟩
theorem cases_9dc84a2dd00b_47 : Cases norm_9dc84a2dd00b_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当采取有效措施，促进资源节约集约和循环利用，推动绿色低碳产业发展。 -/
def norm_9dc84a2dd00b_49 : Norm := ⟨"各级人民政府", "采取有效措施，促进资源节约集约和循环利用，推动绿色低碳产业发展", .require⟩
theorem cases_9dc84a2dd00b_49 : Cases norm_9dc84a2dd00b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　国家机关和其他使用财政性资金的公共机构应当优先采购和使用节能、节水、节地、节材、节矿等有利于保护生态环境的产品、设备、设施和服务。 -/
def norm_9dc84a2dd00b_50 : Norm := ⟨"国家机关和其他使用财政性资金的公共机构", "优先采购和使用节能、节水、节地、节材、节矿等有利于保护生态环境的产品、设备、设施和服务", .require⟩
theorem cases_9dc84a2dd00b_50 : Cases norm_9dc84a2dd00b_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　自治区人民政府生态环境主管部门应当会同有关部门建设生态环境监测网络和生态环境监测数据库，建立健全监测数据共享机制，完善生态环境监测预警机制。 -/
def norm_9dc84a2dd00b_53 : Norm := ⟨"自治区人民政府生态环境主管部门", "会同有关部门建设生态环境监测网络和生态环境监测数据库，建立健全监测数据共享机制，完善生态环境监测预警机制", .require⟩
theorem cases_9dc84a2dd00b_53 : Cases norm_9dc84a2dd00b_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　旗县级以上人民政府应当建立健全生态环境应急处置机制，完善突发生态环境事件应急预案，建立健全跨部门、跨区域生态环境应急协调联动机制，提高生态环境事件防范和应急处置能力。 -/
def norm_9dc84a2dd00b_56 : Norm := ⟨"旗县级以上人民政府", "建立健全生态环境应急处置机制，完善突发生态环境事件应急预案，建立健全跨部门、跨区域生态环境应急协调联动机制，提高生态环境事件防范和应急处置能力", .require⟩
theorem cases_9dc84a2dd00b_56 : Cases norm_9dc84a2dd00b_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　自治区人民政府应当加强生态环境保护区域合作，强化生态环境资源信息共享和污染预警应急联动，推进区域生态环境保护和污染协同防治。 -/
def norm_9dc84a2dd00b_57 : Norm := ⟨"自治区人民政府", "加强生态环境保护区域合作，强化生态环境资源信息共享和污染预警应急联动，推进区域生态环境保护和污染协同防治", .require⟩
theorem cases_9dc84a2dd00b_57 : Cases norm_9dc84a2dd00b_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　旗县级以上人民政府应当落实生态环境保护目标责任制和考核评价制度，将生态环境保护目标完成情况纳入对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据。 -/
def norm_9dc84a2dd00b_61 : Norm := ⟨"旗县级以上人民政府", "落实生态环境保护目标责任制和考核评价制度，将生态环境保护目标完成情况纳入对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据", .require⟩
theorem cases_9dc84a2dd00b_61 : Cases norm_9dc84a2dd00b_61 .aligned .opposed := obligation _ _

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
-/
/- 原文节选　第五条　旗县级以上人民政府应当加强对社会科学普及工作的领导，并将其纳入国民经济和社会发展规划及年度计划，列入公共文化服务体系和精神文明建设内容。 -/
def norm_2b2d1807d4ea_5 : Norm := ⟨"旗县级以上人民政府", "加强对社会科学普及工作的领导，并将其纳入国民经济和社会发展规划及年度计划，列入公共文化服务体系和精神文明建设内容", .require⟩
theorem cases_2b2d1807d4ea_5 : Cases norm_2b2d1807d4ea_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　旗县级以上人民政府应当建立社会科学普及工作联席会议制度，统筹协调本行政区域内的社会科学普及工作，研究解决社会科学普及工作中的重要问题。 -/
def norm_2b2d1807d4ea_6 : Norm := ⟨"旗县级以上人民政府", "建立社会科学普及工作联席会议制度，统筹协调本行政区域内的社会科学普及工作，研究解决社会科学普及工作中的重要问题", .require⟩
theorem cases_2b2d1807d4ea_6 : Cases norm_2b2d1807d4ea_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗县级以上人民政府应当加强社会科学普及人才培养，建设专兼职相结合的社会科学普及队伍。 -/
def norm_2b2d1807d4ea_13 : Norm := ⟨"旗县级以上人民政府", "加强社会科学普及人才培养，建设专兼职相结合的社会科学普及队伍", .require⟩
theorem cases_2b2d1807d4ea_13 : Cases norm_2b2d1807d4ea_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级各类学校应当把社会科学普及作为素质教育的重要内容，根据学生身心特点，开展理想信念、道德情操、法治观念等内容的社会科学普及教育，培养学生正确的世界观、人生观、价值观和社会责任感，提升社会科学素养。 -/
def norm_2b2d1807d4ea_16 : Norm := ⟨"各级各类学校", "把社会科学普及作为素质教育的重要内容，根据学生身心特点，开展理想信念、道德情操、法治观念等内容的社会科学普及教育，培养学生正确的世界观、人生观、价值观和社会责任感，提升社会科学素养", .require⟩
theorem cases_2b2d1807d4ea_16 : Cases norm_2b2d1807d4ea_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得以社会科学普及的名义从事危害国家安全和利益、破坏民族团结、损害社会公共利益或者他人合法权益的活动。 -/
def norm_2b2d1807d4ea_20 : Norm := ⟨"任何单位和个人", "以社会科学普及的名义从事危害国家安全和利益、破坏民族团结、损害社会公共利益或者他人合法权益的活动", .forbid⟩
theorem cases_2b2d1807d4ea_20 : Cases norm_2b2d1807d4ea_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　旗县级以上人民政府应当根据实际需要，统筹推动公共文化服务设施共建共用管理工作，满足社会科学普及需求，加强对现有社会科学普及场所、设施的利用、维修和改造。 -/
def norm_2b2d1807d4ea_21 : Norm := ⟨"旗县级以上人民政府", "根据实际需要，统筹推动公共文化服务设施共建共用管理工作，满足社会科学普及需求，加强对现有社会科学普及场所、设施的利用、维修和改造", .require⟩
theorem cases_2b2d1807d4ea_21 : Cases norm_2b2d1807d4ea_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当利用教育、科技、文化等场所、设施，推动社会科学普及基地建设。 -/
def norm_2b2d1807d4ea_22 : Norm := ⟨"各级人民政府", "利用教育、科技、文化等场所、设施，推动社会科学普及基地建设", .require⟩
theorem cases_2b2d1807d4ea_22 : Cases norm_2b2d1807d4ea_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旗县级以上人民政府应当建立健全社会科学普及成果评价机制，将社会科学普及成果纳入哲学社会科学优秀成果奖评奖范围。 -/
def norm_2b2d1807d4ea_24 : Norm := ⟨"旗县级以上人民政府", "建立健全社会科学普及成果评价机制，将社会科学普及成果纳入哲学社会科学优秀成果奖评奖范围", .require⟩
theorem cases_2b2d1807d4ea_24 : Cases norm_2b2d1807d4ea_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府应当建立健全社会科学普及区内外交流合作机制和信息平台，吸收和借鉴社会科学普及的先进经验和优秀成果，培育和推广受众面大、社会认可度高的社会科学普及品牌，推动社会科学普及资源的有效利用和共享。 -/
def norm_2b2d1807d4ea_25 : Norm := ⟨"旗县级以上人民政府", "建立健全社会科学普及区内外交流合作机制和信息平台，吸收和借鉴社会科学普及的先进经验和优秀成果，培育和推广受众面大、社会认可度高的社会科学普及品牌，推动社会科学普及资源的有效利用和共享", .require⟩
theorem cases_2b2d1807d4ea_25 : Cases norm_2b2d1807d4ea_25 .aligned .opposed := obligation _ _

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
-/
/- 原文节选　第十八条　各级人民政府应当采取有效措施，支持科协及其所属科学技术团体开展活动。 -/
def norm_f5fc88e3f300_18 : Norm := ⟨"各级人民政府", "采取有效措施，支持科协及其所属科学技术团体开展活动", .require⟩
theorem cases_f5fc88e3f300_18 : Cases norm_f5fc88e3f300_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旗县级以上人民政府应当建立相应的工作协调机制和经费保障机制，把科协的基本建设以及科技馆、青少年科技活动中心等科普基础设施建设列入当地国民经济和社会发展规划,逐步将公民科学素质建设、科技创新和科普工作等纳入年度工作部署,统筹解决科协发展中的突出问题。 -/
def norm_f5fc88e3f300_21 : Norm := ⟨"旗县级以上人民政府", "建立相应的工作协调机制和经费保障机制，把科协的基本建设以及科技馆、青少年科技活动中心等科普基础设施建设列入当地国民经济和社会发展规划,逐步将公民科学素质建设、科技创新和科普工作等纳入年度工作部署,统筹解决科协发展中的突出问题", .require⟩
theorem cases_f5fc88e3f300_21 : Cases norm_f5fc88e3f300_21 .aligned .opposed := obligation _ _

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
-/
/- 原文节选　第六条　各级人民政府应当加强对科普工作的领导，将其纳入本地区国民经济和社会发展计划，为开展科普工作创造良好的环境和条件。 -/
def norm_f6e0eb5eba3b_6 : Norm := ⟨"各级人民政府", "加强对科普工作的领导，将其纳入本地区国民经济和社会发展计划，为开展科普工作创造良好的环境和条件", .require⟩
theorem cases_f6e0eb5eba3b_6 : Cases norm_f6e0eb5eba3b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级各类学校及其他教育机构应当把科普工作纳入素质教育计划，组织学生参加科普活动，开展科技发明、科技制作、科技考察和科技论文撰写等课外活动。 -/
def norm_f6e0eb5eba3b_10 : Norm := ⟨"各级各类学校及其他教育机构", "把科普工作纳入素质教育计划，组织学生参加科普活动，开展科技发明、科技制作、科技考察和科技论文撰写等课外活动", .require⟩
theorem cases_f6e0eb5eba3b_10 : Cases norm_f6e0eb5eba3b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农村牧区基层组织应当围绕发展农村牧区经济和建设科学文明的生产、生活方式，开展科普工作。 -/
def norm_f6e0eb5eba3b_15 : Norm := ⟨"农村牧区基层组织", "围绕发展农村牧区经济和建设科学文明的生产、生活方式，开展科普工作", .require⟩
theorem cases_f6e0eb5eba3b_15 : Cases norm_f6e0eb5eba3b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当重点扶持农村牧区、边远地区的科普工作。 -/
def norm_f6e0eb5eba3b_17 : Norm := ⟨"各级人民政府", "重点扶持农村牧区、边远地区的科普工作", .require⟩
theorem cases_f6e0eb5eba3b_17 : Cases norm_f6e0eb5eba3b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旗县级以上人民政府应当按照本辖区常住人口每人每年不低于0.3元的标准，将科普经费列入本级财政预算，及时划拨，专款专用，并随着财政收入的增长逐步增加。 -/
def norm_f6e0eb5eba3b_19 : Norm := ⟨"旗县级以上人民政府", "按照本辖区常住人口每人每年不低于0.3元的标准，将科普经费列入本级财政预算，及时划拨，专款专用，并随着财政收入的增长逐步增加", .require⟩
theorem cases_f6e0eb5eba3b_19 : Cases norm_f6e0eb5eba3b_19 .aligned .opposed := obligation _ _

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
-/
/- 原文节选　第五条　旗县级以上人民政府应当将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，将老龄事业经费列入本级财政预算，建立与老年人口增长和经济社会发展水平相适应的经费保障机制，并将老龄工作纳入政府工作计划和目标考核体系。 -/
def norm_bbafc62abd6b_5 : Norm := ⟨"旗县级以上人民政府", "将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，将老龄事业经费列入本级财政预算，建立与老年人口增长和经济社会发展水平相适应的经费保障机制，并将老龄工作纳入政府工作计划和目标考核体系", .require⟩
theorem cases_bbafc62abd6b_5 : Cases norm_bbafc62abd6b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　旗县级以上人民政府应当定期向本级人民代表大会常务委员会报告老年人权益保障工作的基本情况。 -/
def norm_bbafc62abd6b_6 : Norm := ⟨"旗县级以上人民政府", "定期向本级人民代表大会常务委员会报告老年人权益保障工作的基本情况", .require⟩
theorem cases_bbafc62abd6b_6 : Cases norm_bbafc62abd6b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和有关部门应当加强法治宣传，增强老年人依法维护自身合法权益的意识和能力，支持和保障老年人依法维护自身的合法权益。 -/
def norm_bbafc62abd6b_8 : Norm := ⟨"各级人民政府和有关部门", "加强法治宣传，增强老年人依法维护自身合法权益的意识和能力，支持和保障老年人依法维护自身的合法权益", .require⟩
theorem cases_bbafc62abd6b_8 : Cases norm_bbafc62abd6b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当按照国家有关规定保障赡养人探亲休假的权利。 -/
def norm_bbafc62abd6b_15 : Norm := ⟨"用人单位", "按照国家有关规定保障赡养人探亲休假的权利", .require⟩
theorem cases_bbafc62abd6b_15 : Cases norm_bbafc62abd6b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旗县级以上人民政府应当通过购买服务、财政补贴等方式鼓励社会力量和养老机构建设小型化、连锁化社区养老机构，满足老年人就近养老需求，为亲属照护探视提供便利。 -/
def norm_bbafc62abd6b_17 : Norm := ⟨"旗县级以上人民政府", "通过购买服务、财政补贴等方式鼓励社会力量和养老机构建设小型化、连锁化社区养老机构，满足老年人就近养老需求，为亲属照护探视提供便利", .require⟩
theorem cases_bbafc62abd6b_17 : Cases norm_bbafc62abd6b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县级以上人民政府应当加强养老服务信息平台建设，对接老年人供求信息，提供餐饮家政、紧急救援、物品代购、服务缴费等老年人需要的服务项目。 -/
def norm_bbafc62abd6b_18 : Norm := ⟨"旗县级以上人民政府", "加强养老服务信息平台建设，对接老年人供求信息，提供餐饮家政、紧急救援、物品代购、服务缴费等老年人需要的服务项目", .require⟩
theorem cases_bbafc62abd6b_18 : Cases norm_bbafc62abd6b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旗县级以上人民政府应当统筹相关政策、资金，利用农村集体经济组织所有的土地和房屋，建设农村互助幸福院、养老服务站点等，为农民就近提供养老服务。 -/
def norm_bbafc62abd6b_19 : Norm := ⟨"旗县级以上人民政府", "统筹相关政策、资金，利用农村集体经济组织所有的土地和房屋，建设农村互助幸福院、养老服务站点等，为农民就近提供养老服务", .require⟩
theorem cases_bbafc62abd6b_19 : Cases norm_bbafc62abd6b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　政府投资兴办的养老机构应当为特困供养人员中的老年人提供无偿供养和护理服务，优先收住计划生育特殊家庭的老年人。 -/
def norm_bbafc62abd6b_22 : Norm := ⟨"政府投资兴办的养老机构", "为特困供养人员中的老年人提供无偿供养和护理服务，优先收住计划生育特殊家庭的老年人", .require⟩
theorem cases_bbafc62abd6b_22 : Cases norm_bbafc62abd6b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗县级以上人民政府应当推动医疗卫生和养老服务相结合，统筹考虑医养结合机构发展需要，合理规划布局，完善政策支持，加强人才培养，强化信息支撑，保障老年人的健康养老服务需求。 -/
def norm_bbafc62abd6b_23 : Norm := ⟨"旗县级以上人民政府", "推动医疗卫生和养老服务相结合，统筹考虑医养结合机构发展需要，合理规划布局，完善政策支持，加强人才培养，强化信息支撑，保障老年人的健康养老服务需求", .require⟩
theorem cases_bbafc62abd6b_23 : Cases norm_bbafc62abd6b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旗县级以上人民政府应当建立老年人高龄津贴制度，并根据经济社会发展情况适度扩大高龄津贴的发放范围和提高津贴标准。 -/
def norm_bbafc62abd6b_28 : Norm := ⟨"旗县级以上人民政府", "建立老年人高龄津贴制度，并根据经济社会发展情况适度扩大高龄津贴的发放范围和提高津贴标准", .require⟩
theorem cases_bbafc62abd6b_28 : Cases norm_bbafc62abd6b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　旗县级以上人民政府应当建立健全老年人意外伤害保险和长期护理保险制度，为老年人免费购买人身意外伤害保险，并对符合条件的失能或者半失能老年人给予护理补贴。 -/
def norm_bbafc62abd6b_29 : Norm := ⟨"旗县级以上人民政府", "建立健全老年人意外伤害保险和长期护理保险制度，为老年人免费购买人身意外伤害保险，并对符合条件的失能或者半失能老年人给予护理补贴", .require⟩
theorem cases_bbafc62abd6b_29 : Cases norm_bbafc62abd6b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旗县级以上人民政府应当加大对贫困老年人的扶贫救助力度，实现单一生活救助向多样化综合救助转变，建立和完善以最低生活保障、特困供养、自然灾害救助为基础，以医疗、住房等专项救助为支撑，以临时救助、社会帮扶为补充的多层次救助体系。 -/
def norm_bbafc62abd6b_30 : Norm := ⟨"旗县级以上人民政府", "加大对贫困老年人的扶贫救助力度，实现单一生活救助向多样化综合救助转变，建立和完善以最低生活保障、特困供养、自然灾害救助为基础，以医疗、住房等专项救助为支撑，以临时救助、社会帮扶为补充的多层次救助体系", .require⟩
theorem cases_bbafc62abd6b_30 : Cases norm_bbafc62abd6b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　旗县级以上人民政府应当对计划生育特殊家庭的老年人发放特别扶助金，并根据经济社会发展情况适时予以调整。 -/
def norm_bbafc62abd6b_31 : Norm := ⟨"旗县级以上人民政府", "对计划生育特殊家庭的老年人发放特别扶助金，并根据经济社会发展情况适时予以调整", .require⟩
theorem cases_bbafc62abd6b_31 : Cases norm_bbafc62abd6b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旗县级以上人民政府应当为老年人参与社会发展创造条件，支持老年人参加自愿服务活动，保障老年人依法参与社会管理和社会活动。 -/
def norm_bbafc62abd6b_32 : Norm := ⟨"旗县级以上人民政府", "为老年人参与社会发展创造条件，支持老年人参加自愿服务活动，保障老年人依法参与社会管理和社会活动", .require⟩
theorem cases_bbafc62abd6b_32 : Cases norm_bbafc62abd6b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　旗县级以上人民政府应当加强对老年教育的统筹规划，把老年教育纳入终身教育体系，鼓励社会力量参与老年教育。 -/
def norm_bbafc62abd6b_34 : Norm := ⟨"旗县级以上人民政府", "加强对老年教育的统筹规划，把老年教育纳入终身教育体系，鼓励社会力量参与老年教育", .require⟩
theorem cases_bbafc62abd6b_34 : Cases norm_bbafc62abd6b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旗县级以上人民政府应当将老年体育纳入全民健身实施计划，增加对老年体育投入，建设、改造城乡社区体育活动场所，满足老年人就近体育健身等需要。 -/
def norm_bbafc62abd6b_35 : Norm := ⟨"旗县级以上人民政府", "将老年体育纳入全民健身实施计划，增加对老年体育投入，建设、改造城乡社区体育活动场所，满足老年人就近体育健身等需要", .require⟩
theorem cases_bbafc62abd6b_35 : Cases norm_bbafc62abd6b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　旗县级以上人民政府应当依据国家相关规定，制定养老服务业的优惠政策，对养老机构、社会组织和家政、物业等企业从事养老服务在税收、行政事业性收费等方面给予减免。 -/
def norm_bbafc62abd6b_36 : Norm := ⟨"旗县级以上人民政府", "依据国家相关规定，制定养老服务业的优惠政策，对养老机构、社会组织和家政、物业等企业从事养老服务在税收、行政事业性收费等方面给予减免", .require⟩
theorem cases_bbafc62abd6b_36 : Cases norm_bbafc62abd6b_36 .aligned .opposed := obligation _ _

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
-/
/- 原文节选　第四条　旗县级以上人民政府应当将草原的保护、建设和利用纳入国民经济和社会发展规划，草原保护和管理工作所需经费列入本级财政预算。 -/
def norm_0a9b6a3c3d84_4 : Norm := ⟨"旗县级以上人民政府", "将草原的保护、建设和利用纳入国民经济和社会发展规划，草原保护和管理工作所需经费列入本级财政预算", .require⟩
theorem cases_0a9b6a3c3d84_4 : Cases norm_0a9b6a3c3d84_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强对草原保护、建设和合理利用的宣传教育，增强全社会保护草原的意识，营造关心、支持、参与草原保护和管理的良好社会氛围。 -/
def norm_0a9b6a3c3d84_8 : Norm := ⟨"各级人民政府", "加强对草原保护、建设和合理利用的宣传教育，增强全社会保护草原的意识，营造关心、支持、参与草原保护和管理的良好社会氛围", .require⟩
theorem cases_0a9b6a3c3d84_8 : Cases norm_0a9b6a3c3d84_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旗县级以上人民政府应当增加草原建设投入，加大保护修复力度，建立草原建设成果长效管护机制，持续提升草原生态系统质量。 -/
def norm_0a9b6a3c3d84_19 : Norm := ⟨"旗县级以上人民政府", "增加草原建设投入，加大保护修复力度，建立草原建设成果长效管护机制，持续提升草原生态系统质量", .require⟩
theorem cases_0a9b6a3c3d84_19 : Cases norm_0a9b6a3c3d84_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旗县级以上人民政府应当按照草原保护、建设、利用规划加强草种繁育基地建设，鼓励选育、引进、推广优良草品种，提高草种储备、供给能力和水平。 -/
def norm_0a9b6a3c3d84_21 : Norm := ⟨"旗县级以上人民政府", "按照草原保护、建设、利用规划加强草种繁育基地建设，鼓励选育、引进、推广优良草品种，提高草种储备、供给能力和水平", .require⟩
theorem cases_0a9b6a3c3d84_21 : Cases norm_0a9b6a3c3d84_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当按照草原保护、建设、利用规划，划定治理区，统筹资金、技术、人力等资源开展退化、沙化、盐碱化和水土流失的草原治理。 -/
def norm_0a9b6a3c3d84_23 : Norm := ⟨"各级人民政府", "按照草原保护、建设、利用规划，划定治理区，统筹资金、技术、人力等资源开展退化、沙化、盐碱化和水土流失的草原治理", .require⟩
theorem cases_0a9b6a3c3d84_23 : Cases norm_0a9b6a3c3d84_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旗县级以上人民政府应当提升科技支撑能力，加强草原科学研究、技术推广，支持高等院校、科研院所和技术推广单位等开展草原生态建设和保护的研究，推进草原科研成果的转化和推广应用。 -/
def norm_0a9b6a3c3d84_24 : Norm := ⟨"旗县级以上人民政府", "提升科技支撑能力，加强草原科学研究、技术推广，支持高等院校、科研院所和技术推广单位等开展草原生态建设和保护的研究，推进草原科研成果的转化和推广应用", .require⟩
theorem cases_0a9b6a3c3d84_24 : Cases norm_0a9b6a3c3d84_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当加强草原生态环境的管理，防止废水、废气、废渣及其他污染源对草原的污染。 -/
def norm_0a9b6a3c3d84_35 : Norm := ⟨"各级人民政府", "加强草原生态环境的管理，防止废水、废气、废渣及其他污染源对草原的污染", .require⟩
theorem cases_0a9b6a3c3d84_35 : Cases norm_0a9b6a3c3d84_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当建立草原防灭火责任制，规定草原防火期，制定草原防灭火预案，切实做好草原火灾的预防和扑救工作。 -/
def norm_0a9b6a3c3d84_41 : Norm := ⟨"各级人民政府", "建立草原防灭火责任制，规定草原防火期，制定草原防灭火预案，切实做好草原火灾的预防和扑救工作", .require⟩
theorem cases_0a9b6a3c3d84_41 : Cases norm_0a9b6a3c3d84_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旗县级以上人民政府应当做好草原鼠害、病虫害和毒害草等草原有害生物防治的组织管理工作。 -/
def norm_0a9b6a3c3d84_42 : Norm := ⟨"旗县级以上人民政府", "做好草原鼠害、病虫害和毒害草等草原有害生物防治的组织管理工作", .require⟩
theorem cases_0a9b6a3c3d84_42 : Cases norm_0a9b6a3c3d84_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　旗县级以上人民政府草原行政主管部门应当规范打草场管理，对割草期、采种期、留茬高度、采割强度、轮割轮采、预留草籽带等作出明确规定，加强监督检查。 -/
def norm_0a9b6a3c3d84_47 : Norm := ⟨"旗县级以上人民政府草原行政主管部门", "规范打草场管理，对割草期、采种期、留茬高度、采割强度、轮割轮采、预留草籽带等作出明确规定，加强监督检查", .require⟩
theorem cases_0a9b6a3c3d84_47 : Cases norm_0a9b6a3c3d84_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当立足草原资源禀赋和环境承载能力，因地制宜发展优势特色产业，支持草原畜牧业转型升级，提升草种供给能力和天然草原生产能力。 -/
def norm_0a9b6a3c3d84_53 : Norm := ⟨"各级人民政府", "立足草原资源禀赋和环境承载能力，因地制宜发展优势特色产业，支持草原畜牧业转型升级，提升草种供给能力和天然草原生产能力", .require⟩
theorem cases_0a9b6a3c3d84_53 : Cases norm_0a9b6a3c3d84_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　旗县级人民政府应当加强执法队伍建设，提高草原监督检查人员的政治、业务素质。 -/
def norm_0a9b6a3c3d84_54 : Norm := ⟨"旗县级人民政府", "加强执法队伍建设，提高草原监督检查人员的政治、业务素质", .require⟩
theorem cases_0a9b6a3c3d84_54 : Cases norm_0a9b6a3c3d84_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　旗县级以上人民政府草原行政主管部门应当加强智慧草原建设，运用遥感监测、无人机巡查等信息化手段，提高草原监管水平，提升监管效能。 -/
def norm_0a9b6a3c3d84_59 : Norm := ⟨"旗县级以上人民政府草原行政主管部门", "加强智慧草原建设，运用遥感监测、无人机巡查等信息化手段，提高草原监管水平，提升监管效能", .require⟩
theorem cases_0a9b6a3c3d84_59 : Cases norm_0a9b6a3c3d84_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　旗县级以上人民政府草原行政主管部门和有关部门应当建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，对投诉、举报依法及时处理。 -/
def norm_0a9b6a3c3d84_60 : Norm := ⟨"旗县级以上人民政府草原行政主管部门和有关部门", "建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，对投诉、举报依法及时处理", .require⟩
theorem cases_0a9b6a3c3d84_60 : Cases norm_0a9b6a3c3d84_60 .aligned .opposed := obligation _ _

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
-/
/- 原文节选　第五条　沙化土地所在地区的旗县级以上人民政府应当将防沙治沙纳入国民经济和社会发展规划，实行政府行政领导防沙治沙任期目标责任考核奖惩制度，向同级人民代表大会及其常务委员会报告防沙治沙工作情况。 -/
def norm_25760ed43daa_5 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "将防沙治沙纳入国民经济和社会发展规划，实行政府行政领导防沙治沙任期目标责任考核奖惩制度，向同级人民代表大会及其常务委员会报告防沙治沙工作情况", .require⟩
theorem cases_25760ed43daa_5 : Cases norm_25760ed43daa_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旗县级以上人民政府应当坚持科学防沙治沙，加大防沙治沙科技投入，支持开展防沙治沙科学研究、技术推广和成果转化应用，加强防沙治沙专业人才培养和引进，提高防沙治沙科学技术水平。 -/
def norm_25760ed43daa_8 : Norm := ⟨"旗县级以上人民政府", "坚持科学防沙治沙，加大防沙治沙科技投入，支持开展防沙治沙科学研究、技术推广和成果转化应用，加强防沙治沙专业人才培养和引进，提高防沙治沙科学技术水平", .require⟩
theorem cases_25760ed43daa_8 : Cases norm_25760ed43daa_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　沙化土地所在地区的各级人民政府应当组织有关部门开展防沙治沙知识的宣传教育，增强公民的防沙治沙意识，提高公民防沙治沙的能力。 -/
def norm_25760ed43daa_9 : Norm := ⟨"沙化土地所在地区的各级人民政府", "组织有关部门开展防沙治沙知识的宣传教育，增强公民的防沙治沙意识，提高公民防沙治沙的能力", .require⟩
theorem cases_25760ed43daa_9 : Cases norm_25760ed43daa_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自治区人民政府应当依据全国防沙治沙规划，组织林业草原、发展改革、财政、自然资源、生态环境、水行政、农牧等部门编制自治区防沙治沙规划，报国务院或者国务院指定的有关部门批准后实施。 -/
def norm_25760ed43daa_11 : Norm := ⟨"自治区人民政府", "依据全国防沙治沙规划，组织林业草原、发展改革、财政、自然资源、生态环境、水行政、农牧等部门编制自治区防沙治沙规划，报国务院或者国务院指定的有关部门批准后实施", .require⟩
theorem cases_25760ed43daa_11 : Cases norm_25760ed43daa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旗县级以上人民政府应当制定重大沙尘暴灾害应急预案，建立健全突发沙尘暴灾害的监测、预报、预防和灾后救援的组织管理和紧急处置机制。 -/
def norm_25760ed43daa_17 : Norm := ⟨"旗县级以上人民政府", "制定重大沙尘暴灾害应急预案，建立健全突发沙尘暴灾害的监测、预报、预防和灾后救援的组织管理和紧急处置机制", .require⟩
theorem cases_25760ed43daa_17 : Cases norm_25760ed43daa_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强草原管理和建设，严格落实基本草原保护制度、草畜平衡和禁牧休牧制度，防止草原退化、沙化、盐渍化。 -/
def norm_25760ed43daa_18 : Norm := ⟨"各级人民政府", "加强草原管理和建设，严格落实基本草原保护制度、草畜平衡和禁牧休牧制度，防止草原退化、沙化、盐渍化", .require⟩
theorem cases_25760ed43daa_18 : Cases norm_25760ed43daa_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旗县级以上人民政府应当统筹推进耕地质量保护提升和退化、沙化、盐渍化农田生态修复，组织农民和农业生产经营组织采取保护性耕作、轮作等措施，提升耕地质量和农田生态系统服务功能。 -/
def norm_25760ed43daa_19 : Norm := ⟨"旗县级以上人民政府", "统筹推进耕地质量保护提升和退化、沙化、盐渍化农田生态修复，组织农民和农业生产经营组织采取保护性耕作、轮作等措施，提升耕地质量和农田生态系统服务功能", .require⟩
theorem cases_25760ed43daa_19 : Cases norm_25760ed43daa_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旗县级以上人民政府应当加强沙区湿地保护，采取有效措施，落实湿地面积总量管控目标要求，发挥湿地生态功能，防止土地退化、沙化、盐渍化。 -/
def norm_25760ed43daa_20 : Norm := ⟨"旗县级以上人民政府", "加强沙区湿地保护，采取有效措施，落实湿地面积总量管控目标要求，发挥湿地生态功能，防止土地退化、沙化、盐渍化", .require⟩
theorem cases_25760ed43daa_20 : Cases norm_25760ed43daa_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当推广节水技术，实施高效节水灌溉，大力发展节水林草，科学选择植被恢复模式，合理配置林草植被类型和密度，保障生态用水，提高用水效率。 -/
def norm_25760ed43daa_23 : Norm := ⟨"各级人民政府", "推广节水技术，实施高效节水灌溉，大力发展节水林草，科学选择植被恢复模式，合理配置林草植被类型和密度，保障生态用水，提高用水效率", .require⟩
theorem cases_25760ed43daa_23 : Cases norm_25760ed43daa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　沙化土地所在地区的旗县级以上人民政府应当按照防沙治沙规划，划出一定比例的土地，因地制宜地营造防风固沙林网、林带，种植多年生灌木和草本植物。 -/
def norm_25760ed43daa_24 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "按照防沙治沙规划，划出一定比例的土地，因地制宜地营造防风固沙林网、林带，种植多年生灌木和草本植物", .require⟩
theorem cases_25760ed43daa_24 : Cases norm_25760ed43daa_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　沙化土地所在地区的旗县级以上人民政府应当加强典型荒漠生态系统保护，依法将沙化土地上具有特殊生态和景观价值的沙漠、戈壁、雅丹、古迹，以及典型自然人文景观、沙生植被、珍贵濒危野生动物集中分布的区域纳入自然保护地体系。 -/
def norm_25760ed43daa_27 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "加强典型荒漠生态系统保护，依法将沙化土地上具有特殊生态和景观价值的沙漠、戈壁、雅丹、古迹，以及典型自然人文景观、沙生植被、珍贵濒危野生动物集中分布的区域纳入自然保护地体系", .require⟩
theorem cases_25760ed43daa_27 : Cases norm_25760ed43daa_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　沙化土地所在地区的各级人民政府应当按照防沙治沙规划，组织有关部门、单位和个人，因地制宜采取人工造林种草、飞播造林种草、封沙育林育草和合理调配生态用水等措施，恢复和增加植被，治理已经沙化的土地。 -/
def norm_25760ed43daa_30 : Norm := ⟨"沙化土地所在地区的各级人民政府", "按照防沙治沙规划，组织有关部门、单位和个人，因地制宜采取人工造林种草、飞播造林种草、封沙育林育草和合理调配生态用水等措施，恢复和增加植被，治理已经沙化的土地", .require⟩
theorem cases_25760ed43daa_30 : Cases norm_25760ed43daa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　沙化土地所在地区的各级人民政府应当对沙化草原因地制宜采取生物和工程措施，改善草原生态功能。 -/
def norm_25760ed43daa_32 : Norm := ⟨"沙化土地所在地区的各级人民政府", "对沙化草原因地制宜采取生物和工程措施，改善草原生态功能", .require⟩
theorem cases_25760ed43daa_32 : Cases norm_25760ed43daa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　沙化土地所在地区的各级人民政府应当对沙化耕地因地制宜采取轮作、秸秆还田、培肥地力以及冬春季免耕留茬等保护性耕作措施和高标准农田建设，防止土地持续沙化。 -/
def norm_25760ed43daa_33 : Norm := ⟨"沙化土地所在地区的各级人民政府", "对沙化耕地因地制宜采取轮作、秸秆还田、培肥地力以及冬春季免耕留茬等保护性耕作措施和高标准农田建设，防止土地持续沙化", .require⟩
theorem cases_25760ed43daa_33 : Cases norm_25760ed43daa_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　沙化土地所在地区的各级人民政府应当对水土流失地区，以小流域治理为单元，采取生物和工程措施进行综合治理，保护和增强区域水土保持功能。 -/
def norm_25760ed43daa_34 : Norm := ⟨"沙化土地所在地区的各级人民政府", "对水土流失地区，以小流域治理为单元，采取生物和工程措施进行综合治理，保护和增强区域水土保持功能", .require⟩
theorem cases_25760ed43daa_34 : Cases norm_25760ed43daa_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　沙化土地所在地区的旗县级以上人民政府应当组织气象主管机构根据气候条件，依法开展人工增雨雪作业，促进沙化土地生态保护和修复。 -/
def norm_25760ed43daa_35 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "组织气象主管机构根据气候条件，依法开展人工增雨雪作业，促进沙化土地生态保护和修复", .require⟩
theorem cases_25760ed43daa_35 : Cases norm_25760ed43daa_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　沙化土地所在地区的各级人民政府应当因地制宜，推广应用集生态修复、产业发展、民生改善为一体的光伏治沙、以路治沙等治沙模式，改善荒漠生态环境。 -/
def norm_25760ed43daa_42 : Norm := ⟨"沙化土地所在地区的各级人民政府", "因地制宜，推广应用集生态修复、产业发展、民生改善为一体的光伏治沙、以路治沙等治沙模式，改善荒漠生态环境", .require⟩
theorem cases_25760ed43daa_42 : Cases norm_25760ed43daa_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当遵循自然规律和经济规律，结合当地资源禀赋和市场需求，适度有序发展节水、低碳、环保型特色沙产业。 -/
def norm_25760ed43daa_43 : Norm := ⟨"各级人民政府", "遵循自然规律和经济规律，结合当地资源禀赋和市场需求，适度有序发展节水、低碳、环保型特色沙产业", .require⟩
theorem cases_25760ed43daa_43 : Cases norm_25760ed43daa_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　沙化土地所在地区的旗县级以上人民政府应当合理利用沙地资源，推动中药材、优质牧草、木本粮油、特色林果等优势产业发展，推进沙区林草系列产品精深加工。 -/
def norm_25760ed43daa_44 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "合理利用沙地资源，推动中药材、优质牧草、木本粮油、特色林果等优势产业发展，推进沙区林草系列产品精深加工", .require⟩
theorem cases_25760ed43daa_44 : Cases norm_25760ed43daa_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　沙化土地所在地区的各级人民政府应当根据当地生态环境承载能力，合理开发集沙漠治理、教育科研、休闲旅游于一体的生态项目，为社会提供科研、教育、体验、游憩等公共服务。 -/
def norm_25760ed43daa_45 : Norm := ⟨"沙化土地所在地区的各级人民政府", "根据当地生态环境承载能力，合理开发集沙漠治理、教育科研、休闲旅游于一体的生态项目，为社会提供科研、教育、体验、游憩等公共服务", .require⟩
theorem cases_25760ed43daa_45 : Cases norm_25760ed43daa_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　沙化土地所在地区的旗县级以上人民政府应当按照国家有关规定，科学布局光伏治沙产业，支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目。 -/
def norm_25760ed43daa_46 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "按照国家有关规定，科学布局光伏治沙产业，支持在沙漠、戈壁、荒漠合理有序开发风能、太阳能等新能源项目", .require⟩
theorem cases_25760ed43daa_46 : Cases norm_25760ed43daa_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　沙化土地所在地区的旗县级以上人民政府应当在本级财政预算中按照防沙治沙规划通过项目预算安排资金，用于本级人民政府确定的防沙治沙工程。 -/
def norm_25760ed43daa_49 : Norm := ⟨"沙化土地所在地区的旗县级以上人民政府", "在本级财政预算中按照防沙治沙规划通过项目预算安排资金，用于本级人民政府确定的防沙治沙工程", .require⟩
theorem cases_25760ed43daa_49 : Cases norm_25760ed43daa_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　自治区人民政府应当制定优惠政策，鼓励和支持单位和个人防沙治沙。 -/
def norm_25760ed43daa_50 : Norm := ⟨"自治区人民政府", "制定优惠政策，鼓励和支持单位和个人防沙治沙", .require⟩
theorem cases_25760ed43daa_50 : Cases norm_25760ed43daa_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　旗县级以上人民政府应当建立健全生态保护补偿工作的相关机制，构建稳定的生态保护补偿资金投入机制，科学制定森林、草原、湿地、荒漠、水土保持等生态保护补偿标准。 -/
def norm_25760ed43daa_51 : Norm := ⟨"旗县级以上人民政府", "建立健全生态保护补偿工作的相关机制，构建稳定的生态保护补偿资金投入机制，科学制定森林、草原、湿地、荒漠、水土保持等生态保护补偿标准", .require⟩
theorem cases_25760ed43daa_51 : Cases norm_25760ed43daa_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　自治区人民政府应当加强防沙治沙区域合作机制建设，推动防沙治沙跨区域、跨流域联防联治。 -/
def norm_25760ed43daa_54 : Norm := ⟨"自治区人民政府", "加强防沙治沙区域合作机制建设，推动防沙治沙跨区域、跨流域联防联治", .require⟩
theorem cases_25760ed43daa_54 : Cases norm_25760ed43daa_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　自治区人民政府应当拓宽防沙治沙工作对外交流合作渠道，提升防沙治沙工作国际化水平。 -/
def norm_25760ed43daa_55 : Norm := ⟨"自治区人民政府", "拓宽防沙治沙工作对外交流合作渠道，提升防沙治沙工作国际化水平", .require⟩
theorem cases_25760ed43daa_55 : Cases norm_25760ed43daa_55 .aligned .opposed := obligation _ _

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
-/
/- 原文节选　第五条　旗县级以上人民代表大会常务委员会应当加强预算联网监督系统建设，充分发挥预算联网监督系统功能，增强预算监督实效。 -/
def norm_2d1d29bf5950_5 : Norm := ⟨"旗县级以上人民代表大会常务委员会", "加强预算联网监督系统建设，充分发挥预算联网监督系统功能，增强预算监督实效", .require⟩
theorem cases_2d1d29bf5950_5 : Cases norm_2d1d29bf5950_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强预算绩效管理工作，建立完善预算绩效评价结果与预算安排和政策调整挂钩机制。 -/
def norm_2d1d29bf5950_12 : Norm := ⟨"各级人民政府", "加强预算绩效管理工作，建立完善预算绩效评价结果与预算安排和政策调整挂钩机制", .require⟩
theorem cases_2d1d29bf5950_12 : Cases norm_2d1d29bf5950_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗县级以上人民政府财政部门应当定期向本级人民代表大会财政经济委员会或者常务委员会预算工作机构书面报告政府债务管理情况。 -/
def norm_2d1d29bf5950_13 : Norm := ⟨"旗县级以上人民政府财政部门", "定期向本级人民代表大会财政经济委员会或者常务委员会预算工作机构书面报告政府债务管理情况", .require⟩
theorem cases_2d1d29bf5950_13 : Cases norm_2d1d29bf5950_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府及相关部门应当按照法律、法规规定的内容、程序、方式、时限，公开预算决算信息、审计工作报告、审计查出问题整改情况报告，接受社会监督。 -/
def norm_2d1d29bf5950_14 : Norm := ⟨"各级人民政府及相关部门", "按照法律、法规规定的内容、程序、方式、时限，公开预算决算信息、审计工作报告、审计查出问题整改情况报告，接受社会监督", .require⟩
theorem cases_2d1d29bf5950_14 : Cases norm_2d1d29bf5950_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旗县级以上人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案连同重点审查的部门预算草案、开发区（园区）预算草案一并提交本级人民代表大会财政经济委员会进行初步审查。 -/
def norm_2d1d29bf5950_17 : Norm := ⟨"旗县级以上人民政府财政部门", "在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案连同重点审查的部门预算草案、开发区（园区）预算草案一并提交本级人民代表大会财政经济委员会进行初步审查", .require⟩
theorem cases_2d1d29bf5950_17 : Cases norm_2d1d29bf5950_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旗县级以上人民代表大会常务委员会应当将预算执行情况报告的审议意见交由本级人民政府研究处理。 -/
def norm_2d1d29bf5950_32 : Norm := ⟨"旗县级以上人民代表大会常务委员会", "将预算执行情况报告的审议意见交由本级人民政府研究处理", .require⟩
theorem cases_2d1d29bf5950_32 : Cases norm_2d1d29bf5950_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　旗县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会财政经济委员会进行初步审查或者送交本级人民代表大会常务委员会预算工作机构征求意见。 -/
def norm_2d1d29bf5950_34 : Norm := ⟨"旗县级以上人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会财政经济委员会进行初步审查或者送交本级人民代表大会常务委员会预算工作机构征求意见", .require⟩
theorem cases_2d1d29bf5950_34 : Cases norm_2d1d29bf5950_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旗县级以上人民政府审计部门应当在本级人民代表大会常务委员会举行会议审查和批准本级决算草案前，向本级人民代表大会财政经济委员会或者常务委员会预算工作机构报告上一年度本级预算执行和其他财政收支的审计结果，并提供相应资料。 -/
def norm_2d1d29bf5950_40 : Norm := ⟨"旗县级以上人民政府审计部门", "在本级人民代表大会常务委员会举行会议审查和批准本级决算草案前，向本级人民代表大会财政经济委员会或者常务委员会预算工作机构报告上一年度本级预算执行和其他财政收支的审计结果，并提供相应资料", .require⟩
theorem cases_2d1d29bf5950_40 : Cases norm_2d1d29bf5950_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旗县级以上人民政府应当建立健全审计结果综合运用机制，将审计结果及整改情况作为考核、奖惩、问责及预算安排的重要依据。 -/
def norm_2d1d29bf5950_42 : Norm := ⟨"旗县级以上人民政府", "建立健全审计结果综合运用机制，将审计结果及整改情况作为考核、奖惩、问责及预算安排的重要依据", .require⟩
theorem cases_2d1d29bf5950_42 : Cases norm_2d1d29bf5950_42 .aligned .opposed := obligation _ _

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
-/
/- 原文节选　第四条　旗县级以上人民政府应当加强对专利促进与保护工作的领导，统筹解决专利促进与保护工作中的重大问题。 -/
def norm_732d5ae21aba_4 : Norm := ⟨"旗县级以上人民政府", "加强对专利促进与保护工作的领导，统筹解决专利促进与保护工作中的重大问题", .require⟩
theorem cases_732d5ae21aba_4 : Cases norm_732d5ae21aba_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　自治区人民政府应当加强专利促进与保护区域合作机制建设，推动专利促进与保护跨区域合作，开展纠纷解决、信息共享、学术研究、人才培养等工作。 -/
def norm_732d5ae21aba_6 : Norm := ⟨"自治区人民政府", "加强专利促进与保护区域合作机制建设，推动专利促进与保护跨区域合作，开展纠纷解决、信息共享、学术研究、人才培养等工作", .require⟩
theorem cases_732d5ae21aba_6 : Cases norm_732d5ae21aba_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旗县级以上人民政府应当将专利促进与保护工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_732d5ae21aba_7 : Norm := ⟨"旗县级以上人民政府", "将专利促进与保护工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_732d5ae21aba_7 : Cases norm_732d5ae21aba_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　自治区人民政府管理专利工作的部门应当将专利创新、运用以及保护等内容纳入知识产权考核评价体系。 -/
def norm_732d5ae21aba_8 : Norm := ⟨"自治区人民政府管理专利工作的部门", "将专利创新、运用以及保护等内容纳入知识产权考核评价体系", .require⟩
theorem cases_732d5ae21aba_8 : Cases norm_732d5ae21aba_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　旗县级以上人民政府及有关部门应当加强专利宣传教育工作，普及专利法律、法规及有关知识，提升全社会专利促进与保护意识。 -/
def norm_732d5ae21aba_9 : Norm := ⟨"旗县级以上人民政府及有关部门", "加强专利宣传教育工作，普及专利法律、法规及有关知识，提升全社会专利促进与保护意识", .require⟩
theorem cases_732d5ae21aba_9 : Cases norm_732d5ae21aba_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　旗县级以上人民政府应当按照国家和自治区有关规定，对在专利促进与保护工作中做出突出贡献的单位和个人，给予表彰和奖励。 -/
def norm_732d5ae21aba_10 : Norm := ⟨"旗县级以上人民政府", "按照国家和自治区有关规定，对在专利促进与保护工作中做出突出贡献的单位和个人，给予表彰和奖励", .require⟩
theorem cases_732d5ae21aba_10 : Cases norm_732d5ae21aba_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　旗县级以上人民政府及有关部门应当综合运用财政、人才、产业、科技、税收、金融等政策措施，建立健全以企业为主体、市场为导向、产学研服相结合的专利创造与运用机制。 -/
def norm_732d5ae21aba_11 : Norm := ⟨"旗县级以上人民政府及有关部门", "综合运用财政、人才、产业、科技、税收、金融等政策措施，建立健全以企业为主体、市场为导向、产学研服相结合的专利创造与运用机制", .require⟩
theorem cases_732d5ae21aba_11 : Cases norm_732d5ae21aba_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自治区人民政府应当制定并组织实施专利人才引进和培养计划，促进专利人才向职业化、专业化和市场化方向发展。 -/
def norm_732d5ae21aba_13 : Norm := ⟨"自治区人民政府", "制定并组织实施专利人才引进和培养计划，促进专利人才向职业化、专业化和市场化方向发展", .require⟩
theorem cases_732d5ae21aba_13 : Cases norm_732d5ae21aba_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人力资源和社会保障部门与有关行业主管部门应当将专利的创造、转化情况纳入专业技术人员职称评价内容。 -/
def norm_732d5ae21aba_15 : Norm := ⟨"人力资源和社会保障部门与有关行业主管部门", "将专利的创造、转化情况纳入专业技术人员职称评价内容", .require⟩
theorem cases_732d5ae21aba_15 : Cases norm_732d5ae21aba_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旗县级以上人民政府管理专利工作的部门应当会同有关部门加强专利信息资源利用和专利分析，推动专利在传统优势产业、战略性新兴产业、未来产业等领域的运用，在关键技术、核心技术领域培育高价值专利。 -/
def norm_732d5ae21aba_17 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "会同有关部门加强专利信息资源利用和专利分析，推动专利在传统优势产业、战略性新兴产业、未来产业等领域的运用，在关键技术、核心技术领域培育高价值专利", .require⟩
theorem cases_732d5ae21aba_17 : Cases norm_732d5ae21aba_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旗县级以上人民政府及其有关部门应当将发明专利特别是高价值专利拥有量作为衡量自主创新能力的重要指标，采取措施促进专利的有效运用，提高专利产业化水平。 -/
def norm_732d5ae21aba_18 : Norm := ⟨"旗县级以上人民政府及其有关部门", "将发明专利特别是高价值专利拥有量作为衡量自主创新能力的重要指标，采取措施促进专利的有效运用，提高专利产业化水平", .require⟩
theorem cases_732d5ae21aba_18 : Cases norm_732d5ae21aba_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　被授予专利权的单位应当对职务发明创造的发明人、设计人以及对专利转化做出实质性贡献的人员给予奖励和报酬。 -/
def norm_732d5ae21aba_24 : Norm := ⟨"被授予专利权的单位", "对职务发明创造的发明人、设计人以及对专利转化做出实质性贡献的人员给予奖励和报酬", .require⟩
theorem cases_732d5ae21aba_24 : Cases norm_732d5ae21aba_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　旗县级以上人民政府应当建立健全跨地区、跨部门专利行政执法协作机制，推进案件线索移送、协助调查、联合执法等工作。 -/
def norm_732d5ae21aba_29 : Norm := ⟨"旗县级以上人民政府", "建立健全跨地区、跨部门专利行政执法协作机制，推进案件线索移送、协助调查、联合执法等工作", .require⟩
theorem cases_732d5ae21aba_29 : Cases norm_732d5ae21aba_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旗县级以上人民政府管理专利工作的部门与司法机关应当建立健全专利行政执法与刑事司法衔接机制，完善案件移送要求和证据标准，依托行政执法和刑事司法衔接平台，实行专利违法行为线索、监测数据等信息的互通共享。 -/
def norm_732d5ae21aba_30 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门与司法机关", "建立健全专利行政执法与刑事司法衔接机制，完善案件移送要求和证据标准，依托行政执法和刑事司法衔接平台，实行专利违法行为线索、监测数据等信息的互通共享", .require⟩
theorem cases_732d5ae21aba_30 : Cases norm_732d5ae21aba_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旗县级以上人民政府管理专利工作的部门应当建立专利维权机制，为公民、法人和其他组织提供专利维权的信息、法律、技术等帮助。 -/
def norm_732d5ae21aba_32 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "建立专利维权机制，为公民、法人和其他组织提供专利维权的信息、法律、技术等帮助", .require⟩
theorem cases_732d5ae21aba_32 : Cases norm_732d5ae21aba_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　旗县级以上人民政府管理专利工作的部门应当加强专利公共服务工作，提供专利信息查询、检索、咨询、培训等服务。 -/
def norm_732d5ae21aba_38 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "加强专利公共服务工作，提供专利信息查询、检索、咨询、培训等服务", .require⟩
theorem cases_732d5ae21aba_38 : Cases norm_732d5ae21aba_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　自治区人民政府管理专利工作的部门应当加强专利基础数据资源管理体系和专利数据库建设，推动与教育、科学技术、工业和信息化、公安机关、商务、海关、法院、检察院等部门的专利信息数据共享。 -/
def norm_732d5ae21aba_39 : Norm := ⟨"自治区人民政府管理专利工作的部门", "加强专利基础数据资源管理体系和专利数据库建设，推动与教育、科学技术、工业和信息化、公安机关、商务、海关、法院、检察院等部门的专利信息数据共享", .require⟩
theorem cases_732d5ae21aba_39 : Cases norm_732d5ae21aba_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　自治区人民政府管理专利工作的部门应当加强对专利分析评议工作的指导。 -/
def norm_732d5ae21aba_40 : Norm := ⟨"自治区人民政府管理专利工作的部门", "加强对专利分析评议工作的指导", .require⟩
theorem cases_732d5ae21aba_40 : Cases norm_732d5ae21aba_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旗县级以上人民政府管理专利工作的部门应当建立健全专利预警机制，监测和通报重点区域、行业、产业和技术领域的国内外专利状况、发展趋势和竞争态势，及时向社会公布具有重大影响的专利事件并就可能产生的风险发出预警。 -/
def norm_732d5ae21aba_42 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "建立健全专利预警机制，监测和通报重点区域、行业、产业和技术领域的国内外专利状况、发展趋势和竞争态势，及时向社会公布具有重大影响的专利事件并就可能产生的风险发出预警", .require⟩
theorem cases_732d5ae21aba_42 : Cases norm_732d5ae21aba_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旗县级以上人民政府管理专利工作的部门应当培育支持专利服务机构的发展，按照规定职责加强对专利服务机构的指导和监督。 -/
def norm_732d5ae21aba_43 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "培育支持专利服务机构的发展，按照规定职责加强对专利服务机构的指导和监督", .require⟩
theorem cases_732d5ae21aba_43 : Cases norm_732d5ae21aba_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旗县级以上人民政府管理专利工作的部门应当建立健全专利信用评价体系，依法实行守信激励和失信惩戒制度，将相关信用记录纳入信用信息平台。 -/
def norm_732d5ae21aba_44 : Norm := ⟨"旗县级以上人民政府管理专利工作的部门", "建立健全专利信用评价体系，依法实行守信激励和失信惩戒制度，将相关信用记录纳入信用信息平台", .require⟩
theorem cases_732d5ae21aba_44 : Cases norm_732d5ae21aba_44 .aligned .opposed := obligation _ _

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
-/
/- 原文节选　第六条　乌海市及周边地区人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，转变经济发展方式，优化产业结构和布局、调整能源结构、交通运输结构。 -/
def norm_53686dbd0bf8_6 : Norm := ⟨"乌海市及周边地区人民政府", "将大气污染防治工作纳入国民经济和社会发展规划，转变经济发展方式，优化产业结构和布局、调整能源结构、交通运输结构", .require⟩
theorem cases_53686dbd0bf8_6 : Cases norm_53686dbd0bf8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　自治区人民政府应当加强与宁夏回族自治区人民政府的沟通协调，建立大气污染防治会商协作机制，推动跨区域大气污染治理合作。 -/
def norm_53686dbd0bf8_8 : Norm := ⟨"自治区人民政府", "加强与宁夏回族自治区人民政府的沟通协调，建立大气污染防治会商协作机制，推动跨区域大气污染治理合作", .require⟩
theorem cases_53686dbd0bf8_8 : Cases norm_53686dbd0bf8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　煤炭矿业权人应当实施矿权范围内着火点灭火工作，旗县级人民政府负责无主着火点灭火工作。 -/
def norm_53686dbd0bf8_12 : Norm := ⟨"煤炭矿业权人", "实施矿权范围内着火点灭火工作，旗县级人民政府负责无主着火点灭火工作", .require⟩
theorem cases_53686dbd0bf8_12 : Cases norm_53686dbd0bf8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　矿山企业应当硬化和养护进矿道路、厂区道路、工业广场，采取清扫、洒水、绿化等措施，防止扬尘污染。 -/
def norm_53686dbd0bf8_16 : Norm := ⟨"矿山企业", "硬化和养护进矿道路、厂区道路、工业广场，采取清扫、洒水、绿化等措施，防止扬尘污染", .require⟩
theorem cases_53686dbd0bf8_16 : Cases norm_53686dbd0bf8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　乌海市及周边地区人民政府应当结合区域实际，确定本地区挥发性有机物控制重点企业，制定并组织实施挥发性有机物治理方案。 -/
def norm_53686dbd0bf8_20 : Norm := ⟨"乌海市及周边地区人民政府", "结合区域实际，确定本地区挥发性有机物控制重点企业，制定并组织实施挥发性有机物治理方案", .require⟩
theorem cases_53686dbd0bf8_20 : Cases norm_53686dbd0bf8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　自治区人民政府生态环境主管部门应当推动乌海市及周边地区人民政府建立一体化的生态环境监测网络，提高区域空气质量监测能力，重点加强细颗粒物、臭氧等空气质量监测，并实现区域监测信息共享。 -/
def norm_53686dbd0bf8_29 : Norm := ⟨"自治区人民政府生态环境主管部门", "推动乌海市及周边地区人民政府建立一体化的生态环境监测网络，提高区域空气质量监测能力，重点加强细颗粒物、臭氧等空气质量监测，并实现区域监测信息共享", .require⟩
theorem cases_53686dbd0bf8_29 : Cases norm_53686dbd0bf8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　自治区人民政府应当在乌海市及周边地区建立统一的环境执法联动监管体系，组织乌海市及周边地区人民政府实施区域大气污染专项整治，开展随机抽查、交叉互查等形式的联合执法，协调解决跨界大气污染纠纷。 -/
def norm_53686dbd0bf8_30 : Norm := ⟨"自治区人民政府", "在乌海市及周边地区建立统一的环境执法联动监管体系，组织乌海市及周边地区人民政府实施区域大气污染专项整治，开展随机抽查、交叉互查等形式的联合执法，协调解决跨界大气污染纠纷", .require⟩
theorem cases_53686dbd0bf8_30 : Cases norm_53686dbd0bf8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　自治区人民政府应当建立乌海市及周边地区大气污染联防联控联治工作评估考核体系，定期对工作进展情况进行监督考核，考核结果向社会公开。 -/
def norm_53686dbd0bf8_31 : Norm := ⟨"自治区人民政府", "建立乌海市及周边地区大气污染联防联控联治工作评估考核体系，定期对工作进展情况进行监督考核，考核结果向社会公开", .require⟩
theorem cases_53686dbd0bf8_31 : Cases norm_53686dbd0bf8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　自治区人民政府应当完善乌海市及周边地区重度以上污染天气的区域联合预警机制，实现预报信息区域共享、统一发布，实施区域应急联动。 -/
def norm_53686dbd0bf8_32 : Norm := ⟨"自治区人民政府", "完善乌海市及周边地区重度以上污染天气的区域联合预警机制，实现预报信息区域共享、统一发布，实施区域应急联动", .require⟩
theorem cases_53686dbd0bf8_32 : Cases norm_53686dbd0bf8_32 .aligned .opposed := obligation _ _

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
-/
/- 原文节选　第四条　旗县级以上人民政府应当加强对人工影响天气工作的统一领导，将人工影响天气工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_7472505594c4_4 : Norm := ⟨"旗县级以上人民政府", "加强对人工影响天气工作的统一领导，将人工影响天气工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_7472505594c4_4 : Cases norm_7472505594c4_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　旗县级以上气象主管机构应当依法在人民政府的领导和协调下，管理、指导和组织实施人工影响天气作业。 -/
def norm_7472505594c4_5 : Norm := ⟨"旗县级以上气象主管机构", "依法在人民政府的领导和协调下，管理、指导和组织实施人工影响天气作业", .require⟩
theorem cases_7472505594c4_5 : Cases norm_7472505594c4_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旗县级以上人民政府应当推进本行政区域内人工影响天气工作高质量发展，支持和鼓励人工影响天气新技术开发、科学研究和成果转化应用，发展安全高效的人工影响天气作业技术和高性能增雨飞机等新型作业装备，创新人才培养机制，组织专家对人工影响天气作业的效果进行评估，不断提升人工影响天气能力和效益。 -/
def norm_7472505594c4_8 : Norm := ⟨"旗县级以上人民政府", "推进本行政区域内人工影响天气工作高质量发展，支持和鼓励人工影响天气新技术开发、科学研究和成果转化应用，发展安全高效的人工影响天气作业技术和高性能增雨飞机等新型作业装备，创新人才培养机制，组织专家对人工影响天气作业的效果进行评估，不断提升人工影响天气能力和效益", .require⟩
theorem cases_7472505594c4_8 : Cases norm_7472505594c4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及有关部门应当将人工影响天气作为公益性科普宣传的重要内容，开展多种形式的科普教育，提高全社会对人工影响天气的科学认识。 -/
def norm_7472505594c4_9 : Norm := ⟨"各级人民政府及有关部门", "将人工影响天气作为公益性科普宣传的重要内容，开展多种形式的科普教育，提高全社会对人工影响天气的科学认识", .require⟩
theorem cases_7472505594c4_9 : Cases norm_7472505594c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　人工影响天气作业单位应当健全人工影响天气作业人员劳动保护、人身意外伤害和公众责任保险等保障制度，按照规定落实津补贴政策，保障合理待遇。 -/
def norm_7472505594c4_13 : Norm := ⟨"人工影响天气作业单位", "健全人工影响天气作业人员劳动保护、人身意外伤害和公众责任保险等保障制度，按照规定落实津补贴政策，保障合理待遇", .require⟩
theorem cases_7472505594c4_13 : Cases norm_7472505594c4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自治区气象主管机构应当根据国家有关规定定期组织专家对人工影响天气作业点进行安全等级评定。 -/
def norm_7472505594c4_15 : Norm := ⟨"自治区气象主管机构", "根据国家有关规定定期组织专家对人工影响天气作业点进行安全等级评定", .require⟩
theorem cases_7472505594c4_15 : Cases norm_7472505594c4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗县级以上人民政府应当建立健全人工影响天气安全生产责任制，将人工影响天气安全生产纳入本级安全生产工作考核。 -/
def norm_7472505594c4_23 : Norm := ⟨"旗县级以上人民政府", "建立健全人工影响天气安全生产责任制，将人工影响天气安全生产纳入本级安全生产工作考核", .require⟩
theorem cases_7472505594c4_23 : Cases norm_7472505594c4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旗县级以上气象主管机构应当会同有关部门建立人工影响天气联合监管机制，依法开展人工影响天气安全检查，消除安全隐患。 -/
def norm_7472505594c4_24 : Norm := ⟨"旗县级以上气象主管机构", "会同有关部门建立人工影响天气联合监管机制，依法开展人工影响天气安全检查，消除安全隐患", .require⟩
theorem cases_7472505594c4_24 : Cases norm_7472505594c4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　人工影响天气作业单位应当在本级气象主管机构的指导下制定作业安全事故应急预案。 -/
def norm_7472505594c4_25 : Norm := ⟨"人工影响天气作业单位", "在本级气象主管机构的指导下制定作业安全事故应急预案", .require⟩
theorem cases_7472505594c4_25 : Cases norm_7472505594c4_25 .aligned .opposed := obligation _ _

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
-/
/- 原文节选　第六条　旗县级以上人民政府应当将人才工作纳入国民经济和社会发展规划，制定实施人才发展专项规划，将人才工作列入经济社会发展综合评价指标，健全完善人才发展政策体系和服务保障体系。 -/
def norm_1ae0a7d47f2d_6 : Norm := ⟨"旗县级以上人民政府", "将人才工作纳入国民经济和社会发展规划，制定实施人才发展专项规划，将人才工作列入经济社会发展综合评价指标，健全完善人才发展政策体系和服务保障体系", .require⟩
theorem cases_1ae0a7d47f2d_6 : Cases norm_1ae0a7d47f2d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗县级以上人民政府应当加大中国特色高水平高职学校和专业建设计划实施力度，优化职业教育类型、院校布局和专业设置，推进实施终身职业技能培训制度，推动企业深度参与职业教育，构建以行业企业为主体、职业学校为基础、政府推动与社会支持相结合的高技能人才培养体系。 -/
def norm_1ae0a7d47f2d_13 : Norm := ⟨"旗县级以上人民政府", "加大中国特色高水平高职学校和专业建设计划实施力度，优化职业教育类型、院校布局和专业设置，推进实施终身职业技能培训制度，推动企业深度参与职业教育，构建以行业企业为主体、职业学校为基础、政府推动与社会支持相结合的高技能人才培养体系", .require⟩
theorem cases_1ae0a7d47f2d_13 : Cases norm_1ae0a7d47f2d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　旗县级以上人民政府应当围绕本地区重大战略和重大工程，统筹做好重点产业、重要领域和战略性新兴产业人才的培养、开发，推动创新链产业链资金链人才链深度融合。 -/
def norm_1ae0a7d47f2d_16 : Norm := ⟨"旗县级以上人民政府", "围绕本地区重大战略和重大工程，统筹做好重点产业、重要领域和战略性新兴产业人才的培养、开发，推动创新链产业链资金链人才链深度融合", .require⟩
theorem cases_1ae0a7d47f2d_16 : Cases norm_1ae0a7d47f2d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　自治区人民政府应当推动高等学校、科研院所以及企业事业单位和社会组织争取建设国家级科研平台、承担国家重大项目，设立院士工作站、博士后科研流动（工作）站等平台，搭建高层次专业人才培养载体。 -/
def norm_1ae0a7d47f2d_18 : Norm := ⟨"自治区人民政府", "推动高等学校、科研院所以及企业事业单位和社会组织争取建设国家级科研平台、承担国家重大项目，设立院士工作站、博士后科研流动（工作）站等平台，搭建高层次专业人才培养载体", .require⟩
theorem cases_1ae0a7d47f2d_18 : Cases norm_1ae0a7d47f2d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旗县级以上人民政府应当支持有条件的地区建设重大科技基础设施，鼓励对科研设施适时优化升级，推动创新资源开放共享。 -/
def norm_1ae0a7d47f2d_19 : Norm := ⟨"旗县级以上人民政府", "支持有条件的地区建设重大科技基础设施，鼓励对科研设施适时优化升级，推动创新资源开放共享", .require⟩
theorem cases_1ae0a7d47f2d_19 : Cases norm_1ae0a7d47f2d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　自治区人民政府应当加强本土高层次人才培养，构建高层次人才培养体系，大力培养战略科学家、一流科技领军人才和创新团队、卓越工程师等高层次人才。 -/
def norm_1ae0a7d47f2d_20 : Norm := ⟨"自治区人民政府", "加强本土高层次人才培养，构建高层次人才培养体系，大力培养战略科学家、一流科技领军人才和创新团队、卓越工程师等高层次人才", .require⟩
theorem cases_1ae0a7d47f2d_20 : Cases norm_1ae0a7d47f2d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　自治区人民政府应当建立基础研究人才和前沿技术研究人才培养的长期稳定支持机制，鼓励支持人才自主选择科研方向、组建科研团队，提升科技创新能力。 -/
def norm_1ae0a7d47f2d_21 : Norm := ⟨"自治区人民政府", "建立基础研究人才和前沿技术研究人才培养的长期稳定支持机制，鼓励支持人才自主选择科研方向、组建科研团队，提升科技创新能力", .require⟩
theorem cases_1ae0a7d47f2d_21 : Cases norm_1ae0a7d47f2d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旗县级以上人民政府应当加强青年科技人才培养，完善青年科技人才全链条、全周期培养机制，在各类研究资助计划中设立青年专项，提高青年科技人才担任重大科研任务、重大平台基地、重点攻关课题中骨干人员的比例。 -/
def norm_1ae0a7d47f2d_22 : Norm := ⟨"旗县级以上人民政府", "加强青年科技人才培养，完善青年科技人才全链条、全周期培养机制，在各类研究资助计划中设立青年专项，提高青年科技人才担任重大科研任务、重大平台基地、重点攻关课题中骨干人员的比例", .require⟩
theorem cases_1ae0a7d47f2d_22 : Cases norm_1ae0a7d47f2d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗县级以上人民政府应当鼓励支持社会力量通过建设创新创业服务平台、举办创新创业大赛、提供创新创业服务等方式，加强人才培育。 -/
def norm_1ae0a7d47f2d_23 : Norm := ⟨"旗县级以上人民政府", "鼓励支持社会力量通过建设创新创业服务平台、举办创新创业大赛、提供创新创业服务等方式，加强人才培育", .require⟩
theorem cases_1ae0a7d47f2d_23 : Cases norm_1ae0a7d47f2d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府应当加强人力资源市场建设，发布急需紧缺人才需求目录，创新引才方式方法，鼓励和引导用人单位精准引进各类人才和高水平创新创业团队。 -/
def norm_1ae0a7d47f2d_25 : Norm := ⟨"旗县级以上人民政府", "加强人力资源市场建设，发布急需紧缺人才需求目录，创新引才方式方法，鼓励和引导用人单位精准引进各类人才和高水平创新创业团队", .require⟩
theorem cases_1ae0a7d47f2d_25 : Cases norm_1ae0a7d47f2d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗县级以上人民政府应当结合当地发展需求，实施高层次人才引进计划，靶向引进、集聚海内外战略科学家、科技领军人才、青年科技人才、卓越工程师、高技能人才和高水平创新创业团队，并给予科研经费支持和生活补助。 -/
def norm_1ae0a7d47f2d_26 : Norm := ⟨"旗县级以上人民政府", "结合当地发展需求，实施高层次人才引进计划，靶向引进、集聚海内外战略科学家、科技领军人才、青年科技人才、卓越工程师、高技能人才和高水平创新创业团队，并给予科研经费支持和生活补助", .require⟩
theorem cases_1ae0a7d47f2d_26 : Cases norm_1ae0a7d47f2d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旗县级以上人民政府应当围绕重点产业集群产业链发展需求，结合重点项目建设，以产引才、以才促产，促进产业和人才深度融合。 -/
def norm_1ae0a7d47f2d_28 : Norm := ⟨"旗县级以上人民政府", "围绕重点产业集群产业链发展需求，结合重点项目建设，以产引才、以才促产，促进产业和人才深度融合", .require⟩
theorem cases_1ae0a7d47f2d_28 : Cases norm_1ae0a7d47f2d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　旗县级以上人民政府应当支持各级各类创新创业平台载体建设，提升人才集聚能力，为高层次人才提供发展平台。 -/
def norm_1ae0a7d47f2d_29 : Norm := ⟨"旗县级以上人民政府", "支持各级各类创新创业平台载体建设，提升人才集聚能力，为高层次人才提供发展平台", .require⟩
theorem cases_1ae0a7d47f2d_29 : Cases norm_1ae0a7d47f2d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旗县级以上人民政府应当建立“以才引才”工作机制，发挥高层次人才的桥梁纽带作用，拓宽人才引进渠道，形成以人才集聚人才的良好生态。 -/
def norm_1ae0a7d47f2d_30 : Norm := ⟨"旗县级以上人民政府", "建立“以才引才”工作机制，发挥高层次人才的桥梁纽带作用，拓宽人才引进渠道，形成以人才集聚人才的良好生态", .require⟩
theorem cases_1ae0a7d47f2d_30 : Cases norm_1ae0a7d47f2d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　旗县级以上人民政府应当积极引进内蒙古籍高层次人才回家乡创新创业，发挥“鸿雁行动”品牌载体作用，通过举办高层次人才合作交流会、项目洽谈会等活动，吸引优秀项目和科技成果到本地落地转化，集聚人才创新创业。 -/
def norm_1ae0a7d47f2d_31 : Norm := ⟨"旗县级以上人民政府", "积极引进内蒙古籍高层次人才回家乡创新创业，发挥“鸿雁行动”品牌载体作用，通过举办高层次人才合作交流会、项目洽谈会等活动，吸引优秀项目和科技成果到本地落地转化，集聚人才创新创业", .require⟩
theorem cases_1ae0a7d47f2d_31 : Cases norm_1ae0a7d47f2d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　自治区人民政府应当加强与京津冀、长三角、粤港澳大湾区等地区战略对接，深化京蒙、沪蒙等区域合作，搭建人才智力合作交流平台，推进人才资源共享。 -/
def norm_1ae0a7d47f2d_32 : Norm := ⟨"自治区人民政府", "加强与京津冀、长三角、粤港澳大湾区等地区战略对接，深化京蒙、沪蒙等区域合作，搭建人才智力合作交流平台，推进人才资源共享", .require⟩
theorem cases_1ae0a7d47f2d_32 : Cases norm_1ae0a7d47f2d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　自治区人民政府应当对接“一带一路”和中蒙俄经济走廊建设等重大战略，加大海外高层次人才引进力度。 -/
def norm_1ae0a7d47f2d_33 : Norm := ⟨"自治区人民政府", "对接“一带一路”和中蒙俄经济走廊建设等重大战略，加大海外高层次人才引进力度", .require⟩
theorem cases_1ae0a7d47f2d_33 : Cases norm_1ae0a7d47f2d_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旗县级以上人民政府应当建立以创新价值、能力、贡献为导向的人才评价体系，基础前沿研究突出原创导向，社会公益性研究突出需求导向，应用技术开发和成果转化评价突出市场导向，克服唯论文、唯职称、唯学历、唯奖项的倾向。 -/
def norm_1ae0a7d47f2d_40 : Norm := ⟨"旗县级以上人民政府", "建立以创新价值、能力、贡献为导向的人才评价体系，基础前沿研究突出原创导向，社会公益性研究突出需求导向，应用技术开发和成果转化评价突出市场导向，克服唯论文、唯职称、唯学历、唯奖项的倾向", .require⟩
theorem cases_1ae0a7d47f2d_40 : Cases norm_1ae0a7d47f2d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旗县级以上人民政府人力资源社会保障部门应当健全职称制度，优化职称评审方式。 -/
def norm_1ae0a7d47f2d_43 : Norm := ⟨"旗县级以上人民政府人力资源社会保障部门", "健全职称制度，优化职称评审方式", .require⟩
theorem cases_1ae0a7d47f2d_43 : Cases norm_1ae0a7d47f2d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旗县级以上人民政府应当完善技能人才评价体系，全面推行企业技能人才自主评价。 -/
def norm_1ae0a7d47f2d_44 : Norm := ⟨"旗县级以上人民政府", "完善技能人才评价体系，全面推行企业技能人才自主评价", .require⟩
theorem cases_1ae0a7d47f2d_44 : Cases norm_1ae0a7d47f2d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　旗县级以上人民政府应当完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度。 -/
def norm_1ae0a7d47f2d_45 : Norm := ⟨"旗县级以上人民政府", "完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度", .require⟩
theorem cases_1ae0a7d47f2d_45 : Cases norm_1ae0a7d47f2d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　旗县级以上人民政府应当健全完善符合人才创新价值和特点的科研经费管理制度，下放科研项目经费预算调整审批权限，扩大预算编制与调剂自主权、结余资金留用自主权，扩大经费包干制范围。 -/
def norm_1ae0a7d47f2d_46 : Norm := ⟨"旗县级以上人民政府", "健全完善符合人才创新价值和特点的科研经费管理制度，下放科研项目经费预算调整审批权限，扩大预算编制与调剂自主权、结余资金留用自主权，扩大经费包干制范围", .require⟩
theorem cases_1ae0a7d47f2d_46 : Cases norm_1ae0a7d47f2d_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　旗县级以上人民政府应当鼓励和支持科研成果后期资助和事后奖励制度。 -/
def norm_1ae0a7d47f2d_47 : Norm := ⟨"旗县级以上人民政府", "鼓励和支持科研成果后期资助和事后奖励制度", .require⟩
theorem cases_1ae0a7d47f2d_47 : Cases norm_1ae0a7d47f2d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　旗县级以上人民政府应当支持用人单位对高层次人才实行年薪制、协议工资制、项目工资等灵活多样的薪酬分配方式。 -/
def norm_1ae0a7d47f2d_48 : Norm := ⟨"旗县级以上人民政府", "支持用人单位对高层次人才实行年薪制、协议工资制、项目工资等灵活多样的薪酬分配方式", .require⟩
theorem cases_1ae0a7d47f2d_48 : Cases norm_1ae0a7d47f2d_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　旗县级以上人民政府应当建立重大产业项目、重大科研课题、重大技术难题和关键核心技术攻关的竞争性人才使用机制，激发人才自主创新和攻坚克难的积极性。 -/
def norm_1ae0a7d47f2d_49 : Norm := ⟨"旗县级以上人民政府", "建立重大产业项目、重大科研课题、重大技术难题和关键核心技术攻关的竞争性人才使用机制，激发人才自主创新和攻坚克难的积极性", .require⟩
theorem cases_1ae0a7d47f2d_49 : Cases norm_1ae0a7d47f2d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　旗县级以上人民政府应当营造尊重人才、求贤若渴的社会环境，公正平等、竞争择优的制度环境，待遇适当、保障有力的生活环境，为人才钻研业务创造良好条件，在全社会营造鼓励大胆创新、勇于创新、包容创新的良好氛围。 -/
def norm_1ae0a7d47f2d_53 : Norm := ⟨"旗县级以上人民政府", "营造尊重人才、求贤若渴的社会环境，公正平等、竞争择优的制度环境，待遇适当、保障有力的生活环境，为人才钻研业务创造良好条件，在全社会营造鼓励大胆创新、勇于创新、包容创新的良好氛围", .require⟩
theorem cases_1ae0a7d47f2d_53 : Cases norm_1ae0a7d47f2d_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　旗县级以上人民政府应当加强人才综合服务体系建设，设立人才服务机构，建立“一站式”服务平台，健全人才服务保障体制机制，支持建设人力资源服务产业园，提高人才服务水平，优化人才发展环境。 -/
def norm_1ae0a7d47f2d_54 : Norm := ⟨"旗县级以上人民政府", "加强人才综合服务体系建设，设立人才服务机构，建立“一站式”服务平台，健全人才服务保障体制机制，支持建设人力资源服务产业园，提高人才服务水平，优化人才发展环境", .require⟩
theorem cases_1ae0a7d47f2d_54 : Cases norm_1ae0a7d47f2d_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　旗县级以上人民政府应当加强人才工作信息化建设，利用互联网、大数据、云计算、人工智能等信息技术手段，提升人才服务智能化水平。 -/
def norm_1ae0a7d47f2d_57 : Norm := ⟨"旗县级以上人民政府", "加强人才工作信息化建设，利用互联网、大数据、云计算、人工智能等信息技术手段，提升人才服务智能化水平", .require⟩
theorem cases_1ae0a7d47f2d_57 : Cases norm_1ae0a7d47f2d_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　旗县级以上人民政府应当健全多元化人才投入机制，设立人才发展专项资金，并作为财政支出重点领域予以优先保障。 -/
def norm_1ae0a7d47f2d_58 : Norm := ⟨"旗县级以上人民政府", "健全多元化人才投入机制，设立人才发展专项资金，并作为财政支出重点领域予以优先保障", .require⟩
theorem cases_1ae0a7d47f2d_58 : Cases norm_1ae0a7d47f2d_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　旗县级以上人民政府应当加大人才安居保障力度，支持用人主体建设人才公寓。 -/
def norm_1ae0a7d47f2d_59 : Norm := ⟨"旗县级以上人民政府", "加大人才安居保障力度，支持用人主体建设人才公寓", .require⟩
theorem cases_1ae0a7d47f2d_59 : Cases norm_1ae0a7d47f2d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　旗县级以上人民政府应当加强法治化营商环境建设，加强知识产权运营服务体系建设，建立知识产权交易评估评价、质押融资风险补偿扶持等机制，促进知识产权转移转化。 -/
def norm_1ae0a7d47f2d_61 : Norm := ⟨"旗县级以上人民政府", "加强法治化营商环境建设，加强知识产权运营服务体系建设，建立知识产权交易评估评价、质押融资风险补偿扶持等机制，促进知识产权转移转化", .require⟩
theorem cases_1ae0a7d47f2d_61 : Cases norm_1ae0a7d47f2d_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　旗县级以上人民政府应当建立健全人才发展工作绩效考核机制，将政策兑现、资金投入、队伍建设、项目推进、环境优化等，作为各级领导班子推动高质量发展的重要内容进行考核。 -/
def norm_1ae0a7d47f2d_63 : Norm := ⟨"旗县级以上人民政府", "建立健全人才发展工作绩效考核机制，将政策兑现、资金投入、队伍建设、项目推进、环境优化等，作为各级领导班子推动高质量发展的重要内容进行考核", .require⟩
theorem cases_1ae0a7d47f2d_63 : Cases norm_1ae0a7d47f2d_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　旗县级以上人民政府应当将中央驻区单位纳入本地区人才政策支持范围，民营企业应与自治区国有企业享有同等人才政策待遇。 -/
def norm_1ae0a7d47f2d_64 : Norm := ⟨"旗县级以上人民政府", "将中央驻区单位纳入本地区人才政策支持范围，民营企业应与自治区国有企业享有同等人才政策待遇", .require⟩
theorem cases_1ae0a7d47f2d_64 : Cases norm_1ae0a7d47f2d_64 .aligned .opposed := obligation _ _

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
-/
/- 原文节选　第九条　代表应当主要围绕党中央决策部署、自治区党委工作安排，关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织的工作提出建议、批评和意见。 -/
def norm_9fc243516b90_9 : Norm := ⟨"代表", "主要围绕党中央决策部署、自治区党委工作安排，关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对自治区人民代表大会及其常务委员会、自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院和其他机关、组织的工作提出建议、批评和意见", .require⟩
theorem cases_9fc243516b90_9 : Cases norm_9fc243516b90_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　承办单位应当认真研究、积极采纳代表的意见建议，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用。 -/
def norm_9fc243516b90_18 : Norm := ⟨"承办单位", "认真研究、积极采纳代表的意见建议，充分发挥代表建议、批评和意见在推动科学决策、民主决策、依法决策方面的重要作用", .require⟩
theorem cases_9fc243516b90_18 : Cases norm_9fc243516b90_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　承办单位应当建立和健全办理代表建议、批评和意见的工作制度，实行承办单位领导、部门负责人和具体承办工作人员分级责任制，规范办理程序，加强对办理工作的考核，努力提高办理工作的质量和效率。 -/
def norm_9fc243516b90_20 : Norm := ⟨"承办单位", "建立和健全办理代表建议、批评和意见的工作制度，实行承办单位领导、部门负责人和具体承办工作人员分级责任制，规范办理程序，加强对办理工作的考核，努力提高办理工作的质量和效率", .require⟩
theorem cases_9fc243516b90_20 : Cases norm_9fc243516b90_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　承办单位应当自交办之日起三个月内答复代表。 -/
def norm_9fc243516b90_22 : Norm := ⟨"承办单位", "自交办之日起三个月内答复代表", .require⟩
theorem cases_9fc243516b90_22 : Cases norm_9fc243516b90_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　承办单位应当切实采取措施，加大对B类建议、批评和意见的解决落实力度。 -/
def norm_9fc243516b90_27 : Norm := ⟨"承办单位", "切实采取措施，加大对B类建议、批评和意见的解决落实力度", .require⟩
theorem cases_9fc243516b90_27 : Cases norm_9fc243516b90_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　常务委员会代表工作委员会应当会同有关方面加强代表履职学习培训和交流，使代表熟悉掌握有关法律法规规定和提出建议、批评和意见的基本要求。 -/
def norm_9fc243516b90_35 : Norm := ⟨"常务委员会代表工作委员会", "会同有关方面加强代表履职学习培训和交流，使代表熟悉掌握有关法律法规规定和提出建议、批评和意见的基本要求", .require⟩
theorem cases_9fc243516b90_35 : Cases norm_9fc243516b90_35 .aligned .opposed := obligation _ _

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
-/
/- 原文节选　第十条　代表应当通过参加视察、专题调研等活动，密切联系人民群众，深入实际开展调查研究，在认真酝酿并充分准备的基础上提出议案。 -/
def norm_6e1a6b7767d7_10 : Norm := ⟨"代表", "通过参加视察、专题调研等活动，密切联系人民群众，深入实际开展调查研究，在认真酝酿并充分准备的基础上提出议案", .require⟩
theorem cases_6e1a6b7767d7_10 : Cases norm_6e1a6b7767d7_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　议案审查委员会应当对代表提出的议案认真进行整理、分类和分析，向大会主席团提出议案审议结果的报告。 -/
def norm_6e1a6b7767d7_20 : Norm := ⟨"议案审查委员会", "对代表提出的议案认真进行整理、分类和分析，向大会主席团提出议案审议结果的报告", .require⟩
theorem cases_6e1a6b7767d7_20 : Cases norm_6e1a6b7767d7_20 .aligned .opposed := obligation _ _

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
-/
/- 原文节选　第六条　自治区人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_da16ed88b4cb_6 : Norm := ⟨"自治区人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_da16ed88b4cb_6 : Cases norm_da16ed88b4cb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　自治区人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_da16ed88b4cb_7 : Norm := ⟨"自治区人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_da16ed88b4cb_7 : Cases norm_da16ed88b4cb_7 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_da16ed88b4cb_76 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_da16ed88b4cb_76 : Cases norm_da16ed88b4cb_76 .aligned .opposed := obligation _ _

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
-/
/- 原文节选　第五条　行业组织应当遵守价格法律、法规，加强行业自律，督促本行业组织成员诚信经营，维护市场价格秩序。 -/
def norm_b691a735d832_5 : Norm := ⟨"行业组织", "遵守价格法律、法规，加强行业自律，督促本行业组织成员诚信经营，维护市场价格秩序", .require⟩
theorem cases_b691a735d832_5 : Cases norm_b691a735d832_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　价格主管部门应当依法对价格管理相对人遵守执行价格法律、法规、规章以及国家和自治区价格政策的情况进行监督检查。 -/
def norm_b691a735d832_6 : Norm := ⟨"价格主管部门", "依法对价格管理相对人遵守执行价格法律、法规、规章以及国家和自治区价格政策的情况进行监督检查", .require⟩
theorem cases_b691a735d832_6 : Cases norm_b691a735d832_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　价格主管部门应当建立价格违法行为举报制度，并向社会公布举报电话、网上举报平台、通讯地址、接待的时间和地点等相关事项。 -/
def norm_b691a735d832_13 : Norm := ⟨"价格主管部门", "建立价格违法行为举报制度，并向社会公布举报电话、网上举报平台、通讯地址、接待的时间和地点等相关事项", .require⟩
theorem cases_b691a735d832_13 : Cases norm_b691a735d832_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　价格主管部门应当建立价格信息公布制度，定期向社会公布群众关心的价格信息、价格违法行为。 -/
def norm_b691a735d832_15 : Norm := ⟨"价格主管部门", "建立价格信息公布制度，定期向社会公布群众关心的价格信息、价格违法行为", .require⟩
theorem cases_b691a735d832_15 : Cases norm_b691a735d832_15 .aligned .opposed := obligation _ _

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
-/
/- 原文节选　第二条　自治区行政区域内的企业应当按照本条例规定开展工资集体协商。 -/
def norm_4a1dbb6d9782_2 : Norm := ⟨"自治区行政区域内的企业", "按照本条例规定开展工资集体协商", .require⟩
theorem cases_4a1dbb6d9782_2 : Cases norm_4a1dbb6d9782_2 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旗县级以上人民政府应当加强对工资集体协商工作的组织领导，建立开展工资集体协商的激励和约束机制，促进本行政区域内工资集体协商工作依法、有序进行。 -/
def norm_4a1dbb6d9782_7 : Norm := ⟨"旗县级以上人民政府", "加强对工资集体协商工作的组织领导，建立开展工资集体协商的激励和约束机制，促进本行政区域内工资集体协商工作依法、有序进行", .require⟩
theorem cases_4a1dbb6d9782_7 : Cases norm_4a1dbb6d9782_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　企业应当为职工协商代表履行职责提供必要的工作时间和条件。 -/
def norm_4a1dbb6d9782_17 : Norm := ⟨"企业", "为职工协商代表履行职责提供必要的工作时间和条件", .require⟩
theorem cases_4a1dbb6d9782_17 : Cases norm_4a1dbb6d9782_17 .aligned .opposed := obligation _ _

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
-/
/- 原文节选　第六条　企业应当尊重和支持职工依法行使民主管理权利，并为开展民主管理活动提供必要的条件。 -/
def norm_29dc5e47fe27_6 : Norm := ⟨"企业", "尊重和支持职工依法行使民主管理权利，并为开展民主管理活动提供必要的条件", .require⟩
theorem cases_29dc5e47fe27_6 : Cases norm_29dc5e47fe27_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当遵循合法、及时、真实、有利于职工权益维护和企业持续健康发展的原则，按照国家和自治区的有关规定实行厂务公开。 -/
def norm_29dc5e47fe27_14 : Norm := ⟨"企业", "遵循合法、及时、真实、有利于职工权益维护和企业持续健康发展的原则，按照国家和自治区的有关规定实行厂务公开", .require⟩
theorem cases_29dc5e47fe27_14 : Cases norm_29dc5e47fe27_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　设立董事会和监事会的公司制企业应当依照公司法有关规定设立职工董事、职工监事。 -/
def norm_29dc5e47fe27_21 : Norm := ⟨"设立董事会和监事会的公司制企业", "依照公司法有关规定设立职工董事、职工监事", .require⟩
theorem cases_29dc5e47fe27_21 : Cases norm_29dc5e47fe27_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公司制企业应当及时向职工董事、职工监事提供有关生产经营管理方面的资料和信息，支持职工董事、职工监事参加业务培训，为其履职提供必要条件。 -/
def norm_29dc5e47fe27_22 : Norm := ⟨"公司制企业", "及时向职工董事、职工监事提供有关生产经营管理方面的资料和信息，支持职工董事、职工监事参加业务培训，为其履职提供必要条件", .require⟩
theorem cases_29dc5e47fe27_22 : Cases norm_29dc5e47fe27_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府人力资源社会保障部门应当将企业实行民主管理情况纳入劳动保障监察的内容，列入企业守法诚信档案。 -/
def norm_29dc5e47fe27_25 : Norm := ⟨"旗县级以上人民政府人力资源社会保障部门", "将企业实行民主管理情况纳入劳动保障监察的内容，列入企业守法诚信档案", .require⟩
theorem cases_29dc5e47fe27_25 : Cases norm_29dc5e47fe27_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何组织和个人不得对职工行使参与民主管理权利进行妨碍、阻挠和打击报复。 -/
def norm_29dc5e47fe27_27 : Norm := ⟨"任何组织和个人", "对职工行使参与民主管理权利进行妨碍、阻挠和打击报复", .forbid⟩
theorem cases_29dc5e47fe27_27 : Cases norm_29dc5e47fe27_27 .opposed .aligned := prohibition _ _

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
-/
/- 原文节选　第四条　企业应当建立平等协商和集体合同制度。 -/
def norm_71cb23cbecdd_4 : Norm := ⟨"企业", "建立平等协商和集体合同制度", .require⟩
theorem cases_71cb23cbecdd_4 : Cases norm_71cb23cbecdd_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当保证协商代表履行职责期间的工资和其他待遇不受影响。 -/
def norm_71cb23cbecdd_14 : Norm := ⟨"企业", "保证协商代表履行职责期间的工资和其他待遇不受影响", .require⟩
theorem cases_71cb23cbecdd_14 : Cases norm_71cb23cbecdd_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　企业法定代表人和企业职工一方代表应当定期向职工代表大会或者职工大会报告集体合同的履行情况。 -/
def norm_71cb23cbecdd_31 : Norm := ⟨"企业法定代表人和企业职工一方代表", "定期向职工代表大会或者职工大会报告集体合同的履行情况", .require⟩
theorem cases_71cb23cbecdd_31 : Cases norm_71cb23cbecdd_31 .aligned .opposed := obligation _ _

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
-/
/- 原文节选　第四条　旗县级以上人民政府应当加强对供销合作社的领导和支持，将促进供销合作事业发展纳入国民经济和社会发展规划，深化供销合作社综合改革，强化为农牧服务功能。 -/
def norm_a4a016223cd9_4 : Norm := ⟨"旗县级以上人民政府", "加强对供销合作社的领导和支持，将促进供销合作事业发展纳入国民经济和社会发展规划，深化供销合作社综合改革，强化为农牧服务功能", .require⟩
theorem cases_a4a016223cd9_4 : Cases norm_a4a016223cd9_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旗县级以上人民政府应当对供销合作事业发展的落实情况进行监督，采取多种方式为供销合作事业发展营造良好环境。 -/
def norm_a4a016223cd9_25 : Norm := ⟨"旗县级以上人民政府", "对供销合作事业发展的落实情况进行监督，采取多种方式为供销合作事业发展营造良好环境", .require⟩
theorem cases_a4a016223cd9_25 : Cases norm_a4a016223cd9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗县级以上人民政府应当将基层供销合作社建设纳入本行政区域农村牧区经济体制改革总体部署，按照国家有关规定支持基层供销合作社作为相关涉农涉牧商贸流通政策和项目的实施主体，承担公益性服务。 -/
def norm_a4a016223cd9_26 : Norm := ⟨"旗县级以上人民政府", "将基层供销合作社建设纳入本行政区域农村牧区经济体制改革总体部署，按照国家有关规定支持基层供销合作社作为相关涉农涉牧商贸流通政策和项目的实施主体，承担公益性服务", .require⟩
theorem cases_a4a016223cd9_26 : Cases norm_a4a016223cd9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　旗县级以上人民政府及有关部门应当按照国家有关规定构建农牧业生产生活资料保供稳价机制，支持供销合作社承担化肥、饲草料、边销茶等重要商品的储备任务。 -/
def norm_a4a016223cd9_27 : Norm := ⟨"旗县级以上人民政府及有关部门", "按照国家有关规定构建农牧业生产生活资料保供稳价机制，支持供销合作社承担化肥、饲草料、边销茶等重要商品的储备任务", .require⟩
theorem cases_a4a016223cd9_27 : Cases norm_a4a016223cd9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　旗县级以上人民政府应当根据供销合作事业发展需要，结合自身财力实际支持供销合作事业发展。 -/
def norm_a4a016223cd9_31 : Norm := ⟨"旗县级以上人民政府", "根据供销合作事业发展需要，结合自身财力实际支持供销合作事业发展", .require⟩
theorem cases_a4a016223cd9_31 : Cases norm_a4a016223cd9_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
