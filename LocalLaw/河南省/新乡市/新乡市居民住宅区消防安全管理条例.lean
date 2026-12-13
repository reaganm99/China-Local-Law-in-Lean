import Std

/- 《新乡市居民住宅区消防安全管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2026-06-16，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市居民住宅区消防安全管理条例»

/- 原文
第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
-/

/- 消防管理方针。住宅区消防安全管理贯彻预防为主、防消结合 -/
def fireManagementPolicyApplies (preventionFirst combinesPreventionAndResponse : Bool) : Bool :=
  preventionFirst && combinesPreventionAndResponse

theorem fireManagementPolicy (combinesPreventionAndResponse : Bool) : fireManagementPolicyApplies true combinesPreventionAndResponse = combinesPreventionAndResponse := rfl

example : fireManagementPolicyApplies true true = true := by decide
example : fireManagementPolicyApplies false true = false := by decide

/- 原文
第五条　市、县（市、区）人民政府应急管理部门对本行政区域内的居民住宅区消防安全管理工作实施监督管理，并由本级人民政府消防救援机构负责实施。
市、县（市、区）人民政府公安、住房城乡建设、自然资源和规划、城市管理部门按照分工做好职责范围内的消防安全工作。
市、县（市、区）人民政府民政、教育、市场监管、农业农村等部门按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内依法做好本行业、本系统的消防安全工作。
-/

/- 消防监督实施主体。市或县级政府的消防救援机构负责实施本行政区域内住宅区消防安全监督管理 -/
def fireOversightImplementationApplies (sameLevelRescueAgency withinJurisdiction : Bool) : Bool :=
  sameLevelRescueAgency && withinJurisdiction

theorem fireOversightImplementation (withinJurisdiction : Bool) : fireOversightImplementationApplies true withinJurisdiction = withinJurisdiction := rfl

example : fireOversightImplementationApplies true true = true := by decide
example : fireOversightImplementationApplies false true = false := by decide

/- 原文
第六条　维护居民住宅区消防安全是全社会的共同责任。任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权投诉、举报消防安全违法行为，有权检举、控告负有消防安全管理职责的部门及其工作人员的违法失职行为。
-/

/- 举报权。单位及个人有权举报消防安全违法行为 -/
def fireViolationReportApplies (personOrOrganization fireSafetyViolation : Bool) : Bool :=
  personOrOrganization && fireSafetyViolation

theorem fireViolationReport (fireSafetyViolation : Bool) : fireViolationReportApplies true fireSafetyViolation = fireSafetyViolation := rfl

example : fireViolationReportApplies true true = true := by decide
example : fireViolationReportApplies false true = false := by decide

/- 原文
第十条　市、县（市、区）人民政府消防救援机构应当对居民住宅区中功能复杂、规模大、消防安全技术要求高的消防安全重点单位实施消防监督检查，依法查处消防安全违法行为，督促火灾隐患整改，及时通报重大火灾隐患。
-/

/- 重点单位消防检查。市或县级消防救援机构监督检查住宅区内的消防安全重点单位 -/
def keyUnitInspectionApplies (inResidentialDistrict designatedKeyUnit : Bool) : Bool :=
  inResidentialDistrict && designatedKeyUnit

theorem keyUnitInspection (designatedKeyUnit : Bool) : keyUnitInspectionApplies true designatedKeyUnit = designatedKeyUnit := rfl

example : keyUnitInspectionApplies true true = true := by decide
example : keyUnitInspectionApplies false true = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府住房城乡建设部门应当对纳入监管范围的特殊住宅类建设工程依法进行消防设计审查、消防验收。
前款规定以外的其他住宅类建设工程，建设单位在验收后应当报住房城乡建设部门备案，住房城乡建设部门应当进行抽查。
住房城乡建设部门对物业服务企业按照物业服务合同履行消防安全责任情况进行监督管理；负责居民住宅所用外墙保温材料的监督管理。
-/

/- 其他住宅建设工程备案。特殊住宅类工程范围以外的住宅工程验收后由建设单位备案 -/
def housingFilingDue (specialResidentialProject acceptanceCompleted : Bool) : Bool :=
  !specialResidentialProject && acceptanceCompleted

