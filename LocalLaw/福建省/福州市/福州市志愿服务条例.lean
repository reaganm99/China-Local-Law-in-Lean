import Std

/- 《福州市志愿服务条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280105d64276
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
-/

namespace LocalLaw.«福建省».«福州市».«福州市志愿服务条例»

/- 原文
第十四条　志愿服务组织应当对志愿者的个人信息保密，未经志愿者本人同意，志愿服务组织不得公开或者向第三方提供。
-/

/- 全文。志愿组织对志愿者个人信息保密，未经本人同意禁止公开或向第三方提供。 -/
def volunteerDisclosureBar14 (volunteerOrganization volunteerPersonalInfo consent publicDisclosure thirdPartyProvision : Bool) : Bool := volunteerOrganization && volunteerPersonalInfo && !consent && (publicDisclosure || thirdPartyProvision)
theorem volunteerDisclosureBar14Positive : volunteerDisclosureBar14 true true false false true = true := rfl
example : volunteerDisclosureBar14 true true false false true = true := rfl
example : volunteerDisclosureBar14 true true true false true = false := rfl

/- 原文
第二十条　志愿服务范围包括助老扶弱、扶贫济困、社区服务、公共文明引导、大型社会活动、科教服务、环境保护、文化传播传承、抢险救灾、人道服务等关爱他人、关爱社会、关爱自然的社会公益活动。
-/

/- 全文。志愿服务范围包括关爱他人、社会及自然的所列公益活动。 -/
def volunteeringScope20 (publicBenefit assistsVulnerable povertyRelief community publicCivility majorEvents scienceEducation environment culture rescue humanitarian : Bool) : Bool := publicBenefit && (assistsVulnerable || povertyRelief || community || publicCivility || majorEvents || scienceEducation || environment || culture || rescue || humanitarian)
theorem volunteeringScope20Positive : volunteeringScope20 true false false false false false false true false false false = true := rfl
example : volunteeringScope20 true false false false false false false true false false false = true := rfl
example : volunteeringScope20 false true false false false false false false false false false = false := rfl

end LocalLaw.«福建省».«福州市».«福州市志愿服务条例»
