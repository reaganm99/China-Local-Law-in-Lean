import Std

/- 《驻马店市城市绿化条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市城市绿化条例»

/- 原文
第四十二条　违反本条例第二十八条第二款规定，使用有病虫害的苗木、花草和种子进行绿化的，责令停止违法行为，限期改正，并处三万元罚款。
-/

/- 违反第二十八条第二款的城市绿化行为。责令停止、限期改正并处三万元罚款。 -/
structure GreeningSanction where
  stop : Bool
  timedCorrection : Bool
  fineYuan : Nat
  deriving DecidableEq

def greeningSanction (violation : Bool) : GreeningSanction :=
  if violation then ⟨true, true, 30000⟩ else ⟨false, false, 0⟩

theorem violation_requires_correction_and_fine :
    (greeningSanction true).timedCorrection = true ∧
    (greeningSanction true).fineYuan = 30000 := by decide

example : greeningSanction true = ⟨true, true, 30000⟩ := by decide
example : greeningSanction false = ⟨false, false, 0⟩ := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市城市绿化条例»
