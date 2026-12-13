import Std

/- 《锦州市文明行为促进条例》
锦州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市文明行为促进条例»

/- 原文
第七条　公民应当爱护公共环境，自觉遵守下列规定：
（一）不随地吐痰、便溺，不乱扔废弃物或者乱倒污水、污物；
（二）不乱涂、乱画、乱刻，不随意张贴、散发广告、传单；
（三）不在县级以上地方人民政府禁止的时段和区域燃放烟花爆竹，不违法焚烧产生烟尘、有毒有害气体、恶臭气体的物质，不在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地；
（四）文明饲养宠物，携犬出户采取必要的安全和卫生措施；
（五）爱护市政公用设施；
（六）不擅自在道路及道路两侧施划停车泊位，不阻碍或者设置障碍影响停车泊位的使用；
（七）法律、法规规定的其他公共环境文明行为规范。
-/

/- 第六项道路停车泊位。公民不得擅自在道路及道路两侧施划停车泊位，也不得阻碍或者设置障碍影响停车泊位的使用。 -/
def roadParkingConductProhibited (onRoadOrByRoad marksSpace authorised obstructsUse
    setsObstacleAffectingUse : Bool) : Bool :=
  (onRoadOrByRoad && marksSpace && !authorised) || obstructsUse || setsObstacleAffectingUse

theorem roadParkingMarkingWithoutInterference (onRoadOrByRoad marksSpace authorised : Bool) :
    roadParkingConductProhibited onRoadOrByRoad marksSpace authorised false false =
      (onRoadOrByRoad && marksSpace && !authorised) := by
  simp [roadParkingConductProhibited]

example : roadParkingConductProhibited true true false false false = true := by decide
example : roadParkingConductProhibited true true true false false = false := by decide
example : roadParkingConductProhibited true true true false true = true := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市文明行为促进条例»
