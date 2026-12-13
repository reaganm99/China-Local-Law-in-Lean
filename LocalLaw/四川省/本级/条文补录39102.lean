import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十九条（节选）　违反本条例第四十二条、第四十三条规定的经营者，对所造成损失的赔偿标准为消费者的直接损失和可得利益损失。直接损失包括已购买、使用农业生产资料和接受的农业生产技术服务的费用；可得利益按当地相同种植业、养殖业的相同情况前三年收入平均数计算。
直接损失加前三年可得利益均值
-/
-- 直接损失加前三年可得利益均值。第四十二、四十三条适用及当地同业同情形另核，金额同单位，交叉相乘避免舍入。
def compensationLoss_4ba3cd5029e6_69 (coveredViolation comparable : Bool) (direct yearOne yearTwo yearThree total : Nat) : Bool :=
  coveredViolation && comparable && decide (3 * total = 3 * direct + yearOne + yearTwo + yearThree)
theorem rule_4ba3cd5029e6_69 : compensationLoss_4ba3cd5029e6_69 true true 60 30 60 90 120 = true ∧ compensationLoss_4ba3cd5029e6_69 true true 60 30 60 90 119 = false := by decide
example : compensationLoss_4ba3cd5029e6_69 true true 60 30 60 90 120 = true := by decide
example : compensationLoss_4ba3cd5029e6_69 true true 60 30 60 90 119 = false := by decide
example : compensationLoss_4ba3cd5029e6_69 true false 60 30 60 90 120 = false := by decide

end LocalLaw.Supplement
