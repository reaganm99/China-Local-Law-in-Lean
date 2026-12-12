import Std

/- 《徐州市淮海战役红色资源保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例»

/- 原文
第三十一条　具备开放条件的淮海战役不可移动红色物质资源，应当按照有关规定，免费或者优惠向社会公众开放，提供陈列展览、展示体验等服务，并运用互联网、大数据等信息技术，推动展览展示方式融合创新。
-/

/- 不可移动红色物质资源的开放服务。具备开放条件的资源应依法向公众免费或者优惠开放，提供陈列展览、展示体验等服务，并运用信息技术推动展览展示方式融合创新。 -/
def accessDuty (ready publicAccess freeAccess discounted services digitalInnovation : Bool) : Bool :=
  !ready || (publicAccess && (freeAccess || discounted) && services && digitalInnovation)

theorem public_access_requires_services (freeAccess discounted : Bool) :
    accessDuty true true freeAccess discounted false true = false := by
  cases freeAccess <;> cases discounted <;> decide

example : accessDuty true true false true true true = true := by decide
example : accessDuty true true true false true false = false := by decide
example : accessDuty false false false false false false = true := by decide

/- 原文
第三十三条　淮海战役红色资源展览展示应当以史实为基础，坚持政治性、思想性、艺术性相统一。展览展示内容和解说词应当确保准确、完整、权威，并按照有关规定履行报批或者备案手续。
-/

/- 红色资源的展览展示。展览展示应以史实为基础，坚持政治性、思想性、艺术性相统一。内容和解说词应准确、完整、权威，并按适用规定履行报批或备案手续。 -/
inductive ExhibitionProcedure where
  | approval
  | filing

def exhibitionCompliant (historicalBasis unified accurate complete authoritative : Bool)
    (required : ExhibitionProcedure) (approved filed : Bool) : Bool :=
  historicalBasis && unified && accurate && complete && authoritative &&
    (match required with
    | .approval => approved
    | .filing => filed)

theorem exhibition_requires_applicable_procedure (required : ExhibitionProcedure) :
    exhibitionCompliant true true true true true required false false = false := by
  cases required <;> decide

example : exhibitionCompliant true true true true true .filing false true = true := by decide
example : exhibitionCompliant true true true true true .approval false true = false := by decide
example : exhibitionCompliant true true false true true .approval true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例»
