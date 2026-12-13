import Std

/- 《柳州市莲花山保护条例》
柳州市人民代表大会常务委员会 · 索引公布日 2019-12-09，施行日 2019-12-09
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市莲花山保护条例»

/- 原文
第四条　莲花山保护坚持保护优先、科学规划、严格管理、公众参与的原则。
-/

/- 莲花山保护原则。模型以四项原则的共同遵循判断是否符合本条所列原则。 -/
def protectionPrinciplesMet (priority scientificPlanning strictManagement publicParticipation : Bool) :
    Bool :=
  priority && scientificPlanning && strictManagement && publicParticipation

theorem publicParticipationNeeded :
    protectionPrinciplesMet true true true false = false := rfl

example : protectionPrinciplesMet true true true true = true := rfl
example : protectionPrinciplesMet false true true true = false := rfl

/- 原文
第十六条　在文物保护单位的保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法办理审批手续，并由市文物行政部门通报莲花山保护管理机构。
-/

/- 保护范围内其他建设工程的例外程序。文物保护单位保护范围内的其他建设工程，适用例外时须有特殊情况、依法审批，并由市文物行政部门通报莲花山保护管理机构。 -/
def protectedAreaConstructionExceptionMet
    (specialCircumstances lawfullyApproved cityCulturalAgencyNotifiedManagement : Bool) : Bool :=
  specialCircumstances && lawfullyApproved && cityCulturalAgencyNotifiedManagement

theorem approvedProtectedAreaProjectStillNeedsNotice :
    protectedAreaConstructionExceptionMet true true false = false := rfl

example : protectedAreaConstructionExceptionMet true true true = true := rfl
example : protectedAreaConstructionExceptionMet true false true = false := rfl

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市莲花山保护条例»
