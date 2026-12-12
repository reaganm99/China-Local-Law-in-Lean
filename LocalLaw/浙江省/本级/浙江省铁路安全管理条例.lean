import Std

/- 《浙江省铁路安全管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
-/

namespace LocalLaw.«浙江省».«本级».«浙江省铁路安全管理条例»

/- 原文
第十条　铁路公安机关负责维护车站和列车内的治安秩序，并与地方公安机关共同负责维护铁路沿线的治安秩序。
-/

/- 治安秩序维护的责任划分。车站及列车内由铁路公安机关负责，铁路沿线由铁路公安机关和地方公安机关共同负责 -/
inductive RailwayLocation where
  | station | train | alongLine
  deriving DecidableEq

def railwayPoliceMaintain : RailwayLocation → Bool
  | .station | .train | .alongLine => true

def localPoliceShareMaintenance : RailwayLocation → Bool
  | .station | .train => false
  | .alongLine => true

theorem localPoliceShareAlongLine (place : RailwayLocation) :
    railwayPoliceMaintain place = true ∧
      (localPoliceShareMaintenance place = true ↔ place = .alongLine) := by
  cases place <;> decide

example : railwayPoliceMaintain .train = true := by decide
example : localPoliceShareMaintenance .station = false := by decide
example : localPoliceShareMaintenance .alongLine = true := by decide

/- 原文
第三十一条　设计开行时速一百二十公里以上列车的铁路，应当实行全封闭管理；设计开行时速一百二十公里以下列车的铁路重要区段、事故高发区段，应当实行封闭管理。
-/

/- 按设计开行时速及区段类型的封闭管理要求。时速一百二十公里以上触发全封闭管理；时速一百二十公里以下的重要区段或事故高发区段触发封闭管理，两个门槛均按字面含本数 -/
def fullClosure (speedKph : Nat) : Bool :=
  decide (120 ≤ speedKph)

def sectionClosure (speedKph : Nat) (important accidentProne : Bool) : Bool :=
  decide (speedKph ≤ 120) && (important || accidentProne)

theorem closureAtBoundary (important accidentProne : Bool) :
    fullClosure 120 = true ∧
      sectionClosure 120 important accidentProne = (important || accidentProne) := by
  cases important <;> cases accidentProne <;> decide

example : fullClosure 119 = false := by decide
example : sectionClosure 119 false true = true := by decide
example : sectionClosure 121 true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省铁路安全管理条例»
