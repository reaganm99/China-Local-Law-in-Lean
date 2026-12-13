import Std

/- 《重庆市绿化条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
-/

namespace LocalLaw.«重庆市».«重庆市绿化条例»

/- 原文
第十二条　城市绿化应保持历史特征和自然风貌，提倡立体绿化和家庭绿化，讲究绿化艺术。城市园林绿化用地面积占城市建设用地面积的规划指标，新开发区不得低于百分之三十，旧城改造区不得低于百分之二十五。
-/

/- 新开发区和旧城改造区规划指标。新开发区园林绿化占比至少百分之三十，旧城改造区至少百分之二十五。 -/
def meetsGreenSpaceMinimum (newArea : Bool) (percent : Nat) : Prop :=
  (if newArea then 30 else 25) ≤ percent

theorem intermediateShareMeetsOldAreaMinimum (percent : Nat)
    (oldMinimum : 25 ≤ percent) (belowNewMinimum : percent < 30) :
    meetsGreenSpaceMinimum false percent ∧ ¬ meetsGreenSpaceMinimum true percent :=
  ⟨oldMinimum, Nat.not_le_of_gt belowNewMinimum⟩

example : meetsGreenSpaceMinimum true 30 := by unfold meetsGreenSpaceMinimum; decide
example : ¬ meetsGreenSpaceMinimum false 24 := by unfold meetsGreenSpaceMinimum; decide

/- 原文
第二十四条　任何单位和个人不得擅自占用林地、园林绿地和苗圃。确需占用的，须经有关主管机关同意，依法办理占地手续，并按规定给予补偿。因用地造成树木损毁的，应向树木所有者赔偿损失。
经批准在林地内取土、采石、开挖、堆积物品等需要临时使用林地的，临时使用林地期满后一年内，用地单位或者个人应当依法恢复植被和林业生产条件。
-/

/- 第一款确需占用绿化用地。确需占用时须经主管机关同意、依法办理占地手续，并按规定给予补偿。 -/
def meetsOccupationConditions (necessary consent procedure compensation : Bool) : Bool :=
  necessary && consent && procedure && compensation

theorem missingCompensationBlocksOccupation :
    meetsOccupationConditions true true true false = false := rfl

example : meetsOccupationConditions true true true true = true := rfl
example : meetsOccupationConditions true false true true = false := rfl

/- 原文
第二十七条　违反本条例第二十五条的规定，擅自批准砍伐古树名木和天然原生珍贵树木的，追缴树木或其变卖所得，对擅自批准砍伐的人员处以一千元以下罚款，对擅自批准砍伐的单位处以五万元以下罚款。
-/

/- 擅自批准砍伐的罚款上限。对适用本条的擅自批准行为，人员罚款上限为一千元，单位为五万元。 -/
def withinFineCap (organization : Bool) (amount : Nat) : Prop :=
  amount ≤ (if organization then 50000 else 1000)

theorem unitMaximumExceedsIndividualMaximum :
    withinFineCap true 50000 ∧ ¬ withinFineCap false 50000 := by
  unfold withinFineCap
  decide

example : withinFineCap false 1000 := by unfold withinFineCap; decide
example : ¬ withinFineCap true 50001 := by unfold withinFineCap; decide

end LocalLaw.«重庆市».«重庆市绿化条例»


/- 《重庆市绿化条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
-/

namespace LocalLaw.«重庆市».«本级».«重庆市绿化条例».Extra32

/- 原文
第三十二条　本条例所界定数量有以下、以上的，均含本数。
-/

/- 含本数规则。本条例的以下、以上均含本数。 -/
def greeningCountBound (isMinimum : Bool) (value boundary : Nat) : Bool :=
  if isMinimum then decide (boundary ≤ value) else decide (value ≤ boundary)
theorem greeningCountIncludesBoundary (boundary : Nat) :
    greeningCountBound true boundary boundary = true ∧ greeningCountBound false boundary boundary = true := by
  simp [greeningCountBound]
example : greeningCountBound true 3 3 = true := by decide
example : greeningCountBound true 2 3 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市绿化条例».Extra32
