import Std

/- 《南昌市禁止燃放烟花爆竹规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281955d75a2c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市禁止燃放烟花爆竹规定»

/- 原文
第二条　禁止在下列区域燃放烟花爆竹：
（一）东至昌东大道，南至祥云大道、生米大桥、昌南大道，西至枫生高速，北至一环线、英雄大桥、富大有路合围的区域（扬子洲镇除外）；
（二）新建区长堎镇。
确需对前款禁止燃放烟花爆竹的区域进行调整的，由市人民政府决定并向社会公布。
第一款规定的区域之外，各县（区）人民政府可以根据本辖区的实际情况确定禁止燃放烟花爆竹的区域并公布；经济技术开发区管理委员会、高新技术开发区管理委员会、红谷滩新区管理委员会可以根据本辖区的实际情况拟定禁止燃放烟花爆竹的区域，报市人民政府同意并公布。
-/

/- 禁放区域及公布程序。区分初始禁放区域、调整决定和外围划区权限，开发区管委会拟定须经市政府同意并公布 -/
inductive AreaAuthority where
  | city | countyOrDistrict | economicZone | highTechZone | honggutan
  deriving DecidableEq

def statutoryArea (insideRing yangzizhou changleng : Bool) : Bool :=
  (insideRing && !yangzizhou) || changleng

def validAreaAdjustment (authority : AreaAuthority) (necessary announced : Bool) : Bool :=
  decide (authority = .city) && necessary && announced

def validOutsideDesignation (authority : AreaAuthority)
    (outsideStatutory basedOnLocalConditions cityAgreed announced : Bool) : Bool :=
  outsideStatutory && basedOnLocalConditions && announced &&
    match authority with
    | .city => false
    | .countyOrDistrict => true
    | .economicZone | .highTechZone | .honggutan => cityAgreed

theorem committeeNeedsCityConsent :
    validOutsideDesignation .economicZone true true false true = false := by decide
example : statutoryArea false false true = true := by decide
example : statutoryArea true true false = false := by decide
example : validAreaAdjustment .city true true = true := by decide
example : validAreaAdjustment .countyOrDistrict true true = false := by decide
example : validOutsideDesignation .honggutan true true true true = true := by decide

/- 原文
第三条　在本规定第二条规定的区域之外，禁止在下列地点燃放烟花爆竹：
（一）文物保护、保存单位和自然保护区、公园；
（二）车站、码头、机场等交通枢纽以及铁路、轨道线路安全保护区内；
（三）加油站、液化石油站、煤气站及粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用场所；
（四）输变电设施安全保护区内和架空通讯线路附近；
（五）国家机关、医疗机构、幼儿园、学校、敬老院；
（六）工厂、矿山内严禁烟火的场所，山林等重点防火区；
（七）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的地点及周边具体范围，由产权单位或者管理部门设置明显的禁止燃放烟花爆竹警示标志，并负责管护。
-/

/- 禁放地点及警示管护。以七类地点及第二区域外为地点禁放条件，产权单位或者管理部门承担标志设置和管护义务 -/
inductive Location where
  | culturalOrNature | transport | flammableMaterials | powerOrTelecom
  | publicInstitution | firePrevention | governmentDesignated | ordinary
  deriving DecidableEq

inductive SiteParty where
  | ownerUnit | managementDepartment | other
  deriving DecidableEq

def siteProhibited (outsideArticleTwo : Bool) (location : Location) : Bool :=
  outsideArticleTwo && decide (location ≠ .ordinary)

def signageAndCareRequired (insideMarkedScope : Bool) (party : SiteParty) : Bool :=
  insideMarkedScope && decide (party = .ownerUnit ∨ party = .managementDepartment)

theorem transportSiteProhibitedOutsideArea : siteProhibited true .transport = true := by decide
example : siteProhibited true .ordinary = false := by decide
example : siteProhibited false .transport = false := by decide
example : signageAndCareRequired true .managementDepartment = true := by decide
example : signageAndCareRequired true .other = false := by decide

