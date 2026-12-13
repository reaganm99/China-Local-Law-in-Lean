import Std

/- 《兰州市全民义务植树办法》
兰州市人民代表大会常务委员会 · 索引公布日 2023-12-21，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市全民义务植树办法»

/- 原文
第五条　每年4月份为全市集中义务植树时间。
-/

/- 集中义务植树月份。每年四月为全市集中义务植树时间 -/
def isCentralPlantingMonth (month : Nat) : Bool :=
  month == 4

theorem centralPlantingInApril : isCentralPlantingMonth 4 = true := by decide

example : isCentralPlantingMonth 4 = true := by decide
example : isCentralPlantingMonth 5 = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市全民义务植树办法»
