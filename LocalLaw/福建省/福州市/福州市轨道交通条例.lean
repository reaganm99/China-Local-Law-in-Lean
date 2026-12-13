import Std

/- 《福州市轨道交通条例》
福州市人民代表大会常务委员会 · 索引公布日 2016-12-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
-/

namespace LocalLaw.«福建省».«福州市».«福州市轨道交通条例»

/- 原文
第三十二条　乘客乘车应当接受、配合安全检查，遵守乘客守则和公共秩序，服从和配合轨道交通运营单位工作人员管理，爱护轨道交通设施，维护公共环境卫生。
-/

/- 乘车的配合管理及公共秩序。乘坐轨道交通应配合依法管理、遵守秩序并维护设施环境 -/
def railPassengerPublicDuties (railPassenger cooperatesWithStaff followsPublicOrder protectsFacilitiesAndCleanliness : Bool) : Bool :=
  railPassenger && cooperatesWithStaff && followsPublicOrder && protectsFacilitiesAndCleanliness

theorem railPassengerPublicDutiesBoundary :
    railPassengerPublicDuties true true true true = true ∧ railPassengerPublicDuties true true true false = false := by decide

example : railPassengerPublicDuties true true true true = true := by decide
example : railPassengerPublicDuties true true true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市轨道交通条例»
