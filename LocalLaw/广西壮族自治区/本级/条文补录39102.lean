import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十条（节选）　因交通事故伤亡的经常居住地在城镇的农村居民，其残疾赔偿金、死亡赔偿金按城镇居民人均可支配收入标准计算，其被扶养人生活费按城镇居民人均消费性支出标准计算。
赔偿标准和项目配对
-/
-- 赔偿标准和项目配对。被扶养人生活费按城镇人均消费性支出，另两项赔偿金按城镇人均可支配收入。
def compensationBasis_2ae4e0e4396f_50 (urbanResidence ruralResident crashInjuryOrDeath dependentExpense incomeBasis : Bool)  : Bool :=
  urbanResidence && ruralResident && crashInjuryOrDeath && (incomeBasis == !dependentExpense)
theorem rule_2ae4e0e4396f_50 : compensationBasis_2ae4e0e4396f_50 true true true false true = true ∧ compensationBasis_2ae4e0e4396f_50 true true true false false = false := by decide
example : compensationBasis_2ae4e0e4396f_50 true true true false true = true := by decide
example : compensationBasis_2ae4e0e4396f_50 true true true true false = true := by decide
example : compensationBasis_2ae4e0e4396f_50 true true true false false = false := by decide
example : compensationBasis_2ae4e0e4396f_50 true true true true true = false := by decide
example : compensationBasis_2ae4e0e4396f_50 false true true true false = false := by decide

end LocalLaw.Supplement
