import Std

/- 《舟山市文明行为促进条例》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市文明行为促进条例»

/- 原文
第二十三条　获得县级以上道德模范、文明市民、优秀志愿者等荣誉称号，或者文明行为受到县级以上人民政府表彰的，记入个人社会信用档案。
-/

/- 文明行为荣誉及表彰的信用档案记载。县级以上相关荣誉称号与县级以上人民政府对文明行为的表彰分别触发记载。 -/
def shouldRecordRecognition (qualifyingHonor countyOrAboveHonor
    civilCommendation countyOrAboveGovernment : Bool) : Bool :=
  (qualifyingHonor && countyOrAboveHonor) ||
  (civilCommendation && countyOrAboveGovernment)

theorem civilCommendationSufficesForRecord (qualifyingHonor countyOrAboveHonor : Bool) :
    shouldRecordRecognition qualifyingHonor countyOrAboveHonor true true = true := by
  cases qualifyingHonor <;> cases countyOrAboveHonor <;> decide

example : shouldRecordRecognition true true false false = true := by decide
example : shouldRecordRecognition true false true false = false := by decide

/- 原文
第二十八条　国家机关、企事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求，列入本单位入职培训、岗位培训内容。
-/

/- 单位职业规范及培训。对适用单位分别检查职业规范、入职培训和岗位培训是否纳入文明行为规范。 -/
def meetsTrainingRequirements (coveredUnit professionalStandards induction jobTraining : Bool) : Bool :=
  !coveredUnit || (professionalStandards && induction && jobTraining)

theorem applicableUnitNeedsJobTraining (professionalStandards induction : Bool) :
    meetsTrainingRequirements true professionalStandards induction false = false := by
  cases professionalStandards <;> cases induction <;> decide

example : meetsTrainingRequirements true true true true = true := by decide
example : meetsTrainingRequirements true false true true = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市文明行为促进条例»
