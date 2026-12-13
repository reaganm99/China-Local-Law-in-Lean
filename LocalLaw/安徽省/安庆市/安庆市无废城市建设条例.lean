import Std

/- 《安庆市无废城市建设条例》
安庆市人民代表大会常务委员会 · 索引公布日 2024-10-15，施行日 2025-03-30
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市无废城市建设条例»

/- 原文
第二十九条　市、县（市、区）人民政府及其有关部门应当在工厂、园区、乡村、学校、医院、工地、场馆、小区、城市公园、商场、饭店、机关、矿山等社会组成单元，开展“无废细胞”建设活动，培育无废城市建设的典型，发挥示范引领作用。
-/

/- 市、县级政府及有关部门推进无废细胞建设。在社会组成单元开展建设活动、培育典型并发挥示范引领作用 -/
def wasteFreeCellProgram (activities modelDevelopment demonstration : Bool) : Bool :=
  activities && modelDevelopment && demonstration
theorem model_development_required (activities demonstration : Bool) :
    wasteFreeCellProgram activities false demonstration = false := by
  simp [wasteFreeCellProgram]
example : wasteFreeCellProgram true true true = true := rfl
example : wasteFreeCellProgram true true false = false := rfl

/- 原文
第三十五条　本条例下列用语的含义：
（一）无废城市，是指以创新、协调、绿色、开放、共享的新发展理念为引领，统筹城市发展与固体废物管理，通过推动形成绿色发展方式和生活方式，持续推进固体废物源头减量和资源化利用，最大限度减少填埋量，将固体废物环境影响降至最低的城市发展模式。
（二）“无废细胞”，是指在固体废物源头减量、资源化利用和无害化处置等方面表现突出的社会生产生活各类社会组成单元，是践行无废城市建设理念，促进形成资源节约集约利用、环境友好生产方式和简约适度、绿色低碳生活方式的重要载体。
（三）一般工业固体废物，是指企业在工业生产过程中产生且不属于危险废物的工业固体废物。
-/

/- 无废城市、无废细胞和一般工业固体废物。按条文列明的模式、组成单元和工业生产来源界定三术语 -/
def wasteFreeCityMode (developmentPrinciples integratedManagement greenProductionAndLife
    reductionAndRecovery minimizedLandfill minimizedImpact : Bool) : Bool :=
  developmentPrinciples && integratedManagement && greenProductionAndLife &&
    reductionAndRecovery && minimizedLandfill && minimizedImpact
def wasteFreeCell (socialUnit outstandingWastePerformance : Bool) : Bool :=
  socialUnit && outstandingWastePerformance
def generalIndustrialSolidWaste (enterpriseProduction industrialSolidWaste hazardous : Bool) : Bool :=
  enterpriseProduction && industrialSolidWaste && !hazardous
theorem hazardous_waste_excluded (enterprise industrial : Bool) :
    generalIndustrialSolidWaste enterprise industrial true = false := by
  simp [generalIndustrialSolidWaste]
example : generalIndustrialSolidWaste true true false = true := rfl
example : wasteFreeCityMode true true true true true true = true := rfl
example : wasteFreeCell true false = false := rfl
example : wasteFreeCityMode true true true true false true = false := rfl

end LocalLaw.«安徽省».«安庆市».«安庆市无废城市建设条例»
