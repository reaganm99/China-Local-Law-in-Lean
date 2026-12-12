import Std

/- 《宁波市古树名木保护规定》
宁波市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市古树名木保护规定»

/- 原文
第二十四条　鼓励结合古树名木资源，建设古树名木文化公园，开展旅游、自然教育等活动。
在不影响正常生长和不破坏生长环境的前提下，经济树种古树名木的相关权利人可以进行花果叶采摘、施肥、修枝、病虫害防治等活动。
利用古树名木资源，应当采取有效保护措施，不得损害古树名木正常生长，并接受古树名木主管部门监督指导。
-/

/- 第三款的监督指导义务。利用古树名木资源的主体应当接受古树名木主管部门监督指导 -/
def treeResourceSupervisionUnmet (usesResource acceptsSupervision : Bool) : Bool :=
  usesResource && !acceptsSupervision

theorem supervisionRequiredForResourceUse :
    treeResourceSupervisionUnmet true false = true := by decide

example : treeResourceSupervisionUnmet true true = false := by decide
example : treeResourceSupervisionUnmet false false = false := by decide

/- 原文
第二十七条　区（县、市）人民政府对不满一百年和其他具有历史价值或者重要纪念意义的树木可以参照本规定实施保护。
-/

/- 地方政府参照保护的裁量。区（县、市）人民政府对不满一百年的树木，以及其他具有历史价值或者重要纪念意义的树木，可以参照实施保护 -/
def mayReferenceTreeProtection
    (age : Nat) (hasHistoricalValue hasMemorialSignificance : Bool) : Bool :=
  decide (age < 100) || hasHistoricalValue || hasMemorialSignificance

theorem centuryAgeAloneDoesNotQualify :
    mayReferenceTreeProtection 100 false false = false := by decide

example : mayReferenceTreeProtection 99 false false = true := by decide
example : mayReferenceTreeProtection 120 true false = true := by decide
example : mayReferenceTreeProtection 120 false true = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市古树名木保护规定»
