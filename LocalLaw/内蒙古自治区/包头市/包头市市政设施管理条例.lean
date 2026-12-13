import Std

/- 《包头市市政设施管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市市政设施管理条例»

/- 原文
第五十一条　城市排水许可证的有效期为五年。
因建设工程施工需要向城市排水设施临时排放污（废）水的，由城镇排水主管部门根据建设工程工期和排水状况核发排水许可证。排水许可有效期最长不得超过施工期限。
-/

/- 城市排水许可期限。普通排水许可证有效期为五年。建设工程施工临时排放的许可有效期以施工期限为上限。 -/
def ordinaryDrainagePermitYears : Nat := 5

def temporaryDrainageTermAllowed (permitTerm constructionTerm : Nat) : Prop :=
  permitTerm ≤ constructionTerm

theorem temporaryDrainageTermBound (constructionTerm : Nat) :
    temporaryDrainageTermAllowed constructionTerm constructionTerm ∧
      ¬ temporaryDrainageTermAllowed (constructionTerm + 1) constructionTerm := by
  constructor
  · exact Nat.le_refl constructionTerm
  · exact Nat.not_succ_le_self constructionTerm

example : temporaryDrainageTermAllowed 12 12 := by unfold temporaryDrainageTermAllowed; decide
example : ¬ temporaryDrainageTermAllowed 13 12 := by unfold temporaryDrainageTermAllowed; decide

/- 原文
第六十条　因工程建设或者其他原因，对城市照明设施需要占用、拆除、迁移、断线的，应当经市政设施主管部门同意后，由申请人进行施工并承担费用，市政设施主管部门按照职责管理权限进行现场技术指导及监督。
-/

/- 城市照明设施变更的审批与费用。占用、拆除、迁移、断线须经市政设施主管部门同意，申请人施工并负担费用。 -/
def lightingWorksComply (approval applicantPerforms applicantPays : Bool) : Bool :=
  approval && applicantPerforms && applicantPays

theorem lightingWorksRequireApprovalAndApplicantResponsibilities
    (approval applicantPerforms applicantPays : Bool) :
    lightingWorksComply approval applicantPerforms applicantPays = true ↔
      approval = true ∧ applicantPerforms = true ∧ applicantPays = true := by
  cases approval <;> cases applicantPerforms <;> cases applicantPays <;> decide

example : lightingWorksComply true true true = true := by decide
example : lightingWorksComply true true false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市市政设施管理条例»
