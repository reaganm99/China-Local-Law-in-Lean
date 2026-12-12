import Std

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国反电信网络诈骗法》办法»

/- 原文
第七条　“96110”为反电信网络诈骗专用号码，用于电信网络诈骗行为的举报和反电信网络诈骗的宣传防范、预警劝阻以及处置措施的申诉处理等工作。
公安机关应当会同有关部门建立和完善“96110”运行机制，加强工作人员业务培训和管理，规范工作流程，提高举报、申诉等事项的处理能力。
-/

/- 第二款中的申诉事项管理。以合取表示会同有关部门建立完善运行机制、加强工作人员业务培训和管理、规范工作流程以及提高申诉事项处理能力。 -/
def appealAdministration (jointMechanism staffTraining staffManagement regularWorkflow appealCapacity : Bool) : Bool :=
  jointMechanism && staffTraining && staffManagement && regularWorkflow && appealCapacity

theorem appealAdministrationRequiresRegularWorkflow
    (jointMechanism staffTraining staffManagement regularWorkflow appealCapacity : Bool)
    (h : appealAdministration jointMechanism staffTraining staffManagement regularWorkflow appealCapacity = true) :
    regularWorkflow = true := by
  cases regularWorkflow <;> simp_all [appealAdministration]

example : appealAdministration true true true true true = true := by decide
example : appealAdministration true true false true true = false := by decide

/- 原文
第二十九条　个人信息处理者应当依照《中华人民共和国个人信息保护法》《中华人民共和国反电信网络诈骗法》等法律、法规规定，根据合法、正当、必要和诚信的原则处理个人信息，采取必要措施保障所处理个人信息的安全，防范个人信息被非法公开、提供或者买卖。
公安机关办理电信网络诈骗案件，应当同时查证犯罪所利用的个人信息来源，依法追究相关人员和单位责任。
-/

/- 第一款中的个人信息处理原则。将合法、正当、必要和诚信四项处理原则表示为累积要求。 -/
def processingPrinciples (lawful proper necessary goodFaith : Bool) : Bool :=
  lawful && proper && necessary && goodFaith

theorem processingPrinciplesRequireNecessity (lawful proper necessary goodFaith : Bool)
    (h : processingPrinciples lawful proper necessary goodFaith = true) :
    necessary = true := by
  cases necessary <;> simp_all [processingPrinciples]

example : processingPrinciples true true true true = true := by decide
example : processingPrinciples true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国反电信网络诈骗法》办法»
