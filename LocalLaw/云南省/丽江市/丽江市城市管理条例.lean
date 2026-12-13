import Std

/- 《丽江市城市管理条例》
丽江市人民代表大会常务委员会 · 索引公布日 2017-04-17，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市城市管理条例»

/- 原文
第三条　城市管理坚持以人为本、统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 城市管理原则。各项条件共同构成核验标准。 -/
def cityManagementPrinciples (peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation socialOversight : Bool) : Bool :=
  peopleCentered && unifiedLeadership && tieredResponsibility && territorialManagement && publicParticipation && socialOversight

theorem cityManagementPrinciples_requires_all (peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation : Bool) :
    cityManagementPrinciples peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation false = false := by
  simp [cityManagementPrinciples]

example : cityManagementPrinciples true true true true true true = true := by decide
example : cityManagementPrinciples true true true true true false = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市城市管理条例»
