import Std

/- 《资阳市中心城区市容和环境卫生管理条例》
资阳市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市中心城区市容和环境卫生管理条例»

/- 原文
第四条　市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 市容环境卫生管理原则。在管理原则层面检验统一领导、分级负责、属地管理、公众参与、社会监督。 -/
def followsManagementPrinciples
    (unifiedLeadership tieredResponsibility territorialManagement publicParticipation socialSupervision : Bool) :
    Bool :=
  socialSupervision && unifiedLeadership && tieredResponsibility &&
    territorialManagement && publicParticipation

theorem social_supervision_required (leadership responsibility territory participation : Bool) :
    followsManagementPrinciples leadership responsibility territory participation false = false := by
  rfl

example : followsManagementPrinciples true true true true true = true := by decide
example : followsManagementPrinciples true true true false true = false := by decide

/- 原文
第十七条　城市主、次干道临街建（构）筑物及设施所有权人或者管理人，应当按照城市容貌标准定期清洗或者粉刷、修饰建（构）筑物及设施外立面，出现破损、污渍的，及时整修、清洁。
违反前款规定，未及时整修、清洁的，责令限期改正；逾期未改正的，依法代为整修、清洁，费用由所有权人承担。
-/

/- 逾期未改正后的代为整修或清洁。以主次干道临街适用场景为前提，未及时整修或清洁且责令限期改正后仍逾期未改正的，进入依法代为履行及所有权人承担费用的程序。 -/
def ownerPaysForSubstituteWork
    (coveredFrontage timelyMaintenance correctionOrdered overdueUncorrected : Bool) : Bool :=
  overdueUncorrected && coveredFrontage && !timelyMaintenance && correctionOrdered

theorem no_substitute_work_before_deadline_default (covered timely ordered : Bool) :
    ownerPaysForSubstituteWork covered timely ordered false = false := by
  rfl

example : ownerPaysForSubstituteWork true false true true = true := by decide
example : ownerPaysForSubstituteWork true false false true = false := by decide

/- 原文
第四十二条　本条例所称的主、次干道的范围，由市人民政府按照城市道路标准划定并公告。
-/

/- 主次干道范围划定和公告。由市人民政府按照城市道路标准划定范围并公告。 -/
def roadDesignationComplete (designatedByCityGovernment followsRoadStandards announced : Bool) : Bool :=
  announced && designatedByCityGovernment && followsRoadStandards

theorem road_designation_requires_announcement (city standard : Bool) :
    roadDesignationComplete city standard false = false := by
  rfl

example : roadDesignationComplete true true true = true := by decide
example : roadDesignationComplete true false true = false := by decide

end LocalLaw.«四川省».«资阳市».«资阳市中心城区市容和环境卫生管理条例»
