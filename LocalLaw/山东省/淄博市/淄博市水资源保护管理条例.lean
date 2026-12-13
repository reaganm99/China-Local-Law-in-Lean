import Std

/- 《淄博市水资源保护管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市水资源保护管理条例»

/- 原文
第二十六条　禁止利用渗坑、渗井、水井、矿坑、溶洞、钻孔、裂缝向地下灌注、排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物。
-/

/- 地下排放禁止范围。禁止利用本条所列通道向地下灌注、排放、倾倒本条列明的危险污废物。 -/
def groundwaterDisposalBanned (listedPassage undergroundDischarge listedWaste : Bool) : Bool :=
  listedPassage && undergroundDischarge && listedWaste
theorem groundwaterDisposalProhibitionIff (listedPassage undergroundDischarge listedWaste : Bool) :
    groundwaterDisposalBanned listedPassage undergroundDischarge listedWaste = true ↔
    listedPassage = true ∧ undergroundDischarge = true ∧ listedWaste = true := by
  simp [groundwaterDisposalBanned, Bool.and_eq_true, and_assoc]
example : groundwaterDisposalBanned true true true = true := by decide
example : groundwaterDisposalBanned true false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市水资源保护管理条例»
