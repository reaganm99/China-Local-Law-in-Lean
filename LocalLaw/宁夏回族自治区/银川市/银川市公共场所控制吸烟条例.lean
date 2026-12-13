import Std

/- 《银川市公共场所控制吸烟条例》
银川市人民代表大会常务委员会 · 索引公布日 2009-04-08，施行日 2009-06-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市公共场所控制吸烟条例»

/- 原文
第二条　本市公共场所控制吸烟工作实行“限定场所、单位负责、加强引导、严格管理”的原则。
-/

/- 公共场所控烟工作的四项原则。以四项原则同时得到体现作为完整性判据。 -/
def smokingControlPrinciples (limitedPlaces unitResponsibility guidance strictManagement : Bool) : Bool :=
  limitedPlaces && unitResponsibility && guidance && strictManagement

theorem smokingControlPrinciplesComplete (places units guidance management : Bool) :
    smokingControlPrinciples places units guidance management = true ↔
      places = true ∧ units = true ∧ guidance = true ∧ management = true := by
  cases places <;> cases units <;> cases guidance <;> cases management <;> decide

example : smokingControlPrinciples true true true true = true := rfl
example : smokingControlPrinciples true false true true = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市公共场所控制吸烟条例»
