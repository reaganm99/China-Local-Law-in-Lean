import Std

/- 《北京市实施《中华人民共和国防洪法》办法》
国家库镜像公布日 2019-07-26，施行日 2019-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法»

/- 原文 · 第四十五条
第四十五条　违反本办法第十九条规定，在水库、闸坝管理和保护范围内以及河道、湖泊保护范围内，进行爆破、打井、采石、取土等危害防洪工程设施安全的活动的，由水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处1万元以上5万元以下罚款。
-/

/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 5000000, amount45 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法»


/- 《北京市实施《中华人民共和国防洪法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2019-07-26，施行日 2019-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法».Extra1

/- 原文
第一条　为了实施《中华人民共和国防洪法》（以下简称《防洪法》），结合本市实际情况，制定本办法。
-/

/- 立法依据和地方适配。实施防洪法并结合北京实际 -/
def localFloodLawImplementation (implementsFloodLaw reflectsBeijingCircumstances : Bool) : Bool :=
  implementsFloodLaw && reflectsBeijingCircumstances

theorem localFloodLawImplementationBoundary :
    localFloodLawImplementation true true = true ∧ localFloodLawImplementation true false = false := by decide

example : localFloodLawImplementation true true = true := by decide
example : localFloodLawImplementation true false = false := by decide

/- 原文
第十条　永定河防洪规划按照国务院批准的方案执行，其他河道的防洪规划按照下列规定编制和批准：
（一）潮白河、北运河（含温榆河）、拒马河、泃洳河防洪规划由市水行政主管部门组织有关部门协同海河流域管理机构编制，经市人民政府审查提出意见后，报国务院水行政主管部门批准；
（二）凉水河、通惠河、清河以及其他跨区河道防洪规划由市水行政主管部门组织有关区水行政主管部门编制，征求有关区人民政府意见后，报市人民政府批准；
（三）除第（一）项、第（二）项规定以外的其他河道的防洪规划由河道所在地的区水行政主管部门会同有关部门编制，报本级人民政府批准，并报市水行政主管部门备案。
-/

/- 第三项其他河道规划。所在地的区水主管部门会同有关部门编制，经同级政府批准向市水主管部门备案 -/
def localRiverPlanProcedure (neitherCentralNorCrossDistrict districtAuthorityAndDepartments districtApproval municipalWaterFiling : Bool) : Bool :=
  neitherCentralNorCrossDistrict && districtAuthorityAndDepartments && districtApproval && municipalWaterFiling

theorem localRiverPlanProcedureBoundary :
    localRiverPlanProcedure true true true true = true ∧ localRiverPlanProcedure true true true false = false := by decide

example : localRiverPlanProcedure true true true true = true := by decide
example : localRiverPlanProcedure true true true false = false := by decide

/- 原文
第十六条　永定河、潮白河、北运河等市管河道实行河道管理机构统一管理与河流所在地的区水行政主管部门分段管理相结合；其他市管河流、渠道、水库、湖泊由市水行政主管部门授权的河道管理单位负责监督管理。
前款规定以外的其他河流、湖泊由其所在地的区水行政主管部门负责监督管理。
-/

/- 区水行政管理权限。市管规定之外的其他河流湖泊由所在地的区水行政主管部门监督管理 -/
def districtWaterManagement (outsideMunicipalManagement riverOrLake districtOfLocation : Bool) : Bool :=
  outsideMunicipalManagement && riverOrLake && districtOfLocation

theorem districtWaterManagementBoundary :
    districtWaterManagement true true true = true ∧ districtWaterManagement true true false = false := by decide

example : districtWaterManagement true true true = true := by decide
example : districtWaterManagement true true false = false := by decide

/- 原文
第十九条　在水库、闸坝管理和保护范围内以及河道、湖泊保护范围内，禁止进行爆破、打井、采石、取土等危害防洪工程设施安全的活动。
-/

/- 保护范围内一般活动禁令。在条示管理或保护范围内禁止危害防洪工程设施安全的活动 -/
def floodFacilityProtection (statutoryProtectedArea threatensFloodControlWorks : Bool) : Bool :=
  statutoryProtectedArea && threatensFloodControlWorks

theorem floodFacilityProtectionBoundary :
    floodFacilityProtection true true = true ∧ floodFacilityProtection true false = false := by decide

example : floodFacilityProtection true true = true := by decide
example : floodFacilityProtection true false = false := by decide

/- 原文
第二十九条　防汛抗洪工作实行各级人民政府行政首长负责制，统一指挥、分级分部门负责。
-/

/- 工作领导制度。实行行政首长负责、统一指挥和分级分部门负责 -/
def floodCommandArrangement (chiefExecutiveResponsibility unifiedCommand tieredDepartmentalResponsibility : Bool) : Bool :=
  chiefExecutiveResponsibility && unifiedCommand && tieredDepartmentalResponsibility

