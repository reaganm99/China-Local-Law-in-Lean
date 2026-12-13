import Std

/- 《潍坊市道路交通安全条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2023-01-10，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市道路交通安全条例»

/- 原文
第十四条　公安机关交通管理部门查获机动车驾驶人有吸食、注射毒品后驾驶机动车行为的，应当注销其驾驶证并移送有关部门处理。
道路运输企业、校车服务提供者发现驾驶人有吸食、注射毒品行为的，应当立即停止其驾驶行为，并向公安机关报告。
-/

/- 两款规定的执法及报告义务；查获、发现均为已认定事实。交管查获触发注销并移送；道路运输企业或校车服务提供者发现触发立即停止驾驶并报告公安机关 -/
inductive DrugDrivingResponse where
  | cancelLicence | referToRelevantDepartment | stopDrivingImmediately | reportToPolice
  deriving DecidableEq

def drugDrivingResponses (trafficPoliceApprehended operatorDiscovered : Bool) :
    List DrugDrivingResponse :=
  (if trafficPoliceApprehended then [.cancelLicence, .referToRelevantDepartment] else []) ++
  (if operatorDiscovered then [.stopDrivingImmediately, .reportToPolice] else [])

theorem operatorDiscoveryTriggersDuties (apprehended : Bool) :
    DrugDrivingResponse.stopDrivingImmediately ∈ drugDrivingResponses apprehended true ∧
    DrugDrivingResponse.reportToPolice ∈ drugDrivingResponses apprehended true := by
  cases apprehended <;> decide

example : drugDrivingResponses true false = [.cancelLicence, .referToRelevantDepartment] := by decide
example : drugDrivingResponses false false = [] := by decide

/- 原文
第二十八条　下列路段、路口应当设置交通技术监控设备，并向社会公布：
1.  危险或者道路交通事故多发的；
2.  违法行为多发或者交通秩序混乱的；
3.  执勤警力难以覆盖且交通流量较大的；
（四）其他需要设置交通技术监控设备的路段、路口。
-/

/- 应设置监控并公布的法定条件；各项事实和兜底需要均为输入。危险、事故多发、违法多发或秩序混乱可各自触发，警力难覆盖须同时交通流量较大，另有兜底项 -/
def needsTrafficMonitoringAndPublication (dangerous frequentCrashes frequentViolations
    disorder limitedCoverage heavyTraffic otherwiseNeeded : Bool) : Bool :=
  dangerous || frequentCrashes || frequentViolations || disorder ||
    (limitedCoverage && heavyTraffic) || otherwiseNeeded

theorem limitedCoverageAloneInsufficient :
    needsTrafficMonitoringAndPublication false false false false true false false = false := by decide

example : needsTrafficMonitoringAndPublication false false false false true true false = true := by decide
example : needsTrafficMonitoringAndPublication false false false false false true false = false := by decide

/- 原文
第六十六条　本条例下列用语的含义：
（一）道路交通设施，是指交通信号灯、交通标志、交通标线、交通技术监控设备等用于保证道路交通安全畅通的设施。
（二）重点车辆，是指大中型客车、重中型货车或者牵引车、危险品运输车、校车。
（三）三轮车、四轮车、摩托车，是指未列入《道路机动车辆生产企业及产品公告》目录，以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
（四）城市快速路，是指在城市内修建的，实行中央分隔、全部控制出入、控制出入口间距及形式，具有单向双车道及以上的车道，并设有配套的交通安全与管理设施的城市道路。
-/

/- 第四项城市快速路的定义；设施配套是否符合由事实输入。城市道路须同时符合中央分隔、全部控制出入、控制出入口间距及形式、单向至少两车道和设施条件 -/
def isUrbanExpressway (urbanRoad divided fullAccessControl controlledSpacing controlledForm
    hasSafetyAndManagementFacilities : Bool) (lanesPerDirection : Nat) : Bool :=
  urbanRoad && divided && fullAccessControl && controlledSpacing && controlledForm &&
    decide (2 ≤ lanesPerDirection) && hasSafetyAndManagementFacilities

theorem uncontrolledAccessExcludesExpressway (urban divided spacing form facilities : Bool)
    (lanes : Nat) : isUrbanExpressway urban divided false spacing form facilities lanes = false := by
  cases urban <;> cases divided <;> rfl

example : isUrbanExpressway true true true true true true 2 = true := by decide
example : isUrbanExpressway true true true true true true 1 = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市道路交通安全条例»
