import Std

/- 《广西壮族自治区反不正当竞争条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区反不正当竞争条例»

/- 原文
第十三条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。但下列情形不属于不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业降价销售商品；
（五）展销会期间销售商品。
-/

/- 排挤性低价销售及例外。低于成本并以排挤竞争对手为目的时，按所列情形排除适用。 -/
def predatoryPricing (belowCost exclusionary fresh expiringOrBacklog seasonal
    debtOrConversionOrClosure tradeFair : Bool) : Bool :=
  belowCost && exclusionary &&
    !(fresh || expiringOrBacklog || seasonal || debtOrConversionOrClosure || tradeFair)

theorem seasonalDiscountExcluded (belowCost exclusionary fresh expiringOrBacklog
    debtOrConversionOrClosure tradeFair : Bool) :
    predatoryPricing belowCost exclusionary fresh expiringOrBacklog true
      debtOrConversionOrClosure tradeFair = false := by
  simp [predatoryPricing]

example : predatoryPricing true true false false false false false = true := by decide
example : predatoryPricing true true false false true false false = false := by decide

/- 原文
第十六条　抽奖式的有奖销售，最高奖的金额不得超过5000元。同一奖券或者购买一次商品具有两次以上获奖机会的，各次开奖中最高奖数额之和为其最高奖金额。
以实物或者其他方式作奖励的，按照同期市场同类商品的价格折算，其金额不得超过5000元。
-/

/- 抽奖式有奖销售最高奖金额。对同一奖券或单次购买的各次机会合计最高奖金额，非现金奖项按同期市场同类商品价格折算。 -/
def lotteryPrizeWithinLimit (drawingMaximums : List Nat) : Prop :=
  drawingMaximums.sum ≤ 5000

theorem singleDrawingPrizeLimit (maximum : Nat) :
    lotteryPrizeWithinLimit [maximum] ↔ maximum ≤ 5000 := by
  simp [lotteryPrizeWithinLimit]

example : lotteryPrizeWithinLimit [2400, 2600] := by unfold lotteryPrizeWithinLimit; decide
example : ¬ lotteryPrizeWithinLimit [2400, 2601] := by unfold lotteryPrizeWithinLimit; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区反不正当竞争条例»