theorem floodCommandArrangementBoundary :
    floodCommandArrangement true true true = true ∧ floodCommandArrangement true true false = false := by decide

example : floodCommandArrangement true true true = true := by decide
example : floodCommandArrangement true true false = false := by decide

/- 原文
第三十二条　区人民政府防汛指挥机构由区有关部门、当地驻军、人民武装部等单位负责人组成，区长担任指挥，其办事机构设在区应急管理部门。
乡、镇人民政府和街道办事处应当设立防汛机构，在上级防汛指挥机构的领导下，负责本行政区域内的防汛抗洪工作。
-/

/- 基层防汛机构。乡镇政府及街道应设机构，并在上级指挥下负责属地工作 -/
def localFloodOffice (townshipTownOrStreet establishedFloodOffice underSuperiorCommand territoryAssigned : Bool) : Bool :=
  townshipTownOrStreet && establishedFloodOffice && underSuperiorCommand && territoryAssigned

theorem localFloodOfficeBoundary :
    localFloodOffice true true true true = true ∧ localFloodOffice true true true false = false := by decide

example : localFloodOffice true true true true = true := by decide
example : localFloodOffice true true true false = false := by decide

/- 原文
第三十四条　永定河防御洪水方案按照国务院批准的方案执行，其他河道、水库、湖泊防御洪水方案按下列规定编制和批准：
（一）潮白河、北运河（含温榆河）以及其他跨省、市河道防御洪水方案由市水行政主管部门协同海河流域管理机构编制，经市人民政府审查提出意见后，报国务院水行政主管部门批准；
（二）密云水库、官厅水库防御洪水方案由市水行政主管部门编制，报市人民政府批准，并报国务院水行政主管部门备案；
（三）怀柔水库、十三陵水库、城市河湖以及其他市管水库、河道防御洪水方案由各管理单位编制，报市水行政主管部门批准；
（四）除第（二）项、第（三）项规定以外的其他大、中型水库防御洪水方案由所在地的区水行政主管部门和有关部门编制，报本级人民政府批准，并报市水行政主管部门备案；
（五）除第（一）项、第（二）项、第（三）项、第（四）项规定以外的其他河道、小型水库防御洪水方案由所在地的区水行政主管部门编制，报本级人民政府批准。
-/

/- 密云、官厅水库程序。市水主管部门编制、市政府批准并向国务院水行政主管部门备案 -/
def reservoirPlanProcedure (miyun guanting draftedByMunicipalWaterAuthority municipalApproval centralWaterFiling : Bool) : Bool :=
  (miyun || guanting) && draftedByMunicipalWaterAuthority && municipalApproval && centralWaterFiling

theorem reservoirPlanProcedureBoundary :
    reservoirPlanProcedure true true true true true = true ∧ reservoirPlanProcedure true true true true false = false := by decide

example : reservoirPlanProcedure true true true true true = true := by decide
example : reservoirPlanProcedure true true true true false = false := by decide

/- 原文
第三十七条　在汛期，公安、交通等有关部门应当保障防汛指挥和抢险救灾车辆优先通行，并按特种车辆对待。
防汛指挥和抢险救灾车辆标志由市公安交通管理部门印制，市防汛指挥机构统一核发。
-/

/- 汛期车辆优先通行。汛期防汛指挥或抢险救灾车辆享有优先通行并按特种车辆对待 -/
def floodVehiclePriority (floodSeason commandVehicle reliefVehicle : Bool) : Bool :=
  floodSeason && (commandVehicle || reliefVehicle)

theorem floodVehiclePriorityBoundary :
    floodVehiclePriority true true true = true ∧ floodVehiclePriority false true true = false := by decide

example : floodVehiclePriority true true true = true := by decide
example : floodVehiclePriority false true true = false := by decide

/- 原文
第四十一条　在汛期，气象、水文、电信、运输、电力、物资、商业、公安等有关单位应当按照各自的职责，优先为防汛抗洪服务。
-/

/- 汛期优先服务。所列单位在汛期按自身职责优先服务防汛抗洪 -/
def priorityFloodSupport (floodSeason coveredUnit withinAssignedDuties : Bool) : Bool :=
  floodSeason && coveredUnit && withinAssignedDuties

theorem priorityFloodSupportBoundary :
    priorityFloodSupport true true true = true ∧ priorityFloodSupport true true false = false := by decide

example : priorityFloodSupport true true true = true := by decide
example : priorityFloodSupport true true false = false := by decide

/- 原文
第四十八条　本办法自2001年6月1日起施行。
-/

/- 施行日。起点为2001年6月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFloodMeasure (date : Nat) : Bool :=
  decide (20010601 ≤ date)

theorem effectiveFloodMeasureBoundary :
    effectiveFloodMeasure 20010601 = true ∧ effectiveFloodMeasure 20010531 = false := by decide

example : effectiveFloodMeasure 20010601 = true := by decide
example : effectiveFloodMeasure 20010531 = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法».Extra1
