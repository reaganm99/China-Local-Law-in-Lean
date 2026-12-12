import Std

/-
《北京城市副中心条例》 · 2026年1月29日通过，2026年5月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
-/

namespace LocalLaw.«北京市».«城市副中心»

/- 原文
第二十二条　城市副中心应当规范划拨建设用地使用权出租管理。以划拨方式取得建设用地使用权的公共公益类设施，在不改变主导功能且满足规划要求的前提下，可以根据实际需要，将部分建设用地使用权连同地上建筑物、其他附着物进行出租，并按照一定比例上缴租金中所含土地收益，纳入政府土地收入管理，具体上缴比例由城市副中心管理委员会评估确定。
-/

-- 限于拟按本条出租部分划拨用地使用权及随附建筑物、附着物的公共公益类设施。
-- 仅建模出租条件，租金中土地收益的上缴另由条文规定。
@[reducible]
def rentalConditions (actualNeed preservesMainUse meetsPlanning : Bool) : Prop :=
  actualNeed = true ∧ preservesMainUse = true ∧ meetsPlanning = true

theorem leaseFailsWithoutPlanningCompliance (actualNeed preservesMainUse : Bool) :
    ¬ rentalConditions actualNeed preservesMainUse false := by
  simp [rentalConditions]

example : rentalConditions true true true := by decide
example : ¬ rentalConditions true false true := by decide
example : ¬ rentalConditions false true true := by decide

end LocalLaw.«北京市».«城市副中心»
