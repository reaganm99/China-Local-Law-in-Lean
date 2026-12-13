import Std

/- 《天津市人体器官捐献条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-12-24，施行日 2013-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
-/

namespace LocalLaw.«天津市».«天津市人体器官捐献条例»

/- 原文
第十二条　市红十字会及其委托的区县红十字会是人体器官捐献的登记机构。
人体器官捐献登记机构应当将其联系地址、联系方式等信息向社会公布。
-/

/- 第一款登记机构认定。市红十字会和经其委托的区县红十字会均属于登记机构。 -/
inductive RedCrossOffice where
  | municipal
  | districtOrCounty
  | other
  deriving DecidableEq

def isRegistrationOffice (office : RedCrossOffice) (delegated : Bool) : Bool :=
  match office with
  | .municipal => true
  | .districtOrCounty => delegated
  | .other => false

theorem registrationOfficeWithoutDelegation (office : RedCrossOffice) :
    isRegistrationOffice office false = true ↔ office = .municipal := by
  cases office <;> decide

example : isRegistrationOffice .districtOrCounty true = true := rfl
example : isRegistrationOffice .districtOrCounty false = false := rfl
example : isRegistrationOffice .other true = false := rfl

end LocalLaw.«天津市».«天津市人体器官捐献条例»


/- 《天津市人体器官捐献条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-12-24，施行日 2013-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
-/

namespace LocalLaw.«天津市».«本级».«天津市人体器官捐献条例».Extra8

/- 原文
第八条　市人体器官捐献委员会负责人体器官捐献的组织协调和推动工作。
市卫生行政管理部门负责人体器官捐献的监督管理工作。
市红十字会负责人体器官捐献的宣传动员、捐献登记、捐献见证、捐献颁证、人道救助、缅怀纪念等工作。
-/

/- 捐献行政职责分配。委员会组织协调、卫生主管监督、红十字会办理登记等行政服务 -/
def organDonationAdministrativeAllocation (donationCommittee organizationCoordination healthAuthority supervision municipalRedCross registrationOrService : Bool) : Bool :=
  (donationCommittee && organizationCoordination) || (healthAuthority && supervision) || (municipalRedCross && registrationOrService)

theorem organDonationAdministrativeAllocationBoundary :
    organDonationAdministrativeAllocation true true true true true true = true ∧ organDonationAdministrativeAllocation true false true false true false = false := by decide

example : organDonationAdministrativeAllocation true true true true true true = true := by decide
example : organDonationAdministrativeAllocation true false true false true false = false := by decide

/- 原文
第十条　人体器官捐献协调员负责人体器官捐献的知识普及、宣传咨询、信息报送，与具有捐献意愿的人员及其亲属沟通交流，参与人体器官捐献者的缅怀纪念活动。
-/

/- 人体器官捐献协调员职责。承担宣传咨询信息报送、同意愿人及其家属沟通、参与纪念 -/
def organDonationCoordinatorAdministration (donationCoordinator educationConsultation informationReporting donorFamilyCommunication commemorativeActivity : Bool) : Bool :=
  donationCoordinator && (educationConsultation || informationReporting || donorFamilyCommunication || commemorativeActivity)

theorem organDonationCoordinatorAdministrationBoundary :
    organDonationCoordinatorAdministration true true true true true = true ∧ organDonationCoordinatorAdministration false true true true true = false := by decide

example : organDonationCoordinatorAdministration true true true true true = true := by decide
example : organDonationCoordinatorAdministration false true true true true = false := by decide

/- 原文
第十八条　捐献意愿表达人和捐献者的捐献意愿、捐献行为、人格尊严受法律保护和社会尊重。
-/

/- 捐献意愿和人格受保护。捐献者和意愿表示人的意愿行为人格尊严均受保护 -/
def organDonorRightsProtection (donor expressesDonationIntent donationIntent donationConduct dignity : Bool) : Bool :=
  (donor || expressesDonationIntent) && (donationIntent || donationConduct || dignity)

theorem organDonorRightsProtectionBoundary :
    organDonorRightsProtection true true true true true = true ∧ organDonorRightsProtection false false true true true = false := by decide

example : organDonorRightsProtection true true true true true = true := by decide
example : organDonorRightsProtection false false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市人体器官捐献条例».Extra8
