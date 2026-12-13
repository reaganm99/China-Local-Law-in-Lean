import Std

/- 《泉州市市区内沟河保护管理条例》
泉州市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市市区内沟河保护管理条例»

/- 原文
第一条　为了加强市区内沟河管理，保护内沟河生态环境和传统风貌，发挥内沟河的防洪、排涝、景观等综合效益，发掘和保护城市历史文化，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的内沟河综合效益。将列明的防洪、排涝和景观作为综合效益实例 -/
def coversListedBenefits (floodControl drainage landscape : Bool) : Bool :=
  floodControl && drainage && landscape
theorem missingLandscape (floodControl drainage : Bool) :
    coversListedBenefits floodControl drainage false = false := by
  simp [coversListedBenefits]
example : coversListedBenefits true true true = true := by decide
example : coversListedBenefits false true true = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市市区内沟河保护管理条例»
