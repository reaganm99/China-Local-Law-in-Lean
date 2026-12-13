import Std

/- 《玉溪市农村人居环境治理条例》
玉溪市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市农村人居环境治理条例»

/- 原文
第三条　农村人居环境治理坚持中国共产党的领导，坚持政府主导、村民主体、社会参与、系统治理、因地制宜、建管并重、长效运行的原则。
-/

/- 农村人居环境治理原则。核验党的领导、政府主导、村民主体、社会参与、系统治理、因地制宜、建管并重和长效运行。 -/
def ruralGovernancePrinciples (partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation : Bool) : Bool :=
  partyLeadership && governmentLeadership && villagersCentral && socialParticipation && systematicGovernance && localAdaptation && constructionAndManagement && longTermOperation

theorem ruralGovernancePrinciples_rule (partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation : Bool) :
    ruralGovernancePrinciples partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation = (partyLeadership && governmentLeadership && villagersCentral && socialParticipation && systematicGovernance && localAdaptation && constructionAndManagement && longTermOperation) := rfl

example : ruralGovernancePrinciples true true true true true true true true = true := by decide
example : ruralGovernancePrinciples true true true true true true true false = false := by decide

/- 原文
第三十七条　县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处以及村（居）民委员会应当协同推进农村道路建设，实施路面硬化工程，加强村组道路、田间道路与农村公路的衔接，做好村组道路、田间道路维护和路肩铺装、绿化美化工作。
-/

/- 农村道路建设和维护协同。共同推进道路建设，开展硬化、路网衔接、维护和路肩铺装绿化美化。 -/
def ruralRoadCoordination (jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement : Bool) : Bool :=
  jointConstruction && surfaceHardening && roadConnections && roadMaintenance && shoulderImprovement

theorem ruralRoadCoordination_rule (jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement : Bool) :
    ruralRoadCoordination jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement = (jointConstruction && surfaceHardening && roadConnections && roadMaintenance && shoulderImprovement) := rfl

example : ruralRoadCoordination true true true true true = true := by decide
example : ruralRoadCoordination true true true true false = false := by decide

/- 原文
第三十八条　电力、通信、广播电视等管线运营单位应当加强合作，合理规划、规范建设杆架、管线和相关设施设备，定期维护，及时对有安全隐患或者影响村容村貌的杆架、管线和相关设施设备进行整改、清理。
-/

/- 管线运营单位整改清理义务。杆架、管线或相关设施存在安全隐患或影响村容村貌时应及时整改、清理。 -/
def lineCorrectionDue (safetyHazard villageAppearanceAffected : Bool) : Bool :=
  safetyHazard || villageAppearanceAffected

theorem lineCorrectionDue_rule (safetyHazard villageAppearanceAffected : Bool) :
    lineCorrectionDue safetyHazard villageAppearanceAffected = (safetyHazard || villageAppearanceAffected) := rfl

example : lineCorrectionDue false true = true := by decide
example : lineCorrectionDue false false = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市农村人居环境治理条例»
