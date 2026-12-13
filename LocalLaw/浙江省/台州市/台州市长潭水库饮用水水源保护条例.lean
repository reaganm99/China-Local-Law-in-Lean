import Std

/- 《台州市长潭水库饮用水水源保护条例》
台州市人民代表大会常务委员会 · 索引公布日 2024-06-24，施行日 2024-06-24
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
-/

namespace LocalLaw.«浙江省».«台州市».«台州市长潭水库饮用水水源保护条例»

/- 原文
第十一条　饮用水水源一级保护区的水质不低于国家规定的地表水环境质量标准的Ⅱ类水质标准；二级保护区的水质不低于国家规定的地表水环境质量标准的Ⅲ类水质标准。
-/

/- 一级和二级保护区的最低水质类别。以较小类号表示较高水质，一级保护区最低为Ⅱ类，二级最低为Ⅲ类 -/
inductive WaterQuality where
  | classI | classII | classIII | classIV | classV

def waterQualityRank : WaterQuality → Nat
  | .classI => 1
  | .classII => 2
  | .classIII => 3
  | .classIV => 4
  | .classV => 5

def meetsMinimum (primary : Bool) (quality : WaterQuality) : Bool :=
  decide (waterQualityRank quality ≤ if primary then 2 else 3)

theorem primaryImpliesSecondary (quality : WaterQuality) :
    meetsMinimum true quality = true → meetsMinimum false quality = true := by
  cases quality <;> decide

example : meetsMinimum true .classIII = false := by decide
example : meetsMinimum false .classIII = true := by decide

/- 原文
第十八条　台州市人民政府和黄岩区人民政府应当加强政策扶持，鼓励和支持饮用水水源保护区内居民通过转移就业、外出务工、外迁安家等形式，减少人为活动对饮用水水源环境的影响。
台州市人民政府和黄岩区人民政府应当对饮用水水源一级保护区内的居民实行外迁，鼓励对二级保护区内的单位和居民实行外迁。严格限制饮用水水源保护区以外人口迁入，法律、法规另有规定的除外。
居民外迁专项资金由黄岩区人民政府和用水区的县级人民政府财政共同承担，具体办法由台州市人民政府制定。
-/

/- 保护区外人口迁入的特别规定例外。严格限制保护区外人口迁入，法律或法规另有规定时适用例外 -/
def strictlyRestricted (fromOutside separateLaw separateRegulation : Bool) : Bool :=
  fromOutside && !(separateLaw || separateRegulation)

theorem incomingRestrictionWithoutException (separateLaw separateRegulation : Bool) :
    strictlyRestricted true separateLaw separateRegulation = true ↔
      separateLaw = false ∧ separateRegulation = false := by
  cases separateLaw <;> cases separateRegulation <;> decide

example : strictlyRestricted true false false = true := by decide
example : strictlyRestricted true false true = false := by decide
example : strictlyRestricted false false false = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市长潭水库饮用水水源保护条例»


/- 《台州市长潭水库饮用水水源保护条例》
台州市人民代表大会常务委员会 · 索引公布日 2024-06-24，施行日 2024-06-24
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
-/

namespace LocalLaw.«浙江省».«台州市».«台州市长潭水库饮用水水源保护条例».Extra16

/- 原文
第十六条　饮用水水源二级保护区内县道以上公路跨越或者与水体并行的路、桥两侧应当建设防撞栏、桥面径流收集系统等应急防护工程设施，乡道和景观步行道应当做好与饮用水水体的隔离防护。
-/

/- 饮用水水源二级保护区道路防护职责。二级保护区内跨越水体或与水体并行的县道以上公路路桥两侧应建设应急防护工程设施，乡道和景观步行道应做好饮用水水体隔离防护。 -/
def roadFacilityDuty (inSecondaryZone countyRoadOrAbove crossesWater parallelsWater : Bool) : Bool :=
  inSecondaryZone && countyRoadOrAbove && (crossesWater || parallelsWater)

def waterIsolationDuty (inSecondaryZone townshipRoad scenicFootpath : Bool) : Bool :=
  inSecondaryZone && (townshipRoad || scenicFootpath)

theorem crossingOrParallelTriggersFacilityDuty (crossesWater parallelsWater : Bool) :
    roadFacilityDuty true true crossesWater parallelsWater = true ↔
      crossesWater = true ∨ parallelsWater = true := by
  simp [roadFacilityDuty, Bool.or_eq_true]

theorem scenicFootpathTriggersIsolationDuty (townshipRoad : Bool) :
    waterIsolationDuty true townshipRoad true = true := by
  simp [waterIsolationDuty]

example : roadFacilityDuty true true false true = true := by decide
example : roadFacilityDuty true true false false = false := by decide
example : waterIsolationDuty true true false = true := by decide
example : waterIsolationDuty false false true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市长潭水库饮用水水源保护条例».Extra16
