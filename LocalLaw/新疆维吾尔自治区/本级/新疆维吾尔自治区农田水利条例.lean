import Std

/- 《新疆维吾尔自治区农田水利条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农田水利条例»

/- 原文
第六条　县级以上人民政府水行政主管部门会同农业农村主管部门依法编制本行政区域农田水利规划，征求有关部门意见后，报本级人民政府批准公布，并按照有关规定向上一级人民政府水行政主管部门备案。
有关部门编制专项规划涉及农田水利的，应当与农田水利规划相衔接，并征求水行政、农业农村主管部门的意见。
农田水利规划应当注重保护生态环境，考虑农田水利对生态环境的影响。
-/

/- 第一款。编制本行政区域农田水利规划应当由水行政主管部门会同农业农村主管部门，征求有关部门意见，报本级人民政府批准公布，并按规定备案。 -/
def planningProcedure (joint consultation localApprovalAndPublication filed : Bool) : Bool :=
  joint && consultation && localApprovalAndPublication && filed

theorem planningProcedureRequiresApproval (joint consultation filed : Bool) :
    planningProcedure joint consultation false filed = false := by
  cases joint <;> cases consultation <;> rfl

example : planningProcedure true true true true = true := by decide
example : planningProcedure true true true false = false := by decide

/- 原文
第十四条　县级以上人民政府应当建立健全农田水利工程运行维护经费合理负担机制。
县（市、区）人民政府通过一般公共预算、政府性基金以及水利规费收入等，落实农田水利工程运行维护经费。
农田水利工程运行维护经费专款专用，任何单位和个人不得挤占、截留或者挪用。
-/

/- 第三款。运行维护经费专款专用，任何单位和个人不得挤占、截留或者挪用。 -/
def maintenanceFundUse (dedicated occupied withheld diverted : Bool) : Bool :=
  dedicated && !occupied && !withheld && !diverted

theorem withholdingMaintenanceFundsDisallowed (dedicated occupied diverted : Bool) :
    maintenanceFundUse dedicated occupied true diverted = false := by
  cases dedicated <;> cases occupied <;> rfl

example : maintenanceFundUse true false false false = true := by decide
example : maintenanceFundUse true false false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农田水利条例»
