import Std

/- 《固原市清水河流域协同保护条例》
固原市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市清水河流域协同保护条例»

/- 原文
第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，推进水土保持和污染防治综合治理，实施退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。
-/

/- 统筹生态保护原则。保护清水河流域时，应统筹上下游、干支流和左右岸的生态保护。 -/
def coordinationComplete (upperLower mainTributaries leftRight : Bool) : Bool :=
  upperLower && mainTributaries && leftRight

theorem coordinationCompleteCase (upperLower mainTributaries : Bool) : coordinationComplete upperLower mainTributaries false = false := by
  simp [coordinationComplete]

example : coordinationComplete true true true = true := by decide
example : coordinationComplete true true false = false := by decide

/- 原文
第二十条　市人民政府和清水河流域县（区）人民政府应当与吴忠市、中卫市同级人民政府建立清水河流域水环境突发事件预警和协同处置机制，发生暴雨、洪水、严重或者持续干旱等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
-/

/- 突发事件协同应急。有关市县区政府在流域发生自然灾害、水污染事件等突发情况时，应协同采取应急预防和处置措施。 -/
def jointEmergencyRequired (inBasin naturalDisaster waterPollutionIncident otherEmergency : Bool) : Bool :=
  inBasin && (naturalDisaster || waterPollutionIncident || otherEmergency)

theorem jointEmergencyRequiredCase  : jointEmergencyRequired true false true false = true := by
  simp [jointEmergencyRequired]

example : jointEmergencyRequired true false true false = true := by decide
example : jointEmergencyRequired false false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市清水河流域协同保护条例»
