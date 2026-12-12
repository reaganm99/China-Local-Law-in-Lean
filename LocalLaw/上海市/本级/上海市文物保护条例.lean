import Std

/- 《上海市文物保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2014-06-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
-/

namespace LocalLaw.«上海市».«上海市文物保护条例»

/- 原文
第二十二条　非国有不可移动文物由其所有人负责修缮、保养。所有人对不可移动文物进行修缮、保养的，可以向市或者区、县文物行政管理部门申请经费补助。
非国有不可移动文物有损毁危险，所有人不具备修缮能力的，经市或者区、县文物行政管理部门组织专家评估确需抢救性修缮的，市或者区、县文物行政管理部门应当实施抢救性修缮。所有人具备修缮能力而拒不履行修缮义务的，市或者区、县文物行政管理部门可以给予抢救性修缮，所需费用由所有人负担。
-/

/- 非国有不可移动文物的强制抢救性修缮。文物有损毁危险、所有人无修缮能力，且经市或区县文物行政管理部门组织专家评估确需抢救性修缮时，该部门应实施抢救性修缮。 -/
def mandatoryRescue (atRisk ownerCanRepair expertFinding : Bool) : Bool :=
  atRisk && !ownerCanRepair && expertFinding

theorem noRequiredRescueWithoutExpertFinding (atRisk ownerCanRepair : Bool) :
    mandatoryRescue atRisk ownerCanRepair false = false := by
  simp [mandatoryRescue]

example : mandatoryRescue true false true = true := by decide
example : mandatoryRescue true true true = false := by decide

end LocalLaw.«上海市».«上海市文物保护条例»
