import Std

/- 《太原市兰村泉域水资源保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
-/

namespace LocalLaw.«山西省».«太原市».«太原市兰村泉域水资源保护条例»

/- 原文
第七条　兰村泉域水资源保护区按照水文地质特征和水资源保护的要求，划分为一级保护区、二级保护区、三级保护区，实行分级保护与管理。
在兰村泉域水资源保护区范围内，应当搞好水土保持、植树造林、涵养水源工作。
在兰村泉域水资源保护区内，省人民政府划定的兰村、枣沟、三给地垒和西张城市饮用水水源地，按照国家、省的饮用水水源保护区的有关规定实施保护。
-/

/- 指定城市饮用水水源地的保护。建模四处列名水源地在保护区内且经省政府划定时适用饮用水水源保护规定的条件 -/
inductive WaterSource where
  | lancun | zaogou | sangeidilei | xizhang | other
  deriving DecidableEq

def specialSourceProtection (site : WaterSource) (inZone provinceDesignated : Bool) : Bool :=
  inZone && provinceDesignated && decide (site ≠ .other)

theorem namedSourceOutsideZone (site : WaterSource) (designated : Bool) :
    specialSourceProtection site false designated = false := rfl

example : specialSourceProtection .zaogou true true = true := by decide
example : specialSourceProtection .xizhang true false = false := by decide
example : specialSourceProtection .other true true = false := by decide

/- 原文
第十六条　在兰村泉域水资源保护区内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向县（市、区）水行政主管部门备案。
勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位或者个人，不得将勘探孔变更为水源井。
-/

/- 区内水文地质勘探的前置手续。把自然资源主管部门颁发勘查许可证和向县级水行政主管部门备案作为并列要求 -/
def explorationPrerequisites (resourceAuthorityPermit countyWaterAuthorityFiling : Bool) :
    Bool :=
  resourceAuthorityPermit && countyWaterAuthorityFiling

theorem permitWithoutFiling : explorationPrerequisites true false = false := rfl

example : explorationPrerequisites true true = true := by decide
example : explorationPrerequisites false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市兰村泉域水资源保护条例»


/- 《太原市兰村泉域水资源保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
-/

namespace LocalLaw.«山西省».«太原市».«太原市兰村泉域水资源保护条例».Extra2

/- 原文
第二条　兰村泉域水资源保护区范围：
东边界：太原市与阳泉市、晋中市行政区划边界。
南边界：从王封村起向东经三给村、杨家峪村、孟家井村至张家河村。
西边界：沿柳林河与狮子河分水岭向南至王封村。
北边界：太原市与忻州市行政区划边界。
-/

/- 保护区边界。四个方向分别依法定行政区划线、村落经过顺序和分水岭确定。 -/
inductive Direction where
  | east | south | west | north
def boundaryMarkers : Direction → List String
  | .east => ["太原市与阳泉市、晋中市行政区划边界"]
  | .south => ["王封村", "三给村", "杨家峪村", "孟家井村", "张家河村"]
  | .west => ["柳林河与狮子河分水岭", "王封村"]
  | .north => ["太原市与忻州市行政区划边界"]
theorem southBoundaryEndpoints :
    (boundaryMarkers .south).head? = some "王封村" ∧
    (boundaryMarkers .south).getLast? = some "张家河村" := by decide
example : "王封村" ∈ boundaryMarkers .west := by decide
example : "王封村" ∉ boundaryMarkers .north := by decide

end LocalLaw.«山西省».«太原市».«太原市兰村泉域水资源保护条例».Extra2
