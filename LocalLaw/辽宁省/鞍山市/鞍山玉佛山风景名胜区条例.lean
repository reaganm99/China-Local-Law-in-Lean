import Std

/- 《鞍山玉佛山风景名胜区条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2008-10-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山玉佛山风景名胜区条例»

/- 原文
第二十三条　在风景区内禁止下列活动:
（一）开山、采石、挖沙、取土、开矿、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）放养畜禽、捕猎野生动物或者擅自捕捞水生动植物；
（四）在规定的营业区域外擅自搭棚、设摊、设点、占道经营以及在景物周围圈占摄影位置、取景收费；
（五）倒卖风景区各类门票（证）。
-/

/- 第四项和第五项中的经营活动和门票（证）倒卖。风景区内，在规定营业区域外擅自以条文列举的方式经营，以及倒卖风景区门票（证），均在禁止之列。 -/
def barsScenicAreaCommerce (insideScenicArea outsideTradingZone
    unauthorizedListedBusiness ticketScalping : Bool) : Bool :=
  insideScenicArea && ((outsideTradingZone && unauthorizedListedBusiness) || ticketScalping)

theorem ticket_scalping_triggers_scenic_area_prohibition
    (outsideTradingZone unauthorizedListedBusiness : Bool) :
    barsScenicAreaCommerce true outsideTradingZone unauthorizedListedBusiness true = true := by
  simp [barsScenicAreaCommerce]

example : barsScenicAreaCommerce true true true false = true := by rfl
example : barsScenicAreaCommerce true false true false = false := by rfl
example : barsScenicAreaCommerce false true true true = false := by rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山玉佛山风景名胜区条例»
