import Std

/- 《邯郸市学校安全管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612815c8dc568d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市学校安全管理条例»

/- 原文
第四条　各级人民政府对本行政区域内学校的安全工作负有领导、协调、监督、检查的职责，应当将学校安全工作纳入社会治安综合治理和安全生产目标责任制；对在学校安全工作中成绩显著或做出突出贡献的单位和个人，应当给予表彰、奖励。
-/

/- 学校安全工作表彰奖励。成绩显著或贡献突出任一条件触发政府表彰奖励义务 -/
def recognitionRequired (significantAchievement outstandingContribution : Bool) : Bool :=
  significantAchievement || outstandingContribution

theorem outstandingContributionSuffices (significantAchievement : Bool) :
    recognitionRequired significantAchievement true = true := by
  cases significantAchievement <;> rfl

example : recognitionRequired true false = true := rfl
example : recognitionRequired false false = false := rfl

/- 原文
第四十三条　鼓励和提倡学生自愿参加意外伤害保险。学校可以为学生参加意外伤害保险提供便利条件，但不得从中收取任何费用。
-/

/- 学校为学生自愿参保提供便利时的费用。学校可为学生自愿参加意外伤害保险提供便利，提供便利时不得从中收取费用 -/
def violatesFacilitationFeeRule (schoolFacilitates : Bool) (feeCollected : Nat) : Prop :=
  schoolFacilitates = true ∧ 0 < feeCollected

theorem chargeWhenFacilitatingIsProhibited (feeCollected : Nat) (positive : 0 < feeCollected) :
    violatesFacilitationFeeRule true feeCollected :=
  ⟨rfl, positive⟩

example : violatesFacilitationFeeRule true 1 := by
  unfold violatesFacilitationFeeRule
  decide

example : ¬ violatesFacilitationFeeRule true 0 := by
  unfold violatesFacilitationFeeRule
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市学校安全管理条例»
