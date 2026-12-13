import Std

/- 《西安市秦岭生态环境保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
-/

namespace LocalLaw.«陕西省».«西安市».«西安市秦岭生态环境保护条例»

/- 原文
第十三条　秦岭范围内的国家公园，自然保护区，风景名胜区、地质公园、森林公园、湿地公园等自然公园，水产种质资源保护区、野生植物原生境保护区（点）、野生动物重要栖息地以及饮用水水源保护区、植物园、动物园、水利风景区、国有林场、文物保护单位等的管理机构，按照其职责做好管理范围内的生态环境保护工作。
-/

/- 秦岭各类保护管理机构的责任。秦岭范围内保护区等所列管理机构在职责和管理范围内承担生态环境保护 -/
def qinlingProtectedSiteStewardship (qinlingArea listedManagementBody withinManagedScope dutyInMandate : Bool) : Bool :=
  qinlingArea && listedManagementBody && withinManagedScope && dutyInMandate

theorem qinlingProtectedSiteStewardshipBoundary :
    qinlingProtectedSiteStewardship true true true true = true ∧ qinlingProtectedSiteStewardship true true true false = false := by decide

example : qinlingProtectedSiteStewardship true true true true = true := by decide
example : qinlingProtectedSiteStewardship true true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市秦岭生态环境保护条例»
