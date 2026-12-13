import Std

/- 《青岛市无规定动物疫病区管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2007-11-23，施行日 2008-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市无规定动物疫病区管理条例»

/- 原文
第八条　无疫区内动物卫生监督机构和动物疫病预防控制机构的人员配备和设施设备的配置应当达到国家规定的标准，具备相应的动物卫生监督管理能力和动物疫病诊断监测能力。
-/

/- 无疫区机构的行政配备要求。动物卫生监督及疫病预防控制机构按国家规定配置人员和设施设备 -/
def institutionalAnimalHealthStandards (insideDiseaseFreeZone coveredInstitution meetsStaffingStandard meetsFacilityStandard : Bool) : Bool :=
  insideDiseaseFreeZone && coveredInstitution && meetsStaffingStandard && meetsFacilityStandard

theorem institutionalAnimalHealthStandardsBoundary :
    institutionalAnimalHealthStandards true true true true = true ∧ institutionalAnimalHealthStandards true true true false = false := by decide

example : institutionalAnimalHealthStandards true true true true = true := by decide
example : institutionalAnimalHealthStandards true true true false = false := by decide

/- 原文
第九条　区（市）、镇人民政府（街道办事处）应当加强村级防疫员队伍建设，并按照规定对村级防疫员给予补贴。
-/

/- 村级防疫员补贴。区市镇政府和街道按规定对村级防疫员发放补贴 -/
def villageWorkerSubsidy (coveredLocalGovernmentOrStreet villagePreventionWorker meetsSubsidyRules : Bool) : Bool :=
  coveredLocalGovernmentOrStreet && villagePreventionWorker && meetsSubsidyRules

theorem villageWorkerSubsidyBoundary :
    villageWorkerSubsidy true true true = true ∧ villageWorkerSubsidy true true false = false := by decide

example : villageWorkerSubsidy true true true = true := by decide
example : villageWorkerSubsidy true true false = false := by decide

/- 原文
第十一条　无疫区内应当建立健全动物疫病发生、扑灭、免疫、消毒、检疫、监测、疫情报告、监督检查等档案资料。
-/

/- 无疫区档案义务。建立健全条列动物疫病管理档案 -/
def officialAnimalHealthArchives (insideDiseaseFreeZone listedAnimalHealthRecord maintainedInArchives : Bool) : Bool :=
  insideDiseaseFreeZone && listedAnimalHealthRecord && maintainedInArchives

theorem officialAnimalHealthArchivesBoundary :
    officialAnimalHealthArchives true true true = true ∧ officialAnimalHealthArchives true true false = false := by decide

example : officialAnimalHealthArchives true true true = true := by decide
example : officialAnimalHealthArchives true true false = false := by decide

/- 原文
第十四条　无疫区建成后，由市兽医主管部门按照规定程序逐级向国家有关部门申报评估认可。
-/

/- 建成后申报评估认可。由市兽医主管部门逐级向国家有关部门申报认可 -/
def diseaseFreeZoneRecognitionApplication (zoneConstructionComplete cityVeterinaryAuthority stepwiseNationalSubmission : Bool) : Bool :=
  zoneConstructionComplete && cityVeterinaryAuthority && stepwiseNationalSubmission

theorem diseaseFreeZoneRecognitionApplicationBoundary :
    diseaseFreeZoneRecognitionApplication true true true = true ∧ diseaseFreeZoneRecognitionApplication true true false = false := by decide

example : diseaseFreeZoneRecognitionApplication true true true = true := by decide
example : diseaseFreeZoneRecognitionApplication true true false = false := by decide

/- 原文
第二十四条　对动物疫病预防控制机构依法实施的动物疫病监测、检测和动物卫生监督机构依法采取的采样、留验、抽检、调阅档案等动物防疫监督检查措施，从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人应当予以配合，不得拒绝或者阻碍。
-/

