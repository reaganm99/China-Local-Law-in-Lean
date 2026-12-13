import Std

/- 《钦州市历史文化街区保护条例》
钦州市人民代表大会常务委员会 · 索引公布日 2019-10-12，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市历史文化街区保护条例»

/- 原文
第三条　历史文化街区保护范围包括核心保护范围和建设控制地带。具体以经批准公布的历史文化街区保护规划确定的范围为准。
-/

/- 保护范围。保护范围采用批准公布的保护规划确定的核心保护范围和建设控制地带。 -/
def planMustBePublishedRule (approved published core controlZone : Bool) : Bool :=
  approved && published && (core || controlZone)

theorem planMustBePublished : planMustBePublishedRule true false true false = false := by
  decide

example : planMustBePublishedRule true true false true = true := by decide
example : planMustBePublishedRule true false true false = false := by decide

/- 原文
第十三条　在历史文化街区保护范围内，除法律、法规规定的禁止行为以外，禁止损坏其他具有保护价值的建筑外立面。
-/

/- 受保护建筑外立面。保护范围内不得损坏其他具有保护价值的建筑外立面。 -/
def outsideAreaExcludedRule (inArea valued otherBuilding damageExterior : Bool) : Bool :=
  inArea && valued && otherBuilding && damageExterior

theorem outsideAreaExcluded : outsideAreaExcludedRule false true true true = false := by
  decide

example : outsideAreaExcludedRule true true true true = true := by decide
example : outsideAreaExcludedRule false true true true = false := by decide

/- 原文
第二十七条　历史文化街区所在地的街道办事处应当指导、支持和帮助居民委员会开展群众性的消防工作。
-/

/- 群众性消防工作的行政协助。街区所在地的街道办事处应指导、支持并帮助居民委员会开展群众性消防工作。 -/
def supportWithoutGuidanceIncompleteRule (localOffice neighborhoodFireWork advice support help : Bool) : Bool :=
  localOffice && neighborhoodFireWork && advice && support && help

theorem supportWithoutGuidanceIncomplete : supportWithoutGuidanceIncompleteRule true true false true true = false := by
  decide

example : supportWithoutGuidanceIncompleteRule true true true true true = true := by decide
example : supportWithoutGuidanceIncompleteRule true true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市历史文化街区保护条例»
