import Std

/- 《辽宁省矿产资源管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-03-29，施行日 2024-03-29
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省矿产资源管理条例»

/- 原文
第四十一条　连续两年不能完成自然资源主管部门核定的“三率”指标的矿山企业，其应缴纳的矿产资源补偿费的开采回采率系数提高为1至1.5，并处以相当于矿产资源损失价值50％的罚款，最多不超过10万元。
-/

/- 补偿费系数和行政罚款。连续两年未完成核定三率指标时，系数提高为一至一点五，按损失价值的一半罚款，最高十万元。 -/
def rateAdjustmentRequired (previousYearMissed currentYearMissed : Bool) : Bool :=
  previousYearMissed && currentYearMissed

def adjustedCoefficientAllowed (coefficientHundredths : Nat) : Prop :=
  100 ≤ coefficientHundredths ∧ coefficientHundredths ≤ 150

/-- 损失价值以元计，罚款以半元为单位以保留精确的半数。 -/
def ratePenaltyInHalfYuan (lossYuan : Nat) : Nat :=
  min lossYuan 200000

theorem fineAtOrAboveThreshold (lossYuan : Nat) (threshold : 200000 ≤ lossYuan) :
    ratePenaltyInHalfYuan lossYuan = 200000 := by
  exact Nat.min_eq_right threshold

example : rateAdjustmentRequired true true = true ∧ ratePenaltyInHalfYuan 90001 = 90001 := by decide
example : rateAdjustmentRequired false true = false ∧ ¬ adjustedCoefficientAllowed 151 := by
  unfold adjustedCoefficientAllowed
  decide

/- 原文
第四十九条　上级自然资源主管部门应当对下级自然资源主管部门的行政行为进行监督，对下级自然资源主管部门不适当的或违法的行政行为有权改变或撤销；对下级自然资源主管部门应作出行政处罚而未作出行政处罚的，上级自然资源主管部门应责令改正或直接实施行政处罚。
-/

/- 上级自然资源主管部门监督。不适当或违法的行政行为可以改变或撤销，应处罚而未处罚的须责令改正或直接实施行政处罚。 -/
def mayChangeOrRevoke (inappropriate unlawful : Bool) : Bool :=
  inappropriate || unlawful

def mustOrderCorrectionOrImposePenalty (penaltyRequired penaltyImposed : Bool) : Bool :=
  penaltyRequired && !penaltyImposed

theorem noOmissionAfterPenalty (penaltyRequired : Bool) :
    mustOrderCorrectionOrImposePenalty penaltyRequired true = false := by
  simp [mustOrderCorrectionOrImposePenalty]

example : mayChangeOrRevoke true false = true ∧ mustOrderCorrectionOrImposePenalty true false = true := by decide
example : mayChangeOrRevoke false false = false ∧ mustOrderCorrectionOrImposePenalty false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省矿产资源管理条例»
