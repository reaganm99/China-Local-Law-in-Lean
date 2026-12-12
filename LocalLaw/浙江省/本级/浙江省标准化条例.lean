import Std

/- 《浙江省标准化条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
-/

namespace LocalLaw.«浙江省».«本级».«浙江省标准化条例»

/- 原文
第四十一条　县级以上人民政府标准化主管部门和其他有关主管部门，应当依法加强对企业履行标准自我声明公开义务的监督检查；发现企业有未履行标准自我声明公开义务，自我声明公开的企业标准虚假、无效或者低于强制性标准等情形的，可以通过发送警示函、约谈等方式，督促其整改。
-/

/- 县级以上政府标准化主管部门和其他有关主管部门监督企业自我声明公开。警示函、约谈等督促整改可基于未履行公开义务、公开标准虚假、无效、低于强制性标准或其他适用情形。 -/
def article41MayUrgeCorrection
    (eligibleAuthority nonDisclosure falseStandard invalidStandard belowMandatory otherApplicable : Bool) : Bool :=
  eligibleAuthority && (nonDisclosure || falseStandard || invalidStandard || belowMandatory || otherApplicable)

theorem article41_below_mandatory_standard_suffices :
    article41MayUrgeCorrection true false false false true false = true := by decide

example : article41MayUrgeCorrection true true false false false false = true := by decide
example : article41MayUrgeCorrection true false false false false false = false := by decide

/- 原文
第五十九条　在农业、美丽乡村建设、基层治理等地域性强的领域需要统一技术要求，尚不具备制定地方标准条件的，可以由县级人民政府标准化主管部门制定地方技术性规范。
地方技术性规范的制定、实施及其监督管理与服务，参照本条例关于地方标准的规定执行。
-/

/- 地方技术性规范制定。县级政府标准化主管部门对地域性强领域确需统一技术要求且尚不具备地方标准制定条件的情形，可以制定地方技术性规范。 -/
def article59MayIssueSpecification
    (countyStandardsAuthority regionSpecific needUniformRequirements localStandardReady : Bool) : Bool :=
  countyStandardsAuthority && regionSpecific && needUniformRequirements && !localStandardReady

theorem article59_local_standard_readiness_excludes_specification :
    article59MayIssueSpecification true true true true = false := by decide

example : article59MayIssueSpecification true true true false = true := by decide
example : article59MayIssueSpecification true true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省标准化条例»
