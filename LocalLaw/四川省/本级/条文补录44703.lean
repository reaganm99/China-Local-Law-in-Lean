import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十八条（节选）　对废弃放射源，使用单位应当在终止使用之日起三个月内根据回收承诺书返回原生产单位、原出口方或者送交放射性废物集中贮存单位；
废弃放射源返还的承诺书期限
-/
-- 废弃放射源返还的承诺书期限。仅译使用单位按承诺书返还原生产单位或原出口方时的时间条件，以终止使用日起实际相对月数检查整月边界，集中贮存及不能返还另计。
def returnTimeLimit_a693e8884dc3_18 (accordingToCommitment originalProducer originalExporter : Bool) (months : Nat) : Bool :=
  accordingToCommitment && (originalProducer || originalExporter) && decide (months ≤ 3)
theorem rule_a693e8884dc3_18 : returnTimeLimit_a693e8884dc3_18 true true false 0 = true ∧ returnTimeLimit_a693e8884dc3_18 true false true 4 = false := by decide
example : returnTimeLimit_a693e8884dc3_18 true true false 0 = true := by decide
example : returnTimeLimit_a693e8884dc3_18 true false true 3 = true := by decide
example : returnTimeLimit_a693e8884dc3_18 true false true 4 = false := by decide
example : returnTimeLimit_a693e8884dc3_18 true false false 2 = false := by decide
example : returnTimeLimit_a693e8884dc3_18 false true false 1 = false := by decide

end LocalLaw.Supplement
