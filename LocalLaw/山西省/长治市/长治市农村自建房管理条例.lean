import Std

/- 《长治市农村自建房管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
-/

namespace LocalLaw.«山西省».«长治市».«长治市农村自建房管理条例»

/- 原文
第七条　村民宅基地以户为单位计算，一户只能拥有一处宅基地。新申请的宅基地面积每户不超过200平方米。
-/

/- 新申请情形下的户宅数量和面积上限。新申请面积至多二百平方米，且获准后仍须满足一户至多一处宅基地。 -/
def meetsNewHomesteadLimits (existingSites newAreaSquareMetres : Nat) : Bool :=
  decide (existingSites + 1 ≤ 1) && decide (newAreaSquareMetres ≤ 200)

theorem existingSiteBarsAdditionalSite (newAreaSquareMetres : Nat) :
    meetsNewHomesteadLimits 1 newAreaSquareMetres = false := rfl

example : meetsNewHomesteadLimits 0 200 = true := by decide
example : meetsNewHomesteadLimits 0 201 = false := by decide

/- 原文
第二十二条　施工单位或者个人必须按照设计图、国家规定的施工技术标准和操作规程施工。施工单位或者个人完成设计图要求、施工合同约定的各项内容后，建房人应当组织设计、施工、监理等参建各方进行竣工验收。施工单位或者个人对承揽的自建房施工质量负责。
自建房通过验收后，建房人可以向不动产登记部门申请办理不动产登记。
-/

/- 第二款竣工验收结果与登记申请。自建房通过验收后可以申请不动产登记，组织验收与通过验收是不同状态。 -/
inductive AcceptanceStage where
  | notOrganized
  | organizedWithoutPass
  | passed

def registrationApplicationPermitted (stage : AcceptanceStage) : Bool :=
  match stage with
  | .passed => true
  | .notOrganized | .organizedWithoutPass => false

theorem organizedAcceptanceInsufficient :
    registrationApplicationPermitted .organizedWithoutPass = false := rfl

example : registrationApplicationPermitted .passed = true := rfl
example : registrationApplicationPermitted .notOrganized = false := rfl

end LocalLaw.«山西省».«长治市».«长治市农村自建房管理条例»


/- 《长治市农村自建房管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
-/

namespace LocalLaw.«山西省».«长治市».«长治市农村自建房管理条例».Extra15

/- 原文
第十五条　农村自建房建筑活动应当执行房屋建设相关标准、规范和操作规程等，确保工程质量和安全。
-/

/- 农村自建房施工义务。建筑活动须执行相关标准、规范及操作规程等，并确保工程质量和安全 -/
def art15Satisfied (followsStandards followsSpecifications followsProcedures
    followsOtherApplicableRequirements ensuresQuality ensuresSafety : Bool) : Bool :=
  followsStandards && followsSpecifications && followsProcedures &&
    followsOtherApplicableRequirements && ensuresQuality && ensuresSafety

theorem constructionSafetyIsRequired (standards specifications procedures other quality : Bool) :
    art15Satisfied standards specifications procedures other quality false = false := by
  simp [art15Satisfied]

example : art15Satisfied true true true true true true = true := rfl
example : art15Satisfied true false true true true true = false := rfl

end LocalLaw.«山西省».«长治市».«长治市农村自建房管理条例».Extra15
