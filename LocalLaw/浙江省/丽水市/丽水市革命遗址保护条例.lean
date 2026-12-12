import Std

/- 《丽水市革命遗址保护条例》
丽水市人民代表大会常务委员会 · 索引公布日 2021-08-05，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市革命遗址保护条例»

/- 原文
第十六条　革命遗址实行保护管理人制度。
国有革命遗址的使用权人为保护管理人。
非国有革命遗址的所有权人为保护管理人。所有权人与使用权人另有约定的，从其约定；所有权人不明确的，使用权人为保护管理人。
革命遗址的所有权人与使用权人均不明确或者下落不明的，由革命遗址所在地村（居）民委员会作为保护管理人。
保护管理人应当开展革命遗址的日常巡查、保养、维护等工作，落实革命遗址防火、防盗、防灾等安全措施，配合主管部门对革命遗址的检查。
保护管理人为相关组织的，应当指定具体的负责人。
-/

/- 非国有遗址双方权利人明确时的保护管理人。双方另有约定时从约定，否则由所有权人担任 -/
def knownNonStateManager {Person : Type} (owner : Person) (agreedManager : Option Person) :
    Person :=
  agreedManager.getD owner

theorem knownNonStateManagerWithoutAgreement {Person : Type} (owner : Person) :
    knownNonStateManager owner none = owner := rfl

example : knownNonStateManager 1 none = 1 := by decide
example : knownNonStateManager 1 (some 2) ≠ 1 := by decide

/- 原文
第二十二条　具有特殊纪念意义和重大历史价值的非国有革命遗址，所有权人、使用权人继续使用将严重影响革命遗址保护利用的，可以由所在地县（市、区）人民政府在自愿、平等协商的基础上通过租赁、置换、收购等方式予以保护。
革命遗址的所有权人是集体经济组织成员的，为改善居住条件而申请另行建造住宅，在符合建房条件的情况下，村集体经济组织或者村民委员会可以采取置换方式优先安排宅基地，将革命遗址通过协议方式收归集体所有。收归集体的革命遗址不用于居住的，其占地面积不计入村庄规划的村民住宅用地。
-/

/- 第一款县级政府协商保护条件。非国有遗址同时具有特殊纪念意义和重大历史价值，继续使用将严重影响保护利用，且基于自愿和平等协商，方符合本款条件 -/
def negotiatedProtectionAllowed
    (nonState specialMemorial majorHistorical seriousImpact voluntary equalNegotiation : Bool) :
    Bool :=
  nonState && specialMemorial && majorHistorical && seriousImpact && voluntary &&
    equalNegotiation

theorem equalNegotiationRequired
    (nonState specialMemorial majorHistorical seriousImpact voluntary : Bool) :
    negotiatedProtectionAllowed nonState specialMemorial majorHistorical seriousImpact
      voluntary false = false := by
  simp [negotiatedProtectionAllowed]

example : negotiatedProtectionAllowed true true true true true true = true := by decide
example : negotiatedProtectionAllowed true true true true true false = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市革命遗址保护条例»
