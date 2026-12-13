import Std

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2016-12-12，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州白云山国家级自然保护区条例»

/- 原文
第十四条　白云山保护区内单一物种种群数量增长过快，造成生态失衡的，白云山保护区管理机构可以依法采取相应预防调控措施。
-/

/- 保护区内单一物种种群。种群数量增长过快且造成生态失衡时，管理机构可以依法采取预防调控措施。 -/
def populationControl (inReserve singleSpecies rapidGrowth causesImbalance : Bool) : Bool :=
  inReserve && singleSpecies && rapidGrowth && causesImbalance

theorem populationControl_iff (inReserve singleSpecies rapidGrowth causesImbalance : Bool) :
    populationControl inReserve singleSpecies rapidGrowth causesImbalance = true ↔
      inReserve = true ∧ singleSpecies = true ∧ rapidGrowth = true ∧ causesImbalance = true := by
  cases inReserve <;> cases singleSpecies <;> cases rapidGrowth <;> cases causesImbalance <;> decide

example : populationControl true true true true = true := by decide
example : populationControl true true true false = false := by decide

/- 原文
第十五条　自治州人民政府、保靖县人民政府对白云山保护区内原有居民，在生态移民、生态补偿、节能工程、社会保障等方面给予重点扶持和优先安排。对白云山保护区核心区原有居民根据保护管理需要应当迁出的，依法给予安置；鼓励缓冲区、实验区原有居民迁出，并予以扶持和奖励。
白云山保护区因保护管理需要，使自然资源使用者的合法权益受到损害的，自治州人民政府、保靖县人民政府应当依法给予补偿。
-/

/- 白云山保护区原有居民迁出。核心区原有居民因保护管理需要应迁出的，依法给予安置；缓冲区和实验区原有居民迁出获得扶持和奖励。 -/
inductive RelocationZone where
  | core | buffer | experimental
  deriving DecidableEq

def coreRelocationPlacement (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) : Bool :=
  decide (zone = .core) && existingResident && requiredForManagement

def relocationSupportReward (zone : RelocationZone)
    (existingResident movesOut : Bool) : Bool :=
  (decide (zone = .buffer) || decide (zone = .experimental)) && existingResident && movesOut

theorem coreRelocationPlacement_iff (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) :
    coreRelocationPlacement zone existingResident requiredForManagement = true ↔
      zone = .core ∧ existingResident = true ∧ requiredForManagement = true := by
  cases zone <;> cases existingResident <;> cases requiredForManagement <;> decide

theorem relocationSupportReward_iff (zone : RelocationZone)
    (existingResident movesOut : Bool) :
    relocationSupportReward zone existingResident movesOut = true ↔
      (zone = .buffer ∨ zone = .experimental) ∧ existingResident = true ∧ movesOut = true := by
  cases zone <;> cases existingResident <;> cases movesOut <;> decide

example : coreRelocationPlacement .core true true = true := by decide
example : coreRelocationPlacement .core true false = false := by decide
example : relocationSupportReward .experimental true true = true := by decide
example : relocationSupportReward .buffer false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州白云山国家级自然保护区条例»


/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2016-12-12，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州白云山国家级自然保护区条例».Extra18

/- 原文
第十八条　禁止在白云山保护区内猎捕、毒害野生动物，禁止收购和贩运白云山保护区内的野生动物及其制品。
-/

/- 禁止行为与保护区域。保护区内禁止猎捕和毒害，禁止收购、贩运来自保护区的野生动物及制品。 -/
def reserveWildlifeBan18 (captureOrHarm withinReserve purchaseOrTraffic fromReserve wildlifeOrProduct : Bool) : Bool := wildlifeOrProduct && ((captureOrHarm && withinReserve) || (purchaseOrTraffic && fromReserve))
theorem reserveWildlifeBan18Positive : reserveWildlifeBan18 false false true true true = true := rfl
example : reserveWildlifeBan18 false false true true true = true := rfl
example : reserveWildlifeBan18 false false true false true = false := rfl

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州白云山国家级自然保护区条例».Extra18
