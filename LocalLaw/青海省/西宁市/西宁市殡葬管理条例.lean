import Std

/- 《西宁市殡葬管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市殡葬管理条例»

/- 原文
第十一条　公墓墓穴占地面积：埋葬骨灰的单人墓、双人合葬墓占地面积不得超过一平方米，埋葬遗体的单人墓占地面积不得超过四平方米，双人合葬墓不得超过六平方米。
-/

/- 公墓墓穴面积上限。骨灰单人墓及双人合葬墓均以一平方米为上限，遗体单人墓和双人合葬墓分别以四和六平方米为上限。面积以平方厘米计。 -/
inductive BurialKind where
  | ashes | remains

inductive GraveOccupancy where
  | single | double

def graveAreaLimitCm2 : BurialKind → GraveOccupancy → Nat
  | .ashes, _ => 10000
  | .remains, .single => 40000
  | .remains, .double => 60000

def meetsGraveAreaLimit (kind : BurialKind) (occupancy : GraveOccupancy)
    (areaCm2 : Nat) : Bool :=
  decide (areaCm2 ≤ graveAreaLimitCm2 kind occupancy)

theorem ashesOccupancyDoesNotChangeLimit (areaCm2 : Nat) :
    meetsGraveAreaLimit .ashes .single areaCm2 =
      meetsGraveAreaLimit .ashes .double areaCm2 := rfl

example : meetsGraveAreaLimit .remains .double 60000 = true := by decide
example : meetsGraveAreaLimit .remains .single 40001 = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市殡葬管理条例»
