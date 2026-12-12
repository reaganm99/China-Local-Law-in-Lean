import Std

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-08-20，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例»

/- 原文
第八条　巴音布鲁克羊生产经营者可以依法成立巴音布鲁克羊遗传资源保护与产业发展商会、协会等行业组织，为成员提供信息、技术、营销、培训等服务，规范行业自律管理，维护行业公平竞争，开展交流合作。
-/

/- 行业组织成立条件。生产经营者可以依法成立商会、协会等行业组织 -/
def mayFormTradeOrganization (operator compliesWithLaw : Bool) : Bool :=
  operator && compliesWithLaw

theorem formationRequiresBothConditions (operator compliesWithLaw : Bool)
    (h : mayFormTradeOrganization operator compliesWithLaw = true) :
    operator = true ∧ compliesWithLaw = true := by
  simpa [mayFormTradeOrganization] using h

example : mayFormTradeOrganization true true = true := by decide
example : mayFormTradeOrganization true false = false := by decide

/- 原文
第二十五条　自治州、有关县（市）人民政府应当积极争取国家、自治区项目和资金支持，研究制定畜牧良种、饲草料、圈舍改造、农机购置等农牧业政策补贴，提升生产经营积极性。
巴音布鲁克羊生产经营者用地符合规定的，享受设施农业用地政策。
-/

/- 第二款。巴音布鲁克羊生产经营者用地符合规定的享受设施农业用地政策 -/
def eligibleForFacilityLandPolicy (operator landUseCompliant : Bool) : Bool :=
  operator && landUseCompliant

theorem noncompliantLandFailsEligibility (operator : Bool) :
    eligibleForFacilityLandPolicy operator false = false := by
  simp [eligibleForFacilityLandPolicy]

example : eligibleForFacilityLandPolicy true true = true := by decide
example : eligibleForFacilityLandPolicy true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例»
