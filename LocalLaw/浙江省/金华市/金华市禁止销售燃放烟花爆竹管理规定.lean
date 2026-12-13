import Std

/- 《金华市禁止销售燃放烟花爆竹管理规定》
金华市人民代表大会常务委员会 · 索引公布日 2019-10-15，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
-/

namespace LocalLaw.«浙江省».«金华市».«金华市禁止销售燃放烟花爆竹管理规定»

/- 原文
第五条　市、县（市、区）人民政府应当加强对禁止销售、燃放烟花爆竹工作的组织领导，统筹协调禁止销售、燃放烟花爆竹工作中的重大事项。
乡（镇）人民政府、街道办事处负责宣传引导和督促本辖区单位和个人遵守本规定，做好禁止销售、燃放烟花爆竹的有关工作。
村（居）民委员会、业主委员会、物业服务企业等组织配合做好禁止销售、燃放烟花爆竹管理的相关工作。
-/

/- 政府与基层组织的职责分工。市及县级政府负责组织领导和重大事项协调，乡镇政府及街道负责属地宣传引导和督促，列举的基层组织配合管理 -/
inductive GovernanceActor where
  | cityGovernment | countyLevelGovernment | townGovernment | subdistrictOffice
  | villageOrResidentsCommittee | ownersCommittee | propertyServiceEnterprise

structure GovernanceDuties where
  leadAndCoordinate : Bool
  localOutreachAndSupervision : Bool
  assistManagement : Bool
  deriving DecidableEq

def governanceDuties : GovernanceActor → GovernanceDuties
  | .cityGovernment | .countyLevelGovernment => ⟨true, false, false⟩
  | .townGovernment | .subdistrictOffice => ⟨false, true, false⟩
  | .villageOrResidentsCommittee | .ownersCommittee | .propertyServiceEnterprise =>
      ⟨false, false, true⟩

theorem governmentCoordinationAndLocalOutreach :
    (governanceDuties .cityGovernment).leadAndCoordinate = true ∧
    (governanceDuties .countyLevelGovernment).leadAndCoordinate = true ∧
    (governanceDuties .townGovernment).localOutreachAndSupervision = true ∧
    (governanceDuties .subdistrictOffice).localOutreachAndSupervision = true :=
  ⟨rfl, rfl, rfl, rfl⟩

example : (governanceDuties .ownersCommittee).assistManagement = true := rfl
example : (governanceDuties .ownersCommittee).leadAndCoordinate = false := rfl

/- 原文
第七条　国家机关、企业事业单位、社会团体和其他组织，应当开展禁止销售、燃放烟花爆竹管理的宣传、教育活动，做好本单位禁止销售、燃放烟花爆竹工作。
电视、广播、报刊、网络等新闻媒体，应当开展禁止销售、燃放烟花爆竹的公益性宣传。
-/

/- 单位宣传教育和媒体公益宣传。单位组织须宣传教育并做好本单位工作，新闻媒体须开展公益宣传，兼具两类身份时并列记录两类义务 -/
structure PublicityDuties where
  education : Bool
  internalWork : Bool
  publicInterestPublicity : Bool
  deriving DecidableEq

def publicityDuties (isCoveredOrganization isNewsMedium : Bool) : PublicityDuties :=
  ⟨isCoveredOrganization, isCoveredOrganization, isNewsMedium⟩

theorem combinedPublicityDuties :
    publicityDuties true true = ⟨true, true, true⟩ := rfl

example : publicityDuties true false = ⟨true, true, false⟩ := rfl
example : publicityDuties false true = ⟨false, false, true⟩ := rfl

end LocalLaw.«浙江省».«金华市».«金华市禁止销售燃放烟花爆竹管理规定»


/- 《金华市禁止销售燃放烟花爆竹管理规定》
金华市人民代表大会常务委员会 · 索引公布日 2019-10-15，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
-/

namespace LocalLaw.«浙江省».«金华市».«金华市禁止销售燃放烟花爆竹管理规定».Extra4

