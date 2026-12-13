import Std

/- 《晋城市文明行为促进条例》
晋城市人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市文明行为促进条例»

/- 原文
第十八条　市、县（市、区）人民政府及其有关部门应当科学规划,合理布局,建设完善市政、交通、生活、环卫、公共文化、休闲娱乐等有关设施。
前款规定设施的经营管理单位应当加强日常检查,保证设施完好、整洁有序。
-/

/- 第二款所列经营管理义务。经营管理者对第一款所列设施承担日常检查及维持设施完好、整洁有序的义务。 -/
def meetsFacilityManagementDuties (routineInspection intact cleanOrderly : Bool) : Bool :=
  routineInspection && intact && cleanOrderly

theorem missingRoutineInspection (intact cleanOrderly : Bool) :
    meetsFacilityManagementDuties false intact cleanOrderly = false := rfl

example : meetsFacilityManagementDuties true true true = true := rfl
example : meetsFacilityManagementDuties true true false = false := rfl

/- 原文
第二十八条　街道、社区可以从热心公益的人员中聘请文明行为协管员、监督员，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。
-/

/- 街道、社区聘请协管员或监督员的人选范围。街道和社区可以从热心公益的人员中聘请文明行为协管员、监督员。 -/
inductive AppointingBody where
  | street
  | community
  | other

def canAppointCivilityWorker (body : AppointingBody) (publicSpirited : Bool) : Bool :=
  match body with
  | .street | .community => publicSpirited
  | .other => false

theorem communityAndStreetCandidate (publicSpirited : Bool) :
    canAppointCivilityWorker .community publicSpirited = publicSpirited ∧
    canAppointCivilityWorker .street publicSpirited = publicSpirited := ⟨rfl, rfl⟩

example : canAppointCivilityWorker .community true = true := rfl
example : canAppointCivilityWorker .street false = false := rfl
example : canAppointCivilityWorker .other true = false := rfl

end LocalLaw.«山西省».«晋城市».«晋城市文明行为促进条例»
