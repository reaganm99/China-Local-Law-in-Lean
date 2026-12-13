import Std

/- 《太原市城市节约用水条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市节约用水条例»

/- 原文
第七条　城市用水总需求超过总供给能力时，为确保城市居民生活用水，经市人民政府批准，城市节约用水主管部门可以对部分用水单位采取限制用水和调整计划用水指标的措施。
-/

/- 城市用水限制措施。将总需求严格超过总供给能力、保障居民生活用水目的和市政府批准建模为主管部门对部分单位采取措施的条件 -/
def restrictionAllowed (demand supply : Nat) (protectResidents cityApproval : Bool) : Bool :=
  decide (supply < demand) && protectResidents && cityApproval

theorem restrictions_permitted {demand supply : Nat} (shortage : supply < demand) :
    restrictionAllowed demand supply true true = true := by
  simp [restrictionAllowed, shortage]

example : restrictionAllowed 101 100 true true = true := by decide
example : restrictionAllowed 100 100 true true = false := by decide
example : restrictionAllowed 101 100 true false = false := by decide
example : restrictionAllowed 101 100 false true = false := by decide

/- 原文
第十四条　对非居民用水实行超定额累进加价收费制度。超定额用水的，由城市节约用水主管部门定期核定。城市公共供水企业负责收取超定额加价水费。依照下列规定征收超定额用水加价水费：
（一）超出定额用水不足百分之二十的水量部分，按现行水价加一倍征收；
（二）超出定额用水百分之二十及以上不足百分之四十的，按现行水价加二倍征收；
（三）超出定额用水百分之四十及以上不足百分之六十的，按照现行水价加三倍征收；
（四）超出定额用水百分之六十及以上的，按现行水价加四倍征收。
对高耗能、高污染、产能严重过剩的限制类、淘汰类等行业用水实行严于前款规定的累进加价制度。
-/

/- 一般非居民超定额用水的累进加价分档。按超额水量所在档位与定额的比例确定该档加价倍数，比例用整数交叉相乘比较 -/
def surchargeAddition (quota excess : Nat) : Nat :=
  if 100 * excess < 20 * quota then 1
  else if 100 * excess < 40 * quota then 2
  else if 100 * excess < 60 * quota then 3
  else 4

theorem third_surcharge_band {quota excess : Nat}
    (lower : 40 * quota ≤ 100 * excess) (upper : 100 * excess < 60 * quota) :
    surchargeAddition quota excess = 3 := by
  have first : ¬ 100 * excess < 20 * quota := by omega
  have second : ¬ 100 * excess < 40 * quota := by omega
  simp [surchargeAddition, first, second, upper]

example : surchargeAddition 100 40 = 3 := by decide
example : surchargeAddition 100 60 ≠ 3 := by decide

end LocalLaw.«山西省».«太原市».«太原市城市节约用水条例»


/- 《太原市城市节约用水条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市节约用水条例».Extra15

/- 原文
第十五条　收取的超定额用水累进加价水费主要用于城市供水管网以及户表改造、完善计量设施、水质提升、用水单位节水技术改造、节水技术工艺推广等。
-/

/- 全文。收取的超定额累进水费主要用于列举管网计量水质及节水项目。 -/
def waterSurchargeUses15 (progressiveWaterCharge networkOrMeterReform meteringFacilities waterQuality conservationRetrofit conservingTechnologyPromotion : Bool) : Bool := progressiveWaterCharge && (networkOrMeterReform || meteringFacilities || waterQuality || conservationRetrofit || conservingTechnologyPromotion)
theorem waterSurchargeUses15Positive : waterSurchargeUses15 true false false false true false = true := rfl
example : waterSurchargeUses15 true false false false true false = true := rfl
example : waterSurchargeUses15 false false false false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城市节约用水条例».Extra15
