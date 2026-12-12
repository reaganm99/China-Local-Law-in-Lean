import Std

/- 《浙江省机动车排气污染防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
-/

namespace LocalLaw.«浙江省».«本级».«浙江省机动车排气污染防治条例»

/- 原文
第十六条　机动车排气污染检测机构应当具备下列条件，并与生态环境主管部门实现信息联网：
（一）具有法人资格；
（二）场所、设备、人员符合国家和省有关标准和规范要求；
（三）经市场监督管理部门计量认证合格。
对具备前款规定条件的机动车排气污染检测机构，生态环境主管部门应当与其联网，并通过政府门户网站向社会公布已联网的本地机动车排气污染检测机构的名称、地址、咨询电话等相关信息。
-/

/- 机动车排气污染检测机构的接入条件。法人资格、场所设备人员符合规范、计量认证合格三项均具备时，触发主管部门联网义务。 -/
def connectionDuty (legalPerson compliantSiteEquipmentStaff certified : Bool) : Bool :=
  legalPerson && compliantSiteEquipmentStaff && certified

theorem noCertificationNoConnectionDuty (legalPerson compliantSiteEquipmentStaff : Bool) :
    connectionDuty legalPerson compliantSiteEquipmentStaff false = false := by
  simp [connectionDuty]

example : connectionDuty true true true = true := rfl

example : connectionDuty true false true = false := rfl

/- 原文
第十九条　营运机动车经排气污染检测机构检测合格的，营运车辆综合性能检验机构在规定检验期限内不得对其污染物排放状况重复进行收费检测。
-/

/- 营运车辆的重复收费排放检测。检测机构检测合格的营运机动车，在规定检验期限内受到综合性能检验机构重复收费检测限制。输入限定为该机构拟作的污染物排放检测。 -/
def repeatFeeBan (operatingVehicle passedEmissionTest withinPeriod repeatTest feeCharged : Bool) : Bool :=
  operatingVehicle && passedEmissionTest && withinPeriod && repeatTest && feeCharged

theorem outsidePeriodNoRepeatFeeBan (operatingVehicle passedEmissionTest repeatTest feeCharged : Bool) :
    repeatFeeBan operatingVehicle passedEmissionTest false repeatTest feeCharged = false := by
  simp [repeatFeeBan]

example : repeatFeeBan true true true true true = true := rfl

example : repeatFeeBan true true true true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省机动车排气污染防治条例»
