import Std

/- 《平凉市烟花爆竹燃放管理规定》
平凉市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市烟花爆竹燃放管理规定»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保障公共安全和人身、财产安全，减少环境污染，根据有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的中的公共安全和环保。本规定兼顾保障公共安全与减少环境污染。 -/
def coversStatedPurposeRule (publicSafety pollutionReduction : Bool) : Bool :=
  publicSafety || pollutionReduction

theorem coversStatedPurpose (pollutionReduction : Bool) : coversStatedPurposeRule true pollutionReduction = true := by rfl

example : coversStatedPurposeRule false true = true := by decide
example : coversStatedPurposeRule false false = false := by decide

/- 原文
第二条　本市行政区域内的烟花爆竹燃放及其监督管理适用本规定。
-/

/- 地域和事项适用范围。本市行政区域内的燃放监督管理适用本规定。 -/
def appliesToSupervisionRule (inCity supervision : Bool) : Bool :=
  inCity && supervision

theorem appliesToSupervision (supervision : Bool) : appliesToSupervisionRule false supervision = false := by rfl

example : appliesToSupervisionRule true true = true := by decide
example : appliesToSupervisionRule false true = false := by decide

/- 原文
第三条　烟花爆竹燃放应当坚持移风易俗、安全环保、文明节俭的原则。
烟花爆竹燃放管理应当坚持教育引导、以禁为主、严格管控、综合治理的原则。
-/

/- 管理原则中的教育和治理。管理应坚持教育引导和综合治理。 -/
def meetsManagementPrinciplesRule (education coordinatedGovernance : Bool) : Bool :=
  education && coordinatedGovernance

theorem meetsManagementPrinciples (coordinatedGovernance : Bool) : meetsManagementPrinciplesRule false coordinatedGovernance = false := by rfl

example : meetsManagementPrinciplesRule true true = true := by decide
example : meetsManagementPrinciplesRule false true = false := by decide

/- 原文
第七条　机关、团体、企事业单位和社会组织负责本单位烟花爆竹燃放活动的管理工作。
社区居民委员会、村民委员会负责组织责任区范围内居民、村民以及单位和服务企业，制定安全文明燃放烟花爆竹公约并组织实施。
提供婚庆、殡仪等服务的经营者和物业服务企业，应当向服务对象或者业主告知烟花爆竹燃放规定，及时劝阻或者制止违反规定的行为。
-/

/- 社区居民委员会和村民委员会的公约职责。责任区内组织制定公约并组织实施。 -/
def completesConventionWorkRule (draftOrganized implementationOrganized : Bool) : Bool :=
  draftOrganized && implementationOrganized

theorem completesConventionWork (implementationOrganized : Bool) : completesConventionWorkRule false implementationOrganized = false := by rfl

example : completesConventionWorkRule true true = true := by decide
example : completesConventionWorkRule false true = false := by decide

/- 原文
第八条　本市行政区域内严格控制举办焰火晚会以及其他大型焰火燃放活动。重大节庆活动确需举办的，由主办单位提出申请，公安机关按照分级管理原则审查许可，并向社会公告。
-/

/- 重大节庆大型活动的申请与公告程序。主办单位提出申请，许可程序包含面向社会公告。 -/
def meetsSelectedEventStepsRule (organizerApplied publicAnnouncement : Bool) : Bool :=
  organizerApplied && publicAnnouncement

theorem meetsSelectedEventSteps (publicAnnouncement : Bool) : meetsSelectedEventStepsRule false publicAnnouncement = false := by rfl

example : meetsSelectedEventStepsRule true true = true := by decide
example : meetsSelectedEventStepsRule false true = false := by decide

/- 原文
第九条　禁止在下列区域（场所）和时间燃放烟花爆竹：
（一）文物保护单位；
（二）党政机关、人民团体、企事业单位办公区；
（三）幼儿园、学校、科研院所、博物馆、图书馆、体育馆（场）以及其他文体娱乐场所；
（四）金融机构、医疗机构、敬老院、福利院、公园、商场、广场、集贸市场以及其他人员密集场所；
（五）汽车站、火车站、公交车站、码头、飞机场、停车场、公路收费站、立交桥、地下通道、过街天桥等区域以及铁路线路安全保护区内；
（六）加（配）油（气）站等生产、销售、储存易燃易爆物品的场所和输油（气）管线安全保护区内；
（七）广播电视、通讯线路和输变电设施安全保护区内；
（八）饮用水水源地保护区、风景名胜区、自然保护区、草原、林地等重点防火区；
（九）军事设施保护区、企业生产经营场所、物资储存仓库、环境质量监测站（点）及周边；
（十）普通高等学校招生全国统一考试期间；
（十一）重污染天气预警期间；
（十二）法律、法规以及市、县（市、区）人民政府规定的其他禁止区域（场所）和时间。
-/

/- 禁止期间中的两类时间。全国普通高校招生统一考试期间和重污染天气预警期间均禁止燃放。 -/
def hasTimeProhibitionRule (entranceExam heavyPollutionAlert : Bool) : Bool :=
  entranceExam || heavyPollutionAlert

theorem hasTimeProhibition (heavyPollutionAlert : Bool) : hasTimeProhibitionRule true heavyPollutionAlert = true := by rfl

example : hasTimeProhibitionRule false true = true := by decide
example : hasTimeProhibitionRule false false = false := by decide

/- 原文
第十条　县（市、区）公安机关应当在禁止燃放区域（场所）设置明显的禁止燃放警示标志，由所有权人、使用人或者管理人负责维护管理。
-/

/- 禁止燃放标志的设置与维护。县级公安机关设置警示标志，相关权利人或者管理人负责维护。 -/
def completesSignDutiesRule (policeInstalled responsiblePartyMaintained : Bool) : Bool :=
  policeInstalled && responsiblePartyMaintained

theorem completesSignDuties (responsiblePartyMaintained : Bool) : completesSignDutiesRule false responsiblePartyMaintained = false := by rfl

example : completesSignDutiesRule true true = true := by decide
example : completesSignDutiesRule false true = false := by decide

/- 原文
第十三条　禁止以下列方式燃放烟花爆竹：
（一）在建筑物、构筑物内，屋顶、阳台向外投射、抛掷、悬挂燃放；
（二）向人群、车辆、航空器、建筑物、公共绿地、树木、地下管网、窨井投射、抛掷；
（三）燃放不符合国家安全标准的烟花爆竹；
（四）其他危害公共安全、人身安全的燃放方式。
-/

/- 安全标准和公共安全兜底禁止项。不符合国家安全标准或其他危害公共安全的燃放方式属于禁止范围。 -/
def fallsUnderSafetyProhibitionRule (failsNationalStandard otherPublicSafetyHazard : Bool) : Bool :=
  failsNationalStandard || otherPublicSafetyHazard

theorem fallsUnderSafetyProhibition (otherPublicSafetyHazard : Bool) : fallsUnderSafetyProhibitionRule true otherPublicSafetyHazard = true := by rfl

example : fallsUnderSafetyProhibitionRule false true = true := by decide
example : fallsUnderSafetyProhibitionRule false false = false := by decide

end LocalLaw.«甘肃省».«平凉市».«平凉市烟花爆竹燃放管理规定»
