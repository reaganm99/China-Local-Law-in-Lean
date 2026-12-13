import Std

/- 《德州市粮食生产促进条例》
德州市人民代表大会常务委员会 · 索引公布日 2024-11-21，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
-/

namespace LocalLaw.«山东省».«德州市».«德州市粮食生产促进条例»

/- 原文
第三条　粮食生产促进工作全面贯彻新发展理念，坚持党政同责，扎实推进藏粮于地、藏粮于技，推动良田良制并举、良种良法配套、农机农艺融合。
-/

/- 粮食生产促进工作中的三项配套方向。检查良田良制并举、良种良法配套和农机农艺融合是否均列入工作安排 -/
def grainPractices (farmlandAndSystems seedsAndMethods machineryAndAgronomy : Bool) : Bool :=
  farmlandAndSystems && seedsAndMethods && machineryAndAgronomy

theorem grainPracticesNeedSeedMethods (farmlandAndSystems machineryAndAgronomy : Bool) :
    grainPractices farmlandAndSystems false machineryAndAgronomy = false := by
  simp [grainPractices]

example : grainPractices true true true = true := by decide
example : grainPractices true false true = false := by decide

end LocalLaw.«山东省».«德州市».«德州市粮食生产促进条例»
