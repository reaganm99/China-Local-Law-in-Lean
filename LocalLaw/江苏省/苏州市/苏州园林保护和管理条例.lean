import Std

/- 《苏州园林保护和管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2016-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州园林保护和管理条例»

/- 原文
第十七条　苏州园林及遗址的保护管理经费应当纳入各级人民政府的财政预算。园林和各有关部门应当积极筹集维修资金，经批准，可向社会募集，还可接受海内外团体和个人的捐赠和资助。园林收入应用于园林的保护和管理。
-/

/- 第十七条第二句。园林和有关部门筹集维修资金时，经批准可以向社会募集。 -/
def mayRaiseMaintenanceFundsFromPublic
    (isGardenOrConcernedDepartment forMaintenance approved : Bool) : Bool :=
  isGardenOrConcernedDepartment && forMaintenance && approved

theorem publicFundraisingWithApproval
    (isGardenOrConcernedDepartment forMaintenance : Bool) :
    mayRaiseMaintenanceFundsFromPublic isGardenOrConcernedDepartment forMaintenance true =
      (isGardenOrConcernedDepartment && forMaintenance) := by
  cases isGardenOrConcernedDepartment <;> cases forMaintenance <;> rfl

example : mayRaiseMaintenanceFundsFromPublic true true true = true := by decide
example : mayRaiseMaintenanceFundsFromPublic true true false = false := by decide
example : mayRaiseMaintenanceFundsFromPublic true false true = false := by decide

/- 原文
第二十一条　违反本条例第十三条第（一）、（二）项规定的，由园林主管部门责令其立即停止，恢复原状，追究有关责任人的责任，并对有关责任人处以三万元以下二千元以上的罚款。
违反第（三）、（四）项规定的，责令限期改正，并对责任人处以一万元以下二千元以上的罚款。
违反第（五）项规定的，责令限期拆除，恢复原状；造成损失的，对直接责任人处以损失金额一至三倍的罚款。
-/

/- 第二十一条罚款金额。金额以整元计。按第十三条所违反项次判断罚款金额范围。第五项须造成正金额损失，金额按损失额一至三倍计算；none 表示未造成损失。 -/
inductive GardenViolationCategory where
  | firstOrSecond
  | thirdOrFourth
  | fifth

def gardenFineWithinRange (category : GardenViolationCategory)
    (lossAmount : Option Nat) (fineAmount : Nat) : Prop :=
  match category with
  | .firstOrSecond => 2000 ≤ fineAmount ∧ fineAmount ≤ 30000
  | .thirdOrFourth => 2000 ≤ fineAmount ∧ fineAmount ≤ 10000
  | .fifth =>
    match lossAmount with
    | none => False
    | some loss => 0 < loss ∧ loss ≤ fineAmount ∧ fineAmount ≤ 3 * loss

theorem fifthViolationLossIsWithinFineRange (loss : Nat) (positive : 0 < loss) :
    gardenFineWithinRange .fifth (some loss) loss := by
  unfold gardenFineWithinRange
  omega

example : ¬ gardenFineWithinRange .fifth (some 0) 0 := by
  unfold gardenFineWithinRange
  decide
example : gardenFineWithinRange .fifth (some 2000) 6000 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .fifth (some 2000) 6001 := by
  unfold gardenFineWithinRange
  decide
example : gardenFineWithinRange .firstOrSecond none 30000 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .thirdOrFourth none 10001 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .fifth none 2000 := by
  unfold gardenFineWithinRange
  decide

end LocalLaw.«江苏省».«苏州市».«苏州园林保护和管理条例»
