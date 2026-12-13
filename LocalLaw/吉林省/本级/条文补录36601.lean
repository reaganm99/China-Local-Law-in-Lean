import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第九条（节选）　旁听人员食宿及交通费用自理。
补偿期间、支出承担与调换方式
-/
-- 只译明确点名的食宿、交通费用，其他费用未作排除。
def observerBill_e500dd9fbc16_9 (observer payer : Nat) (mealsLodging transport : Bool) : Bool :=
  observer == payer && (mealsLodging || transport)
theorem rule_e500dd9fbc16_9 (x y : Nat) : observerBill_e500dd9fbc16_9 x y false true = true ↔ x = y := by simp [observerBill_e500dd9fbc16_9]
example : observerBill_e500dd9fbc16_9 2 2 true false = true := by decide
example : observerBill_e500dd9fbc16_9 2 1 true false = false := by decide
example : observerBill_e500dd9fbc16_9 2 2 false false = false := by decide

end LocalLaw.Supplement
