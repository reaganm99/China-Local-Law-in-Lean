import Std

/- 《内蒙古自治区特种设备安全监察条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区特种设备安全监察条例»

/- 原文
第二十一条　特种设备(不含气瓶)暂停使用一年以上，使用单位应当向原登记机构办理停用备案手续。启用已停用的特种设备，应当到原登记机构重新办理使用手续。启用已停用一年以上的特种设备，还应当向特种设备检验检测机构申请检验，检验合格后，办理启用手续，方可继续使用。
-/

/- 停用备案与重新办理使用手续。气瓶除外，暂停使用满一年应向原登记机构备案，启用已停用的适用设备应到原登记机构重新办理使用手续 -/
def suspensionFilingRequired (isCylinder suspendedAtLeastOneYear : Bool) : Bool :=
  !isCylinder && suspendedAtLeastOneYear

def renewedRegistrationRequired (isCylinder restartingSuspendedEquipment : Bool) : Bool :=
  !isCylinder && restartingSuspendedEquipment

theorem cylinderExemptFromSuspensionFiling (atLeastOneYear : Bool) :
    suspensionFilingRequired true atLeastOneYear = false := rfl

example : suspensionFilingRequired false true = true := rfl
example : suspensionFilingRequired false false = false := rfl
example : renewedRegistrationRequired false true = true := rfl
example : renewedRegistrationRequired false false = false := rfl

/- 原文
第三十条　特种设备(移动式压力容器、气瓶除外)跨登记地区使用的，使用单位应当在使用前书面告知使用地盟行政公署、设区的市人民政府特种设备安全监督管理部门。对检验周期到期的特种设备，使用单位应当向原使用登记所在地或者使用地特种设备检验检测机构申请检验。
在用特种设备易地移装使用前，应当向移装地特种设备安全监督管理部门履行相关手续，并经检验合格后方可使用。
-/

/- 跨登记地区使用的书面告知。使用单位跨登记地区使用特种设备，应在使用前书面告知使用地特种设备主管部门，移动式压力容器和气瓶除外 -/
def priorWrittenNoticeRequired (mobilePressureVessel cylinder acrossRegistrationAreas : Bool) :
    Bool :=
  !mobilePressureVessel && !cylinder && acrossRegistrationAreas

theorem mobilePressureVesselExemptFromNotice (cylinder acrossRegistrationAreas : Bool) :
    priorWrittenNoticeRequired true cylinder acrossRegistrationAreas = false := rfl

example : priorWrittenNoticeRequired false false true = true := rfl
example : priorWrittenNoticeRequired false true true = false := rfl
example : priorWrittenNoticeRequired false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区特种设备安全监察条例»
