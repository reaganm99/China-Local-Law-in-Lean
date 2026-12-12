import Std

/- 《南京市排水条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
-/

namespace LocalLaw.«江苏省».«南京市».«南京市排水条例»

/- 原文
第十九条　新建、改建、扩建道路、广场、绿地以及规划用地面积二万平方米以上的新建项目工程应当根据工程性质、建设内容和客观条件，因地制宜设置雨水收集利用设施，增强绿地、砂石地面、可渗透路面对雨水的吸纳、缓释能力，削减雨水径流，提高城市内涝防治能力。
-/

/- 建设工程雨水收集利用设施。新建、改建、扩建道路、广场、绿地，以及规划用地面积至少二万平方米的新建工程，应当因地制宜设置雨水收集利用设施。 -/
inductive Article19Work where
  | newBuild
  | renovation
  | expansion
  deriving DecidableEq

def article19RequiresCollection (roadSquareOrGreenSpace : Bool) (work : Article19Work)
    (plannedAreaSqM : Nat) : Bool :=
  roadSquareOrGreenSpace || (decide (work = .newBuild) && decide (20000 ≤ plannedAreaSqM))

theorem article19_renovating_listed_sites (plannedAreaSqM : Nat) :
    article19RequiresCollection true .renovation plannedAreaSqM = true := by
  rfl

example : article19RequiresCollection false .newBuild 20000 = true := by decide
example : article19RequiresCollection false .newBuild 19999 = false := by decide
example : article19RequiresCollection false .expansion 20000 = false := by decide

/- 原文
第二十五条　餐饮、汽车清洗、建设工程施工等产生油脂或者泥砂的排水户，应当配建油水分离装置、沉淀池等预处理设施，并保持设施正常运行。
-/

/- 产生油脂或泥砂的排水户。产生油脂或者泥砂的排水户应当配建预处理设施并保持设施正常运行。 -/
def article25RequiresPretreatment (isDischarger producesGrease producesSediment : Bool) : Bool :=
  isDischarger && (producesGrease || producesSediment)

def article25FulfillsRequirement (isDischarger producesGrease producesSediment
    facilitiesInstalled facilitiesOperating : Bool) : Bool :=
  !(article25RequiresPretreatment isDischarger producesGrease producesSediment) ||
    (facilitiesInstalled && facilitiesOperating)

theorem article25_sediment_alone_triggers (installed operating : Bool) :
    article25FulfillsRequirement true false true installed operating = (installed && operating) := by
  rfl

example : article25FulfillsRequirement true false true true true = true := by decide
example : article25FulfillsRequirement true true false true false = false := by decide
example : article25RequiresPretreatment true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市排水条例»
