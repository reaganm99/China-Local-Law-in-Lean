import Std

/- 《宿迁市消防条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例»

/- 原文
第七条　市、县（区）人民政府相关部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，督促本行业、本领域相关单位落实消防安全主体责任。
新兴行业、领域的消防安全行业管理职责不明确的，由市、县（区）人民政府按照业务相近的原则依法确定消防安全行业管理部门。
-/

/- 新兴行业、领域消防安全行业管理部门的确定。新兴行业或领域的消防安全行业管理职责不明确时，由市、县（区）人民政府按照业务相近原则依法确定管理部门 -/
def emergingSectorDesignation
    (emerging unclear lawfulDesignation similarBusinessBasis : Prop) : Prop :=
  emerging ∧ unclear → lawfulDesignation ∧ similarBusinessBasis

theorem emergingSector_designation_required
    {emerging unclear lawfulDesignation similarBusinessBasis : Prop}
    (rule : emergingSectorDesignation emerging unclear lawfulDesignation similarBusinessBasis)
    (hEmerging : emerging) (hUnclear : unclear) :
    lawfulDesignation ∧ similarBusinessBasis :=
  rule ⟨hEmerging, hUnclear⟩

example : emergingSectorDesignation True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ emergingSectorDesignation True True True False := by
  intro rule
  exact (emergingSector_designation_required rule trivial trivial).2

example : emergingSectorDesignation True False False False :=
  fun h => False.elim h.2

/- 原文
第四十四条　住房和城乡建设、消防监管部门应当优化消防设计审查、消防验收、备案和投入使用、营业前消防安全检查协同、审批管理标准统一和审批结果衔接的工作机制。
消防监管部门在开展消防监督检查时，发现建设工程未按照规定进行消防设计审查、消防验收、备案和抽查的，属于住房和城乡建设部门职责的，应当告知住房和城乡建设部门，由住房和城乡建设部门依法查处。
-/

/- 消防监督检查中发现建设工程消防审验等程序违规后的部门衔接。消防监管部门在监督检查中发现建设工程存在条文规定的程序违规且事项属于住房和城乡建设部门职责时，应告知该部门，由该部门依法查处 -/
def inspectionReferral
    (foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop) : Prop :=
  foundDuringInspection ∧ proceduralViolation ∧ withinConstructionJurisdiction →
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully

theorem inspection_findings_require_referral_and_handling
    {foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop}
    (rule : inspectionReferral foundDuringInspection proceduralViolation
      withinConstructionJurisdiction fireAuthorityNotified constructionAuthorityHandledLawfully)
    (found : foundDuringInspection) (violation : proceduralViolation)
    (jurisdiction : withinConstructionJurisdiction) :
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully :=
  rule ⟨found, violation, jurisdiction⟩

example : inspectionReferral True True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ inspectionReferral True True True False True := by
  intro rule
  exact (inspection_findings_require_referral_and_handling rule trivial trivial trivial).1

end LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例»
