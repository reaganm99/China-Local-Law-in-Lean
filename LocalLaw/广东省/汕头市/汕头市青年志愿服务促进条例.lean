import Std

/- 《汕头市青年志愿服务促进条例》
汕头市人民代表大会常务委员会 · 索引公布日 2010-06-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市青年志愿服务促进条例»

/- 原文
第十九条　青年志愿服务活动的主要范围包括扶弱助残、扶贫济困、支教助学、法律援助、法律政策宣传、科学文化知识普及、环境保护、医疗卫生、社区服务、应急救援、大型社会活动以及其他社会公益活动。
-/

/- 青年志愿服务的主要范围。扶弱助残、扶贫济困、支教助学、法律援助、法律政策宣传、科学文化知识普及、环境保护、社区服务、大型社会活动及其他具有社会公益性的活动纳入本模型。 -/
inductive Article19Activity where
  | assistanceForVulnerableAndDisabled
  | povertyAndHardshipRelief
  | teachingAndEducationalAssistance
  | legalAid
  | legalAndPolicyOutreach
  | scienceAndCultureEducation
  | environmentalProtection
  | communityService
  | largeSocialEvent
  | other (socialPublicBenefit : Bool)

def article19Covered : Article19Activity → Bool
  | .assistanceForVulnerableAndDisabled | .povertyAndHardshipRelief
  | .teachingAndEducationalAssistance | .legalAid | .legalAndPolicyOutreach
  | .scienceAndCultureEducation | .environmentalProtection | .communityService
  | .largeSocialEvent => true
  | .other socialPublicBenefit => socialPublicBenefit

theorem article19EnvironmentalAndCommunityCoverage :
    article19Covered .environmentalProtection = true ∧
    article19Covered .communityService = true := ⟨rfl, rfl⟩

example : article19Covered (.other true) = true := rfl
example : article19Covered (.other false) = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市青年志愿服务促进条例»
