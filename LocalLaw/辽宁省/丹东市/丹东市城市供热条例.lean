import Std

/- 《丹东市城市供热条例》
丹东市人民代表大会常务委员会 · 索引公布日 2018-10-17，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市城市供热条例»

/- 原文
第二十四条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证用户的卧室、起居室（厅）和卫生间温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。
非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
-/

/- 第一款所列三个房间的全天温度义务。在供热期内，且无不可抗力和用户原因时，以各房间全天最低温度比较十八度下限 -/
def minimumTemperatureRule (heatingSeason forceMajeure userCause : Bool)
    (bedroom livingRoom bathroom : Nat) : Prop :=
  (heatingSeason = true ∧ forceMajeure = false ∧ userCause = false) →
    18 ≤ bedroom ∧ 18 ≤ livingRoom ∧ 18 ≤ bathroom

theorem coveredRoomsEachMeetMinimum (bedroom livingRoom bathroom : Nat)
    (h : minimumTemperatureRule true false false bedroom livingRoom bathroom) :
    18 ≤ bedroom ∧ 18 ≤ livingRoom ∧ 18 ≤ bathroom :=
  h ⟨rfl, rfl, rfl⟩

example : minimumTemperatureRule true false false 18 19 18 := by
  unfold minimumTemperatureRule
  decide
example : ¬ minimumTemperatureRule true false false 18 19 17 := by
  unfold minimumTemperatureRule
  decide
example : minimumTemperatureRule true true false 17 17 17 := by
  unfold minimumTemperatureRule
  decide

/- 原文
第三十七条　市人民政府根据实际情况，可以决定对暂停供热的用户收取供热设施运行基础费，但不得超过按照供热面积交纳热费总额的百分之十五。
-/

/- 暂停供热用户的运行基础费。收取以用户暂停供热和市政府决定为前提，基础费与按面积热费总额按百分之十五比较 -/
def pausedHeatingFeeWithinRule (paused cityDecision : Bool) (total fee : Nat) : Prop :=
  paused = true ∧ cityDecision = true ∧ 100 * fee ≤ 15 * total

theorem chargeRespectsFifteenPercentCap (paused cityDecision : Bool) (total fee : Nat)
    (h : pausedHeatingFeeWithinRule paused cityDecision total fee) :
    100 * fee ≤ 15 * total :=
  h.2.2

example : pausedHeatingFeeWithinRule true true 2000 300 := by
  unfold pausedHeatingFeeWithinRule
  decide
example : ¬ pausedHeatingFeeWithinRule true true 2000 301 := by
  unfold pausedHeatingFeeWithinRule
  decide
example : ¬ pausedHeatingFeeWithinRule true false 2000 300 := by
  unfold pausedHeatingFeeWithinRule
  decide

end LocalLaw.«辽宁省».«丹东市».«丹东市城市供热条例»
