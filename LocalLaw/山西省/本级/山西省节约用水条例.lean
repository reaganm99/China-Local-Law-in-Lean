import Std

/- 《山西省节约用水条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
-/

namespace LocalLaw.«山西省».«本级».«山西省节约用水条例»

/- 原文
第十七条　列入国家、省、市三级重点监控用水单位名录的用水单位，应当定期开展水平衡测试。
未列入国家、省、市三级重点监控用水单位名录的用水单位有下列情形之一，应当及时开展水平衡测试：
（一）实际用水量超过计划用水量一定比例的；
（二）实际单位用水量超过用水定额的；
（三）实际用水情况发生异常变化的。
用水单位应当根据水平衡测试结果制定节水方案和措施，实施节水改造。
-/

/- 水平衡测试的触发和时效。重点监控名录内单位定期测试；名录外单位在实际用水量超过计划规定比例、实际单位用水量超过定额或用水异常任一情形下及时测试 -/
inductive WaterBalanceTest where
  | periodic
  | prompt
  | noTrigger
  deriving DecidableEq

def waterBalanceTest (listed abovePlanThreshold aboveUnitQuota abnormalUse : Bool) :
    WaterBalanceTest :=
  if listed then .periodic
  else if abovePlanThreshold || aboveUnitQuota || abnormalUse then .prompt
  else .noTrigger

theorem unlistedAbnormalUseRequiresPromptTest (abovePlanThreshold aboveUnitQuota : Bool) :
    waterBalanceTest false abovePlanThreshold aboveUnitQuota true = .prompt := by
  simp [waterBalanceTest]

example : waterBalanceTest true false false false = .periodic := by decide
example : waterBalanceTest false false true false = .prompt := by decide
example : waterBalanceTest false false false false ≠ .prompt := by decide

/- 原文
第十八条　建设需要取水的地热能开发利用项目，应当对取水和回灌进行计量，实行同一含水层等量取水和回灌，不得对地下水造成污染。
-/

/- 需取水的地热项目的用水合规。项目须对取水和回灌分别计量，并满足同一含水层、取灌等量且不造成地下水污染 -/
def geothermalWaterComplies (withdrawalMetered rechargeMetered sameAquifer pollutes : Bool)
    (withdrawalVolume rechargeVolume : Nat) : Prop :=
  withdrawalMetered = true ∧ rechargeMetered = true ∧ sameAquifer = true ∧
    withdrawalVolume = rechargeVolume ∧ pollutes = false

theorem unequalGeothermalVolumesFail (withdrawalMetered rechargeMetered sameAquifer pollutes : Bool)
    (withdrawal recharge : Nat) (unequal : withdrawal ≠ recharge) :
    ¬ geothermalWaterComplies withdrawalMetered rechargeMetered sameAquifer pollutes withdrawal recharge := by
  intro compliance
  exact unequal compliance.2.2.2.1

example : geothermalWaterComplies true true true false 100 100 := by
  unfold geothermalWaterComplies
  decide
example : ¬ geothermalWaterComplies true true false false 100 100 := by
  unfold geothermalWaterComplies
  decide

end LocalLaw.«山西省».«本级».«山西省节约用水条例»
