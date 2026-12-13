import Std

/- 《萍乡市雷电灾害防御条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市雷电灾害防御条例»

/- 原文
第一条　为了加强雷电灾害防御，避免和减轻雷电灾害造成的损失，保障人民群众生命财产和社会公共安全，根据有关法律法规，结合本市实际，制定本条例。
-/

/- 损失控制立法目的。加强防御以及避免和减轻灾害损失属于条例目的 -/
def lossPreventionAim (strengthensDefense reducesLoss : Bool) : Bool := strengthensDefense && reducesLoss
theorem lossPreventionAimPositive : lossPreventionAim true true = true := by decide
example : lossPreventionAim true true = true := by decide
example : lossPreventionAim true false = false := by decide

/- 原文
第三条　雷电灾害防御工作遵循以人为本、科学防御、政府主导、部门联动、社会参与的原则。
-/

/- 政府主导与社会参与原则。雷电灾害防御包含政府主导和社会参与两项原则 -/
def governancePrinciples (governmentLeads societyParticipates : Bool) : Bool := governmentLeads && societyParticipates
theorem governancePrinciplesPositive : governancePrinciples true true = true := by decide
example : governancePrinciples true true = true := by decide
example : governancePrinciples true false = false := by decide

/- 原文
第九条　大型建设工程、重点工程、爆炸和火灾危险场所、有毒有害危险化学品生产和贮存场所、人员密集场所等建设项目，审批部门应当组织开展雷电灾害风险评估。雷电灾害风险评估结论作为建设项目可行性论证和设计的依据。
-/

/- 大型建设项目的审批程序。大型建设工程由审批部门组织风险评估 -/
def largeProjectEvaluation (largeConstruction approvalDepartmentOrganizes : Bool) : Bool := largeConstruction && approvalDepartmentOrganizes
theorem largeProjectEvaluationPositive : largeProjectEvaluation true true = true := by decide
example : largeProjectEvaluation true true = true := by decide
example : largeProjectEvaluation true false = false := by decide

/- 原文
第十条　下列建（构）筑物、场所或者设施，应当按照国家技术标准和技术规范安装雷电防护装置：
（一）《建筑物防雷设计规范》规定的一、二、三类防雷建（构）筑物及其附属设施；
（二）石油、化工、燃气、烟花爆竹等易燃易爆物品生产或者贮存等场所和设施；
（三）煤炭、电力生产设施和输配电系统；
（四）邮电通信、广播电视、金融证券、计算机信息系统等设施；
（五）体育场馆、影剧院、商场、宾馆、医院、学校、车站、住宅小区等人员密集场所和露天的大型娱乐、游乐设施；
（六）雷电易发区的矿区、旅游景区的建（构）筑物和生产设施；
（七）不可移动易遭雷击的文物建筑，易遭雷击的古树名木；
（八）法律、法规规定应当安装雷电防护装置的其他场所和设施。
-/

/- 第五项的体育场馆。体育场馆应按照国家技术标准和规范安装雷电防护装置 -/
def venueInstallation (sportsVenue installationMeetsNationalRequirements : Bool) : Bool := sportsVenue && installationMeetsNationalRequirements
theorem venueInstallationPositive : venueInstallation true true = true := by decide
example : venueInstallation true true = true := by decide
example : venueInstallation true false = false := by decide

/- 原文
第十一条　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
新建、改建、扩建建设工程雷电防护装置的设计、施工，可以由取得相应建设、公路、水路、铁路、民航、水利、电力、核电、通信等专业工程设计、施工资质的单位承担。
-/

/- 第一款的同步安排。新建改建扩建时装置与主体工程同时设计施工并投用 -/
def synchronizedWorks (coveredWorks sameDesignStage sameConstructionStage sameUseStage : Bool) : Bool := coveredWorks && sameDesignStage && sameConstructionStage && sameUseStage
theorem synchronizedWorksPositive : synchronizedWorks true true true true = true := by decide
example : synchronizedWorks true true true true = true := by decide
example : synchronizedWorks true true true false = false := by decide

