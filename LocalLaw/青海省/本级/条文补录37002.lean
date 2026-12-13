import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十五条（节选）　采矿权使用费按照矿区范围的面积逐年缴纳，标准为每平方公里每年一千元；不足一平方公里的，按实际面积收费。
采矿权使用费不足一平方公里的计算
-/
-- 仅核不足一平方公里的正面积，面积取整平方米，年费使用千分之一元作单位，未作金额舍入。
def smallMine_06a1ef19c08b_35 (annual : Bool) (squareMetres feeMilliYuan : Nat) : Bool :=
  annual && decide (0 < squareMetres ∧ squareMetres < 1000000) && feeMilliYuan == squareMetres
theorem rule_06a1ef19c08b_35 : smallMine_06a1ef19c08b_35 true 500000 500000 = true ∧ smallMine_06a1ef19c08b_35 true 500000 1000000 = false := by decide
example : smallMine_06a1ef19c08b_35 true 500000 500000 = true := by decide
example : smallMine_06a1ef19c08b_35 true 999999 999999 = true := by decide
example : smallMine_06a1ef19c08b_35 true 500000 1000000 = false := by decide
example : smallMine_06a1ef19c08b_35 true 1000000 1000000 = false := by decide
example : smallMine_06a1ef19c08b_35 false 500000 500000 = false := by decide

end LocalLaw.Supplement
