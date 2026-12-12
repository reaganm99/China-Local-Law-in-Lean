import Std

/- 《河北省体育设施管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612875d36933b6
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
-/

namespace LocalLaw.«河北省».«本级».«河北省体育设施管理条例»

/- 原文
第十一条　城市新建居住区，应当按照国家《城市居住区规划设计规范》的规定配建公共体育设施。
-/

/- 城市新建居住区的公共体育设施配建。对城市新建居住区，配建及符合规划设计规范应同时具备 -/
def housingFacilityRuleSatisfied (urban newlyBuilt facilitiesProvided standardMet : Bool) : Bool :=
  !(urban && newlyBuilt) || (facilitiesProvided && standardMet)

theorem newUrbanAreaNeedsCompliantFacilities (standardMet : Bool) :
    housingFacilityRuleSatisfied true true true standardMet = standardMet := by
  cases standardMet <;> decide

example : housingFacilityRuleSatisfied true true true true = true := by decide
example : housingFacilityRuleSatisfied true true false true = false := by decide

/- 原文
第十七条　县级以上人民政府体育行政主管部门对本行政区域内的体育设施实行登记管理制度。
体育设施的管理单位和个人应当到当地人民政府体育行政主管部门办理登记手续。
-/

/- 体育设施管理单位和个人办理登记。管理单位和个人均须在当地人民政府体育行政主管部门登记 -/
inductive FacilityManager where
  | organization
  | individual

def facilityRegistrationSatisfied (_manager : FacilityManager)
    (registrationCompleted localSportsAuthority : Bool) : Bool :=
  registrationCompleted && localSportsAuthority

theorem localSportsAuthorityRequired (manager : FacilityManager) (registrationCompleted : Bool) :
    facilityRegistrationSatisfied manager registrationCompleted false = false := by
  cases manager <;> cases registrationCompleted <;> decide

example : facilityRegistrationSatisfied .individual true true = true := by decide
example : facilityRegistrationSatisfied .organization false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省体育设施管理条例»
