import Std

/- 《株洲市烟花爆竹安全生产与产业引导条例》
株洲市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市烟花爆竹安全生产与产业引导条例»

/- 原文
第一条　为了加强烟花爆竹安全生产，引导烟花爆竹产业持续健康发展，根据《中华人民共和国安全生产法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。核对安全生产和产业持续健康发展两项目的。 -/
def article1 (statesSafetyPurpose statesIndustryPurpose : Bool) : Bool :=
  statesSafetyPurpose && statesIndustryPurpose

theorem bothLegislativePurposes : article1 true false = false := by
  simp [article1]

example : article1 true true = true := by decide
example : article1 false true = false := by decide

/- 原文
第二条　本市烟花爆竹生产企业的安全生产、监督管理以及产业引导工作，适用本条例。
-/

/- 适用范围。主体限于本市生产企业，事项限于生产、监督管理或产业引导相关工作。 -/
def article2 (localProducer coveredSubject : Bool) : Bool :=
  localProducer && coveredSubject

theorem unrelatedWorkOutsideScope : article2 true false = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 false true = false := by decide

/- 原文
第十条　烟花爆竹生产企业应当依法建立安全风险分级管控和事故隐患排查治理双重预防机制，采取技术、管理等措施排查风险、整改隐患，并每月向应急管理部门报告下列排查整改情况：
（一）工（库）房使用是否符合设计用途要求；
（二）生产产品是否超药量、超范围或者超级别；
（三）原料是否使用违禁药种；
（四）待修机械设备内是否残存药物；
（五）机械设备是否符合相关安全要求；
（六）防雷、防火、防爆、防静电等安全设施、生产设备、电气设备和消防器材是否符合国家标准和规范；
（七）安全通道是否畅通；
（八）其他重大安全隐患。
烟花爆竹生产企业发现重大安全隐患应当立即停产整改，及时向应急管理部门报告，整改合格后，方可恢复生产。
-/

/- 按月报送。企业负有按月向应急管理部门报告排查整改情况的义务。 -/
def article10 (subjectToReporting filedMonthlyReport : Bool) : Bool :=
  !subjectToReporting || filedMonthlyReport

theorem monthlyReportRequired : article10 true false = false := by
  simp [article10]

example : article10 true true = true := by decide
example : article10 false false = true := by decide

/- 原文
第十一条　烟花爆竹生产企业转产、停产或者解散的，应当采取科学有效的措施及时、安全处置库存的烟花爆竹、黑火药、烟火药、引火线以及易制爆原料，清理生产场所和机械设备。
烟花爆竹生产企业恢复生产前，应当制定复产方案，全面组织员工教育培训，完成工（库）房清理和危险性废物的处理，做好机械设备调试以及防静电、防雷、防爆、防火等安全设施性能检测查验等准备工作。
-/

/- 复产方案。恢复生产前应制定复产方案。 -/
def article11 (resumesProduction preparedPlanBeforeRestart : Bool) : Bool :=
  !resumesProduction || preparedPlanBeforeRestart

theorem restartRequiresPriorPlan : article11 true false = false := by
  simp [article11]

example : article11 true true = true := by decide
example : article11 false false = true := by decide

/- 原文
第十二条　遇有高温、低温、雷电、暴雨、大风等灾害性天气，烟花爆竹生产企业应当按照国家有关规定停止生产。
除法定情形并由市、烟花爆竹产区的县级人民政府决定外，任何单位和个人不得采取要求区域内烟花爆竹生产企业普遍停产的措施。
-/

/- 区域普遍停产决定。采取区域普遍停产措施的例外须同时具有法定情形和有权政府决定。 -/
def article12 (statutoryCircumstance competentGovernmentDecision : Bool) : Bool :=
  statutoryCircumstance && competentGovernmentDecision

theorem regionalSuspensionRequiresDecision : article12 true false = false := by
  simp [article12]

example : article12 true true = true := by decide
example : article12 false true = false := by decide

/- 原文
第十四条　市、烟花爆竹产区的县级人民政府应当加强烟花爆竹安全监管队伍建设，组织有关部门和乡镇人民政府、街道办事处、开发区管理机构、烟花爆竹产业管理服务机构，对本区域内烟花爆竹安全生产情况进行巡查和检查，发现存在违法生产情形或者有安全生产隐患的，应当及时处理。
-/

