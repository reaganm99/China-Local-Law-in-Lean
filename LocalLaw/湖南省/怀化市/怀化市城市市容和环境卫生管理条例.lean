import Std

/- 《怀化市城市市容和环境卫生管理条例》
怀化市人民代表大会常务委员会 · 索引公布日 2026-08-25，施行日 2026-08-25
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市城市市容和环境卫生管理条例»

/- 原文
第三十八条　违反本条例第十六条规定，占用小区出入通道停放车辆影响城市市容的，责令改正，可以处警告或者一百元罚款。
-/

/- 占用小区出入通道停放车辆并影响市容。违反第十六条并满足所列表现的应责令改正，可处警告或一百元罚款。 -/
def parkingCorrectionDue (violatesArt16 occupiesAccess affectsAppearance : Bool) : Bool :=
  violatesArt16 && occupiesAccess && affectsAppearance
def parkingSanctions (violatesArt16 occupiesAccess affectsAppearance : Bool) :
    Bool × Option Nat :=
  if parkingCorrectionDue violatesArt16 occupiesAccess affectsAppearance then
    (true, some 100)
  else
    (false, none)
theorem correctionImpliesOptions (v o a : Bool)
    (h : parkingCorrectionDue v o a = true) : parkingSanctions v o a = (true, some 100) := by
  simp [parkingSanctions, h]
example : parkingSanctions true true true = (true, some 100) := by decide
example : parkingSanctions true true false = (false, none) := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市城市市容和环境卫生管理条例»
