import Std

/- 《大连市气象灾害防御条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市气象灾害防御条例»

/- 原文
第二十七条　灾害性天气警报和气象灾害预警信号，由气象主管机构所属的气象台站按照职责向社会统一发布，其他单位和个人不得向社会发布。
-/

/- 向社会统一发布灾害性天气警报和气象灾害预警信号的主体。发布由气象主管机构所属气象台站按职责实施 -/
def publicWarningIssuer (affiliatedStation withinDuties : Bool) : Bool :=
  affiliatedStation && withinDuties

theorem warningIssuerMustBeAffiliated (withinDuties : Bool) :
    publicWarningIssuer false withinDuties = false := by
  rfl

example : publicWarningIssuer true true = true := by decide
example : publicWarningIssuer true false = false := by decide

/- 原文
第三十三条　气象灾害发生后，市及区（市）县人民政府可以根据应急处置的需要，依法采取下列措施：
（一）组织人员撤离、疏散，转移重要财产；
（二）关闭或者限制使用易受气象灾害危害的场所；
（三）决定停工、停业、停课；
（四）实行交通管制；
（五）依法临时征用房屋、运输工具、设施设备和场地等应急救援所需的物品；
（六）法律、法规规定的其他措施。
-/

/- 灾害发生后依法采取的列举应急措施。市或区县层级政府在灾害发生后可根据应急处置需要依法采取列举措施 -/
def listedEmergencyMeasure
    (eligibleGovernment disasterOccurred responseNeeded lawful : Bool) : Bool :=
  eligibleGovernment && disasterOccurred && responseNeeded && lawful

theorem emergencyNeedRequired (eligibleGovernment disasterOccurred lawful : Bool) :
    listedEmergencyMeasure eligibleGovernment disasterOccurred false lawful = false := by
  simp [listedEmergencyMeasure]

example : listedEmergencyMeasure true true true true = true := by decide
example : listedEmergencyMeasure true false true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市气象灾害防御条例»
