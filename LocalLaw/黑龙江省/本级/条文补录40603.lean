import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十六条（节选）　窃电金额按照窃电量和国家规定的电价确定。窃电量＝窃电日数×日窃电时间×窃电设备容量窃电金额＝窃电量×国家规定的电价＋国家规定的其他应收费用
窃电金额的费用核算
-/
-- 窃电金额的费用核算。按精确整单位输入天数、日时长、设备容量、国家规定电价、国家规定的其他应收费用，计量单位相配且无舍入。
def chargeForPower_ad98c66443ab_16 (days hoursPerDay capacity price extras total : Nat) : Bool :=
  total == days * hoursPerDay * capacity * price + extras
theorem rule_ad98c66443ab_16 : chargeForPower_ad98c66443ab_16 2 3 5 4 7 127 = true ∧ chargeForPower_ad98c66443ab_16 2 3 5 4 7 120 = false := by decide
example : chargeForPower_ad98c66443ab_16 2 3 5 4 7 127 = true := by decide
example : chargeForPower_ad98c66443ab_16 1 1 1 2 1 3 = true := by decide
example : chargeForPower_ad98c66443ab_16 2 3 5 4 7 120 = false := by decide
example : chargeForPower_ad98c66443ab_16 2 3 5 4 7 126 = false := by decide

end LocalLaw.Supplement
