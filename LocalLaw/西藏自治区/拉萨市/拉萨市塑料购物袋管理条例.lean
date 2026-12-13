import Std

/- 《拉萨市塑料购物袋管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2021-09-08，施行日 2021-09-08
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市塑料购物袋管理条例»

/- 原文
第三条　本条例所称塑料购物袋，包括超薄塑料购物袋（厚度小于0.025毫米）和非超薄塑料购物袋（厚度大于或者等于0.025毫米）。
-/

/- 说明：原文所列条件。以微米表示厚度，25 微米起属于非超薄塑料购物袋 -/
def isUltrathin (micrometers : Rat) : Bool := decide (micrometers < 25)

theorem boundaryIsNotUltrathin : isUltrathin 24 = true ∧ isUltrathin 25 = false := by decide

example : isUltrathin 20 = true := by decide
example : isUltrathin 26 = false := by decide

/- 原文
第十五条　知道或者应当知道属于本条例禁止生产、销售、使用的超薄塑料购物袋而为其提供运输、仓储等便利条件的，由县级以上公安部门协助市场监督管理部门没收全部运输、仓储的收入，并处违法收入百分之五十以上三倍以下的罚款。
-/

/- 说明：原文所列条件。对明知或应知禁用超薄袋而提供运输仓储等便利的行为按违法收入的50%至300%罚款 -/
def validFinePercentage (percent : Rat) : Bool := decide (50 ≤ percent ∧ percent ≤ 300)

theorem fineHasInclusiveBounds : validFinePercentage 50 = true ∧ validFinePercentage 300 = true := by decide

example : validFinePercentage 150 = true := by decide
example : validFinePercentage 301 = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市塑料购物袋管理条例»
