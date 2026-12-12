import Std

/- 《江苏省公共法律服务条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公共法律服务条例»

/- 原文
第九条　地方各级人民政府、有关部门和单位，人民法院、人民检察院，应当开展公共法律服务宣传，提高公民、法人和其他组织对公共法律服务的知晓率。
新闻媒体应当开展公共法律服务公益宣传，加强舆论引导和监督。
-/

/- 公共法律服务宣传。区分一般宣传和新闻媒体公益宣传 -/
inductive PublicityActor where
  | localGovernment | relevantBody | court | procuratorate | newsMedia

def publicityCompliant (actor : PublicityActor)
    (raisesAwareness servesPublicInterest guidesOpinion providesOversight : Bool) : Bool :=
  match actor with
  | .newsMedia => servesPublicInterest && guidesOpinion && providesOversight
  | _ => raisesAwareness

theorem media_publicity_requires_guidance_and_oversight
    (raisesAwareness servesPublicInterest : Bool) :
    publicityCompliant .newsMedia raisesAwareness servesPublicInterest true false = false ∧
    publicityCompliant .newsMedia raisesAwareness servesPublicInterest false true = false := by
  simp [publicityCompliant]

example : publicityCompliant .court true false false false = true := rfl
example : publicityCompliant .newsMedia true false true true = false := rfl

/- 原文
第二十三条　县（市、区）人民政府应当为村（居）配备法律顾问。村（居）法律顾问根据需求提供法治宣传教育、法律咨询、矛盾纠纷化解等服务，提供法律援助指引和多元化专业化公共法律服务指引。
-/

/- 基层法律顾问服务。县级相应政府为村居配备法律顾问，顾问根据需求提供服务及指引 -/
structure CounselDemand where
  legalEducation : Bool
  legalConsultation : Bool
  disputeResolution : Bool
  legalAidReferral : Bool
  specializedPublicServiceReferral : Bool

def villageCounselCompliant (appointed : Bool) (needed provided : CounselDemand) : Bool :=
  appointed &&
  (!needed.legalEducation || provided.legalEducation) &&
  (!needed.legalConsultation || provided.legalConsultation) &&
  (!needed.disputeResolution || provided.disputeResolution) &&
  (!needed.legalAidReferral || provided.legalAidReferral) &&
  (!needed.specializedPublicServiceReferral || provided.specializedPublicServiceReferral)

theorem appointment_alone_does_not_satisfy_unmet_referral (needed provided : CounselDemand)
    (hNeeded : needed.legalAidReferral = true) (hMissing : provided.legalAidReferral = false) :
    villageCounselCompliant true needed provided = false := by
  simp [villageCounselCompliant, hNeeded, hMissing]

example : villageCounselCompliant true ⟨false, true, false, false, false⟩
    ⟨false, true, false, false, false⟩ = true := rfl
example : villageCounselCompliant false ⟨false, false, false, false, false⟩
    ⟨false, false, false, false, false⟩ = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省公共法律服务条例»
