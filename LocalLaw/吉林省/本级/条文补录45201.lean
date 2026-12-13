import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十五条（节选）　禁止在堤防和护堤地上开荒种地、开渠、钻探、打井、取土、采石、爆破、挖窖、建房（堤防管理房除外）、存放物料、放牧、葬坟、晒粮、挖筑鱼塘、开展集市贸易（城区堤路结合的堤防除外）、开采地下资源、进行考古发掘以及其他影响堤防安全的活动。
堤防建房与集市活动的两项除外
-/
-- 仅译建房和集市贸易，管理房例外仅用于建房，城区堤路结合的堤防例外仅用于集市。
def appliesTo_01dab53e3469_15 (onLevee onProtectedLand buildingHouse leveeManagementHouse holdingMarket urbanRoadAndLevee : Bool) : Bool :=
  (onLevee || onProtectedLand) && ((buildingHouse && !leveeManagementHouse) || (holdingMarket && !urbanRoadAndLevee))
theorem rule_01dab53e3469_15 : appliesTo_01dab53e3469_15 false true false false true false = true ∧ appliesTo_01dab53e3469_15 false false false false true false = false := by decide
example : appliesTo_01dab53e3469_15 false true false false true false = true := by decide
example : appliesTo_01dab53e3469_15 false true true false false false = true := by decide
example : appliesTo_01dab53e3469_15 true false false false true false = true := by decide
example : appliesTo_01dab53e3469_15 true false true false false false = true := by decide
example : appliesTo_01dab53e3469_15 false false false false true false = false := by decide
example : appliesTo_01dab53e3469_15 false true false false false false = false := by decide
example : appliesTo_01dab53e3469_15 false true true true false false = false := by decide
example : appliesTo_01dab53e3469_15 false true false false true true = false := by decide

end LocalLaw.Supplement
