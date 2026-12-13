import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十三条（节选）　凡属两个以上单位共有或同山共脊房产的修缮，是产权单位的共同责任，修缮费用合理负担。
产权单位共同修缮责任
-/
-- 产权单位共同修缮责任。限定两个以上单位共有或同山共脊的房产。
def repairDuty_3cb78e362f64_33 (shared sameRidge : Bool) (owners : Nat) : Bool :=
  decide (2 ≤ owners) && (shared || sameRidge)
theorem rule_3cb78e362f64_33 : repairDuty_3cb78e362f64_33 true false 2 = true ∧ repairDuty_3cb78e362f64_33 true false 1 = false := by decide
example : repairDuty_3cb78e362f64_33 true false 2 = true := by decide
example : repairDuty_3cb78e362f64_33 false true 2 = true := by decide
example : repairDuty_3cb78e362f64_33 true false 1 = false := by decide
example : repairDuty_3cb78e362f64_33 false false 3 = false := by decide

end LocalLaw.Supplement
