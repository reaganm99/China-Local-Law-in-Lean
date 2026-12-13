import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十三条（节选）　有选举权和被选举权的村民的出生日期以身份证或者户籍登记为准，计算年龄的时间截止到选举日。
村民年龄计算日期及出生日期依据
-/
-- 核对有两项选举权利的村民的出生日期依据和年龄计算截止日，日期编号由外部提供。
def villagerAge_444f7ceef8f3_13 (eligible : Bool) (source : String) (cutoff electionDate : Nat) : Bool :=
  eligible && (source == "身份证" || source == "户籍登记") && cutoff == electionDate
theorem rule_444f7ceef8f3_13 : villagerAge_444f7ceef8f3_13 true "身份证" 8 8 = true ∧ villagerAge_444f7ceef8f3_13 true "身份证" 7 8 = false := by decide
example : villagerAge_444f7ceef8f3_13 true "身份证" 8 8 = true := by decide
example : villagerAge_444f7ceef8f3_13 true "户籍登记" 8 8 = true := by decide
example : villagerAge_444f7ceef8f3_13 true "身份证" 7 8 = false := by decide
example : villagerAge_444f7ceef8f3_13 false "身份证" 8 8 = false := by decide
example : villagerAge_444f7ceef8f3_13 true "其他" 8 8 = false := by decide

end LocalLaw.Supplement
