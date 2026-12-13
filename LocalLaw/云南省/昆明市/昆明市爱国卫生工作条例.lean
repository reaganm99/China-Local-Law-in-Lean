import Std

/- 《昆明市爱国卫生工作条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-09-30
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市爱国卫生工作条例»

/- 原文
第一条　为了加强新时代爱国卫生工作，全面改善城乡人居环境，提高公民健康水平，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强新时代爱国卫生工作、改善城乡人居环境、提高公民健康水平 -/
def sanitationAims (strongerWork : Bool) (betterLivingEnvironment : Bool) (higherPublicHealth : Bool) : Bool := strongerWork && betterLivingEnvironment && higherPublicHealth

theorem sanitationAimsAll : sanitationAims true true true = true := by decide

example : sanitationAims false true true = false := by decide
example : sanitationAims true true true = true := by decide

/- 原文
第三条　爱国卫生工作坚持以人民健康为中心，由政府主导，实行部门协同、属地管理、社会参与，预防为主、群防群控，依法科学治理、全民共建共享的原则。
-/

/- 工作原则。以人民健康为中心，纳入政府主导、部门协同、属地管理、社会参与、预防为主、群防群控、依法科学治理和全民共建共享 -/
def patrioticHealthPrinciples (publicHealth : Bool) (governmentLeadership : Bool) (agencyCoordination : Bool) (localAdministration : Bool) (publicParticipation : Bool) (prevention : Bool) (jointPrevention : Bool) (lawfulScientificGovernance : Bool) (sharedParticipation : Bool) : Bool := publicHealth && governmentLeadership && agencyCoordination && localAdministration && publicParticipation && prevention && jointPrevention && lawfulScientificGovernance && sharedParticipation

theorem patrioticHealthPrinciplesAll : patrioticHealthPrinciples true true true true true true true true true = true := by decide

example : patrioticHealthPrinciples false true true true true true true true true = false := by decide
example : patrioticHealthPrinciples true true true true true true true true true = true := by decide

/- 原文
第六条　每年四月的全国爱国卫生活动月，集中开展爱国卫生主题活动和主题宣传，普及爱国卫生知识。
-/

/- 全国爱国卫生活动月。每年四月集中开展主题活动、主题宣传和知识普及 -/
def intensiveSanitationActivityMonth (month : Nat) : Bool := month == 4

theorem aprilActivityMonth : intensiveSanitationActivityMonth 4 = true := by decide

example : intensiveSanitationActivityMonth 3 = false := by decide
example : intensiveSanitationActivityMonth 5 = false := by decide

/- 原文
第八条　市、县（市、区）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门和相关单位组成，在本级人民政府领导下负责组织、统筹、协调、监督本行政区域的爱国卫生工作，组织动员单位和个人参加爱国卫生活动。
爱卫会办公室（以下简称爱卫办）是爱卫会的办事机构，应当配置专职的爱国卫生工作人员，承担本级爱卫会的日常工作。
-/

/- 爱卫会与爱卫办职责。爱卫会负责组织、统筹、协调、监督和动员，爱卫办配专职工作人员并承担日常工作 -/
inductive HealthBody where
  | committee | office

inductive HealthDuty where
  | organize | plan | coordinate | supervise | mobilize | assignFullTimeStaff | dailyWork
  deriving DecidableEq

def healthDuties : HealthBody → List HealthDuty
  | .committee => [.organize, .plan, .coordinate, .supervise, .mobilize]
  | .office => [.assignFullTimeStaff, .dailyWork]

theorem committeeOfficeDuties :
    healthDuties .office = [.assignFullTimeStaff, .dailyWork] := rfl

example : HealthDuty.mobilize ∈ healthDuties .committee := by decide
example : HealthDuty.dailyWork ∉ healthDuties .committee := by decide

/- 原文
第十一条　市、县（市、区）卫生健康、发展改革、教育体育、科技、公安、财政、民政、人力资源社会保障、生态环境、住房城乡建设、交通运输、农业农村、林草、水务、商务、文化和旅游、广电、市场监管、应急管理、自然资源规划、城市管理、滇池管理、司法行政，工会、共青团、妇联、新闻媒体等有关部门和单位，应当在各自职责范围内做好爱国卫生工作。
-/

/- 部门职责范围。明列部门和相关单位在各自职责范围内承担工作 -/
def sanitationAgencyDuty (listedOrRelevant withinRemit : Bool) : Bool :=
  listedOrRelevant && withinRemit

theorem listedAgencyWithinRemit : sanitationAgencyDuty true true = true := rfl

