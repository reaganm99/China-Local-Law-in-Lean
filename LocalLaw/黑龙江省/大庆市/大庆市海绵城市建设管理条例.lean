import Std

/- 《大庆市海绵城市建设管理条例》
大庆市人民代表大会常务委员会 · 索引公布日 2024-08-27，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市海绵城市建设管理条例»

/- 原文
第十四条　市住房和城乡建设主管部门负责会同其他有关部门，依法制定海绵城市规划建设、运行维护相关技术导则，完善海绵城市建设的指标体系、设计要点、建设管理流程等。
-/

/- 市住建主管部门的联合制定职责与完善事项。市住建主管部门负责会同有关部门依法制定涵盖规划建设和运行维护的导则，并完善列举事项。 -/
structure GuidelineWork where
  housingDepartmentLeads : Bool
  otherDepartmentsCoordinate : Bool
  lawfulPreparation : Bool
  coversPlanningAndConstruction : Bool
  coversOperationAndMaintenance : Bool
  improvesIndicators : Bool
  improvesDesignPoints : Bool
  improvesManagementProcess : Bool

def guidelineDutiesMet (w : GuidelineWork) : Bool :=
  w.housingDepartmentLeads && w.otherDepartmentsCoordinate && w.lawfulPreparation &&
  w.coversPlanningAndConstruction && w.coversOperationAndMaintenance &&
  w.improvesIndicators && w.improvesDesignPoints && w.improvesManagementProcess

theorem guidelines_need_department_coordination (w : GuidelineWork)
    (h : w.otherDepartmentsCoordinate = false) : guidelineDutiesMet w = false := by
  simp [guidelineDutiesMet, h]

example : guidelineDutiesMet ⟨true,true,true,true,true,true,true,true⟩ = true := by decide
example : guidelineDutiesMet ⟨true,true,true,true,false,true,true,true⟩ = false := by decide

/- 原文
第十八条　市、县（区）人民政府结合本地实际，统筹规划建设城市冬季冰雪集中堆放场地；根据需要，建设渗滤、外排、贮存、利用等设施，提高对冰雪融水的收集、净化、利用等能力。
-/

/- 市、县（区）政府统筹安排集中堆放场地及按需建设配套设施。统筹规划建设应结合本地实际，列举的融水设施在有需要时建设。 -/
inductive LocalGovernmentLevel where
  | city | county | district | other

def snowSiteDutyApplies : LocalGovernmentLevel → Bool
  | .city | .county | .district => true
  | .other => false

def snowSiteDutiesMet (usesLocalConditions plansAndBuildsSite needsFacilities
    buildsNeededFacilities : Bool) : Bool :=
  usesLocalConditions && plansAndBuildsSite && (!needsFacilities || buildsNeededFacilities)

theorem needed_meltwater_facilities_must_be_provided (localConditions plansSite : Bool) :
    snowSiteDutiesMet localConditions plansSite true false = false := by
  simp [snowSiteDutiesMet]

example : snowSiteDutyApplies .district = true := by decide
example : snowSiteDutyApplies .other = false := by decide
example : snowSiteDutiesMet true true false false = true := by decide
example : snowSiteDutiesMet true true true false = false := by decide

/- 原文
第十九条　建设项目相关单位，应当依法履行对建设工程的质量责任和义务，并按照下列要求落实海绵城市设施建设责任：
（一）建设单位应当在编制项目建议书、可行性研究报告、设计招标文件时，明确海绵城市建设相关要求和内容；组织设计、施工、监理等单位，全面落实海绵城市规划设计要求和技术规范，对建设工程质量负责；在隐蔽建设或者易发生危险的海绵城市设施区域，设置必要的警示标识、监测预警装置；
（二）设计单位应当按照海绵城市规划设计要求和技术规范，在开展规划方案设计、初步设计和施工图设计时，编制海绵城市专篇；
（三）施工图设计文件审查机构应当按照海绵城市规划设计要求和技术规范，对海绵城市专篇进行审查；
（四）施工单位应当按照施工图设计文件、海绵城市规划设计要求和技术规范组织施工；对海绵城市设施建筑材料、建筑构配件和设备进行检验；做好隐蔽建设的海绵城市设施的质量检查和记录；在海绵城市设施隐蔽前，通知建设单位、监理单位到场监督；
（五）监理单位应当依照法律法规以及施工图设计文件、海绵城市规划设计要求和技术规范、建设工程承包合同、监理合同等实施监理。
-/

/- 参建单位的工程质量、文件、审查、检验记录及监督职责。按单位匹配列举的职责，隐蔽设施须做质量检查和记录并在隐蔽前通知建设和监理单位；建设单位警示和监测装置仅作为履职事实。 -/
inductive ProjectRole where
  | developer | designer | drawingReviewer | contractor | supervisor