/- 依法实施监督措施的配合义务。相关单位个人应配合依法实施的监测及监督检查 -/
def animalHealthOversightCooperation (coveredAnimalActivity lawfulMonitoring lawfulInspection : Bool) : Bool :=
  coveredAnimalActivity && (lawfulMonitoring || lawfulInspection)

theorem animalHealthOversightCooperationBoundary :
    animalHealthOversightCooperation true true true = true ∧ animalHealthOversightCooperation false true true = false := by decide

example : animalHealthOversightCooperation true true true = true := by decide
example : animalHealthOversightCooperation false true true = false := by decide

/- 原文
第二十六条　任何单位和个人不得瞒报、谎报、迟报动物疫情，不得授意他人瞒报、谎报、迟报动物疫情，不得阻碍他人报告动物疫情。
动物疫情按照国家规定统一发布，任何单位和个人不得擅自发布。
-/

/- 报告禁止行为及发布权限。不得瞒谎迟报、授意、阻碍报告或擅自发布动物疫情 -/
def animalDiseaseReportingInterference (animalDiseaseInformation concealment falseReport delayedReport instructsMisreporting obstructsReporting unauthorizedPublication : Bool) : Bool :=
  animalDiseaseInformation && (concealment || falseReport || delayedReport || instructsMisreporting || obstructsReporting || unauthorizedPublication)

theorem animalDiseaseReportingInterferenceBoundary :
    animalDiseaseReportingInterference true true true true true true true = true ∧ animalDiseaseReportingInterference false true true true true true true = false := by decide

example : animalDiseaseReportingInterference true true true true true true true = true := by decide
example : animalDiseaseReportingInterference false true true true true true true = false := by decide

/- 原文
第二十九条　下列动物、动物产品以及相关物品，应当在动物卫生监督机构的监督下进行无害化处理：
（一）动物以及动物产品检疫不合格的；
（二）动物以及动物产品染疫、疑似染疫的；
（三）动物病死或者死因不明的；
（四）染疫动物排泄物以及垫料、包装物、容器等污染物。
-/

/- 依法监督处置类别。检疫不合格、染疫疑似染疫、病死死因不明动物或列明污染物接受法定监督处置 -/
def supervisedAnimalWasteDisposal (quarantineFailed infectedOrSuspected diseaseDeathOrUnknownCause listedContaminatedMaterial : Bool) : Bool :=
  quarantineFailed || infectedOrSuspected || diseaseDeathOrUnknownCause || listedContaminatedMaterial

theorem supervisedAnimalWasteDisposalBoundary :
    supervisedAnimalWasteDisposal true true true true = true ∧ supervisedAnimalWasteDisposal false false false false = false := by decide

example : supervisedAnimalWasteDisposal true true true true = true := by decide
example : supervisedAnimalWasteDisposal false false false false = false := by decide

/- 原文
第三十二条　出场、屠宰、运输、销售以及参加展览、演出和比赛的动物，应当附有有效的检疫证明；生产、经营、加工、运输、贮藏的动物产品，应当附有有效的检疫证明和检疫标志。
对前款规定的动物、动物产品，动物卫生监督机构可以查验其检疫证明、检疫标志，进行监督抽检，但不得重复检疫收费。
-/

/- 检疫证明和标志核验及不得收费。监督机构可核验和监督抽检，禁止重复检疫收费 -/
def animalQuarantineInspectionFeeBan (animalHealthAuthority authorizedVerificationOrSpotCheck duplicateQuarantineFee : Bool) : Bool :=
  animalHealthAuthority && authorizedVerificationOrSpotCheck && duplicateQuarantineFee

theorem animalQuarantineInspectionFeeBanBoundary :
    animalQuarantineInspectionFeeBan true true true = true ∧ animalQuarantineInspectionFeeBan true true false = false := by decide

example : animalQuarantineInspectionFeeBan true true true = true := by decide
example : animalQuarantineInspectionFeeBan true true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市无规定动物疫病区管理条例»
