import Std

/- 《九江市城区烟花爆竹燃放管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2018-12-01，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
-/

namespace LocalLaw.«江西省».«九江市».«九江市城区烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保护城市环境，保障公共安全和公民人身、财产安全，维护社会秩序，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条文列明保护城市环境及维护社会秩序。 -/
def listsCivicPurposes (urbanEnvironment : Bool) (socialOrder : Bool) := urbanEnvironment && socialOrder

theorem listsCivicPurposesCondition (urbanEnvironment : Bool) (socialOrder : Bool) (h₁ : urbanEnvironment = true) (h₂ : socialOrder = true) :
    listsCivicPurposes urbanEnvironment socialOrder = true := by
  simp [listsCivicPurposes, *]

example : listsCivicPurposes true true = true := by decide
example : listsCivicPurposes true false = false := by decide

/- 原文
第二条　本市城区范围内烟花爆竹燃放管理适用本条例。
本条例所称城区是指市辖区、县（市）实行城市管理的区域。具体实施范围由市、县（市）人民政府决定并向社会公布。
市、县（市）人民政府可以根据本行政区域的实际情况，确定城区限制或者禁止燃放烟花爆竹的时间、范围和种类，向社会公布并报本级人民代表大会常务委员会备案。
-/

/- 政府决定的公布备案。政府确定限制措施后应公布并报同级人大常委会备案。 -/
def restrictionPublicationFiled (published : Bool) (filedWithStandingCommittee : Bool) := published && filedWithStandingCommittee

theorem restrictionPublicationFiledCondition (published : Bool) (filedWithStandingCommittee : Bool) (h₁ : published = true) (h₂ : filedWithStandingCommittee = true) :
    restrictionPublicationFiled published filedWithStandingCommittee = true := by
  simp [restrictionPublicationFiled, *]

example : restrictionPublicationFiled true true = true := by decide
example : restrictionPublicationFiled true false = false := by decide

/- 原文
第三条　下列场所或者区域任何时段禁止燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头等交通枢纽，铁路线路安全保护区；
（三）易燃、易爆危险物品的生产、经营、储存单位；
（四）电气设施安全保护区；
（五）国家机关办公区、医疗机构、幼儿园、大中专院校及中小学校教学区；
（六）山林、绿地等重点防火区；
（七）城市桥梁、地下空间；
（八）公园、商场、集贸市场、公共娱乐场所等人员密集的场所；
（九）市、县（市）人民政府划定并公布的其他场所、区域。
禁止燃放烟花爆竹的场所或者区域内，由市、县（市）人民政府统一设置明显的禁放警示标志，任何单位和个人不得擅自移动、损毁。
-/

/- 警示标志管理。对已经设置的警示标志，禁止擅自移动或损毁。 -/
def unauthorizedSignInterference (authorized : Bool) (moved : Bool) (damaged : Bool) := !authorized && (moved || damaged)

theorem unauthorizedSignInterferenceCondition (authorized : Bool) (moved : Bool) (damaged : Bool) (h₁ : authorized = false) (h₂ : damaged = true) :
    unauthorizedSignInterference authorized moved damaged = true := by
  simp [unauthorizedSignInterference, *]

example : unauthorizedSignInterference false false true = true := by decide
example : unauthorizedSignInterference true true false = false := by decide

/- 原文
第四条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法向公安机关提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放。
公安机关应当严格审查焰火晚会或者其他大型焰火燃放活动燃放作业单位资质、作业人员资格，监督、检查、指导主办单位做好安全保卫、消防救援和警戒工作。
-/

/- 申请主体。大型活动的申请义务由主办单位承担。 -/
def organizerApplicationRequired (largeEvent : Bool) (organizer : Bool) := largeEvent && organizer

theorem organizerApplicationRequiredCondition (largeEvent : Bool) (organizer : Bool) (h₁ : largeEvent = true) (h₂ : organizer = true) :
    organizerApplicationRequired largeEvent organizer = true := by
  simp [organizerApplicationRequired, *]

example : organizerApplicationRequired true true = true := by decide
example : organizerApplicationRequired true false = false := by decide

/- 原文
第七条　机关、团体、企事业单位，应当在本单位开展禁止燃放烟花爆竹的宣传、教育活动。
广播、电视、报刊、互联网等媒体应当做好烟花爆竹燃放管理的宣传工作。
学校应当对学生进行依法、文明、安全燃放烟花爆竹的教育。
监护人对被监护人遵守本条例负有教育和管理的责任。
-/

/- 监护责任。监护人对被监护人承担教育与管理两项责任。 -/
def guardianshipDutiesMet (educated : Bool) (supervised : Bool) := educated && supervised

theorem guardianshipDutiesMetCondition (educated : Bool) (supervised : Bool) (h₁ : educated = true) (h₂ : supervised = true) :
    guardianshipDutiesMet educated supervised = true := by
  simp [guardianshipDutiesMet, *]

example : guardianshipDutiesMet true true = true := by decide
example : guardianshipDutiesMet false true = false := by decide

/- 原文
第八条　城区烟花爆竹零售网点，应当按照严格控制的原则合理布设，依法取得烟花爆竹经营许可证和营业执照，并以实名方式从合法设立的批发场所批发烟花爆竹。
公安机关、安全生产监督、工商行政管理、市场监督管理、质量技术监督等部门，应当建立联动执法机制，依法查处非法经营烟花爆竹的行为。
-/

/- 零售证照。城区零售网点须依法同时取得经营许可证与营业执照。 -/
def hasRetailDocuments (sectorPermit : Bool) (businessLicense : Bool) := sectorPermit && businessLicense

