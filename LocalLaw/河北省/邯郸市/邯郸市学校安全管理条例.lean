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


/- 《邯郸市学校安全管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612815c8dc568d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市学校安全管理条例».Extra12

/- 原文
第十二条　学校每学期放假后第一周为安全工作隐患排查周；学校每学期开学后第一周和放假前最后一周为安全教育宣传周。
-/

/- 全文。开学后第一周及放假前最后一周为安全教育宣传周。 -/
def safetyEducationWeek12 (firstWeekAfterReturn lastWeekBeforeHoliday : Bool) : Bool := firstWeekAfterReturn || lastWeekBeforeHoliday
theorem safetyEducationWeek12Positive : safetyEducationWeek12 false true = true := rfl
example : safetyEducationWeek12 false true = true := rfl
example : safetyEducationWeek12 false false = false := rfl
def hazardInspectionWeek12 (isHoliday : Bool) (weekAfterHolidayStart : Nat) : Bool :=
  isHoliday && decide (weekAfterHolidayStart = 1)
example : hazardInspectionWeek12 true 1 = true := by decide
example : hazardInspectionWeek12 true 2 = false := by decide

/- 原文
第二十五条　在学校校园和周边50米范围内不得从事易燃、易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用活动，以及设立其他可能影响学校安全的场所或者设施。
-/

/- 禁止区域。校园及周边50米内禁止所列危险活动和设立危及学校安全场所设施。 -/
def prohibitedSchoolVicinity25 (onCampus coveredActivity : Bool) (distance : Nat) : Bool :=
  coveredActivity && (onCampus || decide (distance ≤ 50))
theorem schoolProtectionBoundary25 : prohibitedSchoolVicinity25 false true 50 = true := by decide
example : prohibitedSchoolVicinity25 true true 0 = true := by decide
example : prohibitedSchoolVicinity25 false true 51 = false := by decide

/- 原文
第三十九条　学生伤害事故的赔偿责任、范围和标准，依据《中华人民共和国侵权责任法》等有关法律、法规和国家的有关规定确定。
-/

/- 全文。学生伤害事故的赔偿责任、范围、标准转由有关法律、法规和国家规定确定。 -/
def injuryCompensationReferral39 (studentInjury compensationResponsibility compensationScope compensationStandard : Bool) : Bool := studentInjury && (compensationResponsibility || compensationScope || compensationStandard)
theorem injuryCompensationReferral39Positive : injuryCompensationReferral39 true false false true = true := rfl
example : injuryCompensationReferral39 true false false true = true := rfl
example : injuryCompensationReferral39 false true false false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市学校安全管理条例».Extra12
