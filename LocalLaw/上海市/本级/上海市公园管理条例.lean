import Std

/- 《上海市公园管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-11-23，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
-/

namespace LocalLaw.«上海市».«上海市公园管理条例»

/- 原文
第十三条　任何单位和个人不得侵占、出租公园用地，不得以合作、合资或者其他方式，将公园用地改作他用。
各类建设项目不得穿越或者使用公园用地。
市政工程、公用设施、高压供电走廊等建设项目因特殊需要穿越或者使用公园用地的，应当征得市绿化行政管理部门同意后，报市人民政府批准，并就近补偿不少于占用面积的土地和补偿经济损失。
已建成的公园绿化用地的比例未达到国家有关规定的，应当逐步调整达到。
-/

/- 建设项目特殊占用公园用地的条件。特殊需要下，需经市绿化行政管理部门同意、市政府批准，就近补偿不少于占用面积的土地，并补偿经济损失。 -/
def specialUseConditions (special consent approval nearby lossCompensated : Bool)
    (occupied replacement : Nat) : Bool :=
  special && consent && approval && nearby && decide (occupied ≤ replacement) && lossCompensated

theorem insufficientAreaFails (special consent approval nearby lossCompensated : Bool)
    (occupied replacement : Nat) (h : replacement < occupied) :
    specialUseConditions special consent approval nearby lossCompensated occupied replacement = false := by
  simp [specialUseConditions, Nat.not_le.mpr h]

example : specialUseConditions true true true true true 100 100 = true := by decide
example : specialUseConditions true true true true true 100 99 = false := by decide
example : specialUseConditions true true true true false 100 100 = false := by decide

end LocalLaw.«上海市».«上海市公园管理条例»


/- 《上海市公园管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-11-23，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
-/

namespace LocalLaw.«上海市».«本级».«上海市公园管理条例».Extra15

/- 原文
第十五条　公园的植物、动物、园林设施管理应当做到：
（一）按照园林植物栽植和养护的技术规程，加强养护和管理，提高园林艺术水平；
（二）加强对观赏动物的饲养、保护、繁育和研究，扩大珍稀、濒危动物种群，依法做好动物的引进、交换、调配工作；
（三）保持建筑、游乐、服务等设施完好，标牌齐全完整；
（四）依法对古树名木、文物古迹、优秀近代建筑实行重点保护。
-/

/- 第（三）、（四）项。公园确保建筑游乐服务设施完好及标牌齐全，依法重点保护古树、文物和近代建筑。 -/
def parkFacilitiesAndProtection15 (parkManagement facilitiesIntact signsComplete heritageProtected : Bool) : Bool := parkManagement && facilitiesIntact && signsComplete && heritageProtected
theorem parkFacilitiesAndProtection15Positive : parkFacilitiesAndProtection15 true true true true = true := rfl
example : parkFacilitiesAndProtection15 true true true true = true := rfl
example : parkFacilitiesAndProtection15 true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市公园管理条例».Extra15
