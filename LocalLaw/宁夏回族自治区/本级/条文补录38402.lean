import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第八条（节选）　每年九月的最后一周为自治区“市容环境卫生活动周”。
市容环境卫生活动周
-/
-- 市容环境卫生活动周。是否属于相应月份最后一周由日历事实给定。
def sanitationWeek_788d88d6087e_8 (lastWeek : Bool) (month : Nat) : Bool :=
  month == 9 && lastWeek
theorem rule_788d88d6087e_8 : sanitationWeek_788d88d6087e_8 true 9 = true ∧ sanitationWeek_788d88d6087e_8 true 8 = false := by decide
example : sanitationWeek_788d88d6087e_8 true 9 = true := by decide
example : sanitationWeek_788d88d6087e_8 true 8 = false := by decide
example : sanitationWeek_788d88d6087e_8 false 9 = false := by decide

end LocalLaw.Supplement
