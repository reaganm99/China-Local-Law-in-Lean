import Std

/- 《温州市楠溪江保护管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
-/

namespace LocalLaw.«浙江省».«温州市».«温州市楠溪江保护管理条例»

/- 原文
第十三条　楠溪江保护范围内饮用水水源保护区内，依法禁止设置排污口。
除前款规定区域外，楠溪江保护范围内依据《浙江省水功能区、水环境功能区划分方案》规定目标水质为Ⅰ、Ⅱ类的水域，禁止新设排污口；法律、行政法规另有规定的除外。
-/

/- 排污口设置。保护范围内饮用水水源保护区依法禁止设置排污口。其他区域中目标水质为Ⅰ、Ⅱ类的水域适用新设禁令，但法律、行政法规另有规定的除外。 -/
inductive TargetWaterClass where
  | classI | classII | other
  deriving DecidableEq

def art13OutletProhibited
    (inProtectedArea drinkingWaterZone newlySet statutoryException : Bool)
    (target : TargetWaterClass) : Prop :=
  inProtectedArea = true ∧
    (drinkingWaterZone = true ∨
      (newlySet = true ∧
        (target = .classI ∨ target = .classII) ∧ statutoryException = false))

theorem art13_new_outlet_other_zone (target : TargetWaterClass) (exception : Bool) :
    art13OutletProhibited true false true exception target ↔
      (target = .classI ∨ target = .classII) ∧ exception = false := by
  simp [art13OutletProhibited]

example : art13OutletProhibited true false true false .classII := by
  unfold art13OutletProhibited
  decide

example : ¬ art13OutletProhibited true false true true .classI := by
  unfold art13OutletProhibited
  decide

/- 原文
第二十一条　楠溪江保护范围内实施垃圾分类管理，推行生活垃圾减量化、资源化、无害化。
永嘉县人民政府应当建立和完善楠溪江清理保洁机制，及时清理河道、滩林的建筑垃圾、生活垃圾或者其他废弃物。
-/

/- 河道和滩林的废弃物清理。永嘉县人民政府应通过楠溪江清理保洁机制及时清理河道、滩林内的建筑垃圾、生活垃圾及其他废弃物。 -/
inductive CleanupLocation where
  | riverChannel | floodplainWoodland | elsewhere
  deriving DecidableEq

inductive CleanupMaterial where
  | constructionWaste | householdWaste | otherWaste | nonWaste
  deriving DecidableEq

def art21RequiresTimelyCleanup (inProtectedArea : Bool)
    (location : CleanupLocation) (material : CleanupMaterial) : Prop :=
  inProtectedArea = true ∧
    (location = .riverChannel ∨ location = .floodplainWoodland) ∧
    (material = .constructionWaste ∨ material = .householdWaste ∨ material = .otherWaste)

theorem art21_other_waste_on_floodplain {inProtectedArea : Bool}
    (protectedArea : inProtectedArea = true) :
    art21RequiresTimelyCleanup inProtectedArea .floodplainWoodland .otherWaste := by
  exact ⟨protectedArea, Or.inr rfl, Or.inr (Or.inr rfl)⟩

example : art21RequiresTimelyCleanup true .riverChannel .constructionWaste := by
  unfold art21RequiresTimelyCleanup
  decide

example : ¬ art21RequiresTimelyCleanup true .elsewhere .householdWaste := by
  unfold art21RequiresTimelyCleanup
  decide

end LocalLaw.«浙江省».«温州市».«温州市楠溪江保护管理条例»