theorem housingFilingBeforeAcceptance (specialResidentialProject : Bool) :
    housingFilingDue specialResidentialProject false = false := by
  cases specialResidentialProject <;> rfl

example : housingFilingDue false true = true := by decide
example : housingFilingDue true true = false := by decide

/- 原文
第十三条　城市管理部门依法对居民住宅区户外广告妨碍消防安全疏散、灭火救援、建筑防排烟等问题进行监督管理；督促燃气经营者指导用户安全用气并对燃气设施定期进行安全检查，依法查处燃气违法行为；负责对住房城乡建设部门发现并移交的消防安全违法行为实施行政处罚。
-/

/- 移交后的行政处罚职责。城市管理部门负责处罚住建部门发现并移交的消防安全违法行为 -/
def transferredFirePenaltyApplies (foundByHousingDepartment transferredByHousingDepartment : Bool) : Bool :=
  foundByHousingDepartment && transferredByHousingDepartment

theorem transferredFirePenalty (transferredByHousingDepartment : Bool) : transferredFirePenaltyApplies true transferredByHousingDepartment = transferredByHousingDepartment := rfl

example : transferredFirePenaltyApplies true true = true := by decide
example : transferredFirePenaltyApplies false true = false := by decide

/- 原文
第十四条　乡镇人民政府、街道办事处应当确定消防安全管理人，建立健全消防安全组织；依法开展消防行政执法工作，加强居民住宅区的消防安全检查，协调相关职能部门解决公共消防设施建设和维护管理问题，及时将无权查处的消防安全违法行为移交消防救援机构或者公安派出所；组织开展经常性的消防宣传教育，定期检查指导村（居）民委员会开展群众性消防工作。
-/

/- 乡镇与街道移交职责。乡镇人民政府或街道办事处对无权查处的消防违法及时移交 -/
def fireViolationReferralApplies (fireSafetyViolation lacksEnforcementAuthority : Bool) : Bool :=
  fireSafetyViolation && lacksEnforcementAuthority

theorem fireViolationReferral (lacksEnforcementAuthority : Bool) : fireViolationReferralApplies true lacksEnforcementAuthority = lacksEnforcementAuthority := rfl

example : fireViolationReferralApplies true true = true := by decide
example : fireViolationReferralApplies false true = false := by decide

/- 原文
第十五条　村（居）民委员会应当确定消防安全管理人，组织制定防火安全公约，进行防火安全检查；根据需要，成立志愿消防队伍，开展消防演练和群众性自防自救工作；对孤寡老人、残疾人、瘫痪病人等行动不便人员登记造册，帮助其排查火灾隐患，宣传消防安全知识。
村民委员会在农业收获季节开展有针对性的消防宣传教育，增加防火安全检查频率，及时发现和消除火灾隐患。
-/

/- 村委会收获季宣传。村民委员会在农业收获季节开展针对性的消防宣传教育 -/
def harvestFireEducationApplies (villageCommittee harvestSeason : Bool) : Bool :=
  villageCommittee && harvestSeason

theorem harvestFireEducation (harvestSeason : Bool) : harvestFireEducationApplies true harvestSeason = harvestSeason := rfl

example : harvestFireEducationApplies true true = true := by decide
example : harvestFireEducationApplies false true = false := by decide

/- 原文
第十七条　居民住宅区的物业服务企业或者管理单位应当在管理区域内履行下列消防安全责任：
（一）制定并落实消防安全制度；
（二）开展经常性的消防安全宣传教育，设置消防知识宣传设施，结合火灾特点和形势，定期更新宣传内容；
（三）每月至少进行一次防火检查，每年对建筑消防设施至少进行一次全面检测，确保设施完好有效，并予以记录、存档；
（四）按照消防安全管理规定，在安全出口、疏散通道、消防车通道、消防设施等附近设置消防安全标志，在电动自行车、电动三轮车集中停放场所设置防火警示标志，并定期维护；
（五）组织本单位员工、业主、物业使用人每年至少开展一次以消防设施和器材使用、灭火和安全疏散为重点的消防演练；
（六）法律、法规规定的其他消防安全责任。
没有物业服务企业或者管理单位管理的居民住宅区，由乡镇人民政府、街道办事处和村（居）民委员会依托网格化管理平台确定消防安全楼（院）长，具体负责日常消防安全管理工作。
-/

