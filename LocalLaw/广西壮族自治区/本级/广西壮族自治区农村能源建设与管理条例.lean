import Std

/- 《广西壮族自治区农村能源建设与管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村能源建设与管理条例»

/- 原文
第十三条　对没有国家和行业标准而又需要在自治区范围内统一标准的农村能源设备、器材和工程技术，应当制定自治区地方标准。地方标准由自治区质量技术监督部门组织制定和发布。
-/

/- 自治区农村能源设备、器材和工程技术地方标准。国家和行业标准均缺失，且有自治区内统一标准的需要时，应当制定自治区地方标准。 -/
def localStandardRequired (nationalStandard industryStandard uniformityNeeded : Bool) : Bool :=
  !nationalStandard && !industryStandard && uniformityNeeded

theorem industryStandardPreventsLocalStandardRequirement
    (nationalStandard uniformityNeeded : Bool) :
    localStandardRequired nationalStandard true uniformityNeeded = false := by
  cases nationalStandard <;> rfl

example : localStandardRequired false false true = true := rfl
example : localStandardRequired false false false = false := rfl

/- 原文
第十八条　兴建下列农村能源工程，其技术方案须经县级以上农村能源主管部门审核：
（一）单池容积50立方米以上的沼气工程；
（二）日供气量300立方米以上的秸秆气化工程；
（三）5千瓦以上10千瓦以下的微型水电站。
各级农村能源主管部门对上述工程技术方案进行审核时，不得收取费用。
-/

/- 兴建三类农村能源工程的技术方案审核。沼气工程按单池容积计算，秸秆气化工程按日供气量计算，微型水电站按功率区间计算。模型使用整数升、整数升每日和整数瓦；审核由县级以上农村能源主管部门负责。 -/
inductive RuralEnergyProject where
  | biogas (singleTankVolumeLitres : Nat)
  | strawGasification (dailyGasSupplyLitres : Nat)
  | microHydropower (ratedPowerWatts : Nat)
  | other

def technicalReviewRequired : RuralEnergyProject → Prop
  | .biogas volumeLitres => 50000 ≤ volumeLitres
  | .strawGasification supplyLitres => 300000 ≤ supplyLitres
  | .microHydropower powerWatts => 5000 ≤ powerWatts ∧ powerWatts ≤ 10000
  | .other => False

theorem reviewIncludesAllThresholdEndpoints :
    technicalReviewRequired (.biogas 50000) ∧
    technicalReviewRequired (.strawGasification 300000) ∧
    technicalReviewRequired (.microHydropower 5000) ∧
    technicalReviewRequired (.microHydropower 10000) := by
  simp only [technicalReviewRequired]
  decide

example : technicalReviewRequired (.microHydropower 7500) := by
  unfold technicalReviewRequired
  decide

example : ¬ technicalReviewRequired (.microHydropower 10001) := by
  unfold technicalReviewRequired
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村能源建设与管理条例»