/- 原文
第四条　禁止燃放区域外，禁止在下列地点燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、文物保护点、历史文化街区、历史建筑、传统村落、传统建筑；
（三）易燃易爆物品生产、储存单位，消防安全重点单位；
（四）军事设施保护区；
（五）山林等重点防火区；
（六）医疗机构、幼儿园、学校、福利机构；
（七）输变电设施安全保护区；
（八）车站、码头、飞机场等场所以及铁路线路安全保护区；
（九）商品交易市场；
（十）法律、法规和县级以上地方人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 禁放区域外法定禁放地点的法律效果。在禁放区域以外，若地点列入本条法定类别，仍禁止燃放。 -/
def prohibitedByArticle4 (outsideZone listedPlace : Bool) : Bool :=
  outsideZone && listedPlace

theorem listedPlaceProhibitedOutsideZone (listedPlace : Bool) :
    prohibitedByArticle4 true listedPlace = listedPlace := rfl

example : prohibitedByArticle4 true true = true := by decide
example : prohibitedByArticle4 true false = false := by decide

/- 原文
第六条　公安机关负责烟花爆竹的公共安全管理，依法查处违法燃放烟花爆竹和非经营者违法存放烟花爆竹等行为。
应急管理部门负责烟花爆竹的安全生产监督管理，依法查处违法销售烟花爆竹的行为。
教育、财政、生态环境、交通运输、农业农村、文广旅游、市场监督管理、综合行政执法等有关部门按照各自的职责，共同做好禁止销售、燃放烟花爆竹管理相关工作。
-/

/- 部门分工。公安机关主管公共安全管理，负责两类违法行为的查处；应急管理部门主管安全生产监督管理和违法销售查处；其他部门按各自职责协同。 -/
inductive EnforcementMatter where
  | unlawfulDischarge
  | unlawfulStorageByNonOperator
  | unlawfulSale
  deriving DecidableEq

inductive LeadAuthority where
  | publicSecurity
  | emergencyManagement
  deriving DecidableEq

def leadAuthority : EnforcementMatter → LeadAuthority
  | .unlawfulDischarge | .unlawfulStorageByNonOperator => .publicSecurity
  | .unlawfulSale => .emergencyManagement

theorem saleHandledByEmergencyManagement (matter : EnforcementMatter) :
    leadAuthority matter = .emergencyManagement ↔ matter = .unlawfulSale := by
  cases matter <;> decide

example : leadAuthority .unlawfulStorageByNonOperator = .publicSecurity := by decide
example : leadAuthority .unlawfulDischarge ≠ .emergencyManagement := by decide

/- 原文
第九条　禁止燃放区域、地点范围内，非烟花爆竹经营者不得存放烟花爆竹。
-/

/- 禁放范围内非经营者的法律义务。禁放区域或地点内，非烟花爆竹经营者受存放禁令约束。 -/
def storageProhibitedUnderArticle9 (zone place fireworksOperator : Bool) : Bool :=
  (zone || place) && !fireworksOperator

theorem eitherRestrictedPlaceTriggersNonOperatorRule (zone place : Bool) :
    storageProhibitedUnderArticle9 zone place false = (zone || place) := by
  cases zone <;> cases place <;> rfl

example : storageProhibitedUnderArticle9 false true false = true := by decide
example : storageProhibitedUnderArticle9 true false true = false := by decide

/- 原文
第十条　禁止燃放区域、地点范围内，承办庆典、殡仪等服务的经营者，应当书面告知服务对象禁止燃放烟花爆竹的规定。
-/

/- 服务经营者的书面告知义务。禁放区域或地点范围内，提供庆典、殡仪等服务的经营者须向服务对象书面告知禁放规定。 -/
def owesWrittenNotice (zone place coveredServiceProvider : Bool) : Bool :=
  (zone || place) && coveredServiceProvider

theorem coveredProviderMustNotifyInEitherRestrictedArea (zone place : Bool) :
    owesWrittenNotice zone place true = (zone || place) := by
  cases zone <;> cases place <;> rfl

example : owesWrittenNotice false true true = true := by decide
example : owesWrittenNotice true false false = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市禁止销售燃放烟花爆竹管理规定».Extra4
