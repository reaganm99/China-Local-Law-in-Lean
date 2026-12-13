import Std

/- 《鄂尔多斯市海绵城市建设管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市海绵城市建设管理条例»

/- 原文
第五条　市、旗区人民政府住房和城乡建设部门是海绵城市建设管理工作的主管部门，负责海绵城市建设的监督管理、技术指导、考核验收等工作。
市、旗区人民政府发展改革、财政、自然资源、生态环境、水行政、交通运输、林业和草原、应急管理、市场监督管理、气象、城市管理综合执法、行政审批和政务服务等有关部门，应当在各自职责范围内加强协调配合，做好海绵城市建设管理工作。
-/

/- 第一款与第二款的市、旗区部门分工。住房和城乡建设部门承担主管职责，其他有关部门在本部门职责范围内协调配合 -/
inductive SpongeDepartment where
  | housingAndUrbanRuralDevelopment
  | otherRelevant
  | unrelated

def spongeAdministration
    (cityOrBannerDistrict withinRemit : Bool) (department : SpongeDepartment) : Bool × Bool :=
  match department with
  | .housingAndUrbanRuralDevelopment => (cityOrBannerDistrict, false)
  | .otherRelevant => (false, cityOrBannerDistrict && withinRemit)
  | .unrelated => (false, false)

theorem relevantDepartmentCoordinates (cityOrBannerDistrict withinRemit : Bool) :
    (spongeAdministration cityOrBannerDistrict withinRemit .otherRelevant).2 = true ↔
      cityOrBannerDistrict = true ∧ withinRemit = true := by
  cases cityOrBannerDistrict <;> cases withinRemit <;> decide

example : spongeAdministration true true .housingAndUrbanRuralDevelopment = (true, false) := by decide
example : spongeAdministration true false .otherRelevant = (false, false) := by decide

/- 原文
第二十六条　违反本条例规定的行为，《中华人民共和国城乡规划法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 外部法律法规已有具体处罚规定时的适用依据。违反本条例且有关法律法规已有具体处罚规定的，依有关规定 -/
def appliesExistingPenalty (violatesOrdinance hasSpecificLegalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificLegalPenalty

theorem externalPenaltyRequiresBoth (violation specificPenalty : Bool) :
    appliesExistingPenalty violation specificPenalty = true ↔
      violation = true ∧ specificPenalty = true := by
  cases violation <;> cases specificPenalty <;> decide

example : appliesExistingPenalty true true = true := by decide
example : appliesExistingPenalty true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市海绵城市建设管理条例»
