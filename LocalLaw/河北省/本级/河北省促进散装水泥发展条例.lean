import Std

/- 《河北省促进散装水泥发展条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ff33ce4071
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
-/

namespace LocalLaw.«河北省».«本级».«河北省促进散装水泥发展条例»

/- 原文
第二十条　预拌混凝土、预拌砂浆和水泥制品生产企业应当使用散装水泥。
公路、港口和水利工程等建设项目应当使用散装水泥，交通运输、水利等有关行政主管部门按照规定的职责依法进行监督管理。
-/

/- 两类散装水泥使用义务。预拌混凝土、预拌砂浆和水泥制品生产企业，以及公路、港口、水利工程等建设项目，均应使用散装水泥 -/
def mustUseBulkCement (readyMixConcreteProducer readyMixMortarProducer cementProductProducer
    coveredConstructionProject : Bool) : Bool :=
  readyMixConcreteProducer || readyMixMortarProducer || cementProductProducer ||
    coveredConstructionProject

theorem coveredProjectMustUseBulkCement (concrete mortar products : Bool) :
    mustUseBulkCement concrete mortar products true = true := by
  simp [mustUseBulkCement]

example : mustUseBulkCement false true false false = true := by decide
example : mustUseBulkCement false false false true = true := by decide
example : mustUseBulkCement false false false false = false := by decide

/- 原文
第二十四条　预拌混凝土、预拌砂浆的生产企业和符合本条例第二十三条规定可以在现场搅拌混凝土、砂浆的施工单位，应当遵守环境保护、清洁生产和城市市容环境卫生管理的相关规定，采取有效措施，使噪声、粉尘、废水的排放符合规定的排放标准。
-/

/- 生产企业和依法现场搅拌施工单位的三项排放标准。预拌混凝土或砂浆生产企业及符合第二十三条的现场搅拌施工单位，噪声、粉尘和废水排放均应达标 -/
def coveredByEmissionRequirement (readyMixProducer permittedOnSiteMixingContractor : Bool) : Bool :=
  readyMixProducer || permittedOnSiteMixingContractor

def meetsEmissionRequirement (covered noise dust wastewater : Bool) : Bool :=
  !covered || (noise && dust && wastewater)

theorem dustFailureViolatesEmissionRequirement (noise wastewater : Bool) :
    meetsEmissionRequirement true noise false wastewater = false := by
  simp [meetsEmissionRequirement]

example : meetsEmissionRequirement (coveredByEmissionRequirement false true) true true true = true := by decide
example : meetsEmissionRequirement (coveredByEmissionRequirement true false) false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省促进散装水泥发展条例»
