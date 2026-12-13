import Std

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
桂林市人民代表大会常务委员会 · 索引公布日 2022-12-20，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市会仙喀斯特国家湿地公园保护管理规定»

/- 原文
第一条　为了加强会仙喀斯特国家湿地公园（以下简称会仙湿地公园）的保护和管理，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》《广西壮族自治区湿地保护条例》等有关法律法规的规定，结合本市实际，制定本规定。
-/

/- 湿地公园保护管理的立法目的。保护管理兼顾维护湿地生态功能与生物多样性 -/
def supportsWetlandConservation (ecologicalFunction biodiversity : Bool) : Bool :=
  ecologicalFunction && biodiversity

theorem missingBiodiversityFails (ecologicalFunction : Bool) :
    supportsWetlandConservation ecologicalFunction false = false := by
  cases ecologicalFunction <;> rfl

example : supportsWetlandConservation true true = true := rfl
example : supportsWetlandConservation true false = false := rfl

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市会仙喀斯特国家湿地公园保护管理规定»
