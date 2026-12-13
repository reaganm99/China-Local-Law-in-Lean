import Std

/- 《珠海市房地产登记条例》
珠海市人民代表大会常务委员会 · 索引公布日 2010-12-01，施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例»

/- 原文
第四条　登记机构依法审查房地产登记申请，确认房地产权利，代表政府颁发房地产权属证书。房地产权属证书是权利人依法享有和行使房地产权利的凭证。
依法登记的房地产权利受法律保护。
-/

/- 审查与发证。登记机构审查申请、确认权利，并代表政府颁发权属证书。 -/
def registrationFunctions (reviewed confirmed certificateIssued : Bool) : Bool :=
  reviewed && confirmed && certificateIssued

theorem missingCertificateLeavesDutyIncomplete :
    registrationFunctions true true false = false := rfl

example : registrationFunctions true true true = true := rfl
example : registrationFunctions false true true = false := rfl

/- 原文
第五条　土地上已有房屋的，该房屋与土地同时登记。
-/

/- 房地同时登记。土地上已有房屋的，房屋与土地须同时登记。 -/
def coordinatedRegistration (hasHouse : Bool) (houseBatch landBatch : Nat) : Bool :=
  !hasHouse || decide (houseBatch = landBatch)

theorem differentBatchesFail {houseBatch landBatch : Nat} (h : houseBatch ≠ landBatch) :
    coordinatedRegistration true houseBatch landBatch = false := by
  simp [coordinatedRegistration, h]

example : coordinatedRegistration true 5 5 = true := rfl
example : coordinatedRegistration true 5 6 = false := by decide

/- 原文
第九条　因下列情形之一进行房地产登记的，当事人应当共同申请：
（一）买卖；
（二）分割；
（三）合并；
（四）交换；
（五）赠与；
（六）抵押；
（七）法律、法规规定的其他情形。
-/

/- 共同申请事由。买卖、分割、合并、交换、赠与、抵押或法定其他情形触发共同申请要求。 -/
inductive RegistrationBasis
  | sale | split | merger | exchange | gift | mortgage | otherRequiredByLaw | other

def requiresJointApplication : RegistrationBasis → Bool
  | .other => false
  | _ => true

theorem mortgageRequiresJointApplication : requiresJointApplication .mortgage = true := rfl

example : requiresJointApplication .sale = true := rfl
example : requiresJointApplication .other = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例»


/- 《珠海市房地产登记条例》
珠海市人民代表大会常务委员会 · 索引公布日 2010-12-01，施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例».Extra3

/- 原文
第三条　珠海市人民政府（以下简称市政府）房地产登记部门是本市房地产登记机构（以下简称登记机构），负责全市的房地产权登记发证工作。
-/

/- 全条。市政府房地产登记部门负责全市房地产权登记和发证 -/
inductive RegistrationOffice where
  | municipalRealEstateDepartment | other
  deriving DecidableEq

inductive RegistrationDuty where
  | registerPropertyRights | issuePropertyCertificates

def assignedRegistrationDuty : RegistrationOffice → RegistrationDuty → Bool
  | .municipalRealEstateDepartment, _ => true
  | .other, _ => false

theorem registrationDepartmentHasBothDuties :
    assignedRegistrationDuty .municipalRealEstateDepartment .registerPropertyRights = true ∧
    assignedRegistrationDuty .municipalRealEstateDepartment .issuePropertyCertificates = true :=
  ⟨rfl, rfl⟩

example : assignedRegistrationDuty .municipalRealEstateDepartment .issuePropertyCertificates = true :=
  rfl
example : assignedRegistrationDuty .other .registerPropertyRights = false := rfl

/- 原文
第七条　房地产登记按下列程序办理
（一）提出申请；
（二）受理申请；
（三）权属调查；
（四）依本条例规定公告；
（五）确认房地产权利；
（六）将核准登记事项记载于房地产登记卡；
（七）计收规费并颁发房地产权属证书；
（八）立卷归档。
-/

/- 第（一）至（八）项。登记依条文顺序办理，第四项的公告按条例适用 -/
inductive RegistrationStep where
  | apply | acceptApplication | investigateTitle | announce | confirmRights
  | recordApprovedEntry | collectFeesAndIssueCertificate | archive
  deriving DecidableEq

def registrationSequence (noticeRequired : Bool) : List RegistrationStep :=
  [.apply, .acceptApplication, .investigateTitle] ++
  (if noticeRequired then [.announce] else []) ++
  [.confirmRights, .recordApprovedEntry, .collectFeesAndIssueCertificate, .archive]

theorem noticeBetweenInvestigationAndConfirmation :
    (registrationSequence true)[2]? = some .investigateTitle ∧
    (registrationSequence true)[3]? = some .announce ∧
    (registrationSequence true)[4]? = some .confirmRights := by decide

example : (registrationSequence false)[3]? = some .confirmRights := by decide
example : RegistrationStep.announce ∉ registrationSequence false := by decide

/- 原文
第四十五条　本条例施行前依法颁发的土地使用权证书、房屋所有权证书和房地产权属证书继续有效，并可以更换。
-/

/- 全条。施行前依法颁发的三类证书继续有效并可更换 -/
inductive CertificateCategory where
  | landUseRight | houseOwnership | realEstateTitle | other
  deriving DecidableEq

def article45Protects (category : CertificateCategory)
    (issuedBeforeCommencement lawfullyIssued : Bool) : Bool :=
  (category == .landUseRight || category == .houseOwnership ||
    category == .realEstateTitle) && issuedBeforeCommencement && lawfullyIssued

def article45ContinuesValidityAndPermitsReplacement
    (category : CertificateCategory) (issuedBeforeCommencement lawfullyIssued : Bool) :
    Prop :=
  article45Protects category issuedBeforeCommencement lawfullyIssued = true

theorem lawfulEarlierHouseCertificateStaysValidAndReplaceable :
    article45ContinuesValidityAndPermitsReplacement .houseOwnership true true := rfl

example : article45ContinuesValidityAndPermitsReplacement .landUseRight true true := rfl
example : ¬ article45ContinuesValidityAndPermitsReplacement .realEstateTitle false true := by
  unfold article45ContinuesValidityAndPermitsReplacement
  decide

end LocalLaw.«广东省».«珠海市».«珠海市房地产登记条例».Extra3
