import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第五十二条（节选）　本条例所称“规划协调管控区”系依据《四川天府新区总体规划（2010—2030年）（2015年版）》划定的毗邻天府新区的现成都、眉山2市共24个乡镇（街道），总面积约1100平方公里。
规划协调管控区的划定
-/
-- 规划协调管控区的划定。以符合所引版本规划的毗邻区域为前提，核对两市乡镇街道总数，不将约数面积作硬边界。
def coordinatedArea_58ca21d3338a_52 (matchesPlan coversChengduAndMeishan : Bool) (townships : Nat) : Bool :=
  matchesPlan && coversChengduAndMeishan && townships == 24
theorem rule_58ca21d3338a_52 : coordinatedArea_58ca21d3338a_52 true true 24 = true ∧ coordinatedArea_58ca21d3338a_52 true true 23 = false := by decide
example : coordinatedArea_58ca21d3338a_52 true true 24 = true := by decide
example : coordinatedArea_58ca21d3338a_52 true true 23 = false := by decide
example : coordinatedArea_58ca21d3338a_52 true true 25 = false := by decide
example : coordinatedArea_58ca21d3338a_52 false true 24 = false := by decide
example : coordinatedArea_58ca21d3338a_52 true false 24 = false := by decide

end LocalLaw.Supplement
