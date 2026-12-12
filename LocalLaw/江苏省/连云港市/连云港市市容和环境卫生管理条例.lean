import Std

/- 《连云港市市容和环境卫生管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市市容和环境卫生管理条例»

/- 原文
第十六条　主要街道两侧和重点地区的临街建筑物的屋顶、阳台和窗外不得堆放、吊挂、晾晒有碍市容的物品，平台、阳台内堆放的物品不得超出护栏的高度。
-/

/- 平台、阳台内堆放物的高度限制。在条文适用的临街建筑范围内，平台、阳台内堆放的物品不得高出护栏。 -/
def stackWithinRailing (stackHeight railingHeight : Nat) : Prop :=
  stackHeight ≤ railingHeight

theorem stackHeightBoundary (stackHeight railingHeight : Nat) :
    ¬ stackWithinRailing stackHeight railingHeight ↔ railingHeight < stackHeight := by
  exact Nat.not_le

example : stackWithinRailing 90 90 := by unfold stackWithinRailing; decide
example : ¬ stackWithinRailing 91 90 := by unfold stackWithinRailing; decide

/- 原文
第四十一条　饲养宠物、信鸽，投喂犬、猫等动物，应当保持环境整洁，不得影响周围环境卫生。对宠物在道路和其他公共场地产生的粪便等垃圾，饲养人应当即时清除。
-/

/- 饲养人即时清除宠物垃圾。饲养人应即时清除宠物在道路和其他公共场地产生的粪便等垃圾。 -/
inductive PetWasteLocation where
  | road
  | otherPublicPlace
  | elsewhere
  deriving DecidableEq

def immediatePetWasteCleanup (location : PetWasteLocation) (petWaste : Bool) : Bool :=
  match location with
  | .road | .otherPublicPlace => petWaste
  | .elsewhere => false

theorem publicPetWasteTrigger (location : PetWasteLocation) (petWaste : Bool) :
    immediatePetWasteCleanup location petWaste = true ↔
      petWaste = true ∧
        (location = .road ∨ location = .otherPublicPlace) := by
  cases location <;> cases petWaste <;> decide

example : immediatePetWasteCleanup .road true = true := by decide
example : immediatePetWasteCleanup .otherPublicPlace true = true := by decide
example : immediatePetWasteCleanup .elsewhere true = false := by decide
example : immediatePetWasteCleanup .road false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市市容和环境卫生管理条例»
