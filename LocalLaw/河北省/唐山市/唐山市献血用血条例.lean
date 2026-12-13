import Std

/- 《唐山市献血用血条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市献血用血条例»

/- 原文
第十九条　本市实行公民储血制度。公民在本市献血后，享受以下待遇：
（一）献血不足一千毫升的，本人临床用血时按献血量的三倍免费，其配偶、直系亲属临床用血时按献血量等量免费；
（二）献血达到一千毫升的，本人临床用血终生免费，其配偶和直系亲属临床用血时按献血量等量免费。
-/

/- 本市献血后的费用待遇。本人未达到一千毫升时免费额度为捐献量三倍，达到一千毫升时终身免费；配偶和直系亲属均按捐献量等量免费 -/
inductive BenefitClaimant where
  | donor | spouse | directRelative | other

inductive FeeBenefit where
  | none | volume (amount : Nat) | lifetime
  deriving DecidableEq

def donationFeeBenefit (donatedInCity : Bool) (donated : Nat) :
    BenefitClaimant → FeeBenefit
  | claimant =>
    if donatedInCity then
      match claimant with
      | .donor => if 1000 ≤ donated then .lifetime else .volume (3 * donated)
      | .spouse | .directRelative => .volume donated
      | .other => .none
    else .none

theorem familyBenefitEqualsDonation (donated : Nat) :
    donationFeeBenefit true donated .spouse = .volume donated ∧
    donationFeeBenefit true donated .directRelative = .volume donated := by
  constructor <;> rfl

example : donationFeeBenefit true 1000 .donor = .lifetime := by decide
example : donationFeeBenefit true 999 .donor ≠ .lifetime := by decide
example : donationFeeBenefit true 999 .donor = .volume 2997 := by decide

/- 原文
第二十二条　采供血机构与医疗机构建立结算关系的，献血者临床用血可以凭本人身份证、无偿献血证直接享受免费待遇；采供血机构与医疗机构没有建立结算关系的，献血者用血后，凭本人身份证、无偿献血证和医疗机构出具的相关证明，到采供血机构报销临床用血费用。
献血者的配偶、直系亲属临床用血的，按前款规定办理，并出具关于双方婚姻关系或者直系亲属关系的有效证件，或者由当地派出所出具关于双方婚姻关系或者直系亲属关系的证明。
-/

/- 免费待遇结算及费用报销凭证。有结算关系时可凭身份证和无偿献血证直接享受待遇；无结算关系时另凭医疗机构相关证明事后报销；配偶及直系亲属须另具有效关系证件或当地派出所关系证明 -/
def benefitDocumentsAccepted (hasSettlement identityCard donationCertificate
    institutionProof familyClaim validRelationshipDocument localPoliceProof : Bool) : Bool :=
  identityCard && donationCertificate && (hasSettlement || institutionProof) &&
    (!familyClaim || validRelationshipDocument || localPoliceProof)

theorem reimbursementRequiresInstitutionalProof
    (identityCard donationCertificate familyClaim relationship police : Bool)
    (accepted : benefitDocumentsAccepted false identityCard donationCertificate false
      familyClaim relationship police = true) : False := by
  simp [benefitDocumentsAccepted] at accepted

example : benefitDocumentsAccepted true true true false true false true = true := by decide
example : benefitDocumentsAccepted false true true false true true false = false := by decide
example : benefitDocumentsAccepted false true true true true false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市献血用血条例»
