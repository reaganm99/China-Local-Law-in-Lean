import Std

/- 《桂林市灵渠保护条例》
桂林市人民代表大会常务委员会 · 索引公布日 2021-11-27，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市灵渠保护条例»

/- 原文
第五条　灵渠实施整体性保护，发挥灵渠水利工程文物本体及其伴生历史文化遗存的功能价值，保护灵渠沿线水域河道两岸的历史风貌和自然景观。
-/

/- 灵渠整体性保护。兼顾水利文物及伴生遗存价值与沿线风貌景观。 -/
def integratedProtection (heritageValue historicCharacter naturalLandscape : Bool) : Bool :=
  heritageValue && historicCharacter && naturalLandscape

theorem integratedProtectionRequiresHistoricCharacter (v landscape : Bool) :
    integratedProtection v false landscape = false := by
  cases v <;> cases landscape <;> decide

example : integratedProtection true true true = true := by decide
example : integratedProtection true true false = false := by decide

/- 原文
第二十四条　兴安县人民政府水行政、城市管理、交通运输等行政主管部门以及灵渠保护管理机构应当根据职责分工，对灵渠河道淤积情况进行监测，定期组织清淤疏浚，组织河道保洁，清除影响水质的浮泥及有害生物，减少污染物释放。
-/

/- 职责范围内的灵渠河道维护。对职责分工覆盖的河道维护工作核对淤积监测、定期清淤疏浚和保洁三项要求。 -/
def maintenanceDutiesMet (assigned monitored regularDredging cleaned : Bool) : Bool :=
  !assigned || (monitored && regularDredging && cleaned)

theorem assignedMaintenanceRequiresDredging :
    maintenanceDutiesMet true true false true = false := by decide

example : maintenanceDutiesMet true true true true = true := by decide
example : maintenanceDutiesMet true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市灵渠保护条例»
