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
