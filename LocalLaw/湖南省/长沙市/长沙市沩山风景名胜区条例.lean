import Std

/- 《长沙市沩山风景名胜区条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市沩山风景名胜区条例»

/- 原文
第二十四条　沩山风景名胜区内的禁火区户外严禁燃放烟花爆竹。在其他区域，宁乡市人民政府可以根据沩山风景名胜区的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类，并向社会公布。
-/

/- 禁火区户外燃放禁令。沩山风景名胜区禁火区内严禁在户外燃放烟花爆竹 -/
def outdoorFireworksBanned (weishanScenicArea fireProhibitionZone outdoors fireworksDischarge : Bool) : Bool :=
  weishanScenicArea && fireProhibitionZone && outdoors && fireworksDischarge

theorem outdoorFireworksBannedBoundary :
    outdoorFireworksBanned true true true true = true ∧ outdoorFireworksBanned true true true false = false := by decide

example : outdoorFireworksBanned true true true true = true := by decide
example : outdoorFireworksBanned true true true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市沩山风景名胜区条例»
