import Std

/- 《临汾市燃煤污染防治规定》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市燃煤污染防治规定»

/- 原文
第十五条　限制高硫分、高灰分煤炭的开采。
禁止开采含放射性和砷等有毒有害物质超过规定标准的煤炭。
新建煤矿应当同步建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准；已建成的煤矿除所采煤炭属于低硫分、低灰分或者根据已达标排放的燃煤电厂要求不需要洗选的以外，应当在市、县（市、区）人民政府规定的期限内建成配套的煤炭洗选设施。
-/

/- 已建成煤矿配套洗选设施。现有煤矿原则上须在规定期限内建成配套设施。低硫且低灰，或根据已达标排放的燃煤电厂要求无需洗选的，属于例外。 -/
def existingMineRequiresWashing
    (lowSulfur lowAsh compliantPlantDoesNotRequireWashing : Bool) : Bool :=
  !((lowSulfur && lowAsh) || compliantPlantDoesNotRequireWashing)

theorem existingMineRequiresWashingWithoutExceptions (lowSulfur lowAsh : Bool)
    (h : (lowSulfur && lowAsh) = false) :
    existingMineRequiresWashing lowSulfur lowAsh false = true := by
  unfold existingMineRequiresWashing
  rw [h]
  decide

example : existingMineRequiresWashing true false false = true := by decide
example : existingMineRequiresWashing true true false = false := by decide
example : existingMineRequiresWashing false false true = false := by decide

/- 原文
第二十三条　划定禁燃区和禁煤区，应当以改善大气环境质量为目标，以保障居民的生活基本需求为原则，在完成集中供热覆盖或者天然气、电等清洁能源替代煤炭的基础上，因地制宜，合理划定。
-/

/- 禁燃区和禁煤区划定的能源前提。完成集中供热覆盖或完成清洁能源替代煤炭，均可满足划定所需的能源前提。 -/
def zoningEnergyPrerequisite (districtHeatingCoverage cleanEnergyReplacement : Bool) : Bool :=
  districtHeatingCoverage || cleanEnergyReplacement

theorem noCoverageOrReplacementFailsEnergyPrerequisite :
    zoningEnergyPrerequisite false false = false := by
  decide

example : zoningEnergyPrerequisite true false = true := by decide
example : zoningEnergyPrerequisite false true = true := by decide
example : zoningEnergyPrerequisite false false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市燃煤污染防治规定»