/- 物业或管理单位检查及检测频次。每月至少一次防火检查，每年至少一次全面检测 -/
def fireInspectionFrequencyMet (minimumMonthlyInspections annualFullTests : Nat) : Bool :=
  decide (1 ≤ minimumMonthlyInspections) && decide (1 ≤ annualFullTests)

theorem minimumFireInspectionFrequency : fireInspectionFrequencyMet 1 1 = true := by decide

example : fireInspectionFrequencyMet 2 1 = true := by decide
example : fireInspectionFrequencyMet 0 2 = false := by decide

/- 原文
第十八条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任：
（一）组织、督促业主、物业使用人履行消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
（二）监督物业服务企业、管理单位落实消防安全防范服务事项；
（三）配合村（居）民委员会依法履行消防安全自治管理职责，支持村（居）民委员会开展消防工作，并接受其指导和监督；
（四）依法审核、列支、筹集专项维修资金用于共用消防设施的维修、更新和改造；
（五）法律、法规规定的其他消防安全责任。
-/

/- 共用消防设施专项维修资金。业主大会或委员会依法办理供维修、更新或改造共用消防设施使用的专项资金 -/
def commonFireFacilityFundsApplies (ownersAssemblyOrCommittee commonFireFacilityWork : Bool) : Bool :=
  ownersAssemblyOrCommittee && commonFireFacilityWork

theorem commonFireFacilityFunds (commonFireFacilityWork : Bool) : commonFireFacilityFundsApplies true commonFireFacilityWork = commonFireFacilityWork := rfl

example : commonFireFacilityFundsApplies true true = true := by decide
example : commonFireFacilityFundsApplies false true = false := by decide

/- 原文
第十九条　居民住宅区的业主、物业使用人应当履行下列消防安全责任：
（一）遵守消防安全管理规定、管理规约和物业服务合同约定的消防安全事项，执行业主大会和业主委员会作出的有关消防安全管理工作的决定；
（二）按照自然资源和规划部门批准或者不动产权属证书载明的用途使用房屋；
（三）配合村（居）民委员会、物业服务企业、管理单位做好消防安全工作，发现火灾隐患及时报告；
（四）按照规定承担消防设施维修、更新和改造的相关费用；
（五）做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患；
（六）法律、法规规定的其他消防安全责任。
-/

/- 住宅批准用途。业主及物业使用人应按规划部门批准或者权属证书载明的用途使用房屋 -/
def housingUseMatches (approvedUse recordedUse : Bool) : Bool :=
  approvedUse || recordedUse

theorem documentedHousingUse (approvedUse : Bool) :
    housingUseMatches approvedUse true = true := by cases approvedUse <;> rfl

example : housingUseMatches true false = true := by decide
example : housingUseMatches false false = false := by decide

/- 原文
第二十五条　高层住宅建筑的物业服务企业或者管理单位应当建立微型消防站，配备必要的消防器材，加强日常训练和管理。
-/

/- 高层住宅微型消防站设置主体。高层住宅建筑的物业服务企业或者管理单位负有建立微型消防站义务 -/
def highRiseFireStationApplies (highRiseResidential propertyServiceOrManager : Bool) : Bool :=
  highRiseResidential && propertyServiceOrManager

theorem highRiseFireStation (propertyServiceOrManager : Bool) : highRiseFireStationApplies true propertyServiceOrManager = propertyServiceOrManager := rfl

example : highRiseFireStationApplies true true = true := by decide
example : highRiseFireStationApplies false true = false := by decide

/- 原文
第三十四条　居民住宅设置合租居住用房或者集体活动场所的，出租人和承租人应当约定建立消防安全管理制度，确定消防安全管理人，落实消防安全管理责任，并将相关登记信息报所在地公安机关备案。
单位承租居民住宅作为集体宿舍供本单位职工居住的，应当按照前款规定办理相关手续，落实消防安全管理责任。
-/

