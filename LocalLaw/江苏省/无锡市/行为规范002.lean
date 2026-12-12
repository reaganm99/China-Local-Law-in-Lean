import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
-/
/- 原文节选　第十一条　数据主管部门应当健全公共数据统筹协调机制，推动公共数据汇聚、治理、共享、回流等工作，按照国家和省有关规定开展公共数据资源登记管理，并会同有关部门健全完善公共数据质量监督管理制度规范。 -/
def norm_e2b87a45285a_11 : Norm := ⟨"数据主管部门", "健全公共数据统筹协调机制，推动公共数据汇聚、治理、共享、回流等工作，按照国家和省有关规定开展公共数据资源登记管理，并会同有关部门健全完善公共数据质量监督管理制度规范", .require⟩
theorem cases_e2b87a45285a_11 : Cases norm_e2b87a45285a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市数据主管部门应当统筹推进本市统一的公共数据目录建设，组织编制公共数据目录，并及时发布和更新。 -/
def norm_e2b87a45285a_12 : Norm := ⟨"市数据主管部门", "统筹推进本市统一的公共数据目录建设，组织编制公共数据目录，并及时发布和更新", .require⟩
theorem cases_e2b87a45285a_12 : Cases norm_e2b87a45285a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当依法收集、持有、加工、使用、传输数据，通过合法、正当的方式开发数据产品和服务。 -/
def norm_e2b87a45285a_14 : Norm := ⟨"企业", "依法收集、持有、加工、使用、传输数据，通过合法、正当的方式开发数据产品和服务", .require⟩
theorem cases_e2b87a45285a_14 : Cases norm_e2b87a45285a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当按照国家和省有关规定建立公共数据资源授权运营机制，以多元化方式运营公共数据资源，提高公共数据资源社会化开发利用水平。 -/
def norm_e2b87a45285a_20 : Norm := ⟨"市人民政府", "按照国家和省有关规定建立公共数据资源授权运营机制，以多元化方式运营公共数据资源，提高公共数据资源社会化开发利用水平", .require⟩
theorem cases_e2b87a45285a_20 : Cases norm_e2b87a45285a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市数据主管部门应当统筹协调全市数据权益登记工作，建立健全数据权益登记相关工作制度，规范数据权益登记行为。 -/
def norm_e2b87a45285a_22 : Norm := ⟨"市数据主管部门", "统筹协调全市数据权益登记工作，建立健全数据权益登记相关工作制度，规范数据权益登记行为", .require⟩
theorem cases_e2b87a45285a_22 : Cases norm_e2b87a45285a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　财政部门应当会同数据等有关部门建立健全数据资产管理制度，指导企业、行业协会等建立数据资产评估制度，科学评估反映数据资产价值，稳妥有序推进数据资产评估。 -/
def norm_e2b87a45285a_23 : Norm := ⟨"财政部门", "会同数据等有关部门建立健全数据资产管理制度，指导企业、行业协会等建立数据资产评估制度，科学评估反映数据资产价值，稳妥有序推进数据资产评估", .require⟩
theorem cases_e2b87a45285a_23 : Cases norm_e2b87a45285a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立数据交易运营机制，建设数据交易平台，为数据供给方、数据需求方、数据服务企业等数据交易参与主体提供低成本、高效率、可信赖、可追溯的数据交易环境。 -/
def norm_e2b87a45285a_25 : Norm := ⟨"市人民政府", "建立数据交易运营机制，建设数据交易平台，为数据供给方、数据需求方、数据服务企业等数据交易参与主体提供低成本、高效率、可信赖、可追溯的数据交易环境", .require⟩
theorem cases_e2b87a45285a_25 : Cases norm_e2b87a45285a_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　信用主管部门应当会同有关部门依法实施数据交易守信激励、失信惩戒、信用修复、异议处理等信用管理。 -/
def norm_e2b87a45285a_45 : Norm := ⟨"信用主管部门", "会同有关部门依法实施数据交易守信激励、失信惩戒、信用修复、异议处理等信用管理", .require⟩
theorem cases_e2b87a45285a_45 : Cases norm_e2b87a45285a_45 .aligned .opposed := obligation _ _

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
-/
/- 原文节选　第二十一条　市人民政府应当为旅游规划编制、智慧旅游建设、旅游公共服务平台建设、旅游宣传推介、旅游产业推进和品牌建设等提供专项资金支持，促进旅游业发展。 -/
def norm_f83dc4fde213_21 : Norm := ⟨"市人民政府", "为旅游规划编制、智慧旅游建设、旅游公共服务平台建设、旅游宣传推介、旅游产业推进和品牌建设等提供专项资金支持，促进旅游业发展", .require⟩
theorem cases_f83dc4fde213_21 : Cases norm_f83dc4fde213_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旅游主管部门应当会同有关部门建立旅游从业人员职业技能培训制度，开展旅游管理人员、导游、领队以及相关服务人员的分级分类培训。 -/
def norm_f83dc4fde213_28 : Norm := ⟨"旅游主管部门", "会同有关部门建立旅游从业人员职业技能培训制度，开展旅游管理人员、导游、领队以及相关服务人员的分级分类培训", .require⟩
theorem cases_f83dc4fde213_28 : Cases norm_f83dc4fde213_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　旅游主管部门应当组织并加强与旅游城市、周边地区和旅游企业的交流，建立城际间、区域间、行业间合作机制，促进旅游资源共享。 -/
def norm_f83dc4fde213_33 : Norm := ⟨"旅游主管部门", "组织并加强与旅游城市、周边地区和旅游企业的交流，建立城际间、区域间、行业间合作机制，促进旅游资源共享", .require⟩
theorem cases_f83dc4fde213_33 : Cases norm_f83dc4fde213_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅游主管部门应当会同相关部门开展旅游资源普查工作，建立旅游资源基础数据库，并向社会公布。 -/
def norm_f83dc4fde213_35 : Norm := ⟨"旅游主管部门", "会同相关部门开展旅游资源普查工作，建立旅游资源基础数据库，并向社会公布", .require⟩
theorem cases_f83dc4fde213_35 : Cases norm_f83dc4fde213_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　旅游主管部门应当会同有关部门加强旅游咨询中心、旅游信息设施和旅游集散中心建设，为旅游者提供旅游服务。 -/
def norm_f83dc4fde213_36 : Norm := ⟨"旅游主管部门", "会同有关部门加强旅游咨询中心、旅游信息设施和旅游集散中心建设，为旅游者提供旅游服务", .require⟩
theorem cases_f83dc4fde213_36 : Cases norm_f83dc4fde213_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当建立假日旅游预警制度和旅游警示信息发布制度。 -/
def norm_f83dc4fde213_37 : Norm := ⟨"各级人民政府", "建立假日旅游预警制度和旅游警示信息发布制度", .require⟩
theorem cases_f83dc4fde213_37 : Cases norm_f83dc4fde213_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当加强对旅游安全的监督检查，将旅游应急管理纳入政府应急管理体系，制定旅游突发事件应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系。 -/
def norm_f83dc4fde213_38 : Norm := ⟨"各级人民政府", "加强对旅游安全的监督检查，将旅游应急管理纳入政府应急管理体系，制定旅游突发事件应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系", .require⟩
theorem cases_f83dc4fde213_38 : Cases norm_f83dc4fde213_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　旅游主管部门应当会同有关部门建立旅游志愿服务体系。 -/
def norm_f83dc4fde213_39 : Norm := ⟨"旅游主管部门", "会同有关部门建立旅游志愿服务体系", .require⟩
theorem cases_f83dc4fde213_39 : Cases norm_f83dc4fde213_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旅游主管部门应当会同质量技术监督行政管理部门推进旅游服务标准化建设，促进相关旅游经营活动标准化管理。 -/
def norm_f83dc4fde213_40 : Norm := ⟨"旅游主管部门", "会同质量技术监督行政管理部门推进旅游服务标准化建设，促进相关旅游经营活动标准化管理", .require⟩
theorem cases_f83dc4fde213_40 : Cases norm_f83dc4fde213_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旅游主管部门应当建立旅游服务质量评价体系，组织或者委托第三方机构，通过旅游者问卷调查、网络评论调查、旅游投诉分析等方式，开展以游客满意度调查为核心的旅游服务质量评价，并形成旅游服务质量报告，定期向社会公布。 -/
def norm_f83dc4fde213_43 : Norm := ⟨"旅游主管部门", "建立旅游服务质量评价体系，组织或者委托第三方机构，通过旅游者问卷调查、网络评论调查、旅游投诉分析等方式，开展以游客满意度调查为核心的旅游服务质量评价，并形成旅游服务质量报告，定期向社会公布", .require⟩
theorem cases_f83dc4fde213_43 : Cases norm_f83dc4fde213_43 .aligned .opposed := obligation _ _

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
-/
/- 原文节选　第二十四条　旅游经营者应当承担旅游安全主体责任，建立旅游安全管理机制，配备必要的人员和设备，定期检查维护设施设备，制定应急预案并组织演练。 -/
def norm_59f5b49100cd_24 : Norm := ⟨"旅游经营者", "承担旅游安全主体责任，建立旅游安全管理机制，配备必要的人员和设备，定期检查维护设施设备，制定应急预案并组织演练", .require⟩
theorem cases_59f5b49100cd_24 : Cases norm_59f5b49100cd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旅游经营者应当对其提供的产品和服务进行安全风险监测和评估，依法履行安全风险提示义务，必要时采取暂停经营活动或者调整经营活动内容等措施。 -/
def norm_59f5b49100cd_25 : Norm := ⟨"旅游经营者", "对其提供的产品和服务进行安全风险监测和评估，依法履行安全风险提示义务，必要时采取暂停经营活动或者调整经营活动内容等措施", .require⟩
theorem cases_59f5b49100cd_25 : Cases norm_59f5b49100cd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　旅游从业人员应当遵守职业道德和服务规范，接受安全教育和培训，提高旅游突发事件防范和应急处置能力。 -/
def norm_59f5b49100cd_27 : Norm := ⟨"旅游从业人员", "遵守职业道德和服务规范，接受安全教育和培训，提高旅游突发事件防范和应急处置能力", .require⟩
theorem cases_59f5b49100cd_27 : Cases norm_59f5b49100cd_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　旅游主管部门应当按照全域旅游发展规划，建立全域旅游综合管理与服务平台，完善智能导览、信息推送、纠纷处理、应急指挥等功能，实现旅游数据信息与公安、交通运输、卫生健康、应急管理、市场监管、大数据管理、气象等部门信息的互联互通。 -/
def norm_59f5b49100cd_34 : Norm := ⟨"旅游主管部门", "按照全域旅游发展规划，建立全域旅游综合管理与服务平台，完善智能导览、信息推送、纠纷处理、应急指挥等功能，实现旅游数据信息与公安、交通运输、卫生健康、应急管理、市场监管、大数据管理、气象等部门信息的互联互通", .require⟩
theorem cases_59f5b49100cd_34 : Cases norm_59f5b49100cd_34 .aligned .opposed := obligation _ _

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
-/
/- 原文节选　第五条　各级人民政府应当将档案信息化建设纳入当地信息化建设总体规划，促进数字档案馆建设，建立档案信息服务网络体系，提高档案管理水平。 -/
def norm_494774c1e335_5 : Norm := ⟨"各级人民政府", "将档案信息化建设纳入当地信息化建设总体规划，促进数字档案馆建设，建立档案信息服务网络体系，提高档案管理水平", .require⟩
theorem cases_494774c1e335_5 : Cases norm_494774c1e335_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级各类档案馆和各单位档案机构应当建立健全档案管理制度，确定档案归档范围和保管期限，负责收集、整理、保管和提供利用各自分管范围内的档案，业务上接受同级档案行政管理部门的监督和指导。 -/
def norm_494774c1e335_12 : Norm := ⟨"各级各类档案馆和各单位档案机构", "建立健全档案管理制度，确定档案归档范围和保管期限，负责收集、整理、保管和提供利用各自分管范围内的档案，业务上接受同级档案行政管理部门的监督和指导", .require⟩
theorem cases_494774c1e335_12 : Cases norm_494774c1e335_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　档案工作人员和从事档案中介服务的人员应当忠于职守，遵守纪律，具备专业知识，并接受专业培训和继续教育。 -/
def norm_494774c1e335_14 : Norm := ⟨"档案工作人员和从事档案中介服务的人员", "忠于职守，遵守纪律，具备专业知识，并接受专业培训和继续教育", .require⟩
theorem cases_494774c1e335_14 : Cases norm_494774c1e335_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　进馆单位应当按照规定向综合档案馆定期移交档案，同时移交符合要求的电子文本和目录以及与档案有关的资料。 -/
def norm_494774c1e335_17 : Norm := ⟨"进馆单位", "按照规定向综合档案馆定期移交档案，同时移交符合要求的电子文本和目录以及与档案有关的资料", .require⟩
theorem cases_494774c1e335_17 : Cases norm_494774c1e335_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　新闻单位应当做好图片、声像档案的收集、归档工作，并向同级综合档案馆移交电子文本和复制件。 -/
def norm_494774c1e335_25 : Norm := ⟨"新闻单位", "做好图片、声像档案的收集、归档工作，并向同级综合档案馆移交电子文本和复制件", .require⟩
theorem cases_494774c1e335_25 : Cases norm_494774c1e335_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　档案行政管理部门应当通过多种形式向社会公开各类档案查阅利用的内容、场所和办法。 -/
def norm_494774c1e335_28 : Norm := ⟨"档案行政管理部门", "通过多种形式向社会公开各类档案查阅利用的内容、场所和办法", .require⟩
theorem cases_494774c1e335_28 : Cases norm_494774c1e335_28 .aligned .opposed := obligation _ _

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
-/
/- 原文节选　第四条　检察机关应当认真受理、查办举报线索，依法追究犯罪，切实保护举报人和被举报人的合法权益。 -/
def norm_814abf84965b_4 : Norm := ⟨"检察机关", "认真受理、查办举报线索，依法追究犯罪，切实保护举报人和被举报人的合法权益", .require⟩
theorem cases_814abf84965b_4 : Cases norm_814abf84965b_4 .aligned .opposed := obligation _ _

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
-/
/- 原文节选　第五条　各级人民政府应当加强对残疾人工作的领导，健全残疾人服务和保障体系，确定残疾人事业发展目标，并将残疾人事业经费纳入财政预算，建立稳定增长的经费保障机制。 -/
def norm_cd04728146cd_5 : Norm := ⟨"各级人民政府", "加强对残疾人工作的领导，健全残疾人服务和保障体系，确定残疾人事业发展目标，并将残疾人事业经费纳入财政预算，建立稳定增长的经费保障机制", .require⟩
theorem cases_cd04728146cd_5 : Cases norm_cd04728146cd_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当通过购买服务等方式，扶持和培育有关社会组织，为残疾人提供多种形式的社会服务。 -/
def norm_cd04728146cd_7 : Norm := ⟨"各级人民政府和有关部门", "通过购买服务等方式，扶持和培育有关社会组织，为残疾人提供多种形式的社会服务", .require⟩
theorem cases_cd04728146cd_7 : Cases norm_cd04728146cd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生计生部门应当做好婚前、孕前、孕期卫生指导、咨询和医学检查等工作，对出生缺陷进行监测，实行残疾儿童首诊报告制度，建立和完善残疾儿童的筛查、诊断和早期干预机制。 -/
def norm_cd04728146cd_11 : Norm := ⟨"卫生计生部门", "做好婚前、孕前、孕期卫生指导、咨询和医学检查等工作，对出生缺陷进行监测，实行残疾儿童首诊报告制度，建立和完善残疾儿童的筛查、诊断和早期干预机制", .require⟩
theorem cases_cd04728146cd_11 : Cases norm_cd04728146cd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　民政部门应当会同相关部门加强婚检宣传，引导申请结婚登记人员自愿参加婚前卫生指导、咨询和医学检查，降低出生缺陷率。 -/
def norm_cd04728146cd_12 : Norm := ⟨"民政部门", "会同相关部门加强婚检宣传，引导申请结婚登记人员自愿参加婚前卫生指导、咨询和医学检查，降低出生缺陷率", .require⟩
theorem cases_cd04728146cd_12 : Cases norm_cd04728146cd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当加强职工安全生产的教育和培训，针对作业场所和工作岗位存在的安全风险履行告知义务，采取防护措施，提供防护设施和防护用品。 -/
def norm_cd04728146cd_15 : Norm := ⟨"用人单位", "加强职工安全生产的教育和培训，针对作业场所和工作岗位存在的安全风险履行告知义务，采取防护措施，提供防护设施和防护用品", .require⟩
theorem cases_cd04728146cd_15 : Cases norm_cd04728146cd_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当学习残疾预防知识和技能，提高自我防护意识和能力。 -/
def norm_cd04728146cd_16 : Norm := ⟨"公民", "学习残疾预防知识和技能，提高自我防护意识和能力", .require⟩
theorem cases_cd04728146cd_16 : Cases norm_cd04728146cd_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当采取特殊教育与普通教育相结合的方式，发展与残疾儿童少年生活能力和智力相适应的学前教育、义务教育、高中（职业）教育。 -/
def norm_cd04728146cd_18 : Norm := ⟨"各级人民政府", "采取特殊教育与普通教育相结合的方式，发展与残疾儿童少年生活能力和智力相适应的学前教育、义务教育、高中（职业）教育", .require⟩
theorem cases_cd04728146cd_18 : Cases norm_cd04728146cd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　普通学校应当接收具有接受普通教育能力的残疾学生随班就读，并为其学习、生活、康复提供便利和帮助。 -/
def norm_cd04728146cd_20 : Norm := ⟨"普通学校", "接收具有接受普通教育能力的残疾学生随班就读，并为其学习、生活、康复提供便利和帮助", .require⟩
theorem cases_cd04728146cd_20 : Cases norm_cd04728146cd_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育部门应当按照康复与教育一体化要求，设立相应的特殊教育学校或者特殊教育班，接收不具备接受普通教育能力的适龄残疾儿童少年就读。 -/
def norm_cd04728146cd_22 : Norm := ⟨"教育部门", "按照康复与教育一体化要求，设立相应的特殊教育学校或者特殊教育班，接收不具备接受普通教育能力的适龄残疾儿童少年就读", .require⟩
theorem cases_cd04728146cd_22 : Cases norm_cd04728146cd_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育部门应当加强特殊教育师资队伍建设，完善特殊教育教师职前培养和在职培训制度，提升特殊教育教师专业知识和技能。 -/
def norm_cd04728146cd_28 : Norm := ⟨"教育部门", "加强特殊教育师资队伍建设，完善特殊教育教师职前培养和在职培训制度，提升特殊教育教师专业知识和技能", .require⟩
theorem cases_cd04728146cd_28 : Cases norm_cd04728146cd_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当全面贯彻国家的教育方针，使残疾学生在品德、智力、体质等方面得到全面发展。 -/
def norm_cd04728146cd_29 : Norm := ⟨"学校", "全面贯彻国家的教育方针，使残疾学生在品德、智力、体质等方面得到全面发展", .require⟩
theorem cases_cd04728146cd_29 : Cases norm_cd04728146cd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当对残疾人劳动就业进行统筹规划，对具有一定劳动能力、生活能够自理、达到法定就业年龄的残疾人，按照集中就业与分散就业相结合的原则，通过多种渠道、多种形式、多种层次扶持劳动就业。 -/
def norm_cd04728146cd_30 : Norm := ⟨"各级人民政府", "对残疾人劳动就业进行统筹规划，对具有一定劳动能力、生活能够自理、达到法定就业年龄的残疾人，按照集中就业与分散就业相结合的原则，通过多种渠道、多种形式、多种层次扶持劳动就业", .require⟩
theorem cases_cd04728146cd_30 : Cases norm_cd04728146cd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当举办或者鼓励社会力量兴办残疾人集中就业企业、盲人按摩机构和其他福利性单位，集中安排残疾人就业。 -/
def norm_cd04728146cd_32 : Norm := ⟨"各级人民政府", "举办或者鼓励社会力量兴办残疾人集中就业企业、盲人按摩机构和其他福利性单位，集中安排残疾人就业", .require⟩
theorem cases_cd04728146cd_32 : Cases norm_cd04728146cd_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当举办或者鼓励社会力量兴办残疾人辅助性就业机构，通过民办公助、公办民营等形式，就近组织智力、精神和重度肢体残疾等劳动就业能力弱的残疾人劳动就业。 -/
def norm_cd04728146cd_33 : Norm := ⟨"各级人民政府", "举办或者鼓励社会力量兴办残疾人辅助性就业机构，通过民办公助、公办民营等形式，就近组织智力、精神和重度肢体残疾等劳动就业能力弱的残疾人劳动就业", .require⟩
theorem cases_cd04728146cd_33 : Cases norm_cd04728146cd_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当鼓励残疾人自主创业，扶持残疾人从事各种形式的个体经营活动。 -/
def norm_cd04728146cd_34 : Norm := ⟨"各级人民政府", "鼓励残疾人自主创业，扶持残疾人从事各种形式的个体经营活动", .require⟩
theorem cases_cd04728146cd_34 : Cases norm_cd04728146cd_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府和卫生计生部门应当加强康复医学人才的培养，将康复医学纳入社区医疗卫生人员培训内容，鼓励和引导医疗机构开展康复医疗与训练、人员培训、技术指导和科学研究等工作。 -/
def norm_cd04728146cd_39 : Norm := ⟨"各级人民政府和卫生计生部门", "加强康复医学人才的培养，将康复医学纳入社区医疗卫生人员培训内容，鼓励和引导医疗机构开展康复医疗与训练、人员培训、技术指导和科学研究等工作", .require⟩
theorem cases_cd04728146cd_39 : Cases norm_cd04728146cd_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府和有关部门应当保障社区残疾人康复服务机构的正常运行，完善社区残疾人康复服务设施，组织开展残疾人集中托养、日间照料、居家护理等服务。 -/
def norm_cd04728146cd_40 : Norm := ⟨"各级人民政府和有关部门", "保障社区残疾人康复服务机构的正常运行，完善社区残疾人康复服务设施，组织开展残疾人集中托养、日间照料、居家护理等服务", .require⟩
theorem cases_cd04728146cd_40 : Cases norm_cd04728146cd_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当建立由家庭、社区、医疗机构和卫生计生、民政、公安等部门组成的精神残疾人一体化康复管理体系，为辖区内精神残疾人提供服务，依法实施相应的医疗和生活救助，并防止精神残疾人因病肇事、肇祸。 -/
def norm_cd04728146cd_42 : Norm := ⟨"各级人民政府", "建立由家庭、社区、医疗机构和卫生计生、民政、公安等部门组成的精神残疾人一体化康复管理体系，为辖区内精神残疾人提供服务，依法实施相应的医疗和生活救助，并防止精神残疾人因病肇事、肇祸", .require⟩
theorem cases_cd04728146cd_42 : Cases norm_cd04728146cd_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当对残疾军人和因公致残人员，按照规定给予抚恤、优待。 -/
def norm_cd04728146cd_49 : Norm := ⟨"各级人民政府", "对残疾军人和因公致残人员，按照规定给予抚恤、优待", .require⟩
theorem cases_cd04728146cd_49 : Cases norm_cd04728146cd_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　任何单位和个人不得损毁、擅自占用无障碍设施或者改变无障碍设施的用途。 -/
def norm_cd04728146cd_56 : Norm := ⟨"任何单位和个人", "损毁、擅自占用无障碍设施或者改变无障碍设施的用途", .forbid⟩
theorem cases_cd04728146cd_56 : Cases norm_cd04728146cd_56 .opposed .aligned := prohibition _ _

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
-/
/- 原文节选　第七条　生产建设单位应当加强施工管理，减少地表扰动范围、裸露时间和土石方挖填量，并采用裸土苫盖、喷淋等措施控制施工扬尘，防止泥沙流入河道和排水管网。 -/
def norm_75a4bf7afca4_7 : Norm := ⟨"生产建设单位", "加强施工管理，减少地表扰动范围、裸露时间和土石方挖填量，并采用裸土苫盖、喷淋等措施控制施工扬尘，防止泥沙流入河道和排水管网", .require⟩
theorem cases_75a4bf7afca4_7 : Cases norm_75a4bf7afca4_7 .aligned .opposed := obligation _ _

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
-/
/- 原文节选　第七条　公民应当增强生态环境保护意识，自觉履行生态环境保护义务。 -/
def norm_163d6b0a7b41_7 : Norm := ⟨"公民", "增强生态环境保护意识，自觉履行生态环境保护义务", .require⟩
theorem cases_163d6b0a7b41_7 : Cases norm_163d6b0a7b41_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当组织开展水生态环境保护法律、法规和科学知识的宣传教育，增强全社会保护水生态环境的意识。 -/
def norm_163d6b0a7b41_8 : Norm := ⟨"各级人民政府及有关部门", "组织开展水生态环境保护法律、法规和科学知识的宣传教育，增强全社会保护水生态环境的意识", .require⟩
theorem cases_163d6b0a7b41_8 : Cases norm_163d6b0a7b41_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境部门应当按照规定向社会公开水生态环境质量等信息。 -/
def norm_163d6b0a7b41_9 : Norm := ⟨"生态环境部门", "按照规定向社会公开水生态环境质量等信息", .require⟩
theorem cases_163d6b0a7b41_9 : Cases norm_163d6b0a7b41_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当坚持绿色发展，实施生态环境分区管控，严守生态保护红线、环境质量底线、资源利用上线，科学指导各类开发保护建设活动。 -/
def norm_163d6b0a7b41_10 : Norm := ⟨"各级人民政府", "坚持绿色发展，实施生态环境分区管控，严守生态保护红线、环境质量底线、资源利用上线，科学指导各类开发保护建设活动", .require⟩
theorem cases_163d6b0a7b41_10 : Cases norm_163d6b0a7b41_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织生态环境等部门根据省下达的重点水污染物排放总量控制指标，结合本行政区域水生态环境质量改善目标，制定重点水污染物排放总量控制指标的分解方案和削减计划并实施。 -/
def norm_163d6b0a7b41_15 : Norm := ⟨"市人民政府", "组织生态环境等部门根据省下达的重点水污染物排放总量控制指标，结合本行政区域水生态环境质量改善目标，制定重点水污染物排放总量控制指标的分解方案和削减计划并实施", .require⟩
theorem cases_163d6b0a7b41_15 : Cases norm_163d6b0a7b41_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得利用雨水排放口等雨水设施排放污水。 -/
def norm_163d6b0a7b41_21 : Norm := ⟨"任何单位和个人", "利用雨水排放口等雨水设施排放污水", .forbid⟩
theorem cases_163d6b0a7b41_21 : Cases norm_163d6b0a7b41_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　高耗水行业和实行排污许可重点管理的企业事业单位和其他生产经营者应当采取措施加强污水处理回用。 -/
def norm_163d6b0a7b41_24 : Norm := ⟨"高耗水行业和实行排污许可重点管理的企业事业单位和其他生产经营者", "采取措施加强污水处理回用", .require⟩
theorem cases_163d6b0a7b41_24 : Cases norm_163d6b0a7b41_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇污水集中处理设施运营单位应当接纳取得污水排入城镇排水管网许可的所有污水。 -/
def norm_163d6b0a7b41_25 : Norm := ⟨"城镇污水集中处理设施运营单位", "接纳取得污水排入城镇排水管网许可的所有污水", .require⟩
theorem cases_163d6b0a7b41_25 : Cases norm_163d6b0a7b41_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　污水处理相关设施的运营单位应当保障城镇排水管网、泵站、污水处理厂等污水处理相关设施正常运行，并实行专业化、信息化、账册化管理。 -/
def norm_163d6b0a7b41_28 : Norm := ⟨"污水处理相关设施的运营单位", "保障城镇排水管网、泵站、污水处理厂等污水处理相关设施正常运行，并实行专业化、信息化、账册化管理", .require⟩
theorem cases_163d6b0a7b41_28 : Cases norm_163d6b0a7b41_28 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　生态环境部门应当对水污染物排放自动监测设备运行情况进行检查，检查情况公众有权查询。 -/
def norm_163d6b0a7b41_56 : Norm := ⟨"生态环境部门", "对水污染物排放自动监测设备运行情况进行检查，检查情况公众有权查询", .require⟩
theorem cases_163d6b0a7b41_56 : Cases norm_163d6b0a7b41_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　负有生态环境保护监督管理职责的部门应当依法将企业事业单位和其他生产经营者有关生态环境违法信息记入信用记录。 -/
def norm_163d6b0a7b41_60 : Norm := ⟨"负有生态环境保护监督管理职责的部门", "依法将企业事业单位和其他生产经营者有关生态环境违法信息记入信用记录", .require⟩
theorem cases_163d6b0a7b41_60 : Cases norm_163d6b0a7b41_60 .aligned .opposed := obligation _ _

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
-/
/- 原文节选　第七条　各级人民政府以及有关部门应当组织开展水资源节约利用的宣传教育和知识普及活动，增强全民节约和保护水资源意识。 -/
def norm_27c77244cd8b_7 : Norm := ⟨"各级人民政府以及有关部门", "组织开展水资源节约利用的宣传教育和知识普及活动，增强全民节约和保护水资源意识", .require⟩
theorem cases_27c77244cd8b_7 : Cases norm_27c77244cd8b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当健全节水技术推广体系，鼓励、支持发明和采用先进的节约用水技术和设备，提高水资源利用效率。 -/
def norm_27c77244cd8b_19 : Norm := ⟨"各级人民政府", "健全节水技术推广体系，鼓励、支持发明和采用先进的节约用水技术和设备，提高水资源利用效率", .require⟩
theorem cases_27c77244cd8b_19 : Cases norm_27c77244cd8b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当将再生水、集蓄雨水等非常规水纳入水资源统一配置，完善扶持措施，鼓励开发利用非常规水，提高非常规水利用率。 -/
def norm_27c77244cd8b_23 : Norm := ⟨"各级人民政府", "将再生水、集蓄雨水等非常规水纳入水资源统一配置，完善扶持措施，鼓励开发利用非常规水，提高非常规水利用率", .require⟩
theorem cases_27c77244cd8b_23 : Cases norm_27c77244cd8b_23 .aligned .opposed := obligation _ _

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
-/
/- 原文节选　第十条　水行政主管部门应当按照职责权限，会同发展改革、自然资源规划、交通运输等有关部门编制水系规划、水域保护规划、河道保护规划等河道专项规划，报本级人民政府批准后实施，并依法报上一级水行政主管部门备案。 -/
def norm_5aba2b9d4b26_10 : Norm := ⟨"水行政主管部门", "按照职责权限，会同发展改革、自然资源规划、交通运输等有关部门编制水系规划、水域保护规划、河道保护规划等河道专项规划，报本级人民政府批准后实施，并依法报上一级水行政主管部门备案", .require⟩
theorem cases_5aba2b9d4b26_10 : Cases norm_5aba2b9d4b26_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　水行政主管部门应当会同有关部门，根据河道专项规划制定河道治理年度计划，明确截污控污、防洪排涝、河道清淤、水系连通、美丽幸福河湖建设等内容，明确责任单位和任务分工，报本级人民政府批准后实施。 -/
def norm_5aba2b9d4b26_12 : Norm := ⟨"水行政主管部门", "会同有关部门，根据河道专项规划制定河道治理年度计划，明确截污控污、防洪排涝、河道清淤、水系连通、美丽幸福河湖建设等内容，明确责任单位和任务分工，报本级人民政府批准后实施", .require⟩
theorem cases_5aba2b9d4b26_12 : Cases norm_5aba2b9d4b26_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门应当根据河道淤积等情况，制定年度清淤计划，明确清淤疏浚的范围和方式、责任主体、资金保障、淤泥处理及处置场所等事项，报本级人民政府批准后实施。 -/
def norm_5aba2b9d4b26_15 : Norm := ⟨"水行政主管部门", "根据河道淤积等情况，制定年度清淤计划，明确清淤疏浚的范围和方式、责任主体、资金保障、淤泥处理及处置场所等事项，报本级人民政府批准后实施", .require⟩
theorem cases_5aba2b9d4b26_15 : Cases norm_5aba2b9d4b26_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水行政主管部门应当根据保障生活、生产和生态环境用水的需要，制定和实施水利工程调度方案，维持河道生态所需要的流量和水位，加强河道水体交换，逐步提高河道水系自然净化能力，改善河道水环境。 -/
def norm_5aba2b9d4b26_18 : Norm := ⟨"水行政主管部门", "根据保障生活、生产和生态环境用水的需要，制定和实施水利工程调度方案，维持河道生态所需要的流量和水位，加强河道水体交换，逐步提高河道水系自然净化能力，改善河道水环境", .require⟩
theorem cases_5aba2b9d4b26_18 : Cases norm_5aba2b9d4b26_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当按照河道分级管理权限制定河道管理名录，并根据水域调查评估情况，及时对河道管理名录进行调整。 -/
def norm_5aba2b9d4b26_19 : Norm := ⟨"水行政主管部门", "按照河道分级管理权限制定河道管理名录，并根据水域调查评估情况，及时对河道管理名录进行调整", .require⟩
theorem cases_5aba2b9d4b26_19 : Cases norm_5aba2b9d4b26_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当组织设置河长制公示牌。 -/
def norm_5aba2b9d4b26_24 : Norm := ⟨"水行政主管部门", "组织设置河长制公示牌", .require⟩
theorem cases_5aba2b9d4b26_24 : Cases norm_5aba2b9d4b26_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　河道管理单位应当按照行业监管要求，明确管理任务，落实美丽幸福河湖长效管护措施。 -/
def norm_5aba2b9d4b26_27 : Norm := ⟨"河道管理单位", "按照行业监管要求，明确管理任务，落实美丽幸福河湖长效管护措施", .require⟩
theorem cases_5aba2b9d4b26_27 : Cases norm_5aba2b9d4b26_27 .aligned .opposed := obligation _ _

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
-/
/- 原文节选　第十七条　未取得测绘执业资格的专业技术人员不得从事与测绘执业资格有关的活动。 -/
def norm_e4502911af3b_17 : Norm := ⟨"未取得测绘执业资格的专业技术人员", "从事与测绘执业资格有关的活动", .forbid⟩
theorem cases_e4502911af3b_17 : Cases norm_e4502911af3b_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　测绘主管部门应当会同发展改革等部门对测绘项目招标投标活动进行监督管理。 -/
def norm_e4502911af3b_20 : Norm := ⟨"测绘主管部门", "会同发展改革等部门对测绘项目招标投标活动进行监督管理", .require⟩
theorem cases_e4502911af3b_20 : Cases norm_e4502911af3b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　测绘单位应当建立健全质量保证体系，对其完成的测绘成果质量负责。 -/
def norm_e4502911af3b_25 : Norm := ⟨"测绘单位", "建立健全质量保证体系，对其完成的测绘成果质量负责", .require⟩
theorem cases_e4502911af3b_25 : Cases norm_e4502911af3b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　测绘主管部门应当建立测绘单位信用档案，及时向社会公布在本行政区域内承揽测绘项目单位的资质、业绩、测绘成果质量以及遵纪守法等情况。 -/
def norm_e4502911af3b_27 : Norm := ⟨"测绘主管部门", "建立测绘单位信用档案，及时向社会公布在本行政区域内承揽测绘项目单位的资质、业绩、测绘成果质量以及遵纪守法等情况", .require⟩
theorem cases_e4502911af3b_27 : Cases norm_e4502911af3b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　测绘主管部门应当加强对测绘成果的统一监督管理，其他有关部门按照职责分工，负责本部门有关的测绘成果工作。 -/
def norm_e4502911af3b_28 : Norm := ⟨"测绘主管部门", "加强对测绘成果的统一监督管理，其他有关部门按照职责分工，负责本部门有关的测绘成果工作", .require⟩
theorem cases_e4502911af3b_28 : Cases norm_e4502911af3b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　测绘主管部门应当建立健全测绘成果资料的汇交接收、保管制度，配备必要的存放设施，确保测绘成果的完整和安全。 -/
def norm_e4502911af3b_31 : Norm := ⟨"测绘主管部门", "建立健全测绘成果资料的汇交接收、保管制度，配备必要的存放设施，确保测绘成果的完整和安全", .require⟩
theorem cases_e4502911af3b_31 : Cases norm_e4502911af3b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　测绘主管部门应当定期编制测绘成果目录，并向社会公布信息。 -/
def norm_e4502911af3b_32 : Norm := ⟨"测绘主管部门", "定期编制测绘成果目录，并向社会公布信息", .require⟩
theorem cases_e4502911af3b_32 : Cases norm_e4502911af3b_32 .aligned .opposed := obligation _ _

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
-/
/- 原文节选　第十二条　市住房城乡建设部门应当会同市政园林、水利、交通运输等部门，组织编制海绵城市建设的设计、施工、验收、运行维护技术导则和评价标准，科学布设监测点，定期评估监测数据。 -/
def norm_7af869af640b_12 : Norm := ⟨"市住房城乡建设部门", "会同市政园林、水利、交通运输等部门，组织编制海绵城市建设的设计、施工、验收、运行维护技术导则和评价标准，科学布设监测点，定期评估监测数据", .require⟩
theorem cases_7af869af640b_12 : Cases norm_7af869af640b_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得擅自拆除、改动、占用海绵城市设施。 -/
def norm_7af869af640b_30 : Norm := ⟨"任何单位和个人", "擅自拆除、改动、占用海绵城市设施", .forbid⟩
theorem cases_7af869af640b_30 : Cases norm_7af869af640b_30 .opposed .aligned := prohibition _ _

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
-/
/- 原文节选　第七条　各级人民政府及有关部门应当将数字消防纳入数字城市总体布局，推动大数据、云计算、物联网等现代化信息技术和先进科学技术手段在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用。 -/
def norm_93335003cc38_7 : Norm := ⟨"各级人民政府及有关部门", "将数字消防纳入数字城市总体布局，推动大数据、云计算、物联网等现代化信息技术和先进科学技术手段在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用", .require⟩
theorem cases_93335003cc38_7 : Cases norm_93335003cc38_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当组织开展常态化消防应急演练和安全宣传教育，提升公民防火、灭火和逃生技能，增强公民的消防法治观念和消防安全意识。 -/
def norm_93335003cc38_8 : Norm := ⟨"各级人民政府及有关部门", "组织开展常态化消防应急演练和安全宣传教育，提升公民防火、灭火和逃生技能，增强公民的消防法治观念和消防安全意识", .require⟩
theorem cases_93335003cc38_8 : Cases norm_93335003cc38_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　个人应当依法履行法律、法规、规章规定的消防安全义务。 -/
def norm_93335003cc38_20 : Norm := ⟨"个人", "依法履行法律、法规、规章规定的消防安全义务", .require⟩
theorem cases_93335003cc38_20 : Cases norm_93335003cc38_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　大型商业综合体的消防安全管理人应当具备与其职责相适应的消防安全知识和管理能力。 -/
def norm_93335003cc38_32 : Norm := ⟨"大型商业综合体的消防安全管理人", "具备与其职责相适应的消防安全知识和管理能力", .require⟩
theorem cases_93335003cc38_32 : Cases norm_93335003cc38_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当按照消防专项规划落实消防站、消防通信、消防救援指挥中心、消防训练基地、灭火救援物资储备基地、消防车通道、消防供水等公共消防设施的建设与管理。 -/
def norm_93335003cc38_47 : Norm := ⟨"各级人民政府", "按照消防专项规划落实消防站、消防通信、消防救援指挥中心、消防训练基地、灭火救援物资储备基地、消防车通道、消防供水等公共消防设施的建设与管理", .require⟩
theorem cases_93335003cc38_47 : Cases norm_93335003cc38_47 .aligned .opposed := obligation _ _

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
-/
/- 原文节选　第八条　市湿地行政主管部门应当设立湿地保护专家委员会。 -/
def norm_11af47361a40_8 : Norm := ⟨"市湿地行政主管部门", "设立湿地保护专家委员会", .require⟩
theorem cases_11af47361a40_8 : Cases norm_11af47361a40_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　湿地行政主管部门应当按照湿地保护规划，组织对退化和遭破坏的湿地进行科学评估，指导并督促相关单位采取栖息地营造、植被恢复、生物多样性维护、生态廊道构建、水源补充、水体交换、退耕（垦）还湿、退渔还湿、污染治理、生物防控等措施进行修复。 -/
def norm_11af47361a40_25 : Norm := ⟨"湿地行政主管部门", "按照湿地保护规划，组织对退化和遭破坏的湿地进行科学评估，指导并督促相关单位采取栖息地营造、植被恢复、生物多样性维护、生态廊道构建、水源补充、水体交换、退耕（垦）还湿、退渔还湿、污染治理、生物防控等措施进行修复", .require⟩
theorem cases_11af47361a40_25 : Cases norm_11af47361a40_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　湿地行政主管部门应当会同有关部门建立湿地资源数据库，定期组织开展湿地资源调查，并将调查结果报告本级人民政府和上一级湿地行政主管部门。 -/
def norm_11af47361a40_44 : Norm := ⟨"湿地行政主管部门", "会同有关部门建立湿地资源数据库，定期组织开展湿地资源调查，并将调查结果报告本级人民政府和上一级湿地行政主管部门", .require⟩
theorem cases_11af47361a40_44 : Cases norm_11af47361a40_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　湿地行政主管部门应当制定湿地保护应急预案，报同级人民政府批准。 -/
def norm_11af47361a40_45 : Norm := ⟨"湿地行政主管部门", "制定湿地保护应急预案，报同级人民政府批准", .require⟩
theorem cases_11af47361a40_45 : Cases norm_11af47361a40_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　湿地管理责任单位应当加强湿地日常管理，加强巡查、检查工作，组织或者配合有关部门的湿地资源监测、调查和科学研究工作，配合有关部门开展湿地宣传、科普教育活动，对破坏湿地的行为进行劝阻、制止并报告有关部门。 -/
def norm_11af47361a40_46 : Norm := ⟨"湿地管理责任单位", "加强湿地日常管理，加强巡查、检查工作，组织或者配合有关部门的湿地资源监测、调查和科学研究工作，配合有关部门开展湿地宣传、科普教育活动，对破坏湿地的行为进行劝阻、制止并报告有关部门", .require⟩
theorem cases_11af47361a40_46 : Cases norm_11af47361a40_46 .aligned .opposed := obligation _ _

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
-/
/- 原文节选　第六条　燃气行业协会应当依照法律、法规和章程的规定，建立行业自律机制，推进行业诚信体系建设，接受燃气主管部门的指导和监督。 -/
def norm_4034f05c8b82_6 : Norm := ⟨"燃气行业协会", "依照法律、法规和章程的规定，建立行业自律机制，推进行业诚信体系建设，接受燃气主管部门的指导和监督", .require⟩
theorem cases_4034f05c8b82_6 : Cases norm_4034f05c8b82_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　燃气经营企业应当将燃气安全纳入本单位的安全生产管理工作。 -/
def norm_4034f05c8b82_18 : Norm := ⟨"燃气经营企业", "将燃气安全纳入本单位的安全生产管理工作", .require⟩
theorem cases_4034f05c8b82_18 : Cases norm_4034f05c8b82_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当建立健全与相关监管部门信息化平台相互联通的用户服务信息系统，实行用户档案管理和实名制销售。 -/
def norm_4034f05c8b82_23 : Norm := ⟨"燃气经营企业", "建立健全与相关监管部门信息化平台相互联通的用户服务信息系统，实行用户档案管理和实名制销售", .require⟩
theorem cases_4034f05c8b82_23 : Cases norm_4034f05c8b82_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　燃气经营企业应当向社会公布并在业务受理场所公示业务流程、服务项目、服务承诺、收费标准和投诉方式等信息，并按照国家燃气服务标准提供服务。 -/
def norm_4034f05c8b82_29 : Norm := ⟨"燃气经营企业", "向社会公布并在业务受理场所公示业务流程、服务项目、服务承诺、收费标准和投诉方式等信息，并按照国家燃气服务标准提供服务", .require⟩
theorem cases_4034f05c8b82_29 : Cases norm_4034f05c8b82_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　燃气经营企业应当制定用户安全用气规则，通过向用户发放安全用气手册等方式，对用户进行燃气安全使用教育，提高用户安全意识。 -/
def norm_4034f05c8b82_30 : Norm := ⟨"燃气经营企业", "制定用户安全用气规则，通过向用户发放安全用气手册等方式，对用户进行燃气安全使用教育，提高用户安全意识", .require⟩
theorem cases_4034f05c8b82_30 : Cases norm_4034f05c8b82_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　燃气主管部门应当会同自然资源规划部门依照法律、法规和国家有关标准、规定，划定燃气设施安全保护范围，并向社会公布。 -/
def norm_4034f05c8b82_41 : Norm := ⟨"燃气主管部门", "会同自然资源规划部门依照法律、法规和国家有关标准、规定，划定燃气设施安全保护范围，并向社会公布", .require⟩
theorem cases_4034f05c8b82_41 : Cases norm_4034f05c8b82_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　燃气主管部门应当会同公安、住房城乡建设、生态环境、应急管理等部门和消防救援机构建立健全燃气安全预警联动机制。 -/
def norm_4034f05c8b82_46 : Norm := ⟨"燃气主管部门", "会同公安、住房城乡建设、生态环境、应急管理等部门和消防救援机构建立健全燃气安全预警联动机制", .require⟩
theorem cases_4034f05c8b82_46 : Cases norm_4034f05c8b82_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　燃气经营企业应当设置并公布抢险抢修电话，设立专门岗位每天二十四小时值班。 -/
def norm_4034f05c8b82_48 : Norm := ⟨"燃气经营企业", "设置并公布抢险抢修电话，设立专门岗位每天二十四小时值班", .require⟩
theorem cases_4034f05c8b82_48 : Cases norm_4034f05c8b82_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　燃气主管部门应当会同有关部门建立燃气事故统计分析制度，定期通报事故处理结果。 -/
def norm_4034f05c8b82_49 : Norm := ⟨"燃气主管部门", "会同有关部门建立燃气事故统计分析制度，定期通报事故处理结果", .require⟩
theorem cases_4034f05c8b82_49 : Cases norm_4034f05c8b82_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　燃气主管部门以及其他有关部门应当按照燃气安全监管责任清单，建立隐患排查整治机制，定期组织对燃气设施建设以及燃气储存、充装、运输、经营、使用等环节的安全责任落实和隐患排查整改情况开展安全监督检查，及时消除隐患。 -/
def norm_4034f05c8b82_52 : Norm := ⟨"燃气主管部门以及其他有关部门", "按照燃气安全监管责任清单，建立隐患排查整治机制，定期组织对燃气设施建设以及燃气储存、充装、运输、经营、使用等环节的安全责任落实和隐患排查整改情况开展安全监督检查，及时消除隐患", .require⟩
theorem cases_4034f05c8b82_52 : Cases norm_4034f05c8b82_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　瓶装燃气气瓶检验机构应当按照特种设备安全技术规范和相关标准对瓶装燃气经营企业送检的气瓶进行检验，确保检验完成后气瓶的信息标志完好且与气瓶瓶体相对应，并按照要求更新信息标志中的气瓶检验信息。 -/
def norm_4034f05c8b82_55 : Norm := ⟨"瓶装燃气气瓶检验机构", "按照特种设备安全技术规范和相关标准对瓶装燃气经营企业送检的气瓶进行检验，确保检验完成后气瓶的信息标志完好且与气瓶瓶体相对应，并按照要求更新信息标志中的气瓶检验信息", .require⟩
theorem cases_4034f05c8b82_55 : Cases norm_4034f05c8b82_55 .aligned .opposed := obligation _ _

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
-/
/- 原文节选　第七条　物业服务行业协会应当加强行业自律管理，制定行业规范，培训从业人员，规范从业行为，促进诚信经营，提高物业服务水平。 -/
def norm_0ff0fc08b1af_7 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，制定行业规范，培训从业人员，规范从业行为，促进诚信经营，提高物业服务水平", .require⟩
theorem cases_0ff0fc08b1af_7 : Cases norm_0ff0fc08b1af_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　物业管理行政主管部门应当对街道办事处（镇人民政府）物业管理工作人员、社区居（村）民委员会相关人员、业主大会筹备组成员、业主委员会成员、物业管理委员会成员进行物业管理法律、法规和业务知识培训，提高物业管理水平。 -/
def norm_0ff0fc08b1af_12 : Norm := ⟨"物业管理行政主管部门", "对街道办事处（镇人民政府）物业管理工作人员、社区居（村）民委员会相关人员、业主大会筹备组成员、业主委员会成员、物业管理委员会成员进行物业管理法律、法规和业务知识培训，提高物业管理水平", .require⟩
theorem cases_0ff0fc08b1af_12 : Cases norm_0ff0fc08b1af_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　业主大会和业主委员会应当按照物业管理相关法律、法规和本条例等有关规定履行职责。 -/
def norm_0ff0fc08b1af_13 : Norm := ⟨"业主大会和业主委员会", "按照物业管理相关法律、法规和本条例等有关规定履行职责", .require⟩
theorem cases_0ff0fc08b1af_13 : Cases norm_0ff0fc08b1af_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　物业管理委员会应当依法履行职责。 -/
def norm_0ff0fc08b1af_21 : Norm := ⟨"物业管理委员会", "依法履行职责", .require⟩
theorem cases_0ff0fc08b1af_21 : Cases norm_0ff0fc08b1af_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　新建物业建设单位应当与选聘的物业服务企业签订前期物业服务合同。 -/
def norm_0ff0fc08b1af_26 : Norm := ⟨"新建物业建设单位", "与选聘的物业服务企业签订前期物业服务合同", .require⟩
theorem cases_0ff0fc08b1af_26 : Cases norm_0ff0fc08b1af_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　业主应当遵守管理规约，按照物业服务合同约定履行义务。 -/
def norm_0ff0fc08b1af_44 : Norm := ⟨"业主", "遵守管理规约，按照物业服务合同约定履行义务", .require⟩
theorem cases_0ff0fc08b1af_44 : Cases norm_0ff0fc08b1af_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　建设单位应当对所售物业承担质量保修责任，对在质量保修期内发生属于保修范围的质量问题履行保修义务，并依法承担相应的赔偿责任。 -/
def norm_0ff0fc08b1af_46 : Norm := ⟨"建设单位", "对所售物业承担质量保修责任，对在质量保修期内发生属于保修范围的质量问题履行保修义务，并依法承担相应的赔偿责任", .require⟩
theorem cases_0ff0fc08b1af_46 : Cases norm_0ff0fc08b1af_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位应当在办理房屋所有权首次登记之前，将首期住宅专项维修资金一次性交存至住宅专项维修资金专户，并在物业交付使用或者办理房屋所有权转移登记时，根据专有部分面积按照同一交存标准向业主收取，其余部分的首期住宅专项维修资金由建设单位承担。 -/
def norm_0ff0fc08b1af_51 : Norm := ⟨"建设单位", "在办理房屋所有权首次登记之前，将首期住宅专项维修资金一次性交存至住宅专项维修资金专户，并在物业交付使用或者办理房屋所有权转移登记时，根据专有部分面积按照同一交存标准向业主收取，其余部分的首期住宅专项维修资金由建设单位承担", .require⟩
theorem cases_0ff0fc08b1af_51 : Cases norm_0ff0fc08b1af_51 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　市人民政府及其有关部门应当根据本条例制定相关的具体实施规定，农村集中居住区物业管理相关规定另行制定。 -/
def norm_0ff0fc08b1af_71 : Norm := ⟨"市人民政府及其有关部门", "根据本条例制定相关的具体实施规定，农村集中居住区物业管理相关规定另行制定", .require⟩
theorem cases_0ff0fc08b1af_71 : Cases norm_0ff0fc08b1af_71 .aligned .opposed := obligation _ _

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
-/
/- 原文节选　第十二条　市人民政府应当建立市级生态补偿资金统筹制度，统筹安排生态补偿资金的分配和使用。 -/
def norm_1699a8a9a1bc_12 : Norm := ⟨"市人民政府", "建立市级生态补偿资金统筹制度，统筹安排生态补偿资金的分配和使用", .require⟩
theorem cases_1699a8a9a1bc_12 : Cases norm_1699a8a9a1bc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　获得生态补偿的组织和个人应当依法或者按照约定履行相应的生态保护责任，落实保护措施，维护生态安全，改善生态环境。 -/
def norm_1699a8a9a1bc_14 : Norm := ⟨"获得生态补偿的组织和个人", "依法或者按照约定履行相应的生态保护责任，落实保护措施，维护生态安全，改善生态环境", .require⟩
theorem cases_1699a8a9a1bc_14 : Cases norm_1699a8a9a1bc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　获得生态补偿的组织应当将生态补偿资金使用情况在本组织范围内进行公示，并按照规定每年报告生态补偿资金的使用情况。 -/
def norm_1699a8a9a1bc_19 : Norm := ⟨"获得生态补偿的组织", "将生态补偿资金使用情况在本组织范围内进行公示，并按照规定每年报告生态补偿资金的使用情况", .require⟩
theorem cases_1699a8a9a1bc_19 : Cases norm_1699a8a9a1bc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　财政部门应当定期组织同级自然资源、农业农村、生态环境等部门，对生态补偿资金的使用情况进行绩效评价和监督检查。 -/
def norm_1699a8a9a1bc_20 : Norm := ⟨"财政部门", "定期组织同级自然资源、农业农村、生态环境等部门，对生态补偿资金的使用情况进行绩效评价和监督检查", .require⟩
theorem cases_1699a8a9a1bc_20 : Cases norm_1699a8a9a1bc_20 .aligned .opposed := obligation _ _

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
-/
/- 原文节选　第十八条　市环境卫生行政管理部门应当根据国家和省有关规定制定生活垃圾分类收集容器设置规范，并向社会公布。 -/
def norm_9e42d22ba14c_18 : Norm := ⟨"市环境卫生行政管理部门", "根据国家和省有关规定制定生活垃圾分类收集容器设置规范，并向社会公布", .require⟩
theorem cases_9e42d22ba14c_18 : Cases norm_9e42d22ba14c_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　环境卫生行政管理部门应当制定生活垃圾收集、运输应急预案，建立健全应急机制。 -/
def norm_9e42d22ba14c_30 : Norm := ⟨"环境卫生行政管理部门", "制定生活垃圾收集、运输应急预案，建立健全应急机制", .require⟩
theorem cases_9e42d22ba14c_30 : Cases norm_9e42d22ba14c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　环境卫生行政管理部门应当根据生活垃圾的成分、物化特性，结合生活垃圾处理设施的产能状态以及安全性、经济性，统筹安排生活垃圾分类处理。 -/
def norm_9e42d22ba14c_32 : Norm := ⟨"环境卫生行政管理部门", "根据生活垃圾的成分、物化特性，结合生活垃圾处理设施的产能状态以及安全性、经济性，统筹安排生活垃圾分类处理", .require⟩
theorem cases_9e42d22ba14c_32 : Cases norm_9e42d22ba14c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　环境卫生行政管理部门应当制定本行政区域生活垃圾处理应急预案，建立健全应急机制。 -/
def norm_9e42d22ba14c_37 : Norm := ⟨"环境卫生行政管理部门", "制定本行政区域生活垃圾处理应急预案，建立健全应急机制", .require⟩
theorem cases_9e42d22ba14c_37 : Cases norm_9e42d22ba14c_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　餐饮经营单位应当设置醒目标识，提示消费者合理消费，适量点餐。 -/
def norm_9e42d22ba14c_41 : Norm := ⟨"餐饮经营单位", "设置醒目标识，提示消费者合理消费，适量点餐", .require⟩
theorem cases_9e42d22ba14c_41 : Cases norm_9e42d22ba14c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　相关行业协会应当制定行业规范，开展本行业内的生活垃圾分类知识宣传，引导、督促会员遵守生活垃圾分类管理相关规定。 -/
def norm_9e42d22ba14c_48 : Norm := ⟨"相关行业协会", "制定行业规范，开展本行业内的生活垃圾分类知识宣传，引导、督促会员遵守生活垃圾分类管理相关规定", .require⟩
theorem cases_9e42d22ba14c_48 : Cases norm_9e42d22ba14c_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　环境卫生行政管理部门应当建立和完善生活垃圾分类监督检查制度，对生活垃圾分类投放管理责任人和从事生活垃圾分类收集、运输、处理服务的单位进行监督检查。 -/
def norm_9e42d22ba14c_53 : Norm := ⟨"环境卫生行政管理部门", "建立和完善生活垃圾分类监督检查制度，对生活垃圾分类投放管理责任人和从事生活垃圾分类收集、运输、处理服务的单位进行监督检查", .require⟩
theorem cases_9e42d22ba14c_53 : Cases norm_9e42d22ba14c_53 .aligned .opposed := obligation _ _

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
-/
/- 原文节选　第六条　市场监督管理部门应当加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识和自我保护能力。 -/
def norm_899c1a097606_6 : Norm := ⟨"市场监督管理部门", "加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识和自我保护能力", .require⟩
theorem cases_899c1a097606_6 : Cases norm_899c1a097606_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电梯行业协会应当加强行业自律管理，制定行业服务规范，参与相关标准制定，推进行业诚信体系建设，促进行业有序竞争和规范运作。 -/
def norm_899c1a097606_9 : Norm := ⟨"电梯行业协会", "加强行业自律管理，制定行业服务规范，参与相关标准制定，推进行业诚信体系建设，促进行业有序竞争和规范运作", .require⟩
theorem cases_899c1a097606_9 : Cases norm_899c1a097606_9 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市场监督管理部门应当制定电梯应急预案，运用全市统一的电梯安全应急处置平台，组织、指挥、协调本市电梯应急救援工作，并与物联网智慧监管平台衔接，实现信息共享。 -/
def norm_899c1a097606_40 : Norm := ⟨"市场监督管理部门", "制定电梯应急预案，运用全市统一的电梯安全应急处置平台，组织、指挥、协调本市电梯应急救援工作，并与物联网智慧监管平台衔接，实现信息共享", .require⟩
theorem cases_899c1a097606_40 : Cases norm_899c1a097606_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　电梯使用单位应当建立二十四小时值班制度，设立值班电话并保持畅通。 -/
def norm_899c1a097606_42 : Norm := ⟨"电梯使用单位", "建立二十四小时值班制度，设立值班电话并保持畅通", .require⟩
theorem cases_899c1a097606_42 : Cases norm_899c1a097606_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市场监督管理部门应当每年制定安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查。 -/
def norm_899c1a097606_46 : Norm := ⟨"市场监督管理部门", "每年制定安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查", .require⟩
theorem cases_899c1a097606_46 : Cases norm_899c1a097606_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市场监督管理部门应当每年对电梯维护保养单位进行考核，并将考核结果向社会公开。 -/
def norm_899c1a097606_48 : Norm := ⟨"市场监督管理部门", "每年对电梯维护保养单位进行考核，并将考核结果向社会公开", .require⟩
theorem cases_899c1a097606_48 : Cases norm_899c1a097606_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　住房城乡建设部门应当做好电梯的选型配置、土建及防水、供配电等配套设施的设计审查，以及电梯井道、底坑、机房等电梯土建工程建筑质量的监督工作。 -/
def norm_899c1a097606_49 : Norm := ⟨"住房城乡建设部门", "做好电梯的选型配置、土建及防水、供配电等配套设施的设计审查，以及电梯井道、底坑、机房等电梯土建工程建筑质量的监督工作", .require⟩
theorem cases_899c1a097606_49 : Cases norm_899c1a097606_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市场监督管理部门应当建立电梯安全投诉、举报制度，公布投诉、举报渠道。 -/
def norm_899c1a097606_51 : Norm := ⟨"市场监督管理部门", "建立电梯安全投诉、举报制度，公布投诉、举报渠道", .require⟩
theorem cases_899c1a097606_51 : Cases norm_899c1a097606_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市市场监督管理部门应当每年发布本市电梯安全状况报告，反映电梯质量、维护保养质量状况。 -/
def norm_899c1a097606_53 : Norm := ⟨"市市场监督管理部门", "每年发布本市电梯安全状况报告，反映电梯质量、维护保养质量状况", .require⟩
theorem cases_899c1a097606_53 : Cases norm_899c1a097606_53 .aligned .opposed := obligation _ _

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
-/
/- 原文节选　第九条　市人民政府应当建立健全信息发布机制，及时向社会公开发布知识产权促进和保护状况。 -/
def norm_dbbea5e914b4_9 : Norm := ⟨"市人民政府", "建立健全信息发布机制，及时向社会公开发布知识产权促进和保护状况", .require⟩
theorem cases_dbbea5e914b4_9 : Cases norm_dbbea5e914b4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　版权部门应当采取措施，鼓励和支持优秀作品的创作、推广、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动著作权交易和产业健康发展。 -/
def norm_dbbea5e914b4_12 : Norm := ⟨"版权部门", "采取措施，鼓励和支持优秀作品的创作、推广、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动著作权交易和产业健康发展", .require⟩
theorem cases_dbbea5e914b4_12 : Cases norm_dbbea5e914b4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市场监管（知识产权）部门应当会同发展改革、科技、工业和信息化等部门，推动地标产业、优势产业、未来产业领域的高价值专利前瞻性布局，促进专利与产业发展融合。 -/
def norm_dbbea5e914b4_13 : Norm := ⟨"市场监管（知识产权）部门", "会同发展改革、科技、工业和信息化等部门，推动地标产业、优势产业、未来产业领域的高价值专利前瞻性布局，促进专利与产业发展融合", .require⟩
theorem cases_dbbea5e914b4_13 : Cases norm_dbbea5e914b4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市场监管（知识产权）部门应当围绕地标产业、优势产业、未来产业引导建设知识产权运营中心。 -/
def norm_dbbea5e914b4_14 : Norm := ⟨"市场监管（知识产权）部门", "围绕地标产业、优势产业、未来产业引导建设知识产权运营中心", .require⟩
theorem cases_dbbea5e914b4_14 : Cases norm_dbbea5e914b4_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场监管（知识产权）部门应当会同发展改革、科技、工业和信息化等部门加强专利导航工作，开展专利信息分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供专利信息支撑。 -/
def norm_dbbea5e914b4_22 : Norm := ⟨"市场监管（知识产权）部门", "会同发展改革、科技、工业和信息化等部门加强专利导航工作，开展专利信息分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供专利信息支撑", .require⟩
theorem cases_dbbea5e914b4_22 : Cases norm_dbbea5e914b4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有知识产权管理职责的部门应当支持知识产权服务机构建设，加强对服务机构从事知识产权代理、咨询、培训、鉴定、评估、信息服务等业务活动的管理和指导，推动知识产权服务机构规范发展。 -/
def norm_dbbea5e914b4_23 : Norm := ⟨"负有知识产权管理职责的部门", "支持知识产权服务机构建设，加强对服务机构从事知识产权代理、咨询、培训、鉴定、评估、信息服务等业务活动的管理和指导，推动知识产权服务机构规范发展", .require⟩
theorem cases_dbbea5e914b4_23 : Cases norm_dbbea5e914b4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　知识产权行业组织应当依照法律、法规和章程的规定，制定行业规范，促进行业发展，为会员单位提供知识产权业务培训、维权援助等服务。 -/
def norm_dbbea5e914b4_24 : Norm := ⟨"知识产权行业组织", "依照法律、法规和章程的规定，制定行业规范，促进行业发展，为会员单位提供知识产权业务培训、维权援助等服务", .require⟩
theorem cases_dbbea5e914b4_24 : Cases norm_dbbea5e914b4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市场监管（知识产权）部门应当加强知识产权审查能力建设，利用数字技术优化审查流程，提升知识产权审查服务水平，为知识产权审查提供便捷优质的服务。 -/
def norm_dbbea5e914b4_25 : Norm := ⟨"市场监管（知识产权）部门", "加强知识产权审查能力建设，利用数字技术优化审查流程，提升知识产权审查服务水平，为知识产权审查提供便捷优质的服务", .require⟩
theorem cases_dbbea5e914b4_25 : Cases norm_dbbea5e914b4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　司法行政部门应当鼓励和支持公证机构运用大数据、区块链等技术创新公证服务方式，优化知识产权案件存证、现场监督、证据保全等服务流程。 -/
def norm_dbbea5e914b4_26 : Norm := ⟨"司法行政部门", "鼓励和支持公证机构运用大数据、区块链等技术创新公证服务方式，优化知识产权案件存证、现场监督、证据保全等服务流程", .require⟩
theorem cases_dbbea5e914b4_26 : Cases norm_dbbea5e914b4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市场监管（知识产权）部门应当加强知识产权专家库建设，为企业、高等学校、科研院所等单位和个人提供知识产权咨询、论证等专业服务，提升知识产权竞争力。 -/
def norm_dbbea5e914b4_28 : Norm := ⟨"市场监管（知识产权）部门", "加强知识产权专家库建设，为企业、高等学校、科研院所等单位和个人提供知识产权咨询、论证等专业服务，提升知识产权竞争力", .require⟩
theorem cases_dbbea5e914b4_28 : Cases norm_dbbea5e914b4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　负有知识产权管理职责的部门以及有关部门应当推动企业、高等学校、科研院所、产业园区、行业组织等组建知识产权联盟，加强知识产权促进和保护的研究和交流合作。 -/
def norm_dbbea5e914b4_30 : Norm := ⟨"负有知识产权管理职责的部门以及有关部门", "推动企业、高等学校、科研院所、产业园区、行业组织等组建知识产权联盟，加强知识产权促进和保护的研究和交流合作", .require⟩
theorem cases_dbbea5e914b4_30 : Cases norm_dbbea5e914b4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　负有知识产权管理职责的部门应当提供海外知识产权制度指引，发布海外知识产权风险预警提示、维权典型案例等信息，收集本市企业的海外知识产权纠纷信息和诉求，为企业海外发展提供指导。 -/
def norm_dbbea5e914b4_31 : Norm := ⟨"负有知识产权管理职责的部门", "提供海外知识产权制度指引，发布海外知识产权风险预警提示、维权典型案例等信息，收集本市企业的海外知识产权纠纷信息和诉求，为企业海外发展提供指导", .require⟩
theorem cases_dbbea5e914b4_31 : Cases norm_dbbea5e914b4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　负有知识产权管理职责的部门应当加强重点行业、重点企业、重点产品和重点领域、新兴领域知识产权发展态势的研究，建立健全知识产权纠纷风险预警机制。 -/
def norm_dbbea5e914b4_33 : Norm := ⟨"负有知识产权管理职责的部门", "加强重点行业、重点企业、重点产品和重点领域、新兴领域知识产权发展态势的研究，建立健全知识产权纠纷风险预警机制", .require⟩
theorem cases_dbbea5e914b4_33 : Cases norm_dbbea5e914b4_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市场监管（知识产权）部门应当会同数据等部门建立与数据相关的知识产权保护机制，引导企业、高等学校、科研院所等单位和个人对与数据相关的知识产权按照国家有关规定保护和登记，推进相关保护规则构建以及流通使用、开放共享等领域的标准规范体系建设。 -/
def norm_dbbea5e914b4_34 : Norm := ⟨"市场监管（知识产权）部门", "会同数据等部门建立与数据相关的知识产权保护机制，引导企业、高等学校、科研院所等单位和个人对与数据相关的知识产权按照国家有关规定保护和登记，推进相关保护规则构建以及流通使用、开放共享等领域的标准规范体系建设", .require⟩
theorem cases_dbbea5e914b4_34 : Cases norm_dbbea5e914b4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监管（知识产权）部门应当会同有关部门建立健全商标保护制度，加强对享有较高知名度、具有较大市场影响力和容易被侵权、假冒的注册商标的保护。 -/
def norm_dbbea5e914b4_35 : Norm := ⟨"市场监管（知识产权）部门", "会同有关部门建立健全商标保护制度，加强对享有较高知名度、具有较大市场影响力和容易被侵权、假冒的注册商标的保护", .require⟩
theorem cases_dbbea5e914b4_35 : Cases norm_dbbea5e914b4_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监管（知识产权）部门应当支持和指导经营者建立健全符合行业特点和自身技术要求的商业秘密保护管理制度，鼓励行业组织制定商业秘密保护规范、指引，推动建立商业秘密协同保护机制，促进商业秘密保护水平整体提升。 -/
def norm_dbbea5e914b4_36 : Norm := ⟨"市场监管（知识产权）部门", "支持和指导经营者建立健全符合行业特点和自身技术要求的商业秘密保护管理制度，鼓励行业组织制定商业秘密保护规范、指引，推动建立商业秘密协同保护机制，促进商业秘密保护水平整体提升", .require⟩
theorem cases_dbbea5e914b4_36 : Cases norm_dbbea5e914b4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　电子商务平台经营者应当履行知识产权保护责任，加强商品知识产权相关信息展示，建立知识产权维权机制，加强知识产权保护。 -/
def norm_dbbea5e914b4_37 : Norm := ⟨"电子商务平台经营者", "履行知识产权保护责任，加强商品知识产权相关信息展示，建立知识产权维权机制，加强知识产权保护", .require⟩
theorem cases_dbbea5e914b4_37 : Cases norm_dbbea5e914b4_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市市场监管（知识产权）部门应当会同展会活动主管部门健全展会知识产权保护规则，推动在展会活动合同示范文本中完善知识产权保护相关内容。 -/
def norm_dbbea5e914b4_38 : Norm := ⟨"市市场监管（知识产权）部门", "会同展会活动主管部门健全展会知识产权保护规则，推动在展会活动合同示范文本中完善知识产权保护相关内容", .require⟩
theorem cases_dbbea5e914b4_38 : Cases norm_dbbea5e914b4_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市场监管（知识产权）部门应当会同有关部门推进知识产权领域分级分类监管，加强知识产权领域信用承诺和分级分类监管工作，依法依规开展守信激励、失信约束与信用修复。 -/
def norm_dbbea5e914b4_39 : Norm := ⟨"市场监管（知识产权）部门", "会同有关部门推进知识产权领域分级分类监管，加强知识产权领域信用承诺和分级分类监管工作，依法依规开展守信激励、失信约束与信用修复", .require⟩
theorem cases_dbbea5e914b4_39 : Cases norm_dbbea5e914b4_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　负有知识产权管理职责的部门应当建立健全知识产权维权援助机制，推动专业化知识产权维权援助机构的设立，鼓励知识产权行业组织开展公益代理和维权援助。 -/
def norm_dbbea5e914b4_40 : Norm := ⟨"负有知识产权管理职责的部门", "建立健全知识产权维权援助机制，推动专业化知识产权维权援助机构的设立，鼓励知识产权行业组织开展公益代理和维权援助", .require⟩
theorem cases_dbbea5e914b4_40 : Cases norm_dbbea5e914b4_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　负有知识产权管理职责的部门应当健全知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的监督检查。 -/
def norm_dbbea5e914b4_43 : Norm := ⟨"负有知识产权管理职责的部门", "健全知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的监督检查", .require⟩
theorem cases_dbbea5e914b4_43 : Cases norm_dbbea5e914b4_43 .aligned .opposed := obligation _ _

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
-/
/- 原文节选　第十一条　社区戒毒康复工作机构应当根据社区戒毒康复人员情况，成立社区戒毒康复工作小组。 -/
def norm_53e35a4c877b_11 : Norm := ⟨"社区戒毒康复工作机构", "根据社区戒毒康复人员情况，成立社区戒毒康复工作小组", .require⟩
theorem cases_53e35a4c877b_11 : Cases norm_53e35a4c877b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　社区戒毒康复人员应当遵守社区戒毒康复协议，接受公安机关定期不定时的吸毒检测，保持与社区戒毒康复工作小组联系。 -/
def norm_53e35a4c877b_20 : Norm := ⟨"社区戒毒康复人员", "遵守社区戒毒康复协议，接受公安机关定期不定时的吸毒检测，保持与社区戒毒康复工作小组联系", .require⟩
theorem cases_53e35a4c877b_20 : Cases norm_53e35a4c877b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　社区戒毒康复人员的家庭成员应当配合社区戒毒康复工作小组开展工作，监督社区戒毒康复人员的戒毒康复情况，引导其进行有益身心健康的活动，预防和制止其吸食和注射毒品。 -/
def norm_53e35a4c877b_21 : Norm := ⟨"社区戒毒康复人员的家庭成员", "配合社区戒毒康复工作小组开展工作，监督社区戒毒康复人员的戒毒康复情况，引导其进行有益身心健康的活动，预防和制止其吸食和注射毒品", .require⟩
theorem cases_53e35a4c877b_21 : Cases norm_53e35a4c877b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　社区戒毒康复工作机构应当在社区戒毒康复期满前十五日内向公安机关出具期满评估鉴定。 -/
def norm_53e35a4c877b_26 : Norm := ⟨"社区戒毒康复工作机构", "在社区戒毒康复期满前十五日内向公安机关出具期满评估鉴定", .require⟩
theorem cases_53e35a4c877b_26 : Cases norm_53e35a4c877b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　卫生部门应当在符合条件的社区建立戒毒药物维持治疗门诊或者延伸服药点，做好社区戒毒康复人员的戒毒治疗、康复指导、常规医疗服务等工作,拓展戒毒药物维持治疗覆盖面。 -/
def norm_53e35a4c877b_32 : Norm := ⟨"卫生部门", "在符合条件的社区建立戒毒药物维持治疗门诊或者延伸服药点，做好社区戒毒康复人员的戒毒治疗、康复指导、常规医疗服务等工作,拓展戒毒药物维持治疗覆盖面", .require⟩
theorem cases_53e35a4c877b_32 : Cases norm_53e35a4c877b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人力资源和社会保障部门应当将社区戒毒康复人员纳入劳动职业技能培训总体规划，完善促进社区戒毒康复人员就业政策，组织、实施对社区戒毒康复人员的职业技能培训、就业指导和就业援助。 -/
def norm_53e35a4c877b_33 : Norm := ⟨"人力资源和社会保障部门", "将社区戒毒康复人员纳入劳动职业技能培训总体规划，完善促进社区戒毒康复人员就业政策，组织、实施对社区戒毒康复人员的职业技能培训、就业指导和就业援助", .require⟩
theorem cases_53e35a4c877b_33 : Cases norm_53e35a4c877b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政部门应当将符合条件的社区戒毒康复人员家庭纳入最低生活保障或者特困人员供养范围，对因特殊原因导致基本生活暂时困难的社区戒毒康复人员按照规定给予临时救助。 -/
def norm_53e35a4c877b_34 : Norm := ⟨"民政部门", "将符合条件的社区戒毒康复人员家庭纳入最低生活保障或者特困人员供养范围，对因特殊原因导致基本生活暂时困难的社区戒毒康复人员按照规定给予临时救助", .require⟩
theorem cases_53e35a4c877b_34 : Cases norm_53e35a4c877b_34 .aligned .opposed := obligation _ _

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
-/
/- 原文节选　第十二条　卫生健康部门应当加强心理健康服务指导，依托精神卫生专科医疗机构建立心理健康服务指导中心，组织开展心理咨询辅导、心理危机干预服务和相应的技术培训等工作，完善心理健康服务平台和全市统一的二十四小时心理援助热线。 -/
def norm_e19c0cc1029a_12 : Norm := ⟨"卫生健康部门", "加强心理健康服务指导，依托精神卫生专科医疗机构建立心理健康服务指导中心，组织开展心理咨询辅导、心理危机干预服务和相应的技术培训等工作，完善心理健康服务平台和全市统一的二十四小时心理援助热线", .require⟩
theorem cases_e19c0cc1029a_12 : Cases norm_e19c0cc1029a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市卫生健康部门应当建立全市统一的精神卫生数据管理平台，组织开展精神障碍发生状况、发展趋势等监测和专题调查。 -/
def norm_e19c0cc1029a_13 : Norm := ⟨"市卫生健康部门", "建立全市统一的精神卫生数据管理平台，组织开展精神障碍发生状况、发展趋势等监测和专题调查", .require⟩
theorem cases_e19c0cc1029a_13 : Cases norm_e19c0cc1029a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校应当建立健全心理健康教育、预警、咨询和干预机制，按照规定设立心理健康教育与咨询中心（室），配备专兼职心理健康教师、辅导人员，开设心理健康教育课程，开展学生心理健康监测评估，提供心理健康服务。 -/
def norm_e19c0cc1029a_14 : Norm := ⟨"学校", "建立健全心理健康教育、预警、咨询和干预机制，按照规定设立心理健康教育与咨询中心（室），配备专兼职心理健康教师、辅导人员，开设心理健康教育课程，开展学生心理健康监测评估，提供心理健康服务", .require⟩
theorem cases_e19c0cc1029a_14 : Cases norm_e19c0cc1029a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安等部门应当对看守所、拘留所等监管场所的工作人员开展心理健康和精神卫生知识培训。 -/
def norm_e19c0cc1029a_15 : Norm := ⟨"公安等部门", "对看守所、拘留所等监管场所的工作人员开展心理健康和精神卫生知识培训", .require⟩
theorem cases_e19c0cc1029a_15 : Cases norm_e19c0cc1029a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当重视职工心理健康，为职工提供方便可及的心理健康服务。 -/
def norm_e19c0cc1029a_17 : Norm := ⟨"用人单位", "重视职工心理健康，为职工提供方便可及的心理健康服务", .require⟩
theorem cases_e19c0cc1029a_17 : Cases norm_e19c0cc1029a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　卫生健康部门应当指导和促进心理咨询行业组织建设，鼓励和支持行业组织对心理咨询机构加强规范管理、自律监督、培训指导、服务评价并公布评价结果。 -/
def norm_e19c0cc1029a_20 : Norm := ⟨"卫生健康部门", "指导和促进心理咨询行业组织建设，鼓励和支持行业组织对心理咨询机构加强规范管理、自律监督、培训指导、服务评价并公布评价结果", .require⟩
theorem cases_e19c0cc1029a_20 : Cases norm_e19c0cc1029a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　精神障碍社区康复机构应当为精神障碍患者提供康复必需的生活技能训练、药物管理训练、社交技能训练、职业能力训练、居家康复指导等个性化服务，帮助精神障碍患者恢复生活自理能力、回归社会。 -/
def norm_e19c0cc1029a_27 : Norm := ⟨"精神障碍社区康复机构", "为精神障碍患者提供康复必需的生活技能训练、药物管理训练、社交技能训练、职业能力训练、居家康复指导等个性化服务，帮助精神障碍患者恢复生活自理能力、回归社会", .require⟩
theorem cases_e19c0cc1029a_27 : Cases norm_e19c0cc1029a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　精神障碍患者的监护人及其家庭成员应当营造有利于精神障碍患者康复的环境，督促并帮助精神障碍患者进行药物治疗以及生活自理能力、社会适应能力等方面的康复训练。 -/
def norm_e19c0cc1029a_28 : Norm := ⟨"精神障碍患者的监护人及其家庭成员", "营造有利于精神障碍患者康复的环境，督促并帮助精神障碍患者进行药物治疗以及生活自理能力、社会适应能力等方面的康复训练", .require⟩
theorem cases_e19c0cc1029a_28 : Cases norm_e19c0cc1029a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　卫生健康部门应当按照国家有关规定做好严重精神障碍发病的报告管理工作，并对严重精神障碍患者的管理治疗进行督导、评估以及培训。 -/
def norm_e19c0cc1029a_31 : Norm := ⟨"卫生健康部门", "按照国家有关规定做好严重精神障碍发病的报告管理工作，并对严重精神障碍患者的管理治疗进行督导、评估以及培训", .require⟩
theorem cases_e19c0cc1029a_31 : Cases norm_e19c0cc1029a_31 .aligned .opposed := obligation _ _

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
-/
/- 原文节选　第十条　职业学校应当具备合格的办学条件，并按照办学层次、办学类型经有相应审批权限的部门批准，依法设立。 -/
def norm_1b9d89d6a25f_10 : Norm := ⟨"职业学校", "具备合格的办学条件，并按照办学层次、办学类型经有相应审批权限的部门批准，依法设立", .require⟩
theorem cases_1b9d89d6a25f_10 : Cases norm_1b9d89d6a25f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　职业学校应当积极服务经济社会发展，开设区域重点产业、支柱产业、特色产业和民生事业所需的紧缺专业，加强重点专业建设，形成紧密对接产业链、创新链的专业体系。 -/
def norm_1b9d89d6a25f_15 : Norm := ⟨"职业学校", "积极服务经济社会发展，开设区域重点产业、支柱产业、特色产业和民生事业所需的紧缺专业，加强重点专业建设，形成紧密对接产业链、创新链的专业体系", .require⟩
theorem cases_1b9d89d6a25f_15 : Cases norm_1b9d89d6a25f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　职业学校应当根据职业教育相关标准制定人才培养方案，科学安排教育教学，保证人才培养质量。 -/
def norm_1b9d89d6a25f_16 : Norm := ⟨"职业学校", "根据职业教育相关标准制定人才培养方案，科学安排教育教学，保证人才培养质量", .require⟩
theorem cases_1b9d89d6a25f_16 : Cases norm_1b9d89d6a25f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　职业学校应当建立健全学生实习实训制度并认真组织实施，保证学生实习实训安全和质量。 -/
def norm_1b9d89d6a25f_18 : Norm := ⟨"职业学校", "建立健全学生实习实训制度并认真组织实施，保证学生实习实训安全和质量", .require⟩
theorem cases_1b9d89d6a25f_18 : Cases norm_1b9d89d6a25f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　人力资源社会保障部门应当按照相关规定建立新时代技能人才职业技能等级制度，健全技能人才评价服务指导工作体系，为技能人才评价提供技术指导等公共服务。 -/
def norm_1b9d89d6a25f_21 : Norm := ⟨"人力资源社会保障部门", "按照相关规定建立新时代技能人才职业技能等级制度，健全技能人才评价服务指导工作体系，为技能人才评价提供技术指导等公共服务", .require⟩
theorem cases_1b9d89d6a25f_21 : Cases norm_1b9d89d6a25f_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　职业学校应当按照规定安排一定比例的资金用于学生奖励和资助，并规范资金的管理和使用。 -/
def norm_1b9d89d6a25f_33 : Norm := ⟨"职业学校", "按照规定安排一定比例的资金用于学生奖励和资助，并规范资金的管理和使用", .require⟩
theorem cases_1b9d89d6a25f_33 : Cases norm_1b9d89d6a25f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当健全完善产教融合机制和保障措施，发挥职业教育和产业的综合优势，加强职业教育产教融合协调促进，完善产业、行业、企业、专业、学业、就业联动机制，建设产教融合型城市。 -/
def norm_1b9d89d6a25f_34 : Norm := ⟨"市人民政府", "健全完善产教融合机制和保障措施，发挥职业教育和产业的综合优势，加强职业教育产教融合协调促进，完善产业、行业、企业、专业、学业、就业联动机制，建设产教融合型城市", .require⟩
theorem cases_1b9d89d6a25f_34 : Cases norm_1b9d89d6a25f_34 .aligned .opposed := obligation _ _

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
-/
/- 原文节选　第四条　各级人民政府应当将蔬菜基地的保护纳入国民经济和社会发展规划，保障蔬菜基地健康发展。 -/
def norm_94962c93f18d_4 : Norm := ⟨"各级人民政府", "将蔬菜基地的保护纳入国民经济和社会发展规划，保障蔬菜基地健康发展", .require⟩
theorem cases_94962c93f18d_4 : Cases norm_94962c93f18d_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市农业行政部门应当会同规划、国土资源等部门依据城乡规划、土地利用总体规划，编制蔬菜基地保护规划，经市人民政府批准后，报市人民代表大会常务委员会备案。 -/
def norm_94962c93f18d_7 : Norm := ⟨"市农业行政部门", "会同规划、国土资源等部门依据城乡规划、土地利用总体规划，编制蔬菜基地保护规划，经市人民政府批准后，报市人民代表大会常务委员会备案", .require⟩
theorem cases_94962c93f18d_7 : Cases norm_94962c93f18d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级市和有关区人民政府应当根据蔬菜基地保护规划和市人民政府安排的建设指标，按照国家规定的环境质量标准，组织划定蔬菜基地用地，报市人民政府备案。 -/
def norm_94962c93f18d_9 : Norm := ⟨"县级市和有关区人民政府", "根据蔬菜基地保护规划和市人民政府安排的建设指标，按照国家规定的环境质量标准，组织划定蔬菜基地用地，报市人民政府备案", .require⟩
theorem cases_94962c93f18d_9 : Cases norm_94962c93f18d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当组织相关村集体经济组织、农业企业、农民专业合作社等生产经营者，按照蔬菜基地建设的要求，对蔬菜基地的水利、排灌、道路、供电和配套用房等基础设施进行建设和改造。 -/
def norm_94962c93f18d_11 : Norm := ⟨"各级人民政府", "组织相关村集体经济组织、农业企业、农民专业合作社等生产经营者，按照蔬菜基地建设的要求，对蔬菜基地的水利、排灌、道路、供电和配套用房等基础设施进行建设和改造", .require⟩
theorem cases_94962c93f18d_11 : Cases norm_94962c93f18d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当扶持蔬菜基地的科研和技术推广事业以及其他社会化服务事业，鼓励生产经营者采用先进技术，应用新品种，提高综合经济效益。 -/
def norm_94962c93f18d_14 : Norm := ⟨"各级人民政府", "扶持蔬菜基地的科研和技术推广事业以及其他社会化服务事业，鼓励生产经营者采用先进技术，应用新品种，提高综合经济效益", .require⟩
theorem cases_94962c93f18d_14 : Cases norm_94962c93f18d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营者应当采取措施，保护蔬菜基地的地力，防止水土流失和土壤污染。 -/
def norm_94962c93f18d_15 : Norm := ⟨"生产经营者", "采取措施，保护蔬菜基地的地力，防止水土流失和土壤污染", .require⟩
theorem cases_94962c93f18d_15 : Cases norm_94962c93f18d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生产经营者应当按照法律、行政法规和国务院农业行政主管部门的规定，合理使用农业投入品，严格执行农业投入品使用安全间隔期和休药期的规定，确保蔬菜质量安全。 -/
def norm_94962c93f18d_16 : Norm := ⟨"生产经营者", "按照法律、行政法规和国务院农业行政主管部门的规定，合理使用农业投入品，严格执行农业投入品使用安全间隔期和休药期的规定，确保蔬菜质量安全", .require⟩
theorem cases_94962c93f18d_16 : Cases norm_94962c93f18d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当建立蔬菜生产经营社会化服务体系，完善蔬菜生产、流通、消费等环节的信息发布制度，引导生产经营者与农产品市场、连锁超市、流通企业合作，扶持发展订单农业，建立稳定的产销关系，畅通销售渠道。 -/
def norm_94962c93f18d_20 : Norm := ⟨"各级人民政府", "建立蔬菜生产经营社会化服务体系，完善蔬菜生产、流通、消费等环节的信息发布制度，引导生产经营者与农产品市场、连锁超市、流通企业合作，扶持发展订单农业，建立稳定的产销关系，畅通销售渠道", .require⟩
theorem cases_94962c93f18d_20 : Cases norm_94962c93f18d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得侵占、买卖或者以其他形式非法转让蔬菜基地土地。 -/
def norm_94962c93f18d_23 : Norm := ⟨"任何单位和个人", "侵占、买卖或者以其他形式非法转让蔬菜基地土地", .forbid⟩
theorem cases_94962c93f18d_23 : Cases norm_94962c93f18d_23 .opposed .aligned := prohibition _ _

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
-/
/- 原文节选　第十五条　景区管理机构应当会同文化（文物）等部门对景区文物古迹、历史遗迹、历史建筑等历史文化遗存以及地形地貌、植被、古树名木等风景资源进行严格保护，并按照职责确定保护目标，制定保护措施，落实保护责任。 -/
def norm_1c39d13e45bf_15 : Norm := ⟨"景区管理机构", "会同文化（文物）等部门对景区文物古迹、历史遗迹、历史建筑等历史文化遗存以及地形地貌、植被、古树名木等风景资源进行严格保护，并按照职责确定保护目标，制定保护措施，落实保护责任", .require⟩
theorem cases_1c39d13e45bf_15 : Cases norm_1c39d13e45bf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　景区管理机构应当按照蠡湖景区保护管理和开发利用实施计划与景区设计设置经营服务网点。 -/
def norm_1c39d13e45bf_17 : Norm := ⟨"景区管理机构", "按照蠡湖景区保护管理和开发利用实施计划与景区设计设置经营服务网点", .require⟩
theorem cases_1c39d13e45bf_17 : Cases norm_1c39d13e45bf_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　景区管理机构应当依据太湖风景名胜区总体规划和详细规划，合理安排蠡湖景区的游览接待容量、游览线路，并划定不同经营性旅游船舶的停泊区域，设置规范的景区标志、界桩、路标和安全警示等标牌、标识。 -/
def norm_1c39d13e45bf_19 : Norm := ⟨"景区管理机构", "依据太湖风景名胜区总体规划和详细规划，合理安排蠡湖景区的游览接待容量、游览线路，并划定不同经营性旅游船舶的停泊区域，设置规范的景区标志、界桩、路标和安全警示等标牌、标识", .require⟩
theorem cases_1c39d13e45bf_19 : Cases norm_1c39d13e45bf_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　景区管理机构应当制定蠡湖景区管理应急预案，并定期组织演练。 -/
def norm_1c39d13e45bf_23 : Norm := ⟨"景区管理机构", "制定蠡湖景区管理应急预案，并定期组织演练", .require⟩
theorem cases_1c39d13e45bf_23 : Cases norm_1c39d13e45bf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　环境保护行政主管部门应当定期监测蠡湖水质。 -/
def norm_1c39d13e45bf_25 : Norm := ⟨"环境保护行政主管部门", "定期监测蠡湖水质", .require⟩
theorem cases_1c39d13e45bf_25 : Cases norm_1c39d13e45bf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　景区管理机构应当会同农林等有关部门科学放养、种植保护生态的动物、植物，促进自然生态修复，并采取措施防止外来物种的入侵。 -/
def norm_1c39d13e45bf_27 : Norm := ⟨"景区管理机构", "会同农林等有关部门科学放养、种植保护生态的动物、植物，促进自然生态修复，并采取措施防止外来物种的入侵", .require⟩
theorem cases_1c39d13e45bf_27 : Cases norm_1c39d13e45bf_27 .aligned .opposed := obligation _ _

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
-/
/- 原文节选　第六条　与锡剧相关的行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，引导、督促会员依法从事演出经营活动，维护会员合法权益，促进锡剧保护传承。 -/
def norm_dfae19bd5462_6 : Norm := ⟨"与锡剧相关的行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，引导、督促会员依法从事演出经营活动，维护会员合法权益，促进锡剧保护传承", .require⟩
theorem cases_dfae19bd5462_6 : Cases norm_dfae19bd5462_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文化旅游主管部门应当会同有关部门制定锡剧保护传承规划，报市人民政府批准后组织实施。 -/
def norm_dfae19bd5462_8 : Norm := ⟨"市文化旅游主管部门", "会同有关部门制定锡剧保护传承规划，报市人民政府批准后组织实施", .require⟩
theorem cases_dfae19bd5462_8 : Cases norm_dfae19bd5462_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市文化旅游主管部门应当组织开展锡剧资源调查，建立锡剧史料档案和保护清单，对传统锡剧剧本、剧目、唱腔、音乐、服饰以及锡剧口述史、相关技艺等实施抢救性记录、博物馆展陈，推动建立锡剧资源数据库和数字共享平台。 -/
def norm_dfae19bd5462_9 : Norm := ⟨"市文化旅游主管部门", "组织开展锡剧资源调查，建立锡剧史料档案和保护清单，对传统锡剧剧本、剧目、唱腔、音乐、服饰以及锡剧口述史、相关技艺等实施抢救性记录、博物馆展陈，推动建立锡剧资源数据库和数字共享平台", .require⟩
theorem cases_dfae19bd5462_9 : Cases norm_dfae19bd5462_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　文化旅游主管部门应当加强对优秀创作人才的扶持，支持锡剧剧本创作，指导和支持围绕弘扬社会主义核心价值观、本土文化特色题材等，整理复排、移植改编、创作新编传统剧目和现代剧目，打造体现优秀传统文化精神、具有时代特征、符合现代审美的精品剧目。 -/
def norm_dfae19bd5462_10 : Norm := ⟨"文化旅游主管部门", "加强对优秀创作人才的扶持，支持锡剧剧本创作，指导和支持围绕弘扬社会主义核心价值观、本土文化特色题材等，整理复排、移植改编、创作新编传统剧目和现代剧目，打造体现优秀传统文化精神、具有时代特征、符合现代审美的精品剧目", .require⟩
theorem cases_dfae19bd5462_10 : Cases norm_dfae19bd5462_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文化旅游主管部门应当依法认定锡剧代表性传承人，支持传承人设立传习所、工作室，并根据需要为其提供必要的经费补贴。 -/
def norm_dfae19bd5462_11 : Norm := ⟨"文化旅游主管部门", "依法认定锡剧代表性传承人，支持传承人设立传习所、工作室，并根据需要为其提供必要的经费补贴", .require⟩
theorem cases_dfae19bd5462_11 : Cases norm_dfae19bd5462_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当推动锡剧博物馆建设，支持建设锡剧相关纪念馆、艺术馆，发挥其收藏展示、传播交流、活态传承等功能。 -/
def norm_dfae19bd5462_15 : Norm := ⟨"市人民政府", "推动锡剧博物馆建设，支持建设锡剧相关纪念馆、艺术馆，发挥其收藏展示、传播交流、活态传承等功能", .require⟩
theorem cases_dfae19bd5462_15 : Cases norm_dfae19bd5462_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化旅游主管部门应当会同有关部门加强对锡剧演出市场、演出内容的监督管理，保障锡剧演出市场健康有序发展。 -/
def norm_dfae19bd5462_24 : Norm := ⟨"文化旅游主管部门", "会同有关部门加强对锡剧演出市场、演出内容的监督管理，保障锡剧演出市场健康有序发展", .require⟩
theorem cases_dfae19bd5462_24 : Cases norm_dfae19bd5462_24 .aligned .opposed := obligation _ _

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
-/
/- 原文节选　第九条　检察机关应当依法履行法律监督职能，组织协调预防职务犯罪工作。 -/
def norm_5aa3f0165e47_9 : Norm := ⟨"检察机关", "依法履行法律监督职能，组织协调预防职务犯罪工作", .require⟩
theorem cases_5aa3f0165e47_9 : Cases norm_5aa3f0165e47_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　人民政府及其职能部门应当依法行政，从严治政，实行政务公开。 -/
def norm_5aa3f0165e47_12 : Norm := ⟨"人民政府及其职能部门", "依法行政，从严治政，实行政务公开", .require⟩
theorem cases_5aa3f0165e47_12 : Cases norm_5aa3f0165e47_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　司法机关应当依法履行职责，加强和完善监督制约机制，实行审务公开、检务公开、警务公开等制度，秉公执法，廉洁高效，确保司法公正，防范职务犯罪。 -/
def norm_5aa3f0165e47_13 : Norm := ⟨"司法机关", "依法履行职责，加强和完善监督制约机制，实行审务公开、检务公开、警务公开等制度，秉公执法，廉洁高效，确保司法公正，防范职务犯罪", .require⟩
theorem cases_5aa3f0165e47_13 : Cases norm_5aa3f0165e47_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国家工作人员应当遵守宪法、法律和法规，自觉接受监督，自我防范职务犯罪。 -/
def norm_5aa3f0165e47_15 : Norm := ⟨"国家工作人员", "遵守宪法、法律和法规，自觉接受监督，自我防范职务犯罪", .require⟩
theorem cases_5aa3f0165e47_15 : Cases norm_5aa3f0165e47_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家工作人员不得利用职务之便，玷污国家工作人员职务的廉洁性，侵犯公私财产所有权。 -/
def norm_5aa3f0165e47_16 : Norm := ⟨"国家工作人员", "利用职务之便，玷污国家工作人员职务的廉洁性，侵犯公私财产所有权", .forbid⟩
theorem cases_5aa3f0165e47_16 : Cases norm_5aa3f0165e47_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　司法机关和政府有关部门应当结合实际，组织、举办展览会、报告会、法律咨询等多种形式的预防职务犯罪宣传活动。 -/
def norm_5aa3f0165e47_19 : Norm := ⟨"司法机关和政府有关部门", "结合实际，组织、举办展览会、报告会、法律咨询等多种形式的预防职务犯罪宣传活动", .require⟩
theorem cases_5aa3f0165e47_19 : Cases norm_5aa3f0165e47_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　司法机关应当依法查处职务犯罪案件，惩罚犯罪者，警示、教育其他国家工作人员，遏止和减少职务犯罪。 -/
def norm_5aa3f0165e47_24 : Norm := ⟨"司法机关", "依法查处职务犯罪案件，惩罚犯罪者，警示、教育其他国家工作人员，遏止和减少职务犯罪", .require⟩
theorem cases_5aa3f0165e47_24 : Cases norm_5aa3f0165e47_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