/- 原文
第六条　市、县（区）公安机关是禁止燃放烟花爆竹工作的主管部门，负责本规定在本辖区的实施。
安全生产监督、环境保护、城市管理、市场和质量监督、交通运输、教育等部门，按照各自职责，做好禁止燃放、销售烟花爆竹相关工作。
乡（镇）人民政府、街道办事处、居（村）民委员会以及其他机关、团体、企业事业单位应当配合有关部门做好禁止燃放、销售烟花爆竹相关工作。
-/

/- 主管、分工与配合。按市县区公安机关、相关职能部门及其他机关组织区分本辖区实施、按职责办理及配合 -/
inductive Actor where
  | cityPublicSecurity | countyDistrictPublicSecurity | functionalDepartment
  | township | subdistrict | residentsOrVillagersCommittee | otherOrganization | individual
  deriving DecidableEq

inductive Role where
  | localImplementation | ownFunctions | cooperation | none
  deriving DecidableEq

def articleSixRole (actor : Actor) : Role :=
  match actor with
  | .cityPublicSecurity | .countyDistrictPublicSecurity => .localImplementation
  | .functionalDepartment => .ownFunctions
  | .township | .subdistrict | .residentsOrVillagersCommittee | .otherOrganization => .cooperation
  | .individual => .none

theorem publicSecurityImplementsLocally :
    articleSixRole .cityPublicSecurity = .localImplementation ∧
    articleSixRole .countyDistrictPublicSecurity = .localImplementation := by decide
example : articleSixRole .functionalDepartment = .ownFunctions := by decide
example : articleSixRole .township ≠ .localImplementation := by decide

/- 原文
第七条　本市各级人民政府及其有关部门和街道办事处、居(村)民委员会应当开展禁止燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的宣传工作。
学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
-/

/- 宣传教育分工。区分政府等主体开展宣传教育、新闻媒体进行宣传以及学校和监护人教育未成年人的义务 -/
inductive PublicityActor where
  | localGovernmentOrDepartment | subdistrict | residentsOrVillagersCommittee
  | newsMedia | school | guardian | other
  deriving DecidableEq

inductive EducationDuty where
  | campaigns | mediaPublicity | educationOfMinors | none
  deriving DecidableEq

def publicityDuty (actor : PublicityActor) : EducationDuty :=
  match actor with
  | .localGovernmentOrDepartment | .subdistrict | .residentsOrVillagersCommittee => .campaigns
  | .newsMedia => .mediaPublicity
  | .school | .guardian => .educationOfMinors
  | .other => .none

theorem mediaAndEducatorDuties :
    publicityDuty .newsMedia = .mediaPublicity ∧
    publicityDuty .school = .educationOfMinors ∧
    publicityDuty .guardian = .educationOfMinors := by decide
example : publicityDuty .subdistrict = .campaigns := by decide
example : publicityDuty .other ≠ .campaigns := by decide

/- 原文
第十三条　违反本规定，在禁止燃放烟花爆竹的区域非法销售烟花爆竹的，依据国务院《烟花爆竹安全管理条例》予以处罚。
-/

/- 非法销售处罚转致。禁止燃放区域内违反规定非法销售的，转致国务院条例处罚 -/
inductive PenaltyReferral where
  | stateCouncilRegulations | none
  deriving DecidableEq

def penaltyReferral (inProhibitedArea unlawfulSale : Bool) : PenaltyReferral :=
  if inProhibitedArea && unlawfulSale then .stateCouncilRegulations else .none

theorem referralRequiresProhibitedArea (sale : Bool) :
    penaltyReferral false sale = .none := by rfl
example : penaltyReferral true true = .stateCouncilRegulations := by decide
example : penaltyReferral true false = .none := by decide

end LocalLaw.«江西省».«南昌市».«南昌市禁止燃放烟花爆竹规定»
