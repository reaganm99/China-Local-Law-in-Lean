import Std

/- 《赤峰市地下水保护条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市地下水保护条例»

/- 原文
第十四条　在再生水或者地表水输配管网覆盖范围内，除食品、制药等对水质有特殊要求的企业外，工业生产应当使用再生水或者地表水，禁止使用地下水。
-/

/- 工业生产用水的地下水禁用条件。输配管网覆盖范围内的工业生产禁止使用地下水，有特殊水质要求的企业除外。 -/
def industrialGroundwaterBan (industrial reclaimedNetwork surfaceNetwork specialQuality : Bool) : Prop :=
  industrial = true ∧ (reclaimedNetwork = true ∨ surfaceNetwork = true) ∧ specialQuality = false

theorem special_water_quality_excludes_groundwater_ban (industrial reclaimed surface : Bool) :
    ¬ industrialGroundwaterBan industrial reclaimed surface true := by
  intro h
  exact Bool.noConfusion h.2.2

example : industrialGroundwaterBan true false true false := by unfold industrialGroundwaterBan; decide
example : ¬ industrialGroundwaterBan true false false false := by unfold industrialGroundwaterBan; decide

/- 原文
第十九条　实行区域地下水取用水总量控制和水位控制制度。以旗县区为单位，年度地下水取用水总量达到或者超过控制指标的，或者地下水水位达到或者低于该行政区域控制水位的，相应削减该行政区域下一年度取用地下水指标，并严格控制旧井更新。
本条例所称旧井更新是指取水井干涸或者水量过小以及井壁坍塌等原因造成该井不能使用，在以原井位为中心，半径六十米范围内新打井。
-/

/- 旗县区地下水控制指标的触发条件。年度取用水总量达到或超过控制指标，或者水位达到或低于控制水位，须削减下一年度取用指标并严格控制旧井更新。 -/
def controlsTriggered (annualVolume volumeLimit : Nat) (waterLevel controlLevel : Int) : Prop :=
  volumeLimit ≤ annualVolume ∨ waterLevel ≤ controlLevel

theorem level_at_control_threshold_triggers_measures (annualVolume volumeLimit : Nat)
    (controlLevel : Int) :
    controlsTriggered annualVolume volumeLimit controlLevel controlLevel :=
  Or.inr (Int.le_refl _)

example : controlsTriggered 9 10 (-5) (-5) := by unfold controlsTriggered; decide
example : controlsTriggered 10 10 (-4) (-5) := by unfold controlsTriggered; decide
example : ¬ controlsTriggered 9 10 (-4) (-5) := by unfold controlsTriggered; decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市地下水保护条例»
