import Std

/- 《周口市中医药发展促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2025-12-30，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
-/

namespace LocalLaw.«河南省».«周口市».«周口市中医药发展促进条例»

/- 原文
第一条　为了保护和发展中医药，发挥中医药在保障人民健康和经济社会发展中的作用，促进中医药高质量发展，根据《中华人民共和国中医药法》、《河南省中医药条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的保护和发展。中医药保护与发展均为立法目的。 -/
def preservationAndDevelopment (preservation development : Bool) : Bool :=
  preservation && development

theorem preservationAndDevelopmentRequiresBoth (preservation development : Bool) (h : preservationAndDevelopment preservation development = true) :
    preservation = true ∧ development = true := by
  cases preservation <;> cases development <;> simp_all [preservationAndDevelopment]

example : preservationAndDevelopment true true = true := by decide
example : preservationAndDevelopment true false = false := by decide

/- 原文
第二条　本市行政区域内中医药发展促进等活动适用本条例。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 地域和事项范围。本市行政区域内中医药发展促进活动适用条例。 -/
def localPromotionScope (withinCity promotionActivity : Bool) : Bool :=
  withinCity && promotionActivity

theorem localPromotionScopeRequiresBoth (withinCity promotionActivity : Bool) (h : localPromotionScope withinCity promotionActivity = true) :
    withinCity = true ∧ promotionActivity = true := by
  cases withinCity <;> cases promotionActivity <;> simp_all [localPromotionScope]

example : localPromotionScope true true = true := by decide
example : localPromotionScope true false = false := by decide

/- 原文
第三条　发展中医药应当坚持以人民健康为中心，遵循中医药发展规律，传承精华、守正创新，发挥中医药特色和优势，实行中西医并重的方针，推动中医药医疗、保健、产业、科研、教育、文化等全面发展。
-/

/- 发展方针。中西医并重要求同时重视中医和西医。 -/
def equalAttention (valuesChineseMedicine valuesWesternMedicine : Bool) : Bool :=
  valuesChineseMedicine && valuesWesternMedicine

theorem equalAttentionRequiresBoth (valuesChineseMedicine valuesWesternMedicine : Bool) (h : equalAttention valuesChineseMedicine valuesWesternMedicine = true) :
    valuesChineseMedicine = true ∧ valuesWesternMedicine = true := by
  cases valuesChineseMedicine <;> cases valuesWesternMedicine <;> simp_all [equalAttention]

example : equalAttention true true = true := by decide
example : equalAttention true false = false := by decide

/- 原文
第九条　市、县（市）、区人民政府应当采取下列措施，加强中医药服务设施建设：
（一）举办规模适宜的中医医院，完善公立中医医院基础设施建设，加强中医药人员配备和设备配置；
（二）支持中医医院申报建设国家和省级医疗中心、重点专科等，推动形成有区域影响力的中医专科品牌；
（三）支持综合医院、专科医院、妇幼保健机构建设符合标准的中医药科室，设置中医药综合服务区或者中医治疗室，提供中医医疗、康复、治未病等服务；
（四）乡镇卫生院和社区卫生服务中心按照要求建设中医馆，鼓励在村卫生室建设中医阁，提供适宜中医药技术服务；
（五）其他加强中医药服务设施建设的措施。
-/

/- 第一项公立医院基础设施与资源配置。第一项要求加强人员配备和设备配置。 -/
def hospitalResourceProvision (staffProvision equipmentProvision : Bool) : Bool :=
  staffProvision && equipmentProvision

theorem hospitalResourceProvisionRequiresBoth (staffProvision equipmentProvision : Bool) (h : hospitalResourceProvision staffProvision equipmentProvision = true) :
    staffProvision = true ∧ equipmentProvision = true := by
  cases staffProvision <;> cases equipmentProvision <;> simp_all [hospitalResourceProvision]

example : hospitalResourceProvision true true = true := by decide
example : hospitalResourceProvision true false = false := by decide

/- 原文
第十一条　市、县（市）、区人民政府卫生健康部门应当建立中西医协同发展体系，科学配置中西医资源，推广中医药技术方法和现代医学技术，推动医疗机构中西医联合诊疗、临床协作，促进中西医结合。
-/

/- 行政机制与资源配置。卫生健康部门应建立协同体系并科学配置中西医资源。 -/
def coordinationAdministration (systemEstablished resourcesScientificallyAllocated : Bool) : Bool :=
  systemEstablished && resourcesScientificallyAllocated

theorem coordinationAdministrationRequiresBoth (systemEstablished resourcesScientificallyAllocated : Bool) (h : coordinationAdministration systemEstablished resourcesScientificallyAllocated = true) :
    systemEstablished = true ∧ resourcesScientificallyAllocated = true := by
  cases systemEstablished <;> cases resourcesScientificallyAllocated <;> simp_all [coordinationAdministration]

example : coordinationAdministration true true = true := by decide
example : coordinationAdministration true false = false := by decide

/- 原文
第十二条　支持中医医疗机构建设中医医疗联合体，采取临床带教、业务指导、科研和项目协作、医疗机构中药制剂共享、学术活动和培训交流等方式，共享优质中医药资源，推动中医药服务城乡一体化发展。
-/