theorem hasRetailDocumentsCondition (sectorPermit : Bool) (businessLicense : Bool) (h₁ : sectorPermit = true) (h₂ : businessLicense = true) :
    hasRetailDocuments sectorPermit businessLicense = true := by
  simp [hasRetailDocuments, *]

example : hasRetailDocuments true true = true := by decide
example : hasRetailDocuments false true = false := by decide

/- 原文
第九条　提供婚庆、宴席、殡仪服务的经营者，应当履行管理区域内的消防安全责任，提前向举办方书面告知禁止燃放烟花爆竹的规定，不得为违法燃放烟花爆竹提供服务，并对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安机关报告。
-/

/- 服务经营者报告。经营者劝阻违法行为无效时触发及时报告义务。 -/
def serviceOperatorMustReport (violation : Bool) (dissuasionFailed : Bool) := violation && dissuasionFailed

theorem serviceOperatorMustReportCondition (violation : Bool) (dissuasionFailed : Bool) (h₁ : violation = true) (h₂ : dissuasionFailed = true) :
    serviceOperatorMustReport violation dissuasionFailed = true := by
  simp [serviceOperatorMustReport, *]

example : serviceOperatorMustReport true true = true := by decide
example : serviceOperatorMustReport true false = false := by decide

/- 原文
第十条　物业服务企业应当履行管理区域内的消防安全责任，提供消防安全防范服务，提前在业主入伙协议或者装修告知书中向业主书面告知禁止燃放烟花爆竹的规定，并对管理区域内违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安机关报告。
-/

/- 物业书面告知。物业可以在业主入伙协议或装修告知书中提前书面告知。 -/
def propertyNoticeDocumented (advanceWrittenNotice : Bool) (inMoveInAgreement : Bool) (inRenovationNotice : Bool) := advanceWrittenNotice && (inMoveInAgreement || inRenovationNotice)

theorem propertyNoticeDocumentedCondition (advanceWrittenNotice : Bool) (inMoveInAgreement : Bool) (inRenovationNotice : Bool) (h₁ : advanceWrittenNotice = true) (h₂ : inRenovationNotice = true) :
    propertyNoticeDocumented advanceWrittenNotice inMoveInAgreement inRenovationNotice = true := by
  simp [propertyNoticeDocumented, *]

example : propertyNoticeDocumented true false true = true := by decide
example : propertyNoticeDocumented false true true = false := by decide

/- 原文
第十三条　提供婚庆、宴席、殡仪服务的经营者以及物业服务企业违反本条例规定未履行消防安全责任的，依照《江西省消防条例》的有关规定给予处罚。
-/

/- 责任转致。指定经营者或物业服务企业未履行消防安全责任时适用省条例处罚规定。 -/
def provincialPenaltyReferenceApplies (coveredOperator : Bool) (fireDutyUnfulfilled : Bool) := coveredOperator && fireDutyUnfulfilled

theorem provincialPenaltyReferenceAppliesCondition (coveredOperator : Bool) (fireDutyUnfulfilled : Bool) (h₁ : coveredOperator = true) (h₂ : fireDutyUnfulfilled = true) :
    provincialPenaltyReferenceApplies coveredOperator fireDutyUnfulfilled = true := by
  simp [provincialPenaltyReferenceApplies, *]

example : provincialPenaltyReferenceApplies true true = true := by decide
example : provincialPenaltyReferenceApplies true false = false := by decide

/- 原文
第十六条　对违反本条例规定燃放烟花爆竹的，实施行政处罚的机关及其他相关部门应当依法公开行政处罚决定，及时向社会公示行政处罚的信息。
-/

/- 处罚公开。处罚决定依法公开且处罚信息及时向社会公示。 -/
def penaltyDisclosureComplete (decisionPublished : Bool) (informationPromptlyPublicized : Bool) := decisionPublished && informationPromptlyPublicized

theorem penaltyDisclosureCompleteCondition (decisionPublished : Bool) (informationPromptlyPublicized : Bool) (h₁ : decisionPublished = true) (h₂ : informationPromptlyPublicized = true) :
    penaltyDisclosureComplete decisionPublished informationPromptlyPublicized = true := by
  simp [penaltyDisclosureComplete, *]

example : penaltyDisclosureComplete true true = true := by decide
example : penaltyDisclosureComplete true false = false := by decide

/- 原文
第十七条　行政管理部门及其工作人员违反本条例规定，有下列情形之一的，由上级主管部门或者有关部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）对非法经营和违法燃放烟花爆竹的行为不依法查处的;
（二）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
（三）对举报人的举报不受理、不及时调查处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 举报处理失职。不受理举报或不及时调查处理任一情形触发责令改正。 -/
def complaintHandlingCorrection (accepted : Bool) (promptlyInvestigated : Bool) := !accepted || !promptlyInvestigated

theorem complaintHandlingCorrectionCondition (accepted : Bool) (promptlyInvestigated : Bool) (h : promptlyInvestigated = false) :
    complaintHandlingCorrection accepted promptlyInvestigated = true := by
  simp [complaintHandlingCorrection, *]

example : complaintHandlingCorrection true false = true := by decide
example : complaintHandlingCorrection true true = false := by decide

/- 原文
第十八条　本条例自2017年5月1日起施行。
PAGE
- 1 -
-/

/- 施行日。以原文所列起点为准，整数日期以 YYYYMMDD 编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (date : Nat) : Bool := 20170501 ≤ date
theorem commencementBoundary : hasCommenced 20170501 = true ∧ hasCommenced 20170430 = false := by decide
example : hasCommenced 20170501 = true := by decide
example : hasCommenced 20170430 = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城区烟花爆竹燃放管理条例»
