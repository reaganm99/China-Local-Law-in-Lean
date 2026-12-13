import Std

/- 《兰州市无公害蔬菜管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-04-14，施行日 2021-04-14
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市无公害蔬菜管理条例»

/- 原文
第十九条　鼓励无公害蔬菜生产者使用生物农药、生态肥料、有机肥料、微生物肥料和可降解地膜等农业投入品。
-/

/- 无公害蔬菜生产者使用可降解地膜的鼓励规定。条文明示鼓励无公害蔬菜生产者使用可降解地膜。 -/
def degradableFilmUseEncouraged (coveredProducer usesDegradableFilm : Bool) : Bool :=
  coveredProducer && usesDegradableFilm

theorem degradableFilmEncouragementRequiresCoveredProducer (usesDegradableFilm : Bool) :
    degradableFilmUseEncouraged false usesDegradableFilm = false := by
  rfl

example : degradableFilmUseEncouraged true true = true := by decide
example : degradableFilmUseEncouraged true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市无公害蔬菜管理条例»