/- 巡查发现违法生产的处理。巡查发现违法生产情形应及时处理。 -/
def article14 (foundUnlawfulProduction handledPromptly : Bool) : Bool :=
  !foundUnlawfulProduction || handledPromptly

theorem discoveredViolationRequiresTimelyHandling : article14 true false = false := by
  simp [article14]

example : article14 true true = true := by decide
example : article14 false false = true := by decide

/- 原文
第十五条　市、烟花爆竹产区的县级人民政府应当将烟花爆竹安全生产与产业发展纳入国民经济和社会发展规划，组织工业和信息化、应急管理、发展改革等部门编制烟花爆竹产业发展规划，向社会公布后实施。
市、烟花爆竹产区的县级人民政府应当按照烟花爆竹产业发展规划，调整结构，优化布局，引导烟花爆竹产业实现安全环保、传承创新和融合发展。
-/

/- 规划公告程序。产业发展规划应向社会公布后实施。 -/
def article15 (implemented publishedFirst : Bool) : Bool :=
  !implemented || publishedFirst

theorem implementationRequiresPriorPublication : article15 true false = false := by
  simp [article15]

example : article15 true true = true := by decide
example : article15 false false = true := by decide

/- 原文
第十六条　市、烟花爆竹产区的县级人民政府应当组织有关部门和机构为烟花爆竹产业和生产经营企业提供下列支持和服务：
（一）采取多种方式了解、解决烟花爆竹企业在生产经营中遇到的困难、矛盾和问题；
（二）优化烟花爆竹企业办证、换证审批流程，推行并联审批、多图联审和联合竣工验收等方式，简化审批手续，提高审批效能；
（三）确保烟花爆竹企业平等享受财政资金安排、金融贷款、土地供应、标准制定、项目申报、业务承接、职称评定和人力资源等方面的政策；
（四）建立与海关的出口协调机制，为出口烟花爆竹海关监管提供查验和检验平台，加强出口烟花爆竹物流通道建设；
（五）帮助烟花爆竹运输企业、仓储企业、外贸企业和检验检测机构发展，促进公平竞争；
（六）安排专项资金用于鼓励烟花爆竹产业的技术创新，改进产品生产工艺，研发新产品；
（七）对在烟花爆竹安全生产与产业发展方面成绩突出的企业予以奖励或者补贴。
-/

/- 审批流程服务。市及产区县级政府应组织有关部门和机构提供办证及换证审批流程优化服务。 -/
def article16 (responsibleGovernment organizedPermitProcessSupport : Bool) : Bool :=
  !responsibleGovernment || organizedPermitProcessSupport

theorem approvalProcessSupportRequired : article16 true false = false := by
  simp [article16]

example : article16 true true = true := by decide
example : article16 false false = true := by decide

/- 原文
第十七条　鼓励企业通过市场调节组建烟花爆竹产业集团，改善安全生产基础条件，促进产业整合发展。
市、烟花爆竹产区的县级人民政府按照规定对烟花爆竹生产企业自愿有序退出、整合兼并给予政策支持。
-/

/- 退出政策支持。对适用政策规定的企业自愿有序退出，应给予政策支持。 -/
def article17 (eligibleOrderlyExit providedPolicySupport : Bool) : Bool :=
  !eligibleOrderlyExit || providedPolicySupport

theorem eligibleVoluntaryExitRequiresSupport : article17 true false = false := by
  simp [article17]

example : article17 true true = true := by decide
example : article17 false false = true := by decide

/- 原文
第十八条　鼓励烟花爆竹生产企业生产安全环保系数高、适合城市、景区燃放的产品。
-/

/- 鼓励条款列举的使用场所。以城市和景区作为条文列举的场所，判断地点是否属于该列举。 -/
def article18 (city scenicArea : Bool) : Bool :=
  city || scenicArea

theorem neitherVenueOutsideListedScope : article18 false false = false := by
  simp [article18]

example : article18 true false = true := by decide
example : article18 false true = true := by decide
example : article18 false false = false := by decide

