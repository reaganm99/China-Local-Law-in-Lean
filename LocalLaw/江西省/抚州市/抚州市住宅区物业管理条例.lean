import Std

/- 《抚州市住宅区物业管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2024-06-14，施行日 2024-06-14
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市住宅区物业管理条例»

/- 原文
第四条　市、县（区）人民政府住房和城乡建设主管部门是本辖区物业管理主管部门，负责本辖区物业管理活动的监督管理工作。
市、县（区）人民政府城市管理、自然资源、发展改革、公安、国防动员、民政、生态环境、市场监督管理、消防救援等部门和机构，以及供水、供电、供气、通信、有线电视等公用事业经营单位应当按照各自职责，依法做好物业管理的相关管理和服务工作。
-/

/- 第一款物业管理监督职责。市、县（区）政府住房和城乡建设主管部门负责本辖区物业管理活动的监督管理 -/
def hasLocalSupervisionDuty (isHousingDepartment isPropertyManagement inJurisdiction : Bool) : Bool :=
  isHousingDepartment && isPropertyManagement && inJurisdiction

theorem outsideJurisdictionExcludesLocalDuty (isHousingDepartment isPropertyManagement : Bool) :
    hasLocalSupervisionDuty isHousingDepartment isPropertyManagement false = false := by
  simp [hasLocalSupervisionDuty]

example : hasLocalSupervisionDuty true true true = true := by decide
example : hasLocalSupervisionDuty false true true = false := by decide

/- 原文
第十八条　临时管理规约或者业主大会议事规则可以约定，经依法通知仍逾期未参加投票的业主，视为已参与表决，其投票权数计入已投票的多数方。
临时管理规约或者业主大会议事规则约定前款表决规则的，建设单位应当在售房时向物业买受人提示该表决规则，业主大会筹备组或者业主委员会应当在业主大会会议召开前向业主提示该表决规则，如实记录业主参加投票情况，并公示因逾期未参加投票而计入已表决多数方的业主名单。
-/

/- 第一款逾期未投票的归票。规则有约定且业主经依法通知仍逾期未参加投票时，视为已参与表决并将其投票权数计入已投票的多数方 -/
def deemedVoteForMajority (ruleAdopted lawfullyNotified deadlinePassed voted : Bool) : Bool :=
  ruleAdopted && lawfullyNotified && deadlinePassed && !voted

theorem lawfulNoticeRequiredForDeemedVote (ruleAdopted deadlinePassed voted : Bool) :
    deemedVoteForMajority ruleAdopted false deadlinePassed voted = false := by
  simp [deemedVoteForMajority]

example : deemedVoteForMajority true true true false = true := by decide
example : deemedVoteForMajority true true true true = false := by decide

end LocalLaw.«江西省».«抚州市».«抚州市住宅区物业管理条例»


/- 《抚州市住宅区物业管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2024-06-14，施行日 2024-06-14
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市住宅区物业管理条例».Extra25

/- 原文
第二十五条　物业服务企业应当提供下列基本服务项目：
（一）电梯、消防设施、人防工程、防雷装置、视频监控图像信息系统等特殊设施设备的安全运行、校验检修、维护保养，公共照明等其他共用部位和共用设施设备的使用管理、维修养护；
（二）公共绿地、草木及绿化设施的养护、管理；
（三）环境卫生清扫保洁；
（四）疏散通道和消防车通道管理、车辆行驶和停放秩序管理；
（五）住宅区进出人员和车辆管理，保卫值班及定期巡逻，监控视频实时监视并留存图像信息十五日以上；
（六）对物业装修的管理，对物业使用中违反禁止规定的行为进行告知、劝阻、报告，对物业使用纠纷进行调解；
（七）物业维修、改造费用的账务管理；
（八）物业档案和物业服务、财务档案的保管与查询服务；
（九）治安和消防等安全防范、公共秩序维护等事项的协助管理服务。
-/

/- 仅第（二）、（三）、（六）至（八）项。物业服务企业提供绿化养护管理、清扫保洁、装修和使用管理、维修改造费用账务管理及档案保管查询。 -/
structure BasicServices where
  greeneryCareAndManagement : Bool
  sanitationCleaning : Bool
  renovationManagement : Bool
  notifyDiscourageAndReportProhibitedUse : Bool
  mediateUseDisputes : Bool
  repairAndAlterationAccounting : Bool
  keepPropertyServiceAndFinancialArchives : Bool
  offerArchiveAccess : Bool

def requirementsMet (s : BasicServices) : Bool :=
  s.greeneryCareAndManagement && s.sanitationCleaning && s.renovationManagement &&
  s.notifyDiscourageAndReportProhibitedUse && s.mediateUseDisputes &&
  s.repairAndAlterationAccounting && s.keepPropertyServiceAndFinancialArchives &&
  s.offerArchiveAccess

theorem archive_access_required (s : BasicServices) (h : s.offerArchiveAccess = false) :
    requirementsMet s = false := by
  simp [requirementsMet, h]

example : requirementsMet ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : requirementsMet ⟨true, true, true, true, true, true, true, false⟩ = false := rfl

end LocalLaw.«江西省».«抚州市».«抚州市住宅区物业管理条例».Extra25
