import Std

/- 《吉林市殡葬管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市殡葬管理条例»

/- 原文
第九条　骨灰可寄存在骨灰堂或者纪念堂内，也可葬在公共墓地。
在公共墓地以外埋葬骨灰的，必须在指定地点深埋，不准立碑、留坟头。
严禁将骨灰装入棺椁乱埋乱葬。
-/

/- 公共墓地以外的骨灰埋葬。地点是否指定及是否深埋按事实输入，并检查立碑、坟头和将骨灰装入棺椁乱埋乱葬。 -/
def ashesBurialOutside (designated deep marker mound disorderlyCoffinBurial : Bool) :
    Bool :=
  designated && deep && !marker && !mound && !disorderlyCoffinBurial

theorem outsideBurialRequirements (d b m u c : Bool) :
    ashesBurialOutside d b m u c = true ↔
      d = true ∧ b = true ∧ m = false ∧ u = false ∧ c = false := by
  cases d <;> cases b <;> cases m <;> cases u <;> cases c <;> decide

example : ashesBurialOutside true true false false false = true := by decide
example : ashesBurialOutside true true true false false = false := by decide

/- 原文
第十二条　信教群众为办丧事举行的宗教仪式，必须在政府批准的宗教活动场所或殡仪场所内进行。
-/

/- 信教群众为办丧事举行宗教仪式的场所。政府批准的宗教活动场所或殡仪场所，两个选项满足其一即可。 -/
def funeralRiteLocation (religious governmentApproved funeralVenue : Bool) : Bool :=
  (religious && governmentApproved) || funeralVenue

theorem funeralRiteLocationRequirements (r a v : Bool) :
    funeralRiteLocation r a v = true ↔
      (r = true ∧ a = true) ∨ v = true := by
  cases r <;> cases a <;> cases v <;> decide

example : funeralRiteLocation false false true = true := by decide
example : funeralRiteLocation true false false = false := by decide

/- 原文
第十六条　建设墓地须经民政部门审查同意并按有关规定办理审批手续后，方可建设，任何单位和个人不得擅自建造、出租、转让、买卖墓地和墓穴。
墓地应当利用荒山瘠地，不得占用耕地、林地。
农村乡镇应逐步建立公益性骨灰堂。
-/

/- 建设墓地的审查、审批及用地。民政审查同意、按有关规定办理审批是外部事实，另检查荒山瘠地及禁占地类。 -/
def cemeteryConstruction (civilAffairsApproved otherApprovals barren cultivated forest : Bool)
    : Bool :=
  civilAffairsApproved && otherApprovals && barren && !cultivated && !forest

theorem cemeteryConstructionRequirements (c a b f w : Bool) :
    cemeteryConstruction c a b f w = true ↔
      c = true ∧ a = true ∧ b = true ∧ f = false ∧ w = false := by
  cases c <;> cases a <;> cases b <;> cases f <;> cases w <;> decide

example : cemeteryConstruction true true true false false = true := by decide
example : cemeteryConstruction true false true false false = false := by decide
example : cemeteryConstruction true true true false true = false := by decide

/- 原文
第十七条　禁止在下列地区建造坟墓：
（一）耕地、林地；
（二）城市公园、风景名胜区和文物保护区；
（三）水库及河流堤坝附近和水源保护区；
（四）铁路、公路主干线两侧。
前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移或者深埋，不留坟头。
禁止恢复、建立宗族墓地或者返迁、重建已经迁移、平复的坟墓。
-/

/- 禁止区域内现有坟墓的处置。国家保护及历史、艺术、科学价值的判定作为外部事实，期限由外部输入。 -/
def existingGraveTreatment (restricted nationallyProtected qualifyingValue
    movedOnTime deeplyBuriedOnTime mound : Bool) : Bool :=
  !restricted || (nationallyProtected && qualifyingValue) ||
    ((movedOnTime || deeplyBuriedOnTime) && !mound)

theorem restrictedGraveRemediation (p v m b u : Bool) (h : (p && v) = false) :
    existingGraveTreatment true p v m b u = true ↔
      (m = true ∨ b = true) ∧ u = false := by
  simp [existingGraveTreatment, h]

example : existingGraveTreatment true true true false false true = true := by decide
example : existingGraveTreatment true false true false true false = true := by decide
example : existingGraveTreatment true false true false true true = false := by decide

/- 原文
第十八条　在公墓中安葬骨灰的单人墓穴或者双人合葬墓穴，占地面积不得超过一平方米。
-/

/- 公墓内单人或双人合葬骨灰墓穴。面积采用有理数，单位为平方米。 -/
def cemeteryPlotArea (publicCemetery ashes single doubleJoint : Bool) (area : Rat) : Prop :=
  (publicCemetery = true ∧ ashes = true ∧ (single = true ∨ doubleJoint = true)) →
    area ≤ 1

theorem cemeteryPlotAreaLimit (single doubleJoint : Bool) (area : Rat)
    (kind : single = true ∨ doubleJoint = true) :
    cemeteryPlotArea true true single doubleJoint area ↔ area ≤ 1 := by
  constructor
  · intro h
    exact h ⟨rfl, rfl, kind⟩
  · intro h _
    exact h

example : cemeteryPlotArea true true false true 1 := by unfold cemeteryPlotArea; decide
example : ¬ cemeteryPlotArea true true true false (11 / 10) := by unfold cemeteryPlotArea; decide +kernel

end LocalLaw.«吉林省».«吉林市».«吉林市殡葬管理条例»
