import Std

/- 《杭州市民用建筑节能条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市民用建筑节能条例»

/- 原文
第十九条　施工图设计文件审查机构应当对施工图设计文件中的建筑节能设计篇（章）进行专项审查；未经审查，或者经审查不符合建筑节能强制性标准和节能审查意见的，施工图设计文件审查机构不予出具施工图设计文件审查合格书，城乡规划行政主管部门不予颁发建设工程规划许可证，建设行政主管部门不予核发施工许可证。
施工过程中，施工图设计文件对民用建筑物围护结构和用能系统作重大变更且影响节能效果的，其建设项目应当重新进行节能评估和审查。
-/

/- 施工中重大变更的项目节能复评和复审。施工图设计文件对围护结构和用能系统作重大变更且影响节能效果的项目，应当重新进行节能评估和审查。 -/
def reassessmentAndReviewRequired
    (duringConstruction envelopeChanged energySystemChanged affectsEfficiency : Bool) : Bool :=
  duringConstruction && envelopeChanged && energySystemChanged && affectsEfficiency

theorem construction_changes_trigger_reassessment
    (duringConstruction envelopeChanged energySystemChanged affectsEfficiency : Bool)
    (construction : duringConstruction = true)
    (envelope : envelopeChanged = true)
    (system : energySystemChanged = true)
    (efficiency : affectsEfficiency = true) :
    reassessmentAndReviewRequired duringConstruction envelopeChanged energySystemChanged
      affectsEfficiency = true := by
  simp [reassessmentAndReviewRequired, construction, envelope, system, efficiency]

example : reassessmentAndReviewRequired true true true true = true := by decide
example : reassessmentAndReviewRequired true true false true = false := by decide
example : reassessmentAndReviewRequired true true true false = false := by decide

/- 原文
第二十七条　对不符合节能强制性标准的既有民用建筑应当逐步进行节能改造。
居住建筑以及国家机关办公建筑、政府投资和以政府投资为主的公共建筑以外的其他公共建筑不符合民用建筑节能强制性标准的，在尊重建筑所有权人意愿的基础上，可以结合扩建、改建，逐步实施节能改造。
利用财政性资金改造的不符合节能强制性标准的民用建筑应当同步实施节能改造。
-/

/- 财政性资金改造项目同步实施节能改造。利用财政性资金改造且不符合节能强制性标准的民用建筑，应同步实施节能改造。 -/
def concurrentRetrofitRequired (civilBuilding publicFunds complies : Bool) : Bool :=
  civilBuilding && publicFunds && !complies

theorem fiscal_funds_trigger_concurrent_retrofit (civilBuilding publicFunds complies : Bool)
    (building : civilBuilding = true) (funded : publicFunds = true)
    (noncompliant : complies = false) :
    concurrentRetrofitRequired civilBuilding publicFunds complies = true := by
  simp [concurrentRetrofitRequired, building, funded, noncompliant]

example : concurrentRetrofitRequired true true false = true := by decide
example : concurrentRetrofitRequired true false false = false := by decide
example : concurrentRetrofitRequired true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市民用建筑节能条例»


/- 《杭州市民用建筑节能条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市民用建筑节能条例».Extra34

/- 原文
第三十四条　使用空调采暖、制冷的国家机关办公建筑和其他公共建筑，除有特殊用途外，室内空调的温度设置夏季制冷不得低于二十六摄氏度，冬季采暖不得高于二十摄氏度。
-/

/- 公共建筑空调夏冬温度界限。除特殊用途外，办公等公共建筑夏季制冷不低于二十六度，冬季采暖不高于二十度 -/
def publicBuildingTemperatureCompliant (coveredPublicBuilding specialPurpose summerCooling : Bool)
    (degreesCelsius : Int) : Bool :=
  coveredPublicBuilding && (specialPurpose || (if summerCooling then
    decide (26 ≤ degreesCelsius) else decide (degreesCelsius ≤ 20)))

theorem publicBuildingTemperatureBounds :
    publicBuildingTemperatureCompliant true false true 26 = true ∧
    publicBuildingTemperatureCompliant true false true 25 = false ∧
    publicBuildingTemperatureCompliant true false false 20 = true ∧
    publicBuildingTemperatureCompliant true false false 21 = false := by decide

example : publicBuildingTemperatureCompliant true true false 21 = true := by decide
example : publicBuildingTemperatureCompliant false false true 26 = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市民用建筑节能条例».Extra34
