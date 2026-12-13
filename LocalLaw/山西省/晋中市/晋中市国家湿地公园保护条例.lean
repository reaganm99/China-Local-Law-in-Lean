import Std

/- 《晋中市国家湿地公园保护条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-08-09
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市国家湿地公园保护条例»

/- 原文
第十条　国家湿地公园实行分区管理，应当划定保育区。保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
根据自然条件和管理需要，可以划分恢复重建区、合理利用区。恢复重建区应当开展培育和恢复湿地的相关活动。合理利用区应当开展以生态展示、科普教育为主的宣教活动，可以开展不损害湿地生态系统功能的生态体验及管理服务等活动。
-/

/- 国家湿地公园合理利用区。生态体验及管理服务不得损害湿地生态系统功能。 -/
def reasonableZoneServiceEligible (ecologicalExperience managementService harmsFunction : Bool) : Bool :=
  (ecologicalExperience || managementService) && !harmsFunction

theorem harmfulActivityFails (ecologicalExperience managementService : Bool) :
    reasonableZoneServiceEligible ecologicalExperience managementService true = false := by
  cases ecologicalExperience <;> cases managementService <;> rfl

example : reasonableZoneServiceEligible true false false = true := rfl
example : reasonableZoneServiceEligible true false true = false := rfl

/- 原文
第十四条　国家湿地公园的利用应当符合总体规划，不得超出湿地承载能力、改变湿地生态系统基本功能或者破坏湿地生物生存环境。
国家湿地公园可以根据功能定位和自然条件，采取生态展示、科普教育、生态旅游、休闲健身等方式进行合理利用。
-/

/- 国家湿地公园利用。利用须符合总体规划，并同时满足承载能力、基本功能和生存环境要求。 -/
def useMeetsGeneralLimits
    (followsPlan exceedsCapacity changesBasicFunction damagesHabitat : Bool) : Bool :=
  followsPlan && !exceedsCapacity && !changesBasicFunction && !damagesHabitat

theorem changedFunctionFails (damagesHabitat : Bool) :
    useMeetsGeneralLimits true false true damagesHabitat = false := rfl

example : useMeetsGeneralLimits true false false false = true := rfl
example : useMeetsGeneralLimits true false false true = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市国家湿地公园保护条例»
