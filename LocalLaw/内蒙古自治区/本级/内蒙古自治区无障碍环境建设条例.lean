import Std

/- 《内蒙古自治区无障碍环境建设条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-03-25，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区无障碍环境建设条例»

/- 原文
第三十八条　旗县级人民政府城市管理部门设置及优化路缘石以上公共停车场，机动车、非机动车公共停车泊位，应当避让盲道、无障碍通道等无障碍设施。
公安机关交通管理部门设置及优化路缘石以下临时停车泊位，应当避让无障碍通道等无障碍设施。
-/

/- 路缘石上下停车设施避让。区分城管设置、优化路缘石以上公共停车设施与交管设置、优化路缘石以下临时泊位，两类均须避让无障碍设施。 -/
inductive ParkingKind where
  | publicLot | motorPublicBay | nonmotorPublicBay | temporaryBay | other
  deriving DecidableEq

def parkingAvoidanceDuty (cityManagement trafficManagement aboveCurb belowCurb : Bool)
    (kind : ParkingKind) : Bool :=
  (cityManagement && aboveCurb &&
    (decide (kind = .publicLot) || decide (kind = .motorPublicBay) ||
      decide (kind = .nonmotorPublicBay))) ||
  (trafficManagement && belowCurb && decide (kind = .temporaryBay))

theorem trafficBelowRequiresTemporary (kind : ParkingKind) :
    parkingAvoidanceDuty false true false true kind = decide (kind = .temporaryBay) := by
  rfl

example : parkingAvoidanceDuty true false true false .nonmotorPublicBay = true := by decide
example : parkingAvoidanceDuty false true false true .publicLot = false := by decide

/- 原文
第四十条　人民检察院对违反无障碍环境建设相关法律、法规规定，损害社会公共利益的行为，可以依法提出检察建议或者提起公益诉讼。
-/

/- 检察建议与公益诉讼的条文条件。结合违反无障碍环境建设相关法律法规和损害社会公共利益两项条件，判定是否进入本条规定的依法处理范围。 -/
def procuratorialRouteAvailable (violatesAccessibilityLaw harmsPublicInterest : Bool) : Bool :=
  violatesAccessibilityLaw && harmsPublicInterest

theorem violationWithoutPublicHarmInsufficient :
    procuratorialRouteAvailable true false = false := by rfl

example : procuratorialRouteAvailable true true = true := by decide
example : procuratorialRouteAvailable false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区无障碍环境建设条例»
