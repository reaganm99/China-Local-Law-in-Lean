import Std

/- 《黄山市徽州古建筑保护条例》
黄山市人民代表大会常务委员会 · 索引公布日 2017-12-25，施行日 2018-01-18
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市徽州古建筑保护条例»

/- 原文
第十六条　市、县（区）文物主管部门和有关部门应当加强对古建筑的白蚁、粉蠹、黑蜂等有害生物的防治。防治古建筑有害生物应当防止环境污染或危害人体健康。
-/

/- 古建筑有害生物防治的环境和人体健康要求。古建筑有害生物防治应防止环境污染和人体健康危害。 -/
def satisfiesProtection (pollution healthHarm : Bool) : Bool :=
  !pollution && !healthHarm

theorem healthHarmFailsProtection (pollution : Bool) :
    satisfiesProtection pollution true = false := by
  simp [satisfiesProtection]

example : satisfiesProtection false false = true := by decide
example : satisfiesProtection true false = false := by decide

/- 原文
第二十条　鼓励通过以下方式依法合理利用古建筑：
（一）开办博物馆、图书馆、美术馆、纪念馆 ；
（二）开设徽州民间艺术、传统工艺、民俗展示、非遗传习场所；
（三）开办教育培训、文化创意基地；
（四）开发旅游景点；
（五）开办民宿、客栈；
（六）举办文化体验活动；
（七）其他有利于古建筑保护的利用方式。
-/

/- 依法合理利用古建筑的鼓励范围。列举六类利用方式，并包括其他有利于古建筑保护的利用方式。依法和合理为共同条件。 -/
inductive BuildingUse where
  | museumLibraryGalleryMemorial | folkArtCraftCustomHeritage
  | educationOrCreativeBase | tourism | lodging | culturalExperience | other
  deriving DecidableEq

def encouragedBuildingUse (lawful reasonable : Bool) (kind : BuildingUse)
    (helpsProtection : Bool) : Bool :=
  lawful && reasonable && (decide (kind ≠ .other) || helpsProtection)

theorem otherUseWithoutProtectionNotEncouraged (lawful reasonable : Bool) :
    encouragedBuildingUse lawful reasonable .other false = false := by
  simp [encouragedBuildingUse]

example : encouragedBuildingUse true true .lodging false = true := by decide
example : encouragedBuildingUse true false .other true = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市徽州古建筑保护条例»
