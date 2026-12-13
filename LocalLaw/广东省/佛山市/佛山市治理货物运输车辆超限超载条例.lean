import Std

/- 《佛山市治理货物运输车辆超限超载条例》
佛山市人民代表大会常务委员会 · 索引公布日 2020-05-12，施行日 2020-05-12
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市治理货物运输车辆超限超载条例»

/- 原文
第十四条　生产经营单位将生产经营项目、场所、设备发包或者出租给货运源头单位的，必须履行以下义务：
（一）发包或者出租给具备安全生产条件或者相应资质的货运源头单位；
（二）与承包或者承租的货运源头单位签订安全生产管理协议，或者在承包、租赁合同中约定相应的安全生产管理职责；
（三）定期对承包或者承租的货运源头单位依法装载配载安全生产工作进行安全检查，发现安全问题的，应当及时督促整改；对拒不改正的，及时告知交通运输等行业主管部门。
-/

/- 向货运源头单位发包或出租的安全生产管理义务。承包承租方需具备安全条件或资质，须约定职责并定期检查，发现问题须督促整改，拒不改正须告知主管部门 -/
def freightContractCompliant (safe qualified agreement contractTerms inspected
    problem urged refused notified : Bool) : Bool :=
  (safe || qualified) && (agreement || contractTerms) && inspected &&
    (!problem || (urged && (!refused || notified)))

theorem notificationRequiredAfterRefusal
    (safe qualified agreement contractTerms inspected urged : Bool) :
    freightContractCompliant safe qualified agreement contractTerms inspected
      true urged true false = false := by
  simp [freightContractCompliant]

example : freightContractCompliant true false false true true true true true true = true := by decide
example : freightContractCompliant true false true false false false false false false = false := by decide

/- 原文
第二十七条　货运源头单位违反本条例规定，有以下情形之一的，由交通运输主管部门责令改正，并按照以下规定给予处罚：
（一）违反本条例第十三条第（一）项、第（二）项、第（三）项规定的，按照每辆次处两万元罚款；
（二）违反本条例第十三条第（四）项规定，拒不改正的，按照每辆次处两万元罚款。
货运源头单位违反本条例第十三条的有关规定，超过货物运输车辆的核定载质量装载危险化学品的，由公安机关依法处理。
-/

/- 货运源头单位违反第十三条的按辆次罚款。前三项违规或第四项违规且拒不改正时处每辆次两万元罚款 -/
def freightSourceFine (firstThree fourth refused : Bool) (vehicleTrips : Nat) : Nat :=
  if firstThree || (fourth && refused) then vehicleTrips * 20000 else 0

theorem correctedFourthItemNoFine (vehicleTrips : Nat) :
    freightSourceFine false true false vehicleTrips = 0 := by
  simp [freightSourceFine]

example : freightSourceFine false true true 3 = 60000 := by decide
example : freightSourceFine false false true 3 = 0 := by decide

end LocalLaw.«广东省».«佛山市».«佛山市治理货物运输车辆超限超载条例»
