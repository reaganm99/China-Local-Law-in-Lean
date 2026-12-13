import Std

/- 《普洱市思茅城区河道管理条例》
普洱市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市思茅城区河道管理条例»

/- 原文
第一条　为了加强思茅城区河道管理，保障防洪安全，保护河道生态环境，发挥河道综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《云南省普洱城市管理条例》等法律、法规，结合思茅区实际，制定本条例。
-/

/- 立法目的。列示河道管理、防洪安全、生态环境保护和综合效益四项目的。 -/
def coversSimaoRiverPurposes (management floodSafety ecology benefits : Bool) : Bool :=
  management && floodSafety && ecology && benefits

theorem coversSimaoRiverPurposesBoundary : coversSimaoRiverPurposes true true true true = true := by decide

example : coversSimaoRiverPurposes true true true true = true := by decide
example : coversSimaoRiverPurposes true true true false = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市思茅城区河道管理条例»
