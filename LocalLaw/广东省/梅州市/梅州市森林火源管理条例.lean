import Std

/- 《梅州市森林火源管理条例》
梅州市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-06-16
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市森林火源管理条例»

/- 原文
第二条　本条例适用于本市行政区域内森林、林木、林地的火源管理。但是，城市市区的除外。
-/

/- 地域适用范围。本市行政区域内森林、林木和林地的火源管理适用条例，但城市市区除外。 -/
def sourceManagementWithinScope (localForestSubject urbanDistrict : Bool) : Bool :=
  localForestSubject && !urbanDistrict

theorem sourceManagementWithinScope_when_local_nonurban :
    sourceManagementWithinScope true false = true := by decide

example : sourceManagementWithinScope true false = true := by decide
example : sourceManagementWithinScope true true = false := by decide

/- 原文
第九条　市、县级人民政府应当按照国家和省有关标准加强以下森林防火基础设施建设和物资装备配备：
（一）配备森林防火交通运输工具、灭火器械和通信器材；
（二）因地制宜营造生物防火林带；
（三）建立森林防火物资储备仓库，储备必要的物资，并定期进行补充更新；
（四）完善森林防火指挥信息系统和通信系统建设。
-/

/- 防火物资储备。市、县级人民政府应建立森林防火物资储备仓库并定期补充更新必要物资。 -/
def maintainsReserveSupplies (establishesWarehouse updatesSuppliesRegularly : Bool) : Bool :=
  establishesWarehouse && updatesSuppliesRegularly

theorem maintainsReserveSupplies_when_both_duties_met :
    maintainsReserveSupplies true true = true := by decide

example : maintainsReserveSupplies true true = true := by decide
example : maintainsReserveSupplies true false = false := by decide

/- 原文
第十四条　林地及距离林地边缘五十米范围内为森林防火区，建筑物内除外。
森林防火区范围因特殊原因需要调整的，相关产权人或者经营者可以向所在镇人民政府、街道办事处或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构提出申请，由市、县级人民政府决定并向社会公布。
在墓地较为集中的地域，确需焚烧祭祀、宗教用品的，镇人民政府、街道办事处或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构报市、县级人民政府决定调整防火区的范围后，结合当地风俗习惯和社情民意就近设立集中处理点，并做好用火安全防范措施。
-/

/- 防火区范围调整程序。调整森林防火区范围由市、县级人民政府决定并向社会公布。 -/
def completesZoneAdjustment (decidedByCityOrCounty publishedToPublic : Bool) : Bool :=
  decidedByCityOrCounty && publishedToPublic

theorem completesZoneAdjustment_when_decision_published :
    completesZoneAdjustment true true = true := by decide

example : completesZoneAdjustment true true = true := by decide
example : completesZoneAdjustment true false = false := by decide

/- 原文
第十六条　在森林防火区确因防治病虫鼠害、冻害、勘察、工程建设等特殊情况确需要野外用火的，用火单位或者个人应当向用火所在地的县级人民政府或者其委托的林业主管部门、镇人民政府、街道办事处，或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构提出书面申请，由县级人民政府或者其委托的林业主管部门、镇人民政府、街道办事处审批。
-/

/- 书面申请和审批。前提为本条所列须申请的情形，用火单位或者个人须提出书面申请，审批由县级人民政府或其委托的法定机关作出。 -/
def completesApplicationProcedure (writtenApplication approvedByCompetentAuthority : Bool) : Bool :=
  writtenApplication && approvedByCompetentAuthority

theorem completesApplicationProcedure_when_written_and_approved :
    completesApplicationProcedure true true = true := by decide

example : completesApplicationProcedure true true = true := by decide
example : completesApplicationProcedure false true = false := by decide

/- 原文
第十七条　经批准野外用火的，用火单位或者个人应当在批准的时间和地点用火，指定专人负责，并符合下列要求：
（一）三级以下森林火险和二级风以下天气条件；
（二）用火点周围开设十米以上宽的防火隔离带；
（三）组织扑救人员；
（四）用火后应当清理现场、熄灭余火；
（五）有相应的扑救山火应急预案；
（六）落实其他用火安全防范措施。
镇人民政府、街道办事处按照实际需要派出森林消防队员或者护林员等监管人员，并配带扑火工具。
-/

