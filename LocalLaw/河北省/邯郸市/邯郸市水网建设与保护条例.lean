import Std

/- 《邯郸市水网建设与保护条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水网建设与保护条例»

/- 原文
第七条　市人民政府水行政主管部门根据年度水源预测可供水量和县（市、区）人民政府水行政主管部门、单位用水需求计划，制订水利年度水量分配方案和调度计划，实施水量统一调度，有关县（市、区）人民政府应当执行。
-/

/- 年度水量分配及调度计划的编制依据。市水行政主管部门编制方案及计划时，根据年度预测可供水量和县级水行政主管部门、单位的用水需求计划。 -/
def article7PlanningInputs (annualForecast countyDemand unitDemand : Bool) : Bool :=
  annualForecast && countyDemand && unitDemand

theorem article7_userDemandRequired (annualForecast countyDemand : Bool) :
    article7PlanningInputs annualForecast countyDemand false = false := by
  simp [article7PlanningInputs]

example : article7PlanningInputs true true true = true := by decide
example : article7PlanningInputs true false true = false := by decide
example : article7PlanningInputs false true true = false := by decide

/- 原文
第十九条　对城市水系具有管辖权的水网管理单位，须按城市景观建设与管护要求，制定建设规划和具体管理细则，报本级人民政府批准。
-/

/- 城市水系建设规划及管理细则的报批职责。对城市水系有管辖权的水网管理单位须按照城市景观建设与管护要求制定建设规划及具体管理细则，并报本级政府批准。 -/
def article19CompilationAndSubmission
    (hasJurisdiction followsLandscapeRequirements hasPlan hasRules submittedToSameLevel : Bool) : Bool :=
  !hasJurisdiction ||
    (followsLandscapeRequirements && hasPlan && hasRules && submittedToSameLevel)

theorem article19_submissionAloneInsufficient (landscape plan rules : Bool)
    (missing : plan = false ∨ rules = false) :
    article19CompilationAndSubmission true landscape plan rules true = false := by
  rcases missing with h | h <;> simp [article19CompilationAndSubmission, h]

example : article19CompilationAndSubmission true true true true true = true := by decide
example : article19CompilationAndSubmission true true true true false = false := by decide
example : article19CompilationAndSubmission true false true true true = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市水网建设与保护条例»


/- 《邯郸市水网建设与保护条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水网建设与保护条例».Extra26

/- 原文
第二十六条　市、县级水网管理单位要在所属危桥、危闸以及河渠危险地段设置明显的警示标志。
-/

/- 全文。市县水网单位须在所属危桥、危闸和危险河渠设明显警示。 -/
def waterNetworkWarning26 (municipalOrCountyManager withinAssignedArea unsafeBridge unsafeGate dangerousCanalReach : Bool) : Bool := municipalOrCountyManager && withinAssignedArea && (unsafeBridge || unsafeGate || dangerousCanalReach)
theorem waterNetworkWarning26Positive : waterNetworkWarning26 true true false false true = true := rfl
example : waterNetworkWarning26 true true false false true = true := rfl
example : waterNetworkWarning26 true false false false true = false := rfl

/- 原文
第二十八条　禁止在水网工程保护范围内从事影响水网安全运行的爆破、打井、采石、取土等活动。
-/

/- 范围和禁令。水网工程保护区内禁止从事影响水网安全运行的列举行为。 -/
def waterNetworkActivityBan28 (withinProtectedArea statutoryActivity affectsSafeNetworkOperation : Bool) : Bool := withinProtectedArea && statutoryActivity && affectsSafeNetworkOperation
theorem waterNetworkActivityBan28Positive : waterNetworkActivityBan28 true true true = true := rfl
example : waterNetworkActivityBan28 true true true = true := rfl
example : waterNetworkActivityBan28 true true false = false := rfl

/- 原文
第三十三条　水网管理单位要依法建立健全水量、水质监测站点，逐步实现自动测报和远程监控。
-/

/- 全文。水网单位依法设置水量水质站点并逐步自动测报及远程监控。 -/
def waterMonitoringStations33 (networkManager lawfulStations waterQuantity waterQuality progressiveAutomation : Bool) : Bool := networkManager && lawfulStations && waterQuantity && waterQuality && progressiveAutomation
theorem waterMonitoringStations33Positive : waterMonitoringStations33 true true true true true = true := rfl
example : waterMonitoringStations33 true true true true true = true := rfl
example : waterMonitoringStations33 true true true false true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市水网建设与保护条例».Extra26
