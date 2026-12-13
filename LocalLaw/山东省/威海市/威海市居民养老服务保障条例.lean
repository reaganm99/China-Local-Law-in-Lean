import Std

/- 《威海市居民养老服务保障条例》
威海市人民代表大会常务委员会 · 索引公布日 2020-01-17，施行日 2020-01-17
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
-/

namespace LocalLaw.«山东省».«威海市».«威海市居民养老服务保障条例»

/- 原文
第三条　居民养老服务保障坚持政府主导、社会参与、市场运作、统筹发展、保障基本、普遍惠及的原则，建立和完善居家为基础、社区为依托、机构为补充、医养相结合的养老服务保障体系，满足老年人基本养老服务需求。
-/

/- 养老服务体系的组织结构。居家为基础、社区为依托、机构为补充，并结合医养服务。 -/
def careStructure (home community institution integrated : Bool) : Prop :=
  home = true ∧ community = true ∧ institution = true ∧ integrated = true

theorem homeBasedStructureRequiresHome {h c i m : Bool}
    (requirements : careStructure h c i m) : h = true :=
  requirements.1

example : careStructure true true true true := by unfold careStructure; decide
example : ¬ careStructure true true false true := by unfold careStructure; decide

/- 原文
第五十一条　养老机构和社区养老服务设施内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评审等方面，执行与医疗卫生机构同类专业技术人员相同的政策。
-/

/- 内设医疗机构的专业技术人员政策。在适用本条的人员与同类医疗卫生机构人员之间，资格、注册考核和职务评审政策均保持一致。 -/
def staffPolicyParity (qualification registration appraisal : Bool) : Prop :=
  qualification = true ∧ registration = true ∧ appraisal = true

theorem registrationMismatchPreventsParity {q a : Bool} :
    ¬ staffPolicyParity q false a := by
  intro parity
  cases parity.2.1

example : staffPolicyParity true true true := by unfold staffPolicyParity; decide
example : ¬ staffPolicyParity true false true := by unfold staffPolicyParity; decide

/- 原文
第五十四条　建立老年人能力评估制度，为科学确定老年人照料护理等级以及明确护理、养老服务等补贴领取资格提供依据。
-/

/- 老年人能力评估制度的用途。能力评估同时为确定照料护理等级及明确补贴领取资格提供依据。 -/
def assessmentPurposes (careLevel subsidyEligibility : Bool) : Prop :=
  careLevel = true ∧ subsidyEligibility = true

theorem assessmentSupportsSubsidyEligibility {level subsidy : Bool}
    (purposes : assessmentPurposes level subsidy) : subsidy = true :=
  purposes.2

example : assessmentPurposes true true := by unfold assessmentPurposes; decide
example : ¬ assessmentPurposes true false := by unfold assessmentPurposes; decide

end LocalLaw.«山东省».«威海市».«威海市居民养老服务保障条例»
