import Std

/- 《襄阳古城墙保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2016-12-19，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳古城墙保护条例»

/- 原文
第二条　本条例所称襄阳古城墙（以下简称城墙）是指襄城区行政区域内，以明清城墙为主体的城墙，包括城墙本体、城墙遗迹、城墙遗址、护城河、临近城墙的古码头以及城墙附属建（构）筑物。
-/

/- 定义的属地与保护对象。核对襄城区和法定组成部分。 -/
inductive WallComponent where
  | wall | relic | site | moat | adjoiningAncientPier | accessory | unrelated
  deriving DecidableEq
def wallCovered (inDistrict mingQingCore : Bool) (component : WallComponent) : Bool :=
  inDistrict && mingQingCore && component != .unrelated
theorem moatOutsideExcluded (core : Bool) : wallCovered false core .moat = false := rfl
example : wallCovered true true .accessory = true := rfl
example : wallCovered true true .unrelated = false := rfl

/- 原文
第七条　襄城区人民政府和市人民政府公安、财政、国土资源、环保、建设、城管、水利、旅游、规划、工商等行政主管部门，按照各自职责做好城墙保护相关工作。
-/

/- 主管机关的职责范围。列明机关按各自职责参与保护。 -/
inductive WallOffice where
  | district | police | finance | land | environment | construction
  | cityManagement | water | tourism | planning | commerce | other
  deriving DecidableEq
def wallDuty (office : WallOffice) (withinRemit : Bool) : Bool :=
  withinRemit && office != .other
theorem noDutyOutsideRemit (office : WallOffice) : wallDuty office false = false := rfl
example : wallDuty .water true = true := rfl
example : wallDuty .other true = false := rfl

/- 原文
第九条　城墙保护范围以城墙内侧基础和护城河外边界为基线向外延伸。城墙内侧向内延伸25米；护城河东侧、西侧和南门西侧向外各延伸15米，南门东侧向外延伸115米，东北角部分包括襄阳动物园、襄阳日报社印刷厂生活区、襄阳公园和长门遗址公园所在区域，城墙北侧至汉江南岸。
-/

/- 以米数规定的保护地带。内侧以内侧基础为基线，其他所列段以护城河外边界为基线。 -/
inductive DistanceSector where
  | inner | eastMoat | westMoat | southGateWest | southGateEast
def protectionMetres : DistanceSector → Nat
  | .inner => 25
  | .southGateEast => 115
  | .eastMoat | .westMoat | .southGateWest => 15
def withinProtection (sector : DistanceSector) (metres : Nat) : Bool :=
  decide (metres ≤ protectionMetres sector)
theorem southGateLimits : protectionMetres .southGateEast = 115 ∧
    protectionMetres .southGateWest = 15 := ⟨rfl, rfl⟩
example : withinProtection .southGateEast 115 = true := by decide
example : withinProtection .southGateEast 116 = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳古城墙保护条例»
