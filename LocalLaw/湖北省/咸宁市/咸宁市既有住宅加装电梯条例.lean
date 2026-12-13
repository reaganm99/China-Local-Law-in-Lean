import Std

/- 《咸宁市既有住宅加装电梯条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市既有住宅加装电梯条例»

/- 原文
第二十二条　实施主体对既有住宅加装的电梯享有共有和共同管理的权利，依法共同承担相应义务。
既有住宅房屋所有权发生变更的，受让人自不动产变更登记之日起，继受相关加装电梯的权利和义务。
-/

/- 既有住宅受让人继受电梯权利义务的起点。房屋所有权发生变更时，受让人自不动产变更登记之日起同时继受相关电梯权利和义务。 -/
def elevatorSuccession (registrationDay : Option Nat) (currentDay : Nat) : Bool :=
  match registrationDay with
  | none => false
  | some day => decide (day ≤ currentDay)

theorem elevator_rights_and_duties_pass_at_registration (day : Nat) :
    elevatorSuccession (some day) day = true := by
  simp [elevatorSuccession]

example : elevatorSuccession (some 12) 12 = true := rfl
example : elevatorSuccession (some 12) 11 = false := rfl
example : elevatorSuccession none 12 = false := rfl

end LocalLaw.«湖北省».«咸宁市».«咸宁市既有住宅加装电梯条例»