/- 书面批准范围与责任人。在已经批准的前提下，按批准的时间和地点并指定专人负责属于并列要求。 -/
def meetsApprovalAndStaffingDuties (withinApprovedTimeAndPlace designatedPerson : Bool) : Bool :=
  withinApprovedTimeAndPlace && designatedPerson

theorem meetsApprovalAndStaffingDuties_when_conditions_met :
    meetsApprovalAndStaffingDuties true true = true := by decide

example : meetsApprovalAndStaffingDuties true true = true := by decide
example : meetsApprovalAndStaffingDuties true false = false := by decide

/- 原文
第十八条　在森林防火区进行作业应当遵守下列规定：
（一）需要进入森林防火区进行实弹演习、爆破等活动的，应当报市、县级人民政府批准，并采取必要的防火措施；
（二）相关单位因处置突发事件或者执行其他紧急任务经批准需要进入森林防火区的，应严格用火管理，防范森林火灾发生；
（三）进入森林防火区的各种机动车辆应当按照规定安装防火装置，配备灭火器材；
（四）公路、铁路、电力、通信线路和石油、天然气管道等设施的森林防火责任单位应当沿路、线和管道开设防火隔离带，并组织人员巡护检修，消除森林火灾隐患。
-/

/- 紧急任务进区管理。获准因突发事件或其他紧急任务进入森林防火区的单位须严格用火管理。 -/
def requiresStrictEmergencyFireManagement (emergencyOrUrgentTask approvedEntry : Bool) : Bool :=
  emergencyOrUrgentTask && approvedEntry

theorem requiresStrictEmergencyFireManagement_when_emergency_entry_approved :
    requiresStrictEmergencyFireManagement true true = true := by decide

example : requiresStrictEmergencyFireManagement true true = true := by decide
example : requiresStrictEmergencyFireManagement true false = false := by decide

/- 原文
第二十一条　森林特别防护期内，经市、县级人民政府决定，林业主管部门可以设立临时性森林防火检查站，对进入森林防火区的人员和车辆进行防火宣传和火源检查，并有权对携带的火源、易燃易爆物品集中保管，有关单位和个人应当予以配合。
-/

/- 检查站设立条件。森林特别防护期内，经市、县级人民政府决定，林业主管部门可以设立临时性森林防火检查站。 -/
def forestryDepartmentMayEstablishStation (specialProtectionPeriod cityOrCountyDecision : Bool) : Bool :=
  specialProtectionPeriod && cityOrCountyDecision

theorem forestryDepartmentMayEstablishStation_when_in_period_with_decision :
    forestryDepartmentMayEstablishStation true true = true := by decide

example : forestryDepartmentMayEstablishStation true true = true := by decide
example : forestryDepartmentMayEstablishStation true false = false := by decide

/- 原文
第二十八条　违反本条例规定，本市各级人民政府及其森林防灭火指挥部、林业主管部门和其他有关单位及其工作人员，有下列行为之一的，责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）未依法落实森林防火责任制，应当签订责任书而未签订责任书的；
（二）未按照国家和省有关标准加强森林防火设施建设的；
（三）未履行野外用火管理职责的；
（四）对不符合森林防火要求的野外用火或者实弹演习、爆破等活动予以批准的；
（五）发现森林火灾隐患未及时下达森林火灾隐患整改通知书的；
（六）未按照规定落实森林防火值班制度的；
（七）不依法履行职责的其他行为。
-/

/- 责任书缺签的整改。对本条所列行政责任主体，应当签订森林防火责任书而未签订的，责令改正。 -/
def ordersCorrectionForUnsignedAgreement (signingRequired agreementSigned : Bool) : Bool :=
  signingRequired && !agreementSigned

theorem ordersCorrectionForUnsignedAgreement_when_required_signature_missing :
    ordersCorrectionForUnsignedAgreement true false = true := by decide

example : ordersCorrectionForUnsignedAgreement true false = true := by decide
example : ordersCorrectionForUnsignedAgreement true true = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市森林火源管理条例»
