import Std

/- 《徐州市农业机械安全监督管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市农业机械安全监督管理条例»

/- 原文
第十条　拖拉机、联合收割机驾驶（操作）人，应当接受有资质的农业机械驾驶（操作）培训机构的专业技术培训，经农业农村部门考试合格，领取驾驶（操作）证后，方可驾驶（操作）相应的农业机械。
机动植保机械、机动脱粒机、饲料粉碎机、插秧机、铡草机、微耕机、粮食烘干机等其它危及人身财产安全的农业机械使用（操作）人应当接受农业机械生产者、销售者的专业技术培训后，方可操作使用相应的农业机械。
-/

/- 农业机械驾驶操作资格。分别核对拖拉机与联合收割机的培训、考试、领证要求，以及其他危及人身财产安全的农业机械的培训要求 -/
def tractorOrCombineQualified
    (trainedByQualifiedInstitution passedAgricultureDepartmentExam
      receivedCorrespondingCertificate : Bool) : Bool :=
  trainedByQualifiedInstitution && passedAgricultureDepartmentExam &&
    receivedCorrespondingCertificate

def otherHazardousMachineQualified (trainedByProducer trainedBySeller : Bool) : Bool :=
  trainedByProducer || trainedBySeller

theorem tractorOrCombineRequiresCertificate (trained passed : Bool) :
    tractorOrCombineQualified trained passed false = false := by
  cases trained <;> cases passed <;> rfl

example : tractorOrCombineQualified true true true = true ∧
    otherHazardousMachineQualified false true = true := by decide
example : tractorOrCombineQualified true true false = false ∧
    otherHazardousMachineQualified false false = false := by decide

/- 原文
第二十条　农业机械在田间、场院等道路外停放或者作业过程中发生的事故，由农业农村部门负责处理；在道路上发生的交通事故，由公安交通管理部门负责处理，农业农村部门予以协助。
农业农村部门在处理农业机械事故时，对可能灭失或者以后难以取得的证据，可以依法先行登记保存。
农业机械事故的处理按照国家和省有关规定执行。
-/

/- 事故处理分工与证据登记保存。区分道路交通事故和道路外停放或作业事故的处理机关，道路交通事故由农业农村部门协助处理；农业农村部门处理农机事故时可依法先行登记保存有灭失或者日后取证困难风险的证据 -/
inductive AccidentContext where
  | offRoadWhileParkedOrWorking
  | roadTraffic
  deriving DecidableEq

inductive HandlingDepartment where
  | agricultureAndRuralAffairs
  | publicSecurityTrafficManagement
  deriving DecidableEq

def accidentDepartment : AccidentContext → HandlingDepartment
  | .offRoadWhileParkedOrWorking => .agricultureAndRuralAffairs
  | .roadTraffic => .publicSecurityTrafficManagement

def agricultureAssists : AccidentContext → Bool
  | .offRoadWhileParkedOrWorking => false
  | .roadTraffic => true

def evidencePreservationRisk (mayBeLost difficultToObtainLater : Bool) : Bool :=
  mayBeLost || difficultToObtainLater

theorem difficultToObtainEvidenceMeetsRiskCondition (mayBeLost : Bool) :
    evidencePreservationRisk mayBeLost true = true := by
  cases mayBeLost <;> rfl

example : accidentDepartment .roadTraffic = .publicSecurityTrafficManagement ∧
    agricultureAssists .roadTraffic = true ∧ evidencePreservationRisk false true = true := by decide

example : accidentDepartment .offRoadWhileParkedOrWorking = .agricultureAndRuralAffairs ∧
    evidencePreservationRisk false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市农业机械安全监督管理条例»
