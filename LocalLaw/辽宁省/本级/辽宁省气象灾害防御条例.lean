import Std

/- 《辽宁省气象灾害防御条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-07-25，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省气象灾害防御条例»

/- 原文
第二十条　省、市、县人民政府及其有关部门应当在学校、医院、社区、机场、港口、车站、旅游景点等人员密集区和公共场所设置气象灾害预警信息传播设施，及时向公众传播气象灾害预警信息和防御指南。
-/

/- 向公众及时传播预警信息及防御指南。省、市、县人民政府及其有关部门在所列人员密集区和公共场所负有及时传播两类信息的职责。 -/
structure PublicWeatherNotice where
  warningCommunicatedOnTime : Prop
  guidanceCommunicatedOnTime : Prop

def timelyPublicWeatherNotice (notice : PublicWeatherNotice) : Prop :=
  notice.warningCommunicatedOnTime ∧ notice.guidanceCommunicatedOnTime

theorem publicWeatherNoticeRequiresBoth (notice : PublicWeatherNotice)
    (dutyMet : timelyPublicWeatherNotice notice) :
    notice.warningCommunicatedOnTime ∧ notice.guidanceCommunicatedOnTime := dutyMet

example : timelyPublicWeatherNotice ⟨True, True⟩ := ⟨trivial, trivial⟩
example : ¬ timelyPublicWeatherNotice ⟨True, False⟩ := fun duty => duty.2

/- 原文
第三十一条　鼓励和支持保险机构开发各类气象灾害保险产品，鼓励并引导单位和个人参加气象灾害保险。\
气象主管机构所属气象台站应当无偿为单位和个人提供保险理赔所需的气象灾害证明材料。
-/

/- 第二款。气象主管机构所属气象台站应向单位和个人无偿提供保险理赔所需的气象灾害证明材料。 -/
inductive EvidenceApplicant where
  | organization
  | individual
  | other
  deriving DecidableEq

def freeWeatherEvidenceRequired (applicant : EvidenceApplicant)
    (neededForInsuranceClaim : Prop) : Prop :=
  (applicant = .organization ∨ applicant = .individual) ∧ neededForInsuranceClaim

theorem insuranceClaimEvidenceEligibility (applicant : EvidenceApplicant)
    (neededForInsuranceClaim : Prop)
    (eligible : freeWeatherEvidenceRequired applicant neededForInsuranceClaim) :
    neededForInsuranceClaim := eligible.2

example : freeWeatherEvidenceRequired .organization True := ⟨Or.inl rfl, trivial⟩
example : freeWeatherEvidenceRequired .individual True := ⟨Or.inr rfl, trivial⟩
example : ¬ freeWeatherEvidenceRequired .individual False := fun duty => duty.2

end LocalLaw.«辽宁省».«本级».«辽宁省气象灾害防御条例»
