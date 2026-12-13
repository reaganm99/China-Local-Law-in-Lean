import Std

/- 《东营市社会治理网格化服务管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
-/

namespace LocalLaw.«山东省».«东营市».«东营市社会治理网格化服务管理条例»

/- 原文
第四条　网格化服务管理工作坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
2.  职责体系
-/

/- 网格化服务管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article4Applicable (partyLeadership governmentResponsibility democraticConsultation socialCoordination publicParticipation ruleOfLaw technicalSupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && democraticConsultation && socialCoordination && publicParticipation && ruleOfLaw && technicalSupport

theorem article4_without_publicParticipation_fails (partyLeadership governmentResponsibility democraticConsultation socialCoordination ruleOfLaw technicalSupport : Bool) :
    article4Applicable partyLeadership governmentResponsibility democraticConsultation socialCoordination false ruleOfLaw technicalSupport = false := by
  simp [article4Applicable, Bool.and_assoc]

example : article4Applicable true true true true true true true = true := by decide
example : article4Applicable true true true true false true true = false := by decide

/- 原文
第十七条　网格员、参与网格化服务管理工作的其他人员不得泄露在工作过程中知悉的国家秘密、商业秘密、个人隐私以及其他不应公开的信息。
5.  网格化服务管理事项
-/

/- 网格化工作人员保密义务。对网格员和其他参与人员工作中知悉的法定非公开信息，识别禁止泄露的范围 -/
inductive InformationClass where
  | stateSecret | businessSecret | privateInformation | otherNonpublic | publicInformation

def article17ProhibitsDisclosure (isParticipant learnedAtWork : Bool)
    (information : InformationClass) : Bool :=
  isParticipant && learnedAtWork &&
    (match information with
     | .publicInformation => false
     | _ => true)

theorem article17_work_privacy_protected :
    article17ProhibitsDisclosure true true .privateInformation = true := by decide

example : article17ProhibitsDisclosure true true .businessSecret = true := by decide
example : article17ProhibitsDisclosure true false .privateInformation = false := by decide

end LocalLaw.«山东省».«东营市».«东营市社会治理网格化服务管理条例»
