import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十条（节选）　采石取土企业的采矿许可证有效期按照矿山建设规模，大型十年至三十年、中型五年至二十年、小型三年至十年。
采矿许可年限与建设规模
-/
-- 仅核采石取土企业的采矿证，规模已按建设标准认定。
def miningYears_def7f30fb3e0_10 (scale : String) (years : Nat) : Bool :=
  (scale == "大型" && decide (10 ≤ years ∧ years ≤ 30)) ||
    (scale == "中型" && decide (5 ≤ years ∧ years ≤ 20)) ||
    (scale == "小型" && decide (3 ≤ years ∧ years ≤ 10))
theorem rule_def7f30fb3e0_10 : miningYears_def7f30fb3e0_10 "大型" 30 = true ∧ miningYears_def7f30fb3e0_10 "小型" 11 = false := by decide
example : miningYears_def7f30fb3e0_10 "大型" 30 = true := by decide
example : miningYears_def7f30fb3e0_10 "中型" 5 = true := by decide
example : miningYears_def7f30fb3e0_10 "小型" 3 = true := by decide
example : miningYears_def7f30fb3e0_10 "小型" 11 = false := by decide
example : miningYears_def7f30fb3e0_10 "中型" 21 = false := by decide
example : miningYears_def7f30fb3e0_10 "大型" 9 = false := by decide
example : miningYears_def7f30fb3e0_10 "大型" 31 = false := by decide

end LocalLaw.Supplement
