import Std

/- 《浙江省高新技术促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
-/

namespace LocalLaw.«浙江省».«本级».«浙江省高新技术促进条例»

/- 原文
第三条　本条例所称的高新技术，是指科技含量高，应用性强，具有创新性、先导性等特征，能促进现有产业改造提升或者转化为新兴产业的技术。
本条例所称的高新技术企业，是指按照国家规定认定并取得高新技术企业证书的企业。
本条例所称的高新技术产业，是指具有知识密集、技术密集、高成长性等特征，能对国民经济和社会可持续发展产生重要作用的产业。
-/

/- 第二款。依国家规定认定并取得高新技术企业证书的企业，属于条例所称高新技术企业。 -/
def HighTechEnterprise (recognizedUnderNationalRules holdsCertificate : Prop) : Prop :=
  recognizedUnderNationalRules ∧ holdsCertificate

theorem highTechEnterprise_iff (recognizedUnderNationalRules holdsCertificate : Prop) :
    HighTechEnterprise recognizedUnderNationalRules holdsCertificate ↔
      recognizedUnderNationalRules ∧ holdsCertificate :=
  Iff.rfl

example : HighTechEnterprise True True := ⟨trivial, trivial⟩

example : ¬ HighTechEnterprise True False := fun enterprise => enterprise.2

/- 原文
第十六条　在高新技术研究开发、成果转化和产业化发展中有突出贡献的高新技术企业人员，可以破格申报相应的专业技术职务资格的评审。
-/

/- 全条。高新技术企业人员在所列高新技术活动中有突出贡献，可破格申报相应的专业技术职务资格评审。 -/
def MayApplyExceptionally
    (highTechEnterprisePersonnel outstandingContributionInListedActivities : Prop) : Prop :=
  highTechEnterprisePersonnel ∧ outstandingContributionInListedActivities

theorem mayApplyExceptionally_of_contribution
    {highTechEnterprisePersonnel outstandingContributionInListedActivities : Prop}
    (personnel : highTechEnterprisePersonnel)
    (contribution : outstandingContributionInListedActivities) :
    MayApplyExceptionally highTechEnterprisePersonnel outstandingContributionInListedActivities :=
  ⟨personnel, contribution⟩

example : MayApplyExceptionally True True :=
  mayApplyExceptionally_of_contribution trivial trivial

example : ¬ MayApplyExceptionally False True := fun eligibility => eligibility.1

end LocalLaw.«浙江省».«本级».«浙江省高新技术促进条例»