/- 原文
第十二条　气象主管机构负责下列建设工程、场所的雷电防护装置设计审核、竣工验收：
（一）油库、气库、弹药库、化学品仓库和烟花爆竹、石化等易燃易爆建设工程和场所；
（二）雷电易发区内的矿区、旅游景点或者投入使用的建（构）筑物、设施等需要单独安装雷电防护装置的场所；
（三）雷电风险高且没有雷电灾害防御标准规范、需要进行特殊论证的大型项目。
未经设计审核或者设计审核不合格的，不得施工；未经竣工验收或者竣工验收不合格的，不得交付使用。
-/

/- 竣工验收后交付的程序。在本条范围内未经合格验收不得交付使用 -/
def deliveryBarred (withinArticle accepted passed : Bool) : Bool := withinArticle && !(accepted && passed)
theorem deliveryBarredPositive : deliveryBarred true true false = true := by decide
example : deliveryBarred true true false = true := by decide
example : deliveryBarred true true true = false := by decide

/- 原文
第十六条　已投入使用的雷电防护装置的所有权人或者管理人应当做好雷电防护装置日常维护工作。雷电防护装置存在隐患和故障，应当及时修复，并向具有雷电防护检测资质的单位申请检测。
生产、贮存石油、化工、燃气、烟花爆竹等易燃易爆物品场所的雷电防护装置应当每半年检测一次，其他雷电防护装置应当每年检测一次。法律法规另有规定的，从其规定。
-/

/- 第一款的日常维护义务。已投用装置的所有权人或管理人负责日常维护 -/
def maintenanceDuty (inUse owner manager : Bool) : Bool := inUse && (owner || manager)
theorem maintenanceDutyPositive : maintenanceDuty true false true = true := by decide
example : maintenanceDuty true false true = true := by decide
example : maintenanceDuty false true false = false := by decide

/- 原文
第十七条　从事雷电防护装置检测的单位，应当依法取得省级气象主管机构颁发的资质证书，并按照资质等级承担相应的雷电防护装置检测工作。
从事电力、通信雷电防护装置检测的单位，应当依法取得国务院气象主管机构和国务院电力或者国务院通信主管部门共同颁发的资质证书。
-/

/- 第一款普通检测单位的资格。一般检测单位须有省级气象主管机构资质证书并按等级承担工作 -/
def ordinaryInspectionQualified (provincialCertificate withinCertificateGrade : Bool) : Bool := provincialCertificate && withinCertificateGrade
theorem ordinaryInspectionQualifiedPositive : ordinaryInspectionQualified true true = true := by decide
example : ordinaryInspectionQualified true true = true := by decide
example : ordinaryInspectionQualified true false = false := by decide

/- 原文
第二十条　易燃易爆建设工程和场所，雷电易发区内的矿区、旅游景点、文物保护等雷电灾害防御重点单位，应当建立健全雷电灾害防御管理机制，在生产安全事故应急预案中明确雷电灾害防御相关内容，每年组织雷电灾害防御应急演练。
-/

/- 已确认重点单位的年度演练义务。雷电灾害防御重点单位每年组织应急演练 -/
def annualDrillCompliant (designatedKeyUnit drillHeldThisYear : Bool) : Bool := designatedKeyUnit && drillHeldThisYear
theorem annualDrillCompliantPositive : annualDrillCompliant true true = true := by decide
example : annualDrillCompliant true true = true := by decide
example : annualDrillCompliant true false = false := by decide

/- 原文
第二十二条　雷电天气发生时，有关单位应当根据实际情况，按照相应的防御指引或者标准规范，采取以下应急措施：
（一）发出警示信息；
（二）组织人员撤离、对留滞人员提供安全的雷电灾害防御避险场所；
（三）停止作业、切断危险源；
（四）停止营业、关闭相关区域；
（五）其他有效的应急措施。
-/

/- 第一项警示信息。雷电天气时有关单位根据实际情况及适用指引采取措施，包含发出警示信息 -/
def warningRequired (lightningWeather responsibleUnit warningApplicable : Bool) : Bool := lightningWeather && responsibleUnit && warningApplicable
theorem warningRequiredPositive : warningRequired true true true = true := by decide
example : warningRequired true true true = true := by decide
example : warningRequired true true false = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市雷电灾害防御条例»
