import Std

/- 《吉安市工业固体废物污染环境防治条例》
吉安市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市工业固体废物污染环境防治条例»

/- 原文
第二条　本市行政区域内工业固体废物污染环境的防治，适用本条例。法律、法规对工业固体废物污染环境的防治另有规定的，从其规定。
本条例所称工业固体废物，是指在工业生产活动中产生的固体废物，包括工业危险废物和一般工业固体废物。
本条例所称工业危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物。
本条例所称一般工业固体废物，是指不属于工业危险废物的工业固体废物。
-/

/- 本市范围与其他规定优先。本市工业生产产生的固体废物污染环境防治适用本条例，有其他法律法规另作规定时从其规定 -/
def article2Rule (inCity industrialSolidWaste separateProvision : Bool) : Bool := inCity && industrialSolidWaste && !separateProvision
theorem article2Positive : article2Rule true true false = true := by decide
example : article2Rule true true false = true := by decide
example : article2Rule true true true = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市工业固体废物污染环境防治条例»
