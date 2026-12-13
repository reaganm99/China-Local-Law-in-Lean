import Std

/- 《清远市耕地利用促进条例》
清远市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
-/

namespace LocalLaw.«广东省».«清远市».«清远市耕地利用促进条例»

/- 原文
第三条　坚持绿色发展理念，贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，落实节约集约用地制度，保障耕地使用者合法利益。
-/

/- 节约集约用地制度与耕地使用者合法利益。同时落实节约集约用地制度并保障合法利益。 -/
def landUseRequirements (conservationImplemented interestsProtected : Bool) : Bool :=
  conservationImplemented && interestsProtected

theorem interestsAloneInsufficient :
    landUseRequirements false true = false := by decide

example : landUseRequirements true true = true := by decide
example : landUseRequirements true false = false := by decide

end LocalLaw.«广东省».«清远市».«清远市耕地利用促进条例»
