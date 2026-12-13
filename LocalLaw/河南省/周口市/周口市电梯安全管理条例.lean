import Std

/- 《周口市电梯安全管理条例》
周口市人民代表大会常务委员会 · 索引公布日 2022-08-29，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
-/

namespace LocalLaw.«河南省».«周口市».«周口市电梯安全管理条例»

/- 原文
第三条　本条例所称电梯，是指按照国务院批准的特种设备目录确定的电梯，包括载人（货）电梯、自动扶梯、自动人行道和杂物电梯等。
-/

/- 目录认定依据。电梯定义以国务院批准的特种设备目录确定为依据。 -/
def catalogElevator (catalogStateCouncilApproved listedAsElevator : Bool) : Bool :=
  catalogStateCouncilApproved && listedAsElevator

theorem catalogElevatorRequiresBoth (catalogStateCouncilApproved listedAsElevator : Bool) (h : catalogElevator catalogStateCouncilApproved listedAsElevator = true) :
    catalogStateCouncilApproved = true ∧ listedAsElevator = true := by
  cases catalogStateCouncilApproved <;> cases listedAsElevator <;> simp_all [catalogElevator]

example : catalogElevator true true = true := by decide
example : catalogElevator true false = false := by decide

/- 原文
第六条　市、县（市）、区市场监督管理部门是特种设备安全监督主管部门，对本行政区域内电梯安全实施监督管理。
发展改革、教育、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、商务、文化广电旅游、应急管理、消防救援等部门或者机构应当按照各自职责，共同做好电梯安全监督管理相关工作。
-/

/- 市场监管部门监督范围。由本行政区域的市场监督管理部门实施电梯安全监督管理。 -/
def elevatorSupervisionAuthority (marketRegulator withinJurisdiction : Bool) : Bool :=
  marketRegulator && withinJurisdiction

theorem elevatorSupervisionAuthorityRequiresBoth (marketRegulator withinJurisdiction : Bool) (h : elevatorSupervisionAuthority marketRegulator withinJurisdiction = true) :
    marketRegulator = true ∧ withinJurisdiction = true := by
  cases marketRegulator <;> cases withinJurisdiction <;> simp_all [elevatorSupervisionAuthority]

example : elevatorSupervisionAuthority true true = true := by decide
example : elevatorSupervisionAuthority true false = false := by decide

/- 原文
第十五条　电梯生产单位应当对电梯安全性能负责，并遵守下列规定:
（一）在电梯投入使用前，为电梯使用单位提供安全使用培训服务；
（二）对电梯安全运行和维护保养情况进行跟踪调查和了解并如实记录；对存在的问题提出改进建议；
（三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，并向特种设备安全监督主管部门报告；
（四）法律、法规以及安全技术规范和相关标准等其他规定。
-/

/- 第二项运行和维保跟踪义务。生产单位应跟踪调查了解电梯运行和维保情况并如实记录。 -/
def manufacturerFollowUp (operatingAndMaintenanceFollowed truthfullyRecorded : Bool) : Bool :=
  operatingAndMaintenanceFollowed && truthfullyRecorded

theorem manufacturerFollowUpRequiresBoth (operatingAndMaintenanceFollowed truthfullyRecorded : Bool) (h : manufacturerFollowUp operatingAndMaintenanceFollowed truthfullyRecorded = true) :
    operatingAndMaintenanceFollowed = true ∧ truthfullyRecorded = true := by
  cases operatingAndMaintenanceFollowed <;> cases truthfullyRecorded <;> simp_all [manufacturerFollowUp]

example : manufacturerFollowUp true true = true := by decide
example : manufacturerFollowUp true false = false := by decide

/- 原文
第十九条　电梯所有权人应当承担电梯改造、修理、更新、维护保养、检验、检测、日常运行等相关费用，并定期公示费用使用情况。委托物业服务企业或者其他管理人管理电梯并另有约定的，从其约定。
住宅小区电梯的改造、修理、更新以及加装视频监控设施、配置备用电源或者电梯自动救援操作装置等费用，依照有关规定从住宅专项维修资金中列支；无住宅专项维修资金或者资金不足的，由电梯所有权人筹集。
经电梯所有权人共同决定，住宅小区电梯投放商业广告的收入可以优先用于电梯修理、维护保养和保险等支出。
-/

/- 一般费用和公示义务。一般安排下所有权人承担电梯相关费用并定期公示使用情况。 -/
def ownerExpenseDuties (ownerBearsCosts periodicDisclosure : Bool) : Bool :=
  ownerBearsCosts && periodicDisclosure

theorem ownerExpenseDutiesRequiresBoth (ownerBearsCosts periodicDisclosure : Bool) (h : ownerExpenseDuties ownerBearsCosts periodicDisclosure = true) :
    ownerBearsCosts = true ∧ periodicDisclosure = true := by
  cases ownerBearsCosts <;> cases periodicDisclosure <;> simp_all [ownerExpenseDuties]

example : ownerExpenseDuties true true = true := by decide
example : ownerExpenseDuties true false = false := by decide

/- 原文
第二十一条　电梯维护保养单位应当对其维护保养的电梯安全性能负责，确保维护保养质量，遵守下列规定：
（一）根据法律、法规以及安全技术规范和相关标准等规定，按照维护保养合同、产品使用维护说明书对电梯进行维护保养；
（二）维护保养人员具有相应资格，在维护保养现场采取必要的安全防护措施，保证作业安全；
（三）定期对维护保养人员进行安全教育和培训，建立教育培训档案，培训记录等资料保存期限不少于规定时限；
（四）接到故障通知、事故报告或者电梯乘用人求助后，立即赶赴现场，及时排除故障，并实施救援；
（五）在维护保养过程中发现电梯未经定期检验、检验不合格的，存在事故隐患、报停、报废电梯的，或者违规进行电梯更新、改造、修理的，立即书面告知电梯使用单位；
（六）对公众聚集场所使用频次较高的电梯以及使用年限超过十五年的电梯，根据电梯运行的实际状况，增加维护保养次数和维护保养项目；
（七）不得将维护保养业务转包或者以授权、委托、挂靠等方式变相转包；
（八）法律、法规以及安全技术规范和相关标准等其他规定。
-/

/- 第三项定期培训及档案。维护保养单位须组织定期培训并建立教育培训档案。 -/
def maintenanceTrainingDuties (periodicTraining trainingArchive : Bool) : Bool :=
  periodicTraining && trainingArchive

theorem maintenanceTrainingDutiesRequiresBoth (periodicTraining trainingArchive : Bool) (h : maintenanceTrainingDuties periodicTraining trainingArchive = true) :
    periodicTraining = true ∧ trainingArchive = true := by
  cases periodicTraining <;> cases trainingArchive <;> simp_all [maintenanceTrainingDuties]

example : maintenanceTrainingDuties true true = true := by decide
example : maintenanceTrainingDuties true false = false := by decide

end LocalLaw.«河南省».«周口市».«周口市电梯安全管理条例»
