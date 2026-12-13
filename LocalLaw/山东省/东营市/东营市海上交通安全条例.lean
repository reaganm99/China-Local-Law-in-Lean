import Std

/- 《东营市海上交通安全条例》
东营市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
-/

namespace LocalLaw.«山东省».«东营市».«东营市海上交通安全条例»

/- 原文
第五十四条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。
-/

/- 条例适用范围的排除事项。本条列明三类不适用本条例的管理事项。本模型仅判断是否落入本条排除范围 -/
def excludedByArticle54 (listedInternalTrafficManagement
    militaryNavigationMarkEstablishmentOrManagement militaryPurposeActivityManagement : Bool) : Bool :=
  listedInternalTrafficManagement || militaryNavigationMarkEstablishmentOrManagement ||
    militaryPurposeActivityManagement

theorem listedManagementMatterIsExcluded (internalTraffic navigationMarks activity : Bool)
    (listed : internalTraffic = true ∨ navigationMarks = true ∨ activity = true) :
    excludedByArticle54 internalTraffic navigationMarks activity = true := by
  rcases listed with h | h | h <;> simp [excludedByArticle54, h]

example : excludedByArticle54 true false false = true := by decide
example : excludedByArticle54 false true false = true := by decide
example : excludedByArticle54 false false true = true := by decide
example : excludedByArticle54 false false false = false := by decide

end LocalLaw.«山东省».«东营市».«东营市海上交通安全条例»
