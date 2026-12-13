import Std

/- 《北京市实施《中华人民共和国动物防疫法》办法》
国家库镜像公布日 2024-07-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法»

/- 原文 · 第二十三条
第二十三条　违反本办法第十五条规定，未取得定点屠宰证从事牛、羊、鸡、鸭屠宰活动的，由农业农村部门责令关闭，没收动物、动物产品、屠宰工具和设备以及违法所得。屠宰鸡、鸭货值金额不足一千元的，并处五千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下罚款。屠宰牛、羊货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
牛、羊、鸡、鸭定点屠宰厂（场）出借、转让定点屠宰证的，由农业农村部门吊销定点屠宰证；有违法所得的，由农业农村部门没收违法所得，并处五万元以上十万元以下罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount23 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset23 (fen : Nat) :
    (amount23 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount23 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount23 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount23, decide_eq_true_eq] <;> omega

example : (amount23 1 499999, amount23 1 500000, amount23 1 1000000, amount23 1 1000001) =
    (false, true, true, false) := by decide
example : (amount23 2 4999999, amount23 2 5000000, amount23 2 10000000, amount23 2 10000001) =
    (false, true, true, false) := by decide
example : (amount23 3 4999999, amount23 3 5000000, amount23 3 10000000, amount23 3 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十四条
第二十四条　违反本办法第十七条规定，在本市禁止区域或者场所销售家畜家禽活体的，由市场监督管理部门责令改正，给予警告，没收经营的家畜家禽和器具；情节严重的，对销售者可以并处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 99999, amount24 1 100000, amount24 1 1000000, amount24 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十五条
第二十五条　违反本办法第十八条规定，动物展示、演出、比赛活动的举办者以及互动体验场所的经营者，未建立并执行免疫、消毒、无害化处理、疫情报告、应急预案等防疫制度，或者动物展示、演出、比赛活动的举办者未按照规定报告的，由农业农村部门责令改正，给予警告；情节严重的，并处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount25 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset25 (fen : Nat) :
    (amount25 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount25, decide_eq_true_eq] <;> omega

example : (amount25 1 99999, amount25 1 100000, amount25 1 1000000, amount25 1 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法»


/- 《北京市实施《中华人民共和国动物防疫法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法».Extra1

/- 原文
第一条　为了实施《中华人民共和国动物防疫法》，结合本市实际情况，制定本办法。
-/

/- 制定依据。实施上位法并结合北京市实际 -/
def animalMeasureBasis (implementsNationalLaw reflectsLocalConditions : Bool) : Bool :=
  implementsNationalLaw && reflectsLocalConditions

theorem animalMeasureBasisRequiresReflectsLocalConditions (implementsNationalLaw : Bool) :
    animalMeasureBasis implementsNationalLaw false = false := by
  simp [animalMeasureBasis]

example : animalMeasureBasis true true = true := by decide
example : animalMeasureBasis true false = false := by decide

/- 原文
第六条　鼓励社会力量参与动物防疫工作。支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。
鼓励符合条件的行业协会、动物诊疗机构、专业实验室、执业兽医等单位和个人参与强制免疫、动物疫情应急处置、无害化处理、流浪犬猫的控制和处置等动物防疫工作，其中符合政府购买服务条件的，可以纳入政府购买服务指导性目录。
-/

/- 第一款社会参与。对单位或个人开展宣传教育、志愿服务和捐赠给予支持 -/
def socialParticipationSupported (organization individual education volunteering donation : Bool) : Bool :=
  (organization || individual) && (education || volunteering || donation)

theorem individualVolunteeringSupported (organization education donation : Bool) :
    socialParticipationSupported organization true education true donation = true := by
  simp [socialParticipationSupported]

example : socialParticipationSupported true false false false true = true := by decide
example : socialParticipationSupported true false false false false = false := by decide

/- 原文
第十四条　本市对生猪、牛、羊、鸡、鸭实行定点屠宰、集中检疫。农村地区个人自宰自食的除外。
-/

/- 适用对象及农村例外。列举五类畜禽；农村个人自宰自食排除该条要求 -/
inductive SlaughterSpecies where
  | pig | cattle | sheep | chicken | duck | other

def designatedSlaughterAndInspectionRequired (species : SlaughterSpecies)
    (rural personalSelfSlaughter ownConsumption : Bool) : Bool :=
  (match species with
    | .pig | .cattle | .sheep | .chicken | .duck => true
    | .other => false) &&
  !(rural && personalSelfSlaughter && ownConsumption)

theorem ruralPersonalConsumptionExempt (species : SlaughterSpecies) :
    designatedSlaughterAndInspectionRequired species true true true = false := by
  cases species <;> rfl

example : designatedSlaughterAndInspectionRequired .duck true true false = true := by decide
example : designatedSlaughterAndInspectionRequired .cattle true true true = false := by decide

/- 原文
第十七条　市农业农村部门按照国家规定，统筹考虑城市规划建设等情况，提出禁止家畜家禽活体交易的区域或者场所，报市人民政府批准后向社会公布。
禁止携带家畜家禽活体乘坐公共电汽车、轨道交通车辆、道路客运车辆等公共交通工具，法律法规另有规定的除外。
-/

/- 区域公布与乘车例外。提出区域或场所后须经市政府批准方可公布；活体畜禽乘公共交通受禁，法律法规例外除外 -/
def liveTradeAreaPublicationAllowed (proposedByAgricultureDepartment approvedByCity : Bool) : Bool :=
  proposedByAgricultureDepartment && approvedByCity

def liveAnimalTransitProhibited (liveLivestockOrPoultry publicTransit statutoryException : Bool) : Bool :=
  liveLivestockOrPoultry && publicTransit && !statutoryException

theorem statutoryTransportExceptionApplies (live transit : Bool) :
    liveAnimalTransitProhibited live transit true = false := by
  simp [liveAnimalTransitProhibited]

example : liveTradeAreaPublicationAllowed true true = true := by decide
example : liveTradeAreaPublicationAllowed true false = false := by decide
example : liveAnimalTransitProhibited true true false = true := by decide
example : liveAnimalTransitProhibited true true true = false := by decide

/- 原文
第十八条　动物展示、演出、比赛活动的举办者以及互动体验场所的经营者，应当在活动和经营场所显著位置公示依法取得的动物检疫证明、入境货物检验检疫证明和免疫证明，建立并执行免疫、消毒、无害化处理、疫情报告、应急预案等防疫制度。
活动举办场所和经营场所的提供者应当对检疫证明、免疫证明等文件进行查验，督促活动举办者和经营者落实动物防疫要求。
动物展示、演出、比赛活动的举办者，应当在活动举办五个工作日前向活动举办地的动物防疫部门报告。
-/

/- 证明公示、场所提供者文件查验及活动报送期限。用主体类别分配公示与核验职责；展示演出比赛举办者须向属地动物防疫部门提前至少五个工作日报告 -/
def animalDocumentsDisplayRequired (organizer operator : Bool) : Bool :=
  organizer || operator

def animalDocumentsVerificationRequired (eventVenueProvider businessVenueProvider : Bool) : Bool :=
  eventVenueProvider || businessVenueProvider

def animalEventReportOk (organizer reportedToLocalDepartment : Bool) (workingDaysAhead : Nat) :
    Bool :=
  !organizer || (reportedToLocalDepartment && decide (5 ≤ workingDaysAhead))

theorem fourWorkingDaysInsufficient (localReport : Bool) :
    animalEventReportOk true localReport 4 = false := by
  cases localReport <;> decide

example : animalEventReportOk true true 5 = true := by decide
example : animalEventReportOk true false 5 = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法».Extra1


/- 《北京市实施《中华人民共和国动物防疫法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法».Extra7

/- 原文
第七条　本市推动完善与天津市、河北省以及其他相关省市的动物防疫工作协作机制，加强风险评估、疫病净化、动物检疫、监测预警、行政执法等方面的交流合作，推进信息共享，共同做好区域动物防疫联防协作工作。
-/

/- 跨区域动物防疫的行政合作。本市推动与天津、河北及其他相关省市的行政合作机制并推进信息共享 -/
inductive AnimalHealthPartner where
  | tianjin | hebei | otherRelevantProvinceOrCity | unrelated

def jointAnimalHealthAdministration (beijingAuthority : Bool) (partner : AnimalHealthPartner)
    (administrativeCooperation informationSharing : Bool) : Bool :=
  beijingAuthority && administrativeCooperation && informationSharing &&
    match partner with
    | .unrelated => false
    | _ => true

theorem animalHealthPartnerScope :
    jointAnimalHealthAdministration true .otherRelevantProvinceOrCity true true = true ∧
    jointAnimalHealthAdministration true .unrelated true true = false := by decide

example : jointAnimalHealthAdministration true .hebei true true = true := by decide
example : jointAnimalHealthAdministration true .tianjin true false = false := by decide

/- 原文
第十二条　鼓励动物饲养场建立统一的生物安全管理体系和规定动物疫病监测体系，有计划地控制和净化重点动物疫病，建设无规定动物疫病生物安全隔离区、动物疫病净化场。
-/

/- 动物饲养场建立制度的倡导。倡导的主体为动物饲养场，条列倡导事项包括设立统一生物安全管理体系及法定动物疫病监测体系 -/
inductive FarmGovernanceMeasure where
  | unifiedSafetyGovernance | statutoryDiseaseMonitoringGovernance | other

def farmGovernanceEncouraged (animalFarm : Bool) (measure : FarmGovernanceMeasure) : Bool :=
  animalFarm && match measure with
  | .unifiedSafetyGovernance | .statutoryDiseaseMonitoringGovernance => true
  | .other => false

theorem farmGovernanceEncouragementBranches :
    farmGovernanceEncouraged true .unifiedSafetyGovernance = true ∧
    farmGovernanceEncouraged true .statutoryDiseaseMonitoringGovernance = true := by decide

example : farmGovernanceEncouraged true .statutoryDiseaseMonitoringGovernance = true := by decide
example : farmGovernanceEncouraged false .unifiedSafetyGovernance = false := by decide

/- 原文
第二十六条　实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。
-/

/- 特殊防疫要求适用的规范。实验动物防疫有特殊要求时按实验动物管理有关规定执行 -/
inductive RegulatedAnimalUse where
  | laboratory | other

def specialAnimalManagementRulesApply (animalUse : RegulatedAnimalUse)
    (specialAnimalHealthRequirement : Bool) : Bool :=
  match animalUse with
  | .laboratory => specialAnimalHealthRequirement
  | .other => false

theorem specialAnimalGovernanceScope :
    specialAnimalManagementRulesApply .laboratory true = true ∧
    specialAnimalManagementRulesApply .other true = false := by decide

example : specialAnimalManagementRulesApply .laboratory true = true := by decide
example : specialAnimalManagementRulesApply .laboratory false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国动物防疫法》办法».Extra7
