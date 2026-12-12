import Std

/- 《新疆维吾尔自治区科学技术普及条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 ff8080816f21a161016f32160e5f1778
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区科学技术普及条例»

/- 原文
第十九条　科技馆、青少年宫、青少年科技活动中心、博物馆、图书馆、文化馆（宫）应当发挥展示、传播、教育功能，面向社会开展科普活动。
政府投资建设的科普场馆、设施应当常年面向公众开放，并逐步实行免费。对学生、军人、老年人和残疾人免费；运行经费困难的，本级财政应当给予补贴。
政府投资建设的科普场馆、设施，不得擅自改作他用。
-/

/- 第二款。政府投资科普场馆对列明群体免费，运行经费困难时由本级财政补贴。 -/
def Art19FreeAdmission (governmentFunded student soldier older disabled : Bool) : Bool :=
  governmentFunded && (student || soldier || older || disabled)

def Art19FiscalSubsidy (governmentFunded financialDifficulty : Bool) : Bool :=
  governmentFunded && financialDifficulty

theorem freeAndSubsidizedForListedVisitor (student soldier older disabled : Bool)
    (listed : (student || soldier || older || disabled) = true) :
    Art19FreeAdmission true student soldier older disabled = true ∧
    Art19FiscalSubsidy true true = true := by
  simp [Art19FreeAdmission, Art19FiscalSubsidy, listed]

example : Art19FreeAdmission true false false true false = true ∧
    Art19FiscalSubsidy true true = true := by decide
example : Art19FreeAdmission false true false false false = false ∧
    Art19FiscalSubsidy true false = false := by decide

/- 原文
第二十七条　县级以上人民政府应当将科普场馆、设施建设纳入本行政区域城乡建设规划和基本建设计划，保证建设资金投入；对现有科普场馆、设施应当加强利用、维修和改造。
因国家建设确需拆迁科普场馆和设施的，应当予以重建。重建科普场馆和设施的选址，应当方便公众参与科普活动；重建的规模、标准不得低于拆迁前原有场馆和设施的规模、标准。
鼓励和支持社会力量投资兴建科普场馆、设施。
-/

/- 第二款重建要求。因国家建设确需拆迁时应予重建，选址应方便公众，规模和标准分别不得低于原有水平。 -/
def Art27RebuildCompliant (nationalConstruction necessaryDemolition rebuilt accessible : Bool)
    (oldSize newSize oldStandard newStandard : Nat) : Prop :=
  nationalConstruction = true ∧ necessaryDemolition = true →
    rebuilt = true ∧ accessible = true ∧ oldSize ≤ newSize ∧ oldStandard ≤ newStandard

theorem smallerReplacementFallsShort (rebuilt accessible : Bool)
    (oldSize newSize oldStandard newStandard : Nat) (smaller : newSize < oldSize) :
    ¬ Art27RebuildCompliant true true rebuilt accessible oldSize newSize oldStandard newStandard := by
  intro compliant
  exact Nat.not_lt_of_ge (compliant ⟨rfl, rfl⟩).2.2.1 smaller

example : Art27RebuildCompliant true true true true 3 3 2 4 := by
  intro _
  decide
example : ¬ Art27RebuildCompliant true true true true 3 2 2 4 :=
  smallerReplacementFallsShort true true 3 2 2 4 (by decide)

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区科学技术普及条例»
