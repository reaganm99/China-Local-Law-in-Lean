import Std

/- 《呼伦贝尔市历史建筑保护条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市历史建筑保护条例»

/- 原文
第十四条　符合历史建筑确定条件的建筑物、构筑物所有权人可以向市、旗（市、区）人民政府住房和城乡建设主管部门申报历史建筑；未进行申报的，市、旗（市、区）人民政府住房和城乡建设主管部门可以向建筑物、构筑物所有权人提出申报建议；所有权人不明确的，由所在地的苏木乡镇人民政府、街道办事处负责申报。
-/

/- 历史建筑申报主体和建议条件。符合确定条件时，明确的所有权人可以申报；尚未申报时住建主管部门可向明确的所有权人提出建议。所有权人不明确时由属地苏木乡镇政府或街道办事处负责申报。 -/
def ownerMayApply (qualifies ownerIdentified : Bool) : Bool :=
  qualifies && ownerIdentified

def housingMaySuggest (qualifies ownerIdentified alreadyApplied : Bool) : Bool :=
  ownerMayApply qualifies ownerIdentified && !alreadyApplied

def localOfficeMustApply (qualifies ownerIdentified : Bool) : Bool :=
  qualifies && !ownerIdentified

theorem unclearOwnerLocalFiling (alreadyApplied : Bool) :
    localOfficeMustApply true false = true ∧
      housingMaySuggest true false alreadyApplied = false := by
  cases alreadyApplied <;> exact ⟨rfl, rfl⟩

example : housingMaySuggest true true false = true := by decide
example : housingMaySuggest true true true = false := by decide
example : localOfficeMustApply false false = false := by decide

/- 原文
第十九条　历史建筑应当实施整体性保护，除保护建筑单体外，还应当保护建筑周边的自然环境和历史风貌。
在历史文化名城、名镇、名村、街区保护范围外依法确定的历史建筑，市、旗（市、区）人民政府住房和城乡建设主管部门应当会同同级文物主管部门根据保护需要划定保护范围和建设控制地带，并纳入有关规划。
-/

/- 历史建筑保护范围和建设控制地带。对依法确定且处于条文所列保护范围外的历史建筑，住建主管部门须会同同级文物主管部门划定保护范围、建设控制地带，并纳入有关规划。 -/
def protectionPlanningConforms (lawfullyDesignated outsideListedAreas
    coordinated protectionBoundary controlZone incorporatedInPlans : Bool) : Bool :=
  !(lawfullyDesignated && outsideListedAreas) ||
    (coordinated && protectionBoundary && controlZone && incorporatedInPlans)

theorem outsideProtectionNeedsPlanning (coordinated boundary zone : Bool)
    (complies : protectionPlanningConforms true true coordinated boundary zone true = true) :
    protectionPlanningConforms true true coordinated boundary zone false = false := by
  cases coordinated <;> cases boundary <;> cases zone <;> rfl

example : protectionPlanningConforms true true true true true true = true := by decide
example : protectionPlanningConforms true true true true false true = false := by decide
example : protectionPlanningConforms true false false false false false = true := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市历史建筑保护条例»