structure ProjectDuties where
  fulfillsLawfulQualityDuties : Bool
  requirementsInProposal : Bool
  requirementsInFeasibilityReport : Bool
  requirementsInTender : Bool
  organizesImplementation : Bool
  assumesProjectQualityResponsibility : Bool
  concealedOrHazardousArea : Bool
  warningAndMonitoringInPlace : Bool
  designFollowsRequirements : Bool
  schemeChapter : Bool
  preliminaryChapter : Bool
  drawingChapter : Bool
  reviewsChapterAgainstRequirements : Bool
  constructionFollowsDocumentsAndStandards : Bool
  inspectsMaterialsComponentsAndEquipment : Bool
  concealedConstruction : Bool
  checksAndRecordsConcealedQuality : Bool
  notifiesDeveloperBeforeConcealment : Bool
  notifiesSupervisorBeforeConcealment : Bool
  supervisionFollowsApplicableRequirements : Bool

def concealmentNoticeMet (d : ProjectDuties) : Bool :=
  d.notifiesDeveloperBeforeConcealment && d.notifiesSupervisorBeforeConcealment

def projectDutiesMet (role : ProjectRole) (d : ProjectDuties) : Bool :=
  d.fulfillsLawfulQualityDuties &&
    (match role with
    | .developer =>
      d.requirementsInProposal && d.requirementsInFeasibilityReport && d.requirementsInTender &&
      d.organizesImplementation && d.assumesProjectQualityResponsibility &&
      (!d.concealedOrHazardousArea || d.warningAndMonitoringInPlace)
    | .designer =>
      d.designFollowsRequirements && d.schemeChapter && d.preliminaryChapter && d.drawingChapter
    | .drawingReviewer => d.reviewsChapterAgainstRequirements
    | .contractor =>
      d.constructionFollowsDocumentsAndStandards && d.inspectsMaterialsComponentsAndEquipment &&
      (!d.concealedConstruction || (d.checksAndRecordsConcealedQuality && concealmentNoticeMet d))
    | .supervisor => d.supervisionFollowsApplicableRequirements)

theorem concealment_notice_requires_supervisor (d : ProjectDuties)
    (h : d.notifiesSupervisorBeforeConcealment = false) : concealmentNoticeMet d = false := by
  simp [concealmentNoticeMet, h]

def compliantConcealedWork : ProjectDuties :=
  ⟨true, true, true, true, true, true, true, true, true, true,
   true, true, true, true, true, true, true, true, true, true⟩

example : projectDutiesMet .contractor compliantConcealedWork = true := by decide
example : projectDutiesMet .contractor
    { compliantConcealedWork with notifiesSupervisorBeforeConcealment := false } = false := by decide

/- 原文
第三十五条　本条例下列用语的含义：
（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值；
（二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、公园和绿地、排水设施、停车场中的下列设施：
1. 透水铺装、绿色屋顶、下沉式绿地、生物滞留设施、渗透塘、渗井等滞蓄渗透设施；
2. 湿塘、蓄水池、雨水罐等集蓄利用设施；
3. 调节塘、调节池等调节设施；
4. 植草沟、渗管、渗渠等转输设施；
5. 植被缓冲带、初期雨水弃流装置、人工土壤渗滤、雨水湿地等净化设施；
6. 冰雪融水的渗滤、外排、贮存、利用等设施；
7. 具有渗、滞、蓄、净、用、排等功能的其他设施。
-/

/- 年径流总量控制率和海绵城市设施的定义。将控制年均雨量除以年均总雨量，零分母时不产生比值；按列举类别或具有所列功能的其他设施判定设施范围。 -/
def runoffVolumeControlRate (controlledAnnualMean totalAnnualMean : Rat) : Option Rat :=
  if totalAnnualMean = 0 then none else some (controlledAnnualMean / totalAnnualMean)

inductive FacilityKind where
  | urbanWaterSystem | retentionAndInfiltration | collectionAndReuse | regulation
  | conveyance | purification | snowmelt | other

structure RunoffFunctions where
  infiltrates : Bool
  retains : Bool
  stores : Bool
  purifies : Bool
  reuses : Bool
  discharges : Bool

def isSpongeCityFacility (kind : FacilityKind) (functions : RunoffFunctions) : Bool :=
  match kind with
  | .other =>
    functions.infiltrates || functions.retains || functions.stores ||
    functions.purifies || functions.reuses || functions.discharges
  | _ => true

theorem other_facility_with_discharge_is_covered (functions : RunoffFunctions)
    (h : functions.discharges = true) : isSpongeCityFacility .other functions = true := by
  simp [isSpongeCityFacility, h]

example : runoffVolumeControlRate 25 100 = some (1 / 4) := by decide +kernel
example : runoffVolumeControlRate 25 0 = none := by decide
example : isSpongeCityFacility .urbanWaterSystem ⟨false,false,false,false,false,false⟩ = true := by decide
example : isSpongeCityFacility .other ⟨false,false,false,false,false,false⟩ = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市海绵城市建设管理条例»
