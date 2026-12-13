import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四条（节选）　星云湖最高运行水位为1723.35米（1985国家高程基准，下同），最低运行水位为1721.65米。
星云湖运行水位区间
-/
-- 星云湖运行水位区间。按一九八五国家高程基准以厘米无舍入表示，限最高和最低两项。
def lakeLevel_ca9129c41251_4 (uses1985Datum : Bool) (centimeters : Nat) : Bool :=
  uses1985Datum && decide (172165 ≤ centimeters) && decide (centimeters ≤ 172335)
theorem rule_ca9129c41251_4 : lakeLevel_ca9129c41251_4 true 172165 = true ∧ lakeLevel_ca9129c41251_4 true 172164 = false := by decide
example : lakeLevel_ca9129c41251_4 true 172165 = true := by decide
example : lakeLevel_ca9129c41251_4 true 172335 = true := by decide
example : lakeLevel_ca9129c41251_4 true 172164 = false := by decide
example : lakeLevel_ca9129c41251_4 true 172336 = false := by decide
example : lakeLevel_ca9129c41251_4 false 172250 = false := by decide

end LocalLaw.Supplement
