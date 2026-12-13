import Std

/- 《太原市物业管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
-/

namespace LocalLaw.«山西省».«太原市».«太原市物业管理条例»

/- 原文
第十五条　房屋的所有权人为业主。
业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务。
-/

/- 业主参加自治活动。对业主参加自治活动的方式检查实名及遵循适用法律法规和自治规范 -/
def ownerParticipationMeetsRequirements (realName followsApplicableRules : Bool) : Bool :=
  realName && followsApplicableRules

theorem anonymousParticipationFails (followsRules : Bool) :
    ownerParticipationMeetsRequirements false followsRules = false := rfl

example : ownerParticipationMeetsRequirements true true = true := by decide
example : ownerParticipationMeetsRequirements true false = false := by decide

/- 原文
第二十九条　新建物业项目的开发建设单位应当向物业买受人明示以下内容：
（一）选聘的物业服务企业；
（二）前期物业服务合同；
（三）临时管理规约；
（四）物业管理区域备案资料；
（五）其他依法应当明示的内容。
-/

/- 新建物业项目向买受人明示资料。分别检查选聘的物业服务企业、前期合同、临时规约、区域备案资料和其他依法应明示内容 -/
def requiredDisclosuresComplete
    (provider contract interimRules areaFiling otherRequired : Bool) : Bool :=
  provider && contract && interimRules && areaFiling && otherRequired

theorem missingAreaFilingPreventsCompleteDisclosure :
    requiredDisclosuresComplete true true true false true = false := rfl

example : requiredDisclosuresComplete true true true true true = true := by decide
example : requiredDisclosuresComplete true true true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市物业管理条例»