/- 科研和项目协作。中医医疗联合体共享资源方式包括科研和项目协作。 -/
def researchProjectCollaboration (researchCollaboration projectCollaboration : Bool) : Bool :=
  researchCollaboration && projectCollaboration

theorem researchProjectCollaborationRequiresBoth (researchCollaboration projectCollaboration : Bool) (h : researchProjectCollaboration researchCollaboration projectCollaboration = true) :
    researchCollaboration = true ∧ projectCollaboration = true := by
  cases researchCollaboration <;> cases projectCollaboration <;> simp_all [researchProjectCollaboration]

example : researchProjectCollaboration true true = true := by decide
example : researchProjectCollaboration true false = false := by decide

/- 原文
第十四条　市、县（市）、区人民政府应当将中医药纳入公共卫生应急管理体系，建立中医药参与应急网络和应急救治工作协调机制，加强中医药应急物资、设备、设施、技术与人才资源储备。
支持中医医疗机构在公共卫生事件发生时，采取中医药有效方剂和特色技术，开展中医疫病防治、紧急医学救援等公共卫生服务。
-/

/- 首款行政机制。地方人民政府应建立中医药参与应急网络和工作协调机制。 -/
def emergencyAdministration (participationNetwork coordinationMechanism : Bool) : Bool :=
  participationNetwork && coordinationMechanism

theorem emergencyAdministrationRequiresBoth (participationNetwork coordinationMechanism : Bool) (h : emergencyAdministration participationNetwork coordinationMechanism = true) :
    participationNetwork = true ∧ coordinationMechanism = true := by
  cases participationNetwork <;> cases coordinationMechanism <;> simp_all [emergencyAdministration]

example : emergencyAdministration true true = true := by decide
example : emergencyAdministration true false = false := by decide

/- 原文
第二十条　市、县（市）、区人民政府卫生健康部门组织搜集整理中医药经典名方、验方、秘方和传统疗法，挖掘整理传统中药制剂、中药材鉴定、炮制技术以及老药工技艺，推广有科学研究和临床应用价值的中医药文化成果，重点保护和扶持中医药老字号、确有疗效的民间诊疗技术。
-/

/- 老字号的保护扶持。重点保护和扶持中医药老字号。 -/
def heritageBrandSupport (heritageProtected supported : Bool) : Bool :=
  heritageProtected && supported

theorem heritageBrandSupportRequiresBoth (heritageProtected supported : Bool) (h : heritageBrandSupport heritageProtected supported = true) :
    heritageProtected = true ∧ supported = true := by
  cases heritageProtected <;> cases supported <;> simp_all [heritageBrandSupport]

example : heritageBrandSupport true true = true := by decide
example : heritageBrandSupport true false = false := by decide

/- 原文
第二十三条　市、县（市）、区人民政府应当加强与毗邻同级人民政府的合作，推进中医药发展规划衔接、服务资源共建共享、信息互联互通，推动中医药区域协同发展。
鼓励各类机构按照国家、省规定开展中医药区域协同、对外合作、文化传播、推广应用和服务贸易，推动中医药技术、药物、标准和服务等对外交流。
发挥港口优势，鼓励有条件的中医药机构将中医药特色服务、产品融入中原—长三角经济走廊，对接长三角和海上丝绸之路、陆上丝绸之路建设，提升中医药影响力。
-/

/- 首款政府间合作适用对象。毗邻且同级的人民政府为本款政府间合作对象。 -/
def neighborGovernmentPartner (adjacent sameLevel : Bool) : Bool :=
  adjacent && sameLevel

theorem neighborGovernmentPartnerRequiresBoth (adjacent sameLevel : Bool) (h : neighborGovernmentPartner adjacent sameLevel = true) :
    adjacent = true ∧ sameLevel = true := by
  cases adjacent <;> cases sameLevel <;> simp_all [neighborGovernmentPartner]

example : neighborGovernmentPartner true true = true := by decide
example : neighborGovernmentPartner true false = false := by decide

/- 原文
第二十四条　市、县（市）、区人民政府及其有关部门采取下列措施，提升中医药科技创新能力：
（一）根据中医药发展规律和特点，加强中医药科技创新平台建设；
（二）加强中医药科研机构、重点研究室、重点实验室和临床研究基地建设；
（三）支持中医药企业与高等院校、科研机构、医疗机构合作建设产业技术创新战略联盟和技术创新中心；
（四）开展中医药理论、临床研究、技术创新以及中药材种植养殖技术研究；
（五）加强与中医药相关的科技企业孵化器建设，促进中医药科技成果的转化和推广；
（六）保护中医药科研成果、独特诊疗技术和工艺等知识产权；
（七）运用新技术、新工艺、新剂型改良已上市中药品种，培育周口中药品牌；
（八）其他提升中医药科技创新能力的措施。
-/

/- 第三项产业合作。支持中医药企业与列举机构合作建设产业技术创新战略联盟和技术创新中心，合取表示两类建设均纳入支持范围。 -/
def innovationCooperation (allianceSupported centerSupported : Bool) : Bool :=
  allianceSupported && centerSupported

