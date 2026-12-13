import Std

/- 《佳木斯市文明祭祀条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市文明祭祀条例»

/- 原文
第十条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
禁止焚烧、抛撒的区域由市人民政府根据实际情况依法合理划定，并向社会公布；根据社会发展情况作出调整。
-/

/- 第一款禁止区域内的行为。在划定的禁止区域内，焚烧或者抛撒祭祀用品均触发本款禁止 -/
inductive RitualAction where
  | burn | scatter | other

def ritualActionProhibited (inProhibitedArea : Bool) (action : RitualAction) : Bool :=
  match action with
  | .burn | .scatter => inProhibitedArea
  | .other => false

theorem eitherRitualActionInProhibitedArea (area : Bool) (action : RitualAction)
    (hArea : area = true) (hAction : action = .burn ∨ action = .scatter) :
    ritualActionProhibited area action = true := by
  cases hAction with
  | inl h => cases h; exact hArea
  | inr h => cases h; exact hArea

example : ritualActionProhibited true .scatter = true := rfl
example : ritualActionProhibited false .burn = false := rfl
example : ritualActionProhibited true .other = false := rfl

/- 原文
第十二条　制造、销售违反法律法规或者违背公序良俗的祭祀用品的，由民政部门会同市场监管部门依据相关法律法规处理。
祭祀用品仿制或者使用人民币图样的，依照人民币管理有关法律、行政法规给予处罚。
-/

/- 第一款联合处理的触发条件。制造或者销售祭祀用品时，用品违法或者违背公序良俗的，由民政部门会同市场监管部门处理 -/
def jointHandlingRequired (manufactures sells unlawful contraryToPublicOrder : Bool) :
    Bool :=
  (manufactures || sells) && (unlawful || contraryToPublicOrder)

theorem jointHandlingForUnlawfulRitualGoods
    (manufactures sells unlawful contraryToPublicOrder : Bool)
    (hActivity : (manufactures || sells) = true)
    (hGoods : (unlawful || contraryToPublicOrder) = true) :
    jointHandlingRequired manufactures sells unlawful contraryToPublicOrder = true := by
  unfold jointHandlingRequired
  rw [hActivity, hGoods]
  rfl

example : jointHandlingRequired false true false true = true := rfl
example : jointHandlingRequired false false true true = false := rfl
example : jointHandlingRequired true true false false = false := rfl

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市文明祭祀条例»
