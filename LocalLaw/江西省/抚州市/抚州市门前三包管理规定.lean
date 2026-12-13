import Std

/- 《抚州市门前三包管理规定》
抚州市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市门前三包管理规定»

/- 原文
第三条　本规定所称门前三包，是指责任人依照本规定维护责任区内的市容秩序、环境卫生和绿化。
-/

/- 责任区内的门前三包。市容秩序、环境卫生和绿化均由责任人维护。 -/
def fulfillsThreeDuties (order sanitation greenery : Bool) : Bool :=
  order && sanitation && greenery

theorem missingGreeneryFails (order sanitation : Bool) :
    fulfillsThreeDuties order sanitation false = false := by
  cases order <;> cases sanitation <;> decide

example : fulfillsThreeDuties true true true = true := by decide
example : fulfillsThreeDuties true true false = false := by decide

end LocalLaw.«江西省».«抚州市».«抚州市门前三包管理规定»
