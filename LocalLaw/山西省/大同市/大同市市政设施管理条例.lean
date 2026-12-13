import Std

/- 《大同市市政设施管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
-/

namespace LocalLaw.«山西省».«大同市».«大同市市政设施管理条例»

/- 原文
第五条　任何单位和个人有权对盗窃、损坏、侵占及其他影响市政设施正常使用的行为予以劝阻、举报，有关部门接到举报后应当依照权限及时处理。
-/

/- 受理举报后的处理义务。接到市政设施相关举报的有关部门应当依照权限及时处理 -/
def mustHandleMunicipalReport
    (affectsNormalUse received withinAuthority : Bool) : Bool :=
  affectsNormalUse && received && withinAuthority

theorem competentRecipientMustHandlePromptly (received : Bool) :
    mustHandleMunicipalReport true received true = received := by
  cases received <;> rfl

example : mustHandleMunicipalReport true true true = true := by decide
example : mustHandleMunicipalReport true false true = false := by decide
example : mustHandleMunicipalReport true true false = false := by decide

/- 原文
第二十七条　根据城市建设或者其他特殊需要，市政设施主管部门可以对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费。
-/

/- 因建设或特殊需要调整道路临时占用。市政设施主管部门可缩小面积、缩短时间或者停止占用，部分费用退还按具体情况处理 -/
def mayAdjustTemporaryRoadOccupation
    (temporaryOccupation urbanConstructionNeed otherSpecialNeed : Bool) : Bool :=
  temporaryOccupation && (urbanConstructionNeed || otherSpecialNeed)

theorem specialNeedAllowsOccupationAdjustment (urbanConstructionNeed : Bool) :
    mayAdjustTemporaryRoadOccupation true urbanConstructionNeed true = true := by
  cases urbanConstructionNeed <;> rfl

example : mayAdjustTemporaryRoadOccupation true true false = true := by decide
example : mayAdjustTemporaryRoadOccupation true false false = false := by decide
example : mayAdjustTemporaryRoadOccupation false true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市市政设施管理条例»
