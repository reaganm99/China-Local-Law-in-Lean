import Std

/- 《西宁市建设绿色发展样板城市促进条例》
西宁市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市建设绿色发展样板城市促进条例»

/- 原文
第九条　绿色发展总体规划应当突出本市发展特色和优势，优化空间布局结构，构建绿色产业体系，改善生态环境，提升城市品质，体现历史文化和时代风貌，并构建下列格局：
（一）"一核两极、三大功能区、八个重点特色镇"的城镇发展空间格局；
（二）"一芯双城，环状组团发展"的生态山水城市格局；
（三）"一芯两屏三廊道"的城市生态屏障格局。
-/

/- 绿色发展总体规划的内容要求。规划同时涵盖六项内容要求与三种空间格局。 -/
structure GreenDevelopmentPlan where
  emphasizesLocalStrengths : Bool
  optimizesSpatialLayout : Bool
  buildsGreenIndustries : Bool
  improvesEcology : Bool
  improvesUrbanQuality : Bool
  reflectsHistoryAndContemporaryCharacter : Bool
  buildsUrbanDevelopmentLayout : Bool
  buildsEcologicalCityLayout : Bool
  buildsEcologicalBarrierLayout : Bool

def meetsPlanContentRequirements (plan : GreenDevelopmentPlan) : Bool :=
  plan.emphasizesLocalStrengths && plan.optimizesSpatialLayout &&
    plan.buildsGreenIndustries && plan.improvesEcology &&
    plan.improvesUrbanQuality && plan.reflectsHistoryAndContemporaryCharacter &&
    plan.buildsUrbanDevelopmentLayout && plan.buildsEcologicalCityLayout &&
    plan.buildsEcologicalBarrierLayout

theorem missingEcologicalBarrierFails (plan : GreenDevelopmentPlan)
    (missing : plan.buildsEcologicalBarrierLayout = false) :
    meetsPlanContentRequirements plan = false := by
  simp [meetsPlanContentRequirements, missing]

example : meetsPlanContentRequirements
    ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : meetsPlanContentRequirements
    ⟨true, true, true, true, true, true, true, false, true⟩ = false := by decide

/- 原文
第五十条　本条例所称"一核两极、三大功能区、八个重点特色镇"，是指以西宁主城、鲁沙尔、甘河、多巴新城为环状发展核心，大通县桥头镇、湟源县城关镇为两个发展极，外围生态涵养保障圈、中部特色农牧业发展带、核心都市功能聚集区为三大功能区，大通城关、塔尔、东峡和湟中上新庄、拦隆口及湟源和平、巴燕、日月八个重点特色镇为节点。
本条例所称"一芯双城，环状组团发展"，是指以城市绿芯森林公园为一芯，西宁主城和多巴新城为双城，东川、西川、南川、北川、甘河、鲁沙尔、长宁为环状片区。
本条例所称"一芯两屏三廊道"，是指以西堡生态森林公园为一芯，西宁近郊南北两山生态屏障为内屏，远郊日月山、达坂山、拉脊山生态屏障为外屏，湟水河、南川河、北川河为廊道。
-/

/- 三种规划格局的组成。分别列举城镇发展核心、发展极、功能区和重点镇，生态山水城市的绿芯、双城和环状片区，以及生态屏障的绿芯、内外屏和廊道。 -/
inductive LayoutComponent where
  | urbanCore | developmentPoles | functionalAreas | characteristicTowns
  | ecologicalCityCore | twinCities | ringDistricts
  | barrierCore | innerBarrier | outerBarrier | ecologicalCorridors

def layoutMembers : LayoutComponent → List String
  | .urbanCore => ["西宁主城", "鲁沙尔", "甘河", "多巴新城"]
  | .developmentPoles => ["大通县桥头镇", "湟源县城关镇"]
  | .functionalAreas => ["外围生态涵养保障圈", "中部特色农牧业发展带", "核心都市功能聚集区"]
  | .characteristicTowns =>
      ["大通城关", "大通塔尔", "大通东峡", "湟中上新庄", "湟中拦隆口", "湟源和平", "湟源巴燕", "湟源日月"]
  | .ecologicalCityCore => ["城市绿芯森林公园"]
  | .twinCities => ["西宁主城", "多巴新城"]
  | .ringDistricts => ["东川", "西川", "南川", "北川", "甘河", "鲁沙尔", "长宁"]
  | .barrierCore => ["西堡生态森林公园"]
  | .innerBarrier => ["西宁近郊南北两山生态屏障"]
  | .outerBarrier => ["日月山", "达坂山", "拉脊山"]
  | .ecologicalCorridors => ["湟水河", "南川河", "北川河"]

def belongsToLayoutComponent (name : String) (component : LayoutComponent) : Bool :=
  (layoutMembers component).contains name

theorem duobaIsCoreAndTwinCity :
    belongsToLayoutComponent "多巴新城" .urbanCore = true ∧
    belongsToLayoutComponent "多巴新城" .twinCities = true := by decide

example : belongsToLayoutComponent "大通县桥头镇" .developmentPoles = true := by decide
example : belongsToLayoutComponent "西堡生态森林公园" .ecologicalCityCore = false := by decide
example : belongsToLayoutComponent "北川河" .ecologicalCorridors = true := by decide

end LocalLaw.«青海省».«西宁市».«西宁市建设绿色发展样板城市促进条例»
