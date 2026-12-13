import Std

/- 《合肥市文明行为促进条例》
合肥市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市文明行为促进条例»

/- 原文
第二十二条　不得猎捕、交易、运输、食用国家禁止猎捕、交易、运输、食用的野生动物。
-/

/- 全文。依行为种类对照国家禁令，禁止实施相应野生动物猎捕、交易、运输或食用行为。 -/
def wildlifeConductProhibited22 (wildAnimal hunts trades transports consumes nationalHuntBan nationalTradeBan nationalTransportBan nationalConsumptionBan : Bool) : Bool := wildAnimal && ((hunts && nationalHuntBan) || (trades && nationalTradeBan) || (transports && nationalTransportBan) || (consumes && nationalConsumptionBan))
theorem wildlifeConductProhibited22Positive : wildlifeConductProhibited22 true false true false false false true false false = true := rfl
example : wildlifeConductProhibited22 true false true false false false true false false = true := rfl
example : wildlifeConductProhibited22 true false true false false true false false false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市文明行为促进条例»