theorem innovationCooperationRequiresBoth (allianceSupported centerSupported : Bool) (h : innovationCooperation allianceSupported centerSupported = true) :
    allianceSupported = true ∧ centerSupported = true := by
  cases allianceSupported <;> cases centerSupported <;> simp_all [innovationCooperation]

example : innovationCooperation true true = true := by decide
example : innovationCooperation true false = false := by decide

/- 原文
第二十六条　市、县（市）、区人民政府加强中药材品种鉴定管理和产地生态环境保护，支持品种选育、提纯复壮、良种扩繁和推广应用，提升中药材种业发展水平。
-/

/- 行政管理与产地生态环境。政府加强品种鉴定管理和产地生态环境保护。 -/
def originAdministration (identificationManaged originEcologyProtected : Bool) : Bool :=
  identificationManaged && originEcologyProtected

theorem originAdministrationRequiresBoth (identificationManaged originEcologyProtected : Bool) (h : originAdministration identificationManaged originEcologyProtected = true) :
    identificationManaged = true ∧ originEcologyProtected = true := by
  cases identificationManaged <;> cases originEcologyProtected <;> simp_all [originAdministration]

example : originAdministration true true = true := by decide
example : originAdministration true false = false := by decide

/- 原文
第二十七条　结合产业基础、资源禀赋和区位条件，因地制宜规划中药材种植区域，种植西红花、白术、黑芝麻等道地中药材和丹参、白芷、菊花、蒲公英等大宗中药材，提升规范化、标准化种植水平。
-/

/- 规划依据中的基础和资源。种植区域规划应结合产业基础、资源禀赋，并兼顾本条另列区位条件。 -/
def plantingPlanningFactors (industrialBaseConsidered naturalEndowmentConsidered : Bool) : Bool :=
  industrialBaseConsidered && naturalEndowmentConsidered

theorem plantingPlanningFactorsRequiresBoth (industrialBaseConsidered naturalEndowmentConsidered : Bool) (h : plantingPlanningFactors industrialBaseConsidered naturalEndowmentConsidered = true) :
    industrialBaseConsidered = true ∧ naturalEndowmentConsidered = true := by
  cases industrialBaseConsidered <;> cases naturalEndowmentConsidered <;> simp_all [plantingPlanningFactors]

example : plantingPlanningFactors true true = true := by decide
example : plantingPlanningFactors true false = false := by decide

/- 原文
第二十八条　支持药品生产企业、中药材加工企业以及其他以中药材为主要原料的生产企业采用绿色、有机农产品标准种植养殖的中药材，开展趁鲜切制和精深加工。
加强中药资源循环利用研究，开展非药用部位、废弃物、副产物的综合利用。
-/

/- 第二款综合利用对象的两项列举。废弃物和副产物分别属于开展综合利用的对象。 -/
def resourceReuseCategory (waste byproduct : Bool) : Bool :=
  waste || byproduct

theorem resourceReuseCategoryFromSecond (waste : Bool) : resourceReuseCategory waste true = true := by
  cases waste <;> decide

example : resourceReuseCategory false true = true := by decide
example : resourceReuseCategory false false = false := by decide

/- 原文
第二十九条　市、县（市）、区人民政府及其有关部门应当利用本区域中医药资源优势，引导药品生产企业、中药材加工企业以及其他以中药材为主要原料的生产企业向中药材产地延伸产业链，推进中医药与养老、文化旅游、观光休闲、康养、食品等产业融合发展。
市、县（市）、区人民政府应当扶持中药材资源丰富或者在中药材种植、加工、流通等方面具有优势的乡镇、村，建设中药材特色乡镇、村。
-/

/- 第二款特色乡镇村扶持。乡镇村资源丰富或具有种植加工流通等方面优势时属于扶持对象。 -/
def distinctiveLocalitySupport (resourceRich sectorAdvantage : Bool) : Bool :=
  resourceRich || sectorAdvantage

theorem distinctiveLocalitySupportFromSecond (resourceRich : Bool) : distinctiveLocalitySupport resourceRich true = true := by
  cases resourceRich <;> decide

example : distinctiveLocalitySupport false true = true := by decide
example : distinctiveLocalitySupport false false = false := by decide

/- 原文
第三十三条　社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、职称评定、学科建设等方面享有与公立中医医疗机构同等的权利。
-/

/- 准入与执业平权。社会力量举办机构享有与公立机构同等的准入和执业权利。 -/
def equalAccessAndPractice (equalAccess equalPractice : Bool) : Bool :=
  equalAccess && equalPractice

theorem equalAccessAndPracticeRequiresBoth (equalAccess equalPractice : Bool) (h : equalAccessAndPractice equalAccess equalPractice = true) :
    equalAccess = true ∧ equalPractice = true := by
  cases equalAccess <;> cases equalPractice <;> simp_all [equalAccessAndPractice]

example : equalAccessAndPractice true true = true := by decide
example : equalAccessAndPractice true false = false := by decide

end LocalLaw.«河南省».«周口市».«周口市中医药发展促进条例»
