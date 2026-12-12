import Std

/- 《库车经济技术开发区条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«库车经济技术开发区条例»

/- 原文
第十三条　经开区应当加强产业用地开发建设进度管理和项目过程监管，聚焦亩均投资、亩均增加值、亩均税收等重点指标，建立健全产业用地全生命周期监管制度。
建立健全存量用地盘活机制，通过依法收回、协议置换、收购储备等方式推动经开区闲置、低效用地再开发，提高土地利用效率。
-/

/- 闲置、低效产业用地再开发。对经开区闲置或低效用地，条文明列依法收回、协议置换、收购储备等再开发方式。用布尔值记录是否符合明示的用地范围及所选方式是否为明列方式。 -/
inductive LandRedevelopmentMethod where
  | lawfulRecovery
  | agreedExchange
  | purchaseAndReserve
  | other

def listedLandRedevelopment (inZone idle inefficient : Bool)
    (method : LandRedevelopmentMethod) : Bool :=
  inZone && (idle || inefficient) &&
    (match method with
    | .lawfulRecovery | .agreedExchange | .purchaseAndReserve => true
    | .other => false)

theorem exchangeListedForInefficientLand (idle : Bool) :
    listedLandRedevelopment true idle true .agreedExchange = true := by
  cases idle <;> rfl

example : listedLandRedevelopment true true false .lawfulRecovery = true := rfl
example : listedLandRedevelopment true false false .purchaseAndReserve = false := rfl

/- 原文
第十九条　经开区应当建立容错机制，改革创新出现失误或者偏差，但符合改革方向和决策程序的，依照国家有关规定，对有关单位和个人可以予以免责或者减轻责任。
-/

/- 改革创新失误或偏差的容错。改革创新发生失误或偏差且同时符合改革方向与决策程序时，具备本条明示的容错条件，免责或减责仍须依照国家有关规定。 -/
def reformReliefConditions (error deviation correctDirection correctProcedure : Bool) :
    Bool :=
  (error || deviation) && correctDirection && correctProcedure

theorem properProcedureNecessary (error deviation correctDirection : Bool) :
    reformReliefConditions error deviation correctDirection false = false := by
  simp [reformReliefConditions]

example : reformReliefConditions false true true true = true := rfl
example : reformReliefConditions true false false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«库车经济技术开发区条例»