/- 合租或集体活动场所备案。住宅用于合租居住或集体活动场所时，双方将登记信息报所在地公安机关备案 -/
def sharedHousingFireFilingApplies (residentialProperty sharedHousingOrGroupActivity : Bool) : Bool :=
  residentialProperty && sharedHousingOrGroupActivity

theorem sharedHousingFireFiling (sharedHousingOrGroupActivity : Bool) : sharedHousingFireFilingApplies true sharedHousingOrGroupActivity = sharedHousingOrGroupActivity := rfl

example : sharedHousingFireFilingApplies true true = true := by decide
example : sharedHousingFireFilingApplies false true = false := by decide

/- 原文
第三十五条　任何单位和个人不得在居民住宅区内实施下列行为：
（一）生产、储存、运输、销售、使用、销毁易燃易爆危险品的；
（二）在居住建筑物的公共走道、楼梯间、门厅内存放电动自行车、电动三轮车或者为电动自行车、电动三轮车充电的；
（三）占用、堵塞、封闭消防车通道、疏散通道、安全出口，或者其他妨碍消防车通行、安全疏散的；
（四）利用架空层、设备层、避难层、地下车库堆放杂物等影响消防安全的；
（五）擅自改变楼梯间、楼梯（电梯）前室等共用区域使用性质的；
（六）违反燃气安全使用规定，擅自安装、改装、拆除户内燃气设施和燃气计量装置的；
（七）违法设置经营性场所、库房或者住宿与生产、储存、经营合用场所的；
（八）携带电动自行车或者其充电电池进入电梯轿厢；
（九）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
（十）其他影响消防安全的。
-/

/- 住宅区禁止擅改共用区域用途。住宅区内禁止擅自改变楼梯间、楼梯或电梯前室等共用区域的使用性质 -/
def commonAreaUnauthorizedUseApplies (residentialCommonArea unauthorizedChangeOfUse : Bool) : Bool :=
  residentialCommonArea && unauthorizedChangeOfUse

theorem commonAreaUnauthorizedUse (unauthorizedChangeOfUse : Bool) : commonAreaUnauthorizedUseApplies true unauthorizedChangeOfUse = unauthorizedChangeOfUse := rfl

example : commonAreaUnauthorizedUseApplies true true = true := by decide
example : commonAreaUnauthorizedUseApplies false true = false := by decide

/- 原文
第三十九条　违反本条例规定，在居住建筑物的公共走道、楼梯间、门厅内为电动自行车、电动三轮车充电的，由乡镇人民政府、街道办事处或者公安派出所责令改正；拒不改正的，处以二百元罚款。
-/

/- 公共空间充电违法的改正和处罚。责令改正后拒不改正处二百元罚款 -/
def residentialChargingFine (coveredCharging refusedCorrection : Bool) : Option Nat :=
  if coveredCharging && refusedCorrection then some 200 else none

theorem refusalFireFine : residentialChargingFine true true = some 200 := rfl

example : residentialChargingFine true true = some 200 := by decide
example : residentialChargingFine true false = none := by decide

/- 原文
第四十条　新乡高新技术产业开发区管理委员会、新乡经济技术开发区管理委员会、新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府的授权，依照本条例做好辖区内居民住宅区消防安全管理工作。
-/

/- 开发区、示范区管理委员会职责。列举的管理委员会按市人民政府授权开展辖区管理工作 -/
def delegatedResidentialFireManagementApplies (listedCommittee cityAuthorization : Bool) : Bool :=
  listedCommittee && cityAuthorization

theorem delegatedResidentialFireManagement (cityAuthorization : Bool) : delegatedResidentialFireManagementApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedResidentialFireManagementApplies true true = true := by decide
example : delegatedResidentialFireManagementApplies false true = false := by decide

/- 原文
第四十一条　本条例自2020年9月1日起施行。
-/

/- 施行日。以原文2020年9月1日为施行日，日期用年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def residentialFireCommencementApplies (date : Nat) : Bool := decide (20200901 ≤ date)

theorem residentialFireCommencement : residentialFireCommencementApplies 20200901 = true := by decide

example : residentialFireCommencementApplies 20200901 = true := by decide
example : residentialFireCommencementApplies 20200831 = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市居民住宅区消防安全管理条例»
