import Std

/- 《吉林市中小学校校园校舍管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2017-08-18，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市中小学校校园校舍管理条例»

/- 原文
第十七条　任何部门、单位和个人不得擅自将校园校舍出卖、转让、抵押、兑换、出租等，确需改变使用性质或转变产权关系的，须经市、县（市）教育行政部门同意，报经本级人民政府批准，方可办理有关手续。
-/

/- 确需改变使用性质或产权的手续。确需改变校园校舍使用性质或转变产权关系时，办理手续前须取得教育行政部门同意和本级政府批准 -/
def CampusChangeProcedureReady (useChangeNeeded ownershipChangeNeeded educationConsent
    governmentApproval : Bool) : Prop :=
  (useChangeNeeded = true ∨ ownershipChangeNeeded = true) ∧
    educationConsent = true ∧ governmentApproval = true

theorem campusChangeRequiresBothApprovals
    (useChangeNeeded ownershipChangeNeeded educationConsent governmentApproval : Bool)
    (ready : CampusChangeProcedureReady useChangeNeeded ownershipChangeNeeded educationConsent
      governmentApproval) :
    educationConsent = true ∧ governmentApproval = true :=
  ready.2

example : CampusChangeProcedureReady false true true true := by
  simp [CampusChangeProcedureReady]
example : ¬ CampusChangeProcedureReady true false true false := by
  simp [CampusChangeProcedureReady]

end LocalLaw.«吉林省».«吉林市».«吉林市中小学校校园校舍管理条例»


/- 《吉林市中小学校校园校舍管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2017-08-18，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市中小学校校园校舍管理条例».Extra18

/- 原文
第十八条　因新建、改建、扩建和翻建学校而拆除原房舍所得的旧建筑材料，留给教育部门用于校园校舍建设。
-/

/- 全文。校舍改扩新翻建拆除所得旧料留给教育部门用于校园校舍建设。 -/
def schoolRecoveredMaterial18 (newSchool renovation expansion reconstruction originalSchoolDemolished oldMaterials retainsForEducationDepartment : Bool) : Bool := (newSchool || renovation || expansion || reconstruction) && originalSchoolDemolished && oldMaterials && retainsForEducationDepartment
theorem schoolRecoveredMaterial18Positive : schoolRecoveredMaterial18 false false false true true true true = true := rfl
example : schoolRecoveredMaterial18 false false false true true true true = true := rfl
example : schoolRecoveredMaterial18 false false false true true true false = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市中小学校校园校舍管理条例».Extra18
