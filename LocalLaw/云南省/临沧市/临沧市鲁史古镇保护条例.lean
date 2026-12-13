import Std

/- 《临沧市鲁史古镇保护条例》
临沧市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市鲁史古镇保护条例»

/- 原文
第三条　鲁史古镇的保护范围由核心保护区、建设控制区和风貌协调区组成，具体范围由凤庆县人民政府（以下简称县人民政府）划定、公布，并设立统一标志牌。
-/

/- 保护范围的划定与公布。凤庆县人民政府划定并公布包含三区的保护范围，并设立统一标志牌。 -/
def boundaryProcedureComplete (byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated published uniformSigns : Bool) : Bool :=
  byFengqingGovernment && coreZone && constructionControlZone && characterCoordinationZone && delineated && published && uniformSigns

theorem boundary_procedure_requires_publication
    (byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated uniformSigns : Bool) :
    boundaryProcedureComplete byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated false uniformSigns = false := by
  simp [boundaryProcedureComplete]

example : boundaryProcedureComplete true true true true true true true = true := rfl
example : boundaryProcedureComplete false true true true true true true = false := rfl

end LocalLaw.«云南省».«临沧市».«临沧市鲁史古镇保护条例»
