import Std

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州边城历史文化名镇保护条例»

/- 原文
第十条　花垣县人民政府负责组织编制保护规划，报省人民政府审批后公布。
任何单位和个人不得擅自修改、变更或者拒不执行已经批准的保护规划。确需调整或者变更的，按照原批准程序报批。
-/

/- 第一款保护规划审批公布，第二款确需调整或变更时的报批。县政府组织编制保护规划，报省政府审批后公布。确需调整或变更的，按原批准程序报批。 -/
def planningProcedure (countyOrganized provincialApprovalBeforePublication
    revisionNecessary originalApprovalProcedureFollowed : Bool) : Bool :=
  countyOrganized && provincialApprovalBeforePublication &&
    (!revisionNecessary || originalApprovalProcedureFollowed)

theorem revisionRequiresOriginalProcedure
    (countyOrganized provincialApprovalBeforePublication originalApprovalProcedureFollowed : Bool)
    (h : planningProcedure countyOrganized provincialApprovalBeforePublication
      true originalApprovalProcedureFollowed = true) :
    originalApprovalProcedureFollowed = true := by
  cases originalApprovalProcedureFollowed <;> simp_all [planningProcedure]

example : planningProcedure true true false false = true := by decide
example : planningProcedure true true true true = true := by decide
example : planningProcedure true true true false = false := by decide

/- 原文
第十七条　对文物保护单位和保护规划确定保护的历史建筑进行维修，应当依法办理相关审批手续。
古民居、老商铺等历史建筑由所有权人进行维护。所有权人确实无能力维护的，经管理机构确认后，花垣县人民政府可以从保护资金中对历史建筑的维护给予补助。
-/

/- 第二款县政府对历史建筑维护给予补助的条件。古民居、老商铺等历史建筑原则上由所有权人维护。所有权人确实无能力维护且经管理机构确认后，花垣县政府可以从保护资金中给予维护补助。 -/
def maintenanceSubsidyPermitted (isHistoricBuilding ownerUnable
    managementConfirmed : Bool) : Bool :=
  isHistoricBuilding && (ownerUnable && managementConfirmed)

theorem subsidyRequiresInabilityAndConfirmation (isHistoricBuilding ownerUnable
    managementConfirmed : Bool)
    (h : maintenanceSubsidyPermitted isHistoricBuilding ownerUnable managementConfirmed = true) :
    ownerUnable = true ∧ managementConfirmed = true := by
  exact Bool.and_eq_true_iff.mp ((Bool.and_eq_true_iff.mp h).2)

example : maintenanceSubsidyPermitted true true true = true := by decide
example : maintenanceSubsidyPermitted true true false = false := by decide
example : maintenanceSubsidyPermitted true false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州边城历史文化名镇保护条例»


/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州边城历史文化名镇保护条例».Extra14

/- 原文
第十四条　建设控制地带是指除核心保护区以外的，北至民师懂和马鞍碉山脊连线，西至清水江省界，东和南至三一九国道，最东至边城中心小学，最南至边城长途汽车站的保护范围，面积为55公顷。
-/

/- 全文。建设控制地带由法定界线限定并排除核心保护区，面积55公顷。 -/
def borderTownControlZone14 (insideNorthRidge insideWestProvinceBorder insideEastAndSouthRoadLimits insideSchoolAndStationExtents coreProtectionArea : Bool) : Bool := insideNorthRidge && insideWestProvinceBorder && insideEastAndSouthRoadLimits && insideSchoolAndStationExtents && !coreProtectionArea
theorem borderTownControlZone14Positive : borderTownControlZone14 true true true true false = true := rfl
example : borderTownControlZone14 true true true true false = true := rfl
example : borderTownControlZone14 true true true true true = false := rfl
def constructionControlAreaHectares14 : Nat := 55
example : constructionControlAreaHectares14 = 55 := rfl

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州边城历史文化名镇保护条例».Extra14
