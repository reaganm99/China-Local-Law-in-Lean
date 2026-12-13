import Std

/- 《大庆市查处道路非法客运条例》
大庆市人民代表大会常务委员会 · 索引公布日 2023-11-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市查处道路非法客运条例»

/- 原文
第七条　禁止以私人小客车合乘的名义，从事班车客运经营或者巡游出租汽车客运经营。
-/

/- 以私人小客车合乘名义从事两类客运经营。以合乘名义从事班车客运或者巡游出租汽车客运经营受禁止。 -/
def carpoolBusinessProhibited (underCarpoolLabel shuttleBusiness cruisingTaxiBusiness : Bool) : Bool :=
  underCarpoolLabel && (shuttleBusiness || cruisingTaxiBusiness)

theorem carpoolLabelWithoutListedBusiness (shuttleBusiness cruisingTaxiBusiness : Bool)
    (shuttle : shuttleBusiness = false) (taxi : cruisingTaxiBusiness = false) :
    carpoolBusinessProhibited true shuttleBusiness cruisingTaxiBusiness = false := by
  simp [carpoolBusinessProhibited, shuttle, taxi]

example : carpoolBusinessProhibited true false true = true := by decide
example : carpoolBusinessProhibited false true false = false := by decide

/- 原文
第八条　禁止巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用或者相类似的车身配色和图案标识，安装专用或者相类似的号牌、营运标识和设施设备，假冒巡游出租汽车。
-/

/- 非巡游出租汽车以仿用标识或设备等方式假冒巡游出租汽车。车辆属于巡游出租汽车以外的其他车辆，并以仿用外观或安装标识、设备的方式假冒巡游出租汽车时，适用本条禁令。 -/
def taxiImitationProhibited (isCruisingTaxi matchingExterior matchingInstallation impersonates : Bool) : Bool :=
  !isCruisingTaxi && impersonates && (matchingExterior || matchingInstallation)

theorem cruisingTaxiOutsideArticle8 (matchingExterior matchingInstallation impersonates : Bool) :
    taxiImitationProhibited true matchingExterior matchingInstallation impersonates = false := by
  simp [taxiImitationProhibited]

example : taxiImitationProhibited false true false true = true := by decide
example : taxiImitationProhibited false true false false = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市查处道路非法客运条例»