/- 原文
第二十条　鼓励烟花爆竹生产企业传承与发扬传统文化，培养烟花爆竹工艺美术大师。加强"醴陵烟花爆竹制作技艺""花炮祖师李畋祭奠"等非物质文化遗产项目的保护传承力度，不断提升保护级别，培育各级代表性传承人。推动烟花爆竹制作技艺和烟花爆竹燃放习俗列入联合国非物质文化遗产。
鼓励烟花爆竹产业与文化、旅游等其他产业融合发展。
-/

/- 文旅融合鼓励。识别文化或旅游行业参与的产业融合事项。 -/
def article20 (cultureOrTourismInvolved industryIntegration : Bool) : Bool :=
  cultureOrTourismInvolved && industryIntegration

theorem culturalParticipationAloneInsufficient : article20 true false = false := by
  simp [article20]

example : article20 true true = true := by decide
example : article20 false true = false := by decide

/- 原文
第二十一条　市、烟花爆竹产区的县级人民政府应当注重对烟花爆竹地理标志产品的创建、保护和宣传，组织建设烟花爆竹文化博物馆，推动举办文化节和焰火燃放展示活动，提升地理标志产品在国内和国际的认知度。
-/

/- 文化博物馆。市及产区县级政府应组织建设产业文化博物馆。 -/
def article21 (responsibleGovernment organizedMuseumDevelopment : Bool) : Bool :=
  !responsibleGovernment || organizedMuseumDevelopment

theorem museumOrganizationRequired : article21 true false = false := by
  simp [article21]

example : article21 true true = true := by decide
example : article21 false false = true := by decide

/- 原文
第二十二条　市、烟花爆竹产区的县级人民政府采取有效措施，引进、培养烟花爆竹人才：
（一）支持高等院校和职业院校设置烟花爆竹相关专业，与烟花爆竹行业协会、生产企业合作，培养烟花爆竹科研、生产专业人才和工艺美术系列、注册安全工程师等高级技术职称人才；
（二）建立科技专家服务生产经营单位协作平台，实现烟花爆竹科研成果转化精准服务；
（三）制定人才引进优惠政策，吸引优秀人才来本市烟花爆竹行业就业、创业。
-/

/- 人才引进政策。市及产区县级政府应制定人才引进优惠政策。 -/
def article22 (responsibleGovernment adoptedTalentIncentives : Bool) : Bool :=
  !responsibleGovernment || adoptedTalentIncentives

theorem talentPolicyRequired : article22 true false = false := by
  simp [article22]

example : article22 true true = true := by decide
example : article22 false false = true := by decide

/- 原文
第二十三条　支持烟花爆竹生产企业、行业协会、科研机构发挥烟花爆竹主产区优势，开展烟花爆竹安全、质量、生产、经营、运输相关标准研究，积极参与国际、国家标准的制定。
探索制定涉药机械产品安全质量、主要原料、模压工艺烟花环保控制标准、安全环保烟花等地方标准或者团体标准，促进行业标准化水平的提高。
推动烟花爆竹国际标准化合作与交流，推进国内标准与国外标准的转化运用。
-/

/- 标准制定参与支持。识别符合本条列举主体且参与国际或国家标准制定的活动。 -/
def article23 (listedParticipant participatesInInternationalOrNationalStandard : Bool) : Bool :=
  listedParticipant && participatesInInternationalOrNationalStandard

theorem standardParticipationRequiresCoveredActivity : article23 true false = false := by
  simp [article23]

example : article23 true true = true := by decide
example : article23 false true = false := by decide

/- 原文
第二十四条　负有烟花爆竹安全生产与产业引导职责部门的工作人员，在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
-/

/- 工作人员违法履职处理。负有相应职责的部门工作人员实施本条所列行为时，应依法处理。 -/
def article24 (coveredStaffMisconduct handledAccordingToLaw : Bool) : Bool :=
  !coveredStaffMisconduct || handledAccordingToLaw

theorem staffMisconductRequiresLawfulHandling : article24 true false = false := by
  simp [article24]

example : article24 true true = true := by decide
example : article24 false false = true := by decide

end LocalLaw.«湖南省».«株洲市».«株洲市烟花爆竹安全生产与产业引导条例»