example : sanitationAgencyDuty true false = false := by decide
example : sanitationAgencyDuty false true = false := by decide

/- 原文
第十三条　在发生公共卫生事件和自然灾害等突发事件时，各级爱卫会应当在本级人民政府领导下，加强组织和协调，动员单位和个人参与爱国卫生工作，落实联防联控、群防群治措施。
-/

/- 突发事件中的组织协调。在本级政府领导下加强组织协调，动员单位和个人，落实联防联控和群防群治 -/
def emergencyCoordination (governmentLeadership : Bool) (organization : Bool) (coordination : Bool) (mobilizeOrganizations : Bool) (mobilizeIndividuals : Bool) (jointResponse : Bool) (communityResponse : Bool) : Bool := governmentLeadership && organization && coordination && mobilizeOrganizations && mobilizeIndividuals && jointResponse && communityResponse

theorem emergencyCoordinationAll : emergencyCoordination true true true true true true true = true := by decide

example : emergencyCoordination false true true true true true true = false := by decide
example : emergencyCoordination true true true true true true true = true := by decide

/- 原文
第十七条　实施全民健康生活方式行动，建设健康社区、健康单位、健康家庭，开展以下健康教育和健康促进活动：
（一）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在诊疗过程中对患者开展健康教育；
（二）教育体育主管部门应当按照国家和省有关要求开设健康教育课程，学校、幼儿园应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的生活方式和行为习惯；
（三）机关、企业事业单位、人民团体和社会组织应当对单位职工开展健康知识普及活动，培养职工自我保健能力，倡导对职工开展健康检查和健康指导；
（四）广播电视、报刊、网站等各类媒体应当开展健康知识公益宣传，在传染病流行或者突发公共卫生事件期间，应当配合有关部门宣传健康知识、警示健康风险；
（五）车站、机场、广场、公园、商场等人群集中的公共场所的经营者或者管理者应当结合实际情况，设置健康教育宣传栏或者其他宣传平台，普及健康知识。
-/

/- 公共场所的健康教育宣传。人员集中的公共场所可设置宣传栏或其他宣传平台 -/
def healthEducationPlatform (noticeBoard alternativePlatform : Bool) : Bool :=
  noticeBoard || alternativePlatform

theorem publicVenueEducationAlternatives :
    healthEducationPlatform true false = true ∧ healthEducationPlatform false true = true :=
  by decide

example : healthEducationPlatform false false = false := by decide
example : healthEducationPlatform true true = true := by decide

/- 原文
第十八条　学校、医疗机构、集贸市场、室内公共场所、公园、广场、车站（码头）、机场、旅游景区、高速公路服务区等公众场所应当配置数量足够、质量达标、使用方便、管理到位的洗手设施。
-/

/- 公众场所洗手设施。设施须数量足够、质量达标、使用方便、管理到位 -/
def handwashingFacilities (enough : Bool) (meetsQuality : Bool) (convenient : Bool) (managed : Bool) : Bool := enough && meetsQuality && convenient && managed

theorem handwashingFacilitiesAll : handwashingFacilities true true true true = true := by decide

example : handwashingFacilities false true true true = false := by decide
example : handwashingFacilities true true true true = true := by decide

/- 原文
第二十六条　宾馆（旅馆、旅店）、洗浴、文化娱乐、美容美发等公共场所及其卫生设施应当科学实施清洁消毒，符合国家卫生标准。
-/

/- 公共场所的国家卫生标准。公共场所及其卫生设施须符合国家卫生标准 -/
def publicVenueStandards (venueCompliant facilitiesCompliant : Bool) : Bool :=
  venueCompliant && facilitiesCompliant

theorem venueAndFacilitiesStandard : publicVenueStandards true true = true := rfl

example : publicVenueStandards true false = false := by decide
example : publicVenueStandards false true = false := by decide

/- 原文
第二十七条　集贸市场应当制定和实施环境卫生、疫情防控、食品安全、野生动物及活禽交易监管、周边环境清理、标准化改造等管理措施，全面提升集贸市场环境卫生水平。
-/

/- 集贸市场环境卫生管理。集贸市场须制定并实施环境卫生、周边环境清理和标准化改造等管理措施 -/
def marketMeasureProcess (adopted implemented : Bool) : Bool := adopted && implemented

theorem marketMeasuresAdoptedAndImplemented : marketMeasureProcess true true = true := rfl

example : marketMeasureProcess true false = false := by decide
example : marketMeasureProcess false true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市爱国卫生工作条例»
