import Std

/- 《清远市城乡基层网格化服务管理条例》
清远市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
-/

namespace LocalLaw.«广东省».«清远市».«清远市城乡基层网格化服务管理条例»

/- 原文
第三条　城乡基层网格化服务管理坚持系统治理、依法治理、综合治理、源头治理相结合，构建党委领导、党政统筹、职能部门协同、社会各方参与的工作机制。
发挥中国共产党基层组织在城乡基层网格化服务管理中的领导作用，推动社会治理和服务重心向基层下移，构建基层社会治理新格局。
-/

/- 第一款治理原则。系统、依法、综合与源头治理相结合。 -/
def integratedGovernance (systematic lawful comprehensive atSource : Bool) : Bool :=
  systematic && lawful && comprehensive && atSource

theorem integratedGovernanceRule (atSource : Bool) :
    integratedGovernance true true true atSource = atSource := rfl

example : integratedGovernance true true true true = true := by decide
example : integratedGovernance true true true false = false := by decide

/- 原文
第五条　市、县（市、区）、乡镇人民政府（街道办事处）负责城乡基层网格化服务管理工作的部门（机构）承担城乡基层网格化服务管理的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评等工作。
公安、民政、司法行政、财政、人力资源和社会保障、生态环境、自然资源、住房和城乡建设、农业农村、卫生健康、应急管理、市场监督管理、政务服务数据管理、信访、网信、城管、民族宗教、水利、退役军人服务保障、消防救援等部门或者单位组成网格化联动部门，按照各自职责做好城乡基层网格化服务管理相关工作。
-/

/- 第一款跟踪反馈。各级负责该项工作的部门或机构承担跟踪反馈工作。 -/
def followupDuty (gridServiceManagement designatedDepartment : Bool) : Bool :=
  gridServiceManagement && designatedDepartment

theorem followupDutyRule (designatedDepartment : Bool) :
    followupDuty true designatedDepartment = designatedDepartment := rfl

example : followupDuty true true = true := by decide
example : followupDuty true false = false := by decide

/- 原文
第十三条　市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当会同有关部门和单位编制网格员履职事项清单，并向社会公布。
网格员承担以下工作事项：
（一）日常巡查。常态化走访网格内群众、企业，收集服务需求。重点开展网格内矛盾纠纷、社会治安、公共安全等问题隐患排查。
（二）信息采集。协助有关部门采集或者核实网格化服务管理的基本信息、动态信息以及群众服务需求信息。
（三）问题线索报告。报告网格内涉及网格服务管理事项的问题以及案（事）件线索。
（四）应急调处。对发现的纠纷进行劝导、调解；为群众提供应急服务；及时报告突发群体事件、公共安全事件和涉嫌违法犯罪行为，并视情况协同处置。
（五）法治宣传。参与平安建设、扫黑除恶、综治维稳、反电信网络诈骗等宣传。
（六）法律法规授权的其他工作事项。
-/

/- 第一款清单公开。市及县级主管部门会同有关部门和单位编制履职清单，并向社会公布。 -/
def dutyListPublished (jointCompilation publicRelease : Bool) : Bool :=
  jointCompilation && publicRelease

theorem dutyListPublishedRule (publicRelease : Bool) :
    dutyListPublished true publicRelease = publicRelease := rfl

example : dutyListPublished true true = true := by decide
example : dutyListPublished true false = false := by decide

/- 原文
第十八条　城乡基层网格化服务管理工作包括下列事项：
（一）采集基础信息以及收集社情民意。全面采集网格内有关基本治安要素的信息，及时了解社情民意，排查、梳理、处理各种不安定因素；
（二）排查整治安全隐患。配合相关职能部门对网格内社会治安、公共安全等问题隐患开展排查；
（三）排查化解矛盾纠纷。全面排查网格内各类矛盾纠纷，及时予以化解和处置，积极协调有关调解组织和职能部门开展调处；
（四）做好公共服务和志愿服务。在劳动就业、社会保险、社会救助、社会福利等方面,为网格内的村（居）民群众提供高效便捷的综合服务，协助相关职能部门对网格内流动人口和特殊人群开展服务管理和救助；
（五）做好相关法律、法规、政策宣传和基层平安创建等工作；
（六）市、县（市、区）人民政府决定通过网格开展的其他事项。
-/

/- 第四项公共服务。向网格内村居民提供社会保险等方面的综合服务。 -/
def socialInsuranceService (gridResident socialInsuranceMatter : Bool) : Bool :=
  gridResident && socialInsuranceMatter

theorem socialInsuranceServiceRule (socialInsuranceMatter : Bool) :
    socialInsuranceService true socialInsuranceMatter = socialInsuranceMatter := rfl

example : socialInsuranceService true true = true := by decide
example : socialInsuranceService true false = false := by decide

/- 原文
第四十条　违反本条例规定，在城乡基层网格化服务管理工作中，网格员、信息员侵犯公民、法人和其他组织合法权益造成损害的，依法承担法律责任。
-/

/- 侵犯合法权益造成损害的法律责任。网格员、信息员在网格化服务管理中违反条例，侵害合法权益并造成损害，依法承担法律责任。 -/
def legalLiability (coveredWorkerConduct ordinanceViolation rightsInfringed damage : Bool) : Bool :=
  coveredWorkerConduct && ordinanceViolation && rightsInfringed && damage

theorem legalLiabilityRule (damage : Bool) :
    legalLiability true true true damage = damage := rfl

example : legalLiability true true true true = true := by decide
example : legalLiability true true true false = false := by decide

end LocalLaw.«广东省».«清远市».«清远市城乡基层网格化服务管理条例»
