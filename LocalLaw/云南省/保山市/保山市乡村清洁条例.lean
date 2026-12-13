import Std

/-
《保山市乡村清洁条例》 · 2021年11月29日公布，2022年1月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
-/

namespace LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»

/- 原文 · 第十八条
第十八条　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。
-/

structure Conduct where
  occupiesFacility : Bool
  damagesFacility : Bool
  stopsConstruction : Bool
  obstructsConstruction : Bool
  stopsOperation : Bool
  obstructsOperation : Bool

/-- 输入对象是本条例适用范围内的乡村清洁设施。 -/
def prohibited (conduct : Conduct) : Bool :=
  conduct.occupiesFacility || conduct.damagesFacility ||
  conduct.stopsConstruction || conduct.obstructsConstruction ||
  conduct.stopsOperation || conduct.obstructsOperation

theorem obstructingConstructionAloneIsProhibited (conduct : Conduct)
    (h : conduct.obstructsConstruction = true) : prohibited conduct = true := by
  simp [prohibited, h]

example : prohibited ⟨false, false, false, true, false, false⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, true⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»


/- 《保山市乡村清洁条例》
保山市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
-/

namespace LocalLaw.«云南省».«保山市».«保山市乡村清洁条例».Extra2

/- 原文
第二条　本市除纳入城市综合管理区域以外的乡村垃圾、污水、废弃物的清扫、收集、处理等乡村清洁管理活动适用本条例。
-/

/- 全文。本市未纳入城市综合管理区域的乡村垃圾、污水和废弃物清扫、收集、处理等适用。 -/
def ruralCleaningScope2 (inCity ruralArea integratedUrbanManagement waste wastewater otherDiscard collecting sweeping treating : Bool) : Bool := inCity && ruralArea && !integratedUrbanManagement && (waste || wastewater || otherDiscard) && (collecting || sweeping || treating)
theorem ruralCleaningScope2Positive : ruralCleaningScope2 true true false false true false false false true = true := rfl
example : ruralCleaningScope2 true true false false true false false false true = true := rfl
example : ruralCleaningScope2 true true true true false false true true true = false := rfl

/- 原文
第十七条　乡村范围内的集贸市场、旅游景点、酒店等公共场所应当定期开展环境卫生保洁消杀工作，落实卫生防疫和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的措施。
-/

/- 行政管理义务。乡村公共场所需定期保洁消杀并落实卫生防疫及病媒生物防制措施。 -/
def ruralPublicHygiene17 (ruralArea publicSite regularCleaning hygienePrevention vectorControl : Bool) : Bool := ruralArea && publicSite && regularCleaning && hygienePrevention && vectorControl
theorem ruralPublicHygiene17Positive : ruralPublicHygiene17 true true true true true = true := rfl
example : ruralPublicHygiene17 true true true true true = true := rfl
example : ruralPublicHygiene17 true true false true true = false := rfl

end LocalLaw.«云南省».«保山市».«保山市乡村清洁条例».Extra2
