import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十八条（节选）　技术交易的价款、报酬或使用费及其支付方式，由技术交易各方协商议定。
技术交易费款及支付方式
-/
-- 协商议定须由本交易各方完成，金额与支付方式分开核对。
def technologyBill_67b1e7f64844_18 (fee : String) (amountAgreed paymentAgreed : Bool) : Bool :=
  (fee == "价款" || fee == "报酬" || fee == "使用费") && amountAgreed && paymentAgreed
theorem rule_67b1e7f64844_18 : technologyBill_67b1e7f64844_18 "报酬" true true = true ∧ technologyBill_67b1e7f64844_18 "报酬" true false = false := by decide
example : technologyBill_67b1e7f64844_18 "报酬" true true = true := by decide
example : technologyBill_67b1e7f64844_18 "使用费" true true = true := by decide
example : technologyBill_67b1e7f64844_18 "报酬" true false = false := by decide
example : technologyBill_67b1e7f64844_18 "价款" false true = false := by decide
example : technologyBill_67b1e7f64844_18 "其他" true true = false := by decide

end LocalLaw.Supplement
