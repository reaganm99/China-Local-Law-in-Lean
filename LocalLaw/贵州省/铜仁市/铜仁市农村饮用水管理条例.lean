import Std

/- 《铜仁市农村饮用水管理条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市农村饮用水管理条例»

/- 原文
第九条　农村饮用水水源地保护范围的划定，由乡级人民政府按照本条例第八条规定提出方案，征求相关村民委员会意见，经县级人民政府水行政主管部门会同卫生健康、生态环境主管部门审核后，报县级人民政府批准，并予以公告。
农村饮用水水源地保护范围因公共利益、水质水量发生变化等情形确需调整的，应当按照前款规定的程序重新报请批准。
-/

/- 划定或调整保护范围的程序。程序依次包括乡级提出方案、征求相关村委会意见、县级相关部门联合审核、县政府批准及公告 -/
inductive DelimitationStep where
  | townshipProposal | villageConsultation | countyJointReview | countyApproval | notice
  deriving DecidableEq

def followsDelimitationProcedure (steps : List DelimitationStep) : Prop :=
  steps = [.townshipProposal, .villageConsultation, .countyJointReview, .countyApproval, .notice]

theorem approvalAndNoticeInsufficient :
    ¬ followsDelimitationProcedure [.countyApproval, .notice] := by
  unfold followsDelimitationProcedure
  decide

example : followsDelimitationProcedure
    [.townshipProposal, .villageConsultation, .countyJointReview, .countyApproval, .notice] := rfl
example : ¬ followsDelimitationProcedure
    [.townshipProposal, .villageConsultation, .countyJointReview, .notice, .countyApproval] := by
  unfold followsDelimitationProcedure
  decide

/- 原文
第二十三条　农村饮用水工程维护资金的来源主要为水费提留、工程经营权收益、社会捐赠、专项补贴以及其他资金。
-/

/- 主要列举的维护资金来源。识别单独列明的四类资金来源，其他资金另列 -/
inductive MaintenanceSource where
  | reservedWaterFees | operatingRightsRevenue | socialDonations | earmarkedSubsidies | other
  deriving DecidableEq

def specificallyListedSource (source : MaintenanceSource) : Bool :=
  [MaintenanceSource.reservedWaterFees, .operatingRightsRevenue, .socialDonations,
    .earmarkedSubsidies].contains source

theorem earmarkedSubsidiesListed : specificallyListedSource .earmarkedSubsidies = true := rfl

example : specificallyListedSource .socialDonations = true := rfl
example : specificallyListedSource .other = false := rfl

end LocalLaw.«贵州省».«铜仁市».«铜仁市农村饮用水管理条例»
