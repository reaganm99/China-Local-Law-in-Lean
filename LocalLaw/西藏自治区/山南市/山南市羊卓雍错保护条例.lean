import Std

/- 《山南市羊卓雍错保护条例》
山南市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市羊卓雍错保护条例»

/- 原文
第六条　羊卓雍错保护实行湖长制，由各级湖长对其责任水域的管理、保护、治理予以监督和协调，督促或者建议政府及相关主管部门履行职责，解决责任水域突出问题。
-/

/- 湖长职责的责任水域。湖长在责任水域对管理、保护、治理进行监督和协调。 -/
inductive WatersMatter where
  | management | protection | remediation

def waterDuties (withinAssignment : Bool) (_ : WatersMatter) : Bool × Bool :=
  if withinAssignment then (true, true) else (false, false)

theorem assignedWaterRequiresOversightAndCoordination (matter : WatersMatter) :
    waterDuties true matter = (true, true) := rfl

example : waterDuties true .protection = (true, true) := rfl
example : waterDuties false .management ≠ (true, true) := by decide

/- 原文
第十一条　羊卓雍错水域及主要入湖河流的水体水质按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。
-/

/- 地表水保护目标。羊卓雍错和主要入湖河流的目标为Ⅱ类或更优，水质类别数字越小表示质量越高。 -/
def meetsWaterQualityTarget (qualityClass : Nat) : Bool :=
  decide (1 ≤ qualityClass ∧ qualityClass ≤ 2)

theorem classTwoMeetsTarget : meetsWaterQualityTarget 2 = true := by decide

example : meetsWaterQualityTarget 1 = true := by decide
example : meetsWaterQualityTarget 3 = false := by decide

/- 原文
第三十八条　本条例中“以上”“以下”均含本数。
-/

/- 以上与以下的边界。以上和以下均含基准数。 -/
def atOrAbove (value threshold : Nat) : Bool := decide (threshold ≤ value)
def atOrBelow (value threshold : Nat) : Bool := decide (value ≤ threshold)

theorem thresholdIncludedInBoth (threshold : Nat) :
    atOrAbove threshold threshold = true ∧ atOrBelow threshold threshold = true := by
  simp [atOrAbove, atOrBelow]

example : atOrAbove 5 5 = true := by decide
example : atOrBelow 6 5 = false := by decide

end LocalLaw.«西藏自治区».«山南市».«山南市羊卓雍错保护条例»
