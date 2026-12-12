import Std

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
扬州市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市蜀冈-瘦西湖风景名胜区保护条例»

/- 原文
第八条　风景名胜区规划包括总体规划和详细规划，是风景名胜区进行保护、建设、利用、管理的依据。
风景名胜区规划依据国土空间总体规划，按照国务院《风景名胜区条例》的规定，结合瘦西湖景区、蜀冈景区、唐子城景区、宋夹城景区、绿杨村景区不同的保护要求编制，并依法报送审批。
风景名胜区总体规划和详细规划报送审批前，应当经市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理，有关研究处理情况应当及时向市人民代表大会常务委员会报告。
-/

/- 风景名胜区总体规划、详细规划报批前的审议。风景名胜区总体规划和详细规划报送审批前均应经市人大常委会审议。 -/
inductive ScenicPlanningKind where
  | overall
  | detailed
  | other
  deriving DecidableEq

def satisfiesPriorDeliberation (kind : ScenicPlanningKind) (deliberatedBeforeSubmission : Bool) : Bool :=
  match kind with
  | .overall | .detailed => deliberatedBeforeSubmission
  | .other => true

theorem coveredPlanningSubmissionNeedsPriorDeliberation
    (kind : ScenicPlanningKind) (deliberated : Bool)
    (covered : kind = .overall ∨ kind = .detailed) :
    satisfiesPriorDeliberation kind deliberated = true ↔ deliberated = true := by
  rcases covered with rfl | rfl <;> rfl

example : satisfiesPriorDeliberation .overall true = true := by decide
example : satisfiesPriorDeliberation .detailed false = false := by decide

/- 原文
第二十二条　瘦西湖及其相关水系的水位应当维持在合理范围内。风景名胜区管委会应当与水利部门建立即时对接机制，水位不足或者超出范围时，水利部门应当在保证防汛抗旱安全的前提下及时进行水位调节。
-/

/- 瘦西湖及相关水系水位调节。水位不足或超出合理范围时，水利部门应在保证防汛抗旱安全的前提下及时调节。模型以合理上下限表示水位范围。 -/
def timelyWaterLevelAdjustmentRequired (lower upper level : Int)
    (floodAndDroughtSafety : Prop) : Prop :=
  floodAndDroughtSafety ∧ (level < lower ∨ upper < level)

theorem adjustmentAtBelowRangeIffFloodAndDroughtSafety (lower upper level : Int)
    (safety : Prop) (below : level < lower) :
    timelyWaterLevelAdjustmentRequired lower upper level safety ↔ safety := by
  constructor
  · exact fun obligation => obligation.1
  · exact fun safe => ⟨safe, Or.inl below⟩

example : timelyWaterLevelAdjustmentRequired 10 15 16 True := by
  unfold timelyWaterLevelAdjustmentRequired
  decide
example : ¬ timelyWaterLevelAdjustmentRequired 10 15 9 False := by
  unfold timelyWaterLevelAdjustmentRequired
  decide
example : ¬ timelyWaterLevelAdjustmentRequired 10 15 15 True := by
  unfold timelyWaterLevelAdjustmentRequired
  decide

end LocalLaw.«江苏省».«扬州市».«扬州市蜀冈-瘦西湖风景名胜区保护条例»
