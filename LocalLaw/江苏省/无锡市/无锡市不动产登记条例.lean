import Std

/- 《无锡市不动产登记条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市不动产登记条例»

/- 原文
第二十二条　单建地下空间建设项目，可以单独办理建设用地使用权和房屋等建筑物、构筑物所有权首次登记。
和地面建筑一并建设的结建地下空间建设项目，可以与其地上部分一并办理建设用地使用权和房屋等建筑物、构筑物所有权首次登记。
-/

/- 地下空间首次登记方式。单建地下空间建设项目可以单独办理首次登记，与地面建筑一并建设的结建地下空间建设项目可以随地上部分一并办理首次登记。 -/
def undergroundInitialRegistration (standalone registerSeparately : Bool) : Prop :=
  (standalone = true ∧ registerSeparately = true) ∨
    (standalone = false ∧ registerSeparately = false)

theorem undergroundProjectRegistrationRoute (standalone registerSeparately : Bool) :
    undergroundInitialRegistration standalone registerSeparately ↔
      standalone = registerSeparately := by
  cases standalone <;> cases registerSeparately <;> simp [undergroundInitialRegistration]

example : undergroundInitialRegistration false false := by
  unfold undergroundInitialRegistration
  decide

example : ¬ undergroundInitialRegistration true false := by
  unfold undergroundInitialRegistration
  decide

/- 原文
第二十八条　集体土地所有权登记，按照下列规定提出申请：
（一）土地属于村（社区）农民集体所有的，由村（社区）集体经济组织或者村（居）民委员会提出申请；
（二）土地分别属于村内两个以上农民集体所有的，由村内各该集体经济组织或者村民小组提出申请；
（三）土地属于镇（街道）农民集体所有的，由镇（街道）集体经济组织提出申请。
-/

/- 集体土地所有权登记申请主体。村或社区农民集体的申请主体为集体经济组织或村（居）民委员会，村内多个农民集体分别所有的由各该经济组织或村民小组申请，镇或街道农民集体的由该级集体经济组织申请。 -/
inductive CollectiveLandOwnershipLevel where
  | villageOrCommunity | separateWithinVillage | townOrSubdistrict

inductive CollectiveLandApplicant where
  | villageEconomy | residentsCommittee | respectiveEconomy | villagersGroup | townEconomy
  deriving DecidableEq

def collectiveLandRegistrationApplicant :
    CollectiveLandOwnershipLevel → CollectiveLandApplicant → Prop
  | .villageOrCommunity, applicant =>
    applicant = .villageEconomy ∨ applicant = .residentsCommittee
  | .separateWithinVillage, applicant =>
    applicant = .respectiveEconomy ∨ applicant = .villagersGroup
  | .townOrSubdistrict, applicant =>
    applicant = .townEconomy

theorem townCollectiveApplicant (level : CollectiveLandOwnershipLevel)
    (applicant : CollectiveLandApplicant)
    (eligible : collectiveLandRegistrationApplicant level applicant) :
    level = .townOrSubdistrict ↔ applicant = .townEconomy := by
  cases level <;> cases applicant <;> simp_all [collectiveLandRegistrationApplicant]

example : collectiveLandRegistrationApplicant .separateWithinVillage .villagersGroup := by
  unfold collectiveLandRegistrationApplicant
  decide

example : ¬ collectiveLandRegistrationApplicant .villageOrCommunity .villagersGroup := by
  unfold collectiveLandRegistrationApplicant
  decide

end LocalLaw.«江苏省».«无锡市».«无锡市不动产登记条例»


/- 《无锡市不动产登记条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市不动产登记条例».Extra70

/- 原文
第七十条　本条例实施前制作的不动产登记簿、核发的各类不动产权属证书、登记证明继续有效。
-/

/- 原登记及证书效力。实施前制作登记簿和核发权属证书、登记证明继续有效。 -/
inductive RegistrationRecord where
  | register | ownershipCertificate | registrationProof | other
  deriving DecidableEq
def legacyRegistrationValidity (record : RegistrationRecord) (creationDate commencementDate : Nat) : Bool :=
  (record != .other) && decide (creationDate < commencementDate)
theorem legacyRealEstateRecordsIff (creationDate commencementDate : Nat) :
    legacyRegistrationValidity .registrationProof creationDate commencementDate = true ↔
    creationDate < commencementDate := by simp [legacyRegistrationValidity]
example : legacyRegistrationValidity .register 9 10 = true := by decide
example : legacyRegistrationValidity .ownershipCertificate 10 10 = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市不动产登记条例».Extra70
