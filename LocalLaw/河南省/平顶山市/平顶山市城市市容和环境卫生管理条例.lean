import Std

/- 《平顶山市城市市容和环境卫生管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市城市市容和环境卫生管理条例»

/- 原文
第十二条　临街建筑物、构筑物的隔离设施，应当选用透景围墙或者绿篱、花坛、花池、栅栏等，并保持整洁。但是，需要采取特别保卫措施的单位除外。
-/

/- 临街隔离设施与例外。通常须选用规定类型并保持整洁，需要特别保卫措施的单位除外 -/
def streetBarrierRule (specialProtection suitableKind tidy : Bool) := specialProtection || (suitableKind && tidy)
theorem streetBarrier (tidy : Bool) : streetBarrierRule false true tidy = tidy := by simp [streetBarrierRule]
example : streetBarrierRule true false false = true := by decide
example : streetBarrierRule false true false = false := by decide

/- 原文
第三十六条　临街门店经营者不得将餐厨垃圾随意倾倒门前，不得将泔水倒入门前垃圾桶，不得将油渍抛洒到门前路面，不得将废水倾倒于门前树木、花草上，不得将废弃物堆放于门前道路上。
-/

/- 泔水和废水的两个禁止事项。临街门店不得将泔水倒入门前垃圾桶或将废水倾倒于门前植物 -/
def shopWasteRule (swillInEntranceBin wastewaterOnEntrancePlants : Bool) := swillInEntranceBin || wastewaterOnEntrancePlants
theorem shopWaste (wastewater : Bool) : shopWasteRule true wastewater = true := by simp [shopWasteRule]
example : shopWasteRule false true = true := by decide
example : shopWasteRule false false = false := by decide

/- 原文
第三十七条　环境卫生专业单位应当合法经营、文明服务，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、垃圾处置、灭害消毒等工作，不得擅自停业、歇业。
-/

/- 道路清扫和擅自停歇业。环境卫生专业单位应按照标准及时完成道路清扫且不得擅自停业、歇业 -/
def sanitationServiceRule (timelyStandardCleaning noUnauthorizedSuspension : Bool) := timelyStandardCleaning && noUnauthorizedSuspension
theorem sanitationService (timelyStandardCleaning : Bool) : sanitationServiceRule timelyStandardCleaning false = false := by simp [sanitationServiceRule]
example : sanitationServiceRule true true = true := by decide
example : sanitationServiceRule false true = false := by decide

/- 原文
第五十六条　平顶山市城乡一体化示范区管委会、平顶山高新技术产业开发区管委会根据市人民政府的授权，依照本条例做好城市市容和环境卫生管理工作。
-/

/- 授权管理。两管委会依据市政府授权和本条例做好市容及环境卫生管理 -/
def appearanceDelegationRule (municipallyAuthorized managementPerformed : Bool) := !municipallyAuthorized || managementPerformed
theorem appearanceDelegation (managementPerformed : Bool) : appearanceDelegationRule true managementPerformed = managementPerformed := by simp [appearanceDelegationRule]
example : appearanceDelegationRule true false = false := by decide
example : appearanceDelegationRule false false = true := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市城市市容和环境卫生管理条例»
