import Std

/- 《营口市养老服务促进条例》
营口市人民代表大会常务委员会 · 索引公布日 2026-02-11，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例»

/- 原文
第三十条　养老机构应当依法办理登记和备案手续，并与收住老年人或者其代理人依法签订养老服务协议，明确各方的权利和义务，按照约定内容为老年人提供相应服务，保障老年人的合法权益，养老服务协议应当包括服务内容、服务方式、服务标准、服务期限、收费标准、违约责任等。
-/

/- 养老机构收住老年人时的手续及签约环节。登记、备案和与本人或代理人依法签约均须落实，手续与签约的合法性由外部认定 -/
def admissionFormalities (registered filed signedWithResident signedWithAgent : Prop) : Prop :=
  registered ∧ filed ∧ (signedWithResident ∨ signedWithAgent)

theorem noAdmissionFormalitiesWithoutFiling {r f p a : Prop} (missing : ¬ f) :
    ¬ admissionFormalities r f p a :=
  fun complete => missing complete.2.1

example : admissionFormalities True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ admissionFormalities True False True False := noAdmissionFormalitiesWithoutFiling id

/- 原文
第七十二条　单位和个人违反规定骗取医保基金及政府养老补助、补贴资金的，依照国务院《医疗保障基金使用监督管理条例》《财政违法行为处罚处分条例》等规定处理。
-/

/- 单位或个人违规骗取政府养老补贴的处理触发。违规性、骗取事实和资金类别由外部认定，具体适用规则与处理结果依转引规范确定 -/
def subsidyReferral (organization individual unlawful fraudulent pensionSubsidy : Prop) : Prop :=
  (organization ∨ individual) ∧ unlawful ∧ fraudulent ∧ pensionSubsidy

theorem noSubsidyReferralWithoutFraud {o i u f s : Prop} (missing : ¬ f) :
    ¬ subsidyReferral o i u f s :=
  fun referral => missing referral.2.2.1

example : subsidyReferral False True True True True :=
  ⟨Or.inr trivial, trivial, trivial, trivial⟩
example : ¬ subsidyReferral True False True False True := noSubsidyReferralWithoutFraud id

end LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例»


/- 《营口市养老服务促进条例》
营口市人民代表大会常务委员会 · 索引公布日 2026-02-11，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例».Extra6

/- 原文
第六条　工会、共青团、妇联、残联、红十字会等群团组织，以及养老服务行业协会、老年人社团、慈善组织、志愿服务组织等社会组织，依据各自职责或者章程，发挥资源与专业优势，积极参与养老服务工作。
-/

/- 养老服务参与主体。群团组织及有关社会组织依各自职责或章程，发挥资源与专业优势，积极参与养老服务。 -/
def participationConforms
    (groupOrganization socialOrganization : Bool)
    (underDuties underCharter usesResources usesExpertise activeParticipation : Bool) : Bool :=
  (groupOrganization || socialOrganization) && (underDuties || underCharter) &&
    usesResources && usesExpertise && activeParticipation

theorem socialOrganizationParticipation :
    participationConforms false true false true true true true = true := by decide

example : participationConforms true false true false true true true = true := by decide
example : participationConforms true false false false true true true = false := by decide
example : participationConforms false true false true true false true = false := by decide

/- 原文
第三十八条　养老机构内设医疗机构的执业医师、护士等专业技术人员，在执业资格、注册考核、职称评定、继续教育等方面，享受与医疗机构同类专业技术人员同等政策待遇。
-/

/- 养老机构内设医疗机构专业技术人员的政策待遇。以医疗机构同类专业技术人员为待遇比较对象，覆盖执业资格、注册考核、职称评定、继续教育。 -/
inductive TreatmentMatter where
  | practiceQualification | registrationAssessment | professionalTitle | continuingEducation

def equalTreatmentRequired (inInternalMedicalInstitution isProfessional comparablePersonnel : Bool)
    (matter : TreatmentMatter) : Bool :=
  match matter with
  | .practiceQualification | .registrationAssessment | .professionalTitle | .continuingEducation =>
      inInternalMedicalInstitution && isProfessional && comparablePersonnel

theorem samePolicyForContinuingEducation (matter : TreatmentMatter) :
    equalTreatmentRequired true true true matter = true := by
  cases matter <;> decide

example : equalTreatmentRequired true true true .professionalTitle = true := by decide
example : equalTreatmentRequired true false true .registrationAssessment = false := by decide
example : equalTreatmentRequired true true false .practiceQualification = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例».Extra6
