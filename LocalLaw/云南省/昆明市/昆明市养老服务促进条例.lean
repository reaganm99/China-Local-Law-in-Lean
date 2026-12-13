import Std

/- 《昆明市养老服务促进条例》
昆明市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市养老服务促进条例»

/- 原文
第二十七条　养老机构对依法登记、备案承诺、履约服务、质量安全、应急管理、消防安全、食品药品、传染病预防、设施设备、康复辅具、安全值守等承担主体责任，主要负责人是第一责任人。
-/

/- 全文。养老机构对列举事项负主体责任，主要负责人为第一责任人。 -/
def elderCareResponsiblePerson27 (eldercareInstitution statutoryMatter institutionResponsibility primaryOfficerResponsibility : Bool) : Bool := eldercareInstitution && statutoryMatter && (institutionResponsibility || primaryOfficerResponsibility)
theorem elderCareResponsiblePerson27Positive : elderCareResponsiblePerson27 true true false true = true := rfl
example : elderCareResponsiblePerson27 true true false true = true := rfl
example : elderCareResponsiblePerson27 true true false false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市养老服务促进条例»
