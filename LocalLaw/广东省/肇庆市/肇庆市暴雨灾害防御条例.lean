import Std

/- 《肇庆市暴雨灾害防御条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市暴雨灾害防御条例»

/- 原文
第一条　为了加强暴雨灾害防御工作，避免、减轻暴雨灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的人员和财产保护。同时体现人民生命安全和财产安全两项保护目的。 -/
def servesSafetyPurposes (protectsLife protectsProperty : Bool) : Bool :=
  protectsLife && protectsProperty
theorem protectionIncludesProperty (protectsLife protectsProperty : Bool) (h : servesSafetyPurposes protectsLife protectsProperty = true) : protectsProperty = true := by
  cases protectsLife <;> cases protectsProperty <;> simp_all [servesSafetyPurposes]
example : servesSafetyPurposes true true = true := by decide
example : servesSafetyPurposes true false = false := by decide

/- 原文
第五条　市、县（市、区）人民政府应当依法设立防汛防旱防风指挥机构（以下简称“三防指挥机构”），在上级三防指挥机构和本级人民政府的领导下，统一指挥本行政区域内暴雨灾害防御工作。
-/

/- 三防指挥机构的领导关系。统一指挥本区域暴雨灾害防御工作的三防指挥机构同时接受上级三防指挥机构和本级人民政府领导。 -/
def hasDualLeadership (underSuperiorCommand underLocalGovernment : Bool) : Bool :=
  underSuperiorCommand && underLocalGovernment
theorem commandRequiresLocalGovernment (underSuperiorCommand underLocalGovernment : Bool) (h : hasDualLeadership underSuperiorCommand underLocalGovernment = true) : underLocalGovernment = true := by
  cases underSuperiorCommand <;> cases underLocalGovernment <;> simp_all [hasDualLeadership]
example : hasDualLeadership true true = true := by decide
example : hasDualLeadership true false = false := by decide

/- 原文
第六条　气象主管机构负责暴雨天气的监测、预报、预警，参与暴雨灾害应急处置，协助有关部门做好暴雨引发的次生灾害的监测、预报、预警。
应急管理部门负责组织指导暴雨灾害应急处置工作，组织核查灾情、发布灾情及救灾工作情况，组织、协调灾区救灾和救助受灾群众，依法监督、指导和协调抢险救灾时期安全生产工作。
发展改革、教育、工业和信息化、公安、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文广旅体、卫生健康、城管、林业、海事、水文、消防救援、电力、通信等部门和单位，在各自职责范围内做好暴雨灾害防御相关工作。
-/

/- 应急管理部门的灾情核查与发布职责。应急管理部门组织核查灾情，并发布灾情及救灾工作情况。 -/
def performsVerificationAndPublication (organizesVerification publishesDisasterAndReliefInformation : Bool) : Bool :=
  organizesVerification && publishesDisasterAndReliefInformation
theorem emergencyDutiesIncludePublication (organizesVerification publishesDisasterAndReliefInformation : Bool) (h : performsVerificationAndPublication organizesVerification publishesDisasterAndReliefInformation = true) : publishesDisasterAndReliefInformation = true := by
  cases organizesVerification <;> cases publishesDisasterAndReliefInformation <;> simp_all [performsVerificationAndPublication]
example : performsVerificationAndPublication true true = true := by decide
example : performsVerificationAndPublication true false = false := by decide

/- 原文
第四十六条　市、县（市、区）人民政府、乡镇人民政府、街道办事处和有关部门的工作人员，在暴雨灾害防御工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，可以依法从轻、减轻处分。
-/

/- 不可抗力造成损失的免责情形。工作人员已依法履行法定职责且因不可抗力造成损失时，适用依法免予或者不予追责问责的分支。 -/
def qualifiesForForceMajeureExemption (lawfullyPerformedDuties forceMajeureCausedLoss : Bool) : Bool :=
  lawfullyPerformedDuties && forceMajeureCausedLoss
theorem forceMajeureExemptionRequiresCausation (lawfullyPerformedDuties forceMajeureCausedLoss : Bool) (h : qualifiesForForceMajeureExemption lawfullyPerformedDuties forceMajeureCausedLoss = true) : forceMajeureCausedLoss = true := by
  cases lawfullyPerformedDuties <;> cases forceMajeureCausedLoss <;> simp_all [qualifiesForForceMajeureExemption]
example : qualifiesForForceMajeureExemption true true = true := by decide
example : qualifiesForForceMajeureExemption true false = false := by decide

end LocalLaw.«广东省».«肇庆市».«肇庆市暴雨灾害防御条例»
