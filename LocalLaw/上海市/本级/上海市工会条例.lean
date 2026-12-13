import Std

/- 《上海市工会条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-05-24，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
-/

namespace LocalLaw.«上海市».«本级».«上海市工会条例»

/- 原文
第十三条　基层工会所在的用人单位终止或者被撤销，该工会组织相应撤销，并报上一级工会备案。
-/

/- 全文。基层工会用人单位终止或撤销时工会相应撤销并报上一级备案。 -/
def grassrootsUnionDissolution13 (grassrootsUnion employerTerminated employerRevoked higherUnionFiling : Bool) : Bool := grassrootsUnion && (employerTerminated || employerRevoked) && higherUnionFiling
theorem grassrootsUnionDissolution13Positive : grassrootsUnionDissolution13 true false true true = true := rfl
example : grassrootsUnionDissolution13 true false true true = true := rfl
example : grassrootsUnionDissolution13 true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市工会条例»
