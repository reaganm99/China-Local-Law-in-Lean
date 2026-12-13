import Std

/- 《常德市饮用水水源保护条例》
常德市人民代表大会常务委员会 · 索引公布日 2022-10-24，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
-/

namespace LocalLaw.«湖南省».«常德市».«常德市饮用水水源保护条例»

/- 原文
第八条　依据法律、法规规定可以在饮用水水源保护区和饮用水水源保护范围内建设的项目，自然资源规划部门在核准选址前，应当征求生态环境、水行政和林业部门的意见。
-/

/- 准予建设项目的选址核准程序。保护区或保护范围内依法可以建设的项目，由自然资源规划部门在选址核准前征求三个部门意见。 -/
def consultationRequired (lawful inZone inProtectedExtent : Bool) : Bool :=
  lawful && (inZone || inProtectedExtent)

def satisfiesConsultationRule (lawful inZone inProtectedExtent
    environmentBefore waterBefore forestryBefore : Bool) : Bool :=
  !consultationRequired lawful inZone inProtectedExtent ||
    (environmentBefore && waterBefore && forestryBefore)

theorem protectedZoneRequiresAllPriorConsultations
    (inProtectedExtent environmentBefore waterBefore forestryBefore : Bool) :
    satisfiesConsultationRule true true inProtectedExtent
      environmentBefore waterBefore forestryBefore =
      (environmentBefore && waterBefore && forestryBefore) := by
  rfl

example : satisfiesConsultationRule true false true true true true = true := by decide
example : satisfiesConsultationRule true false true true true false = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市饮用水水源保护条例»
