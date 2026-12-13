import Std

/- 《成都市环城生态区保护条例》
成都市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
-/

namespace LocalLaw.«四川省».«成都市».«成都市环城生态区保护条例»

/- 原文
第三十六条　除加油、加气站外，禁止在环城生态区内新建、改建、扩建危险化学品生产、经营、储存项目。现有的危险化学品生产、经营、储存企业应当限期迁出。
-/

/- 环城生态区危险品项目限制。除加油加气站外禁止在生态区新改扩建危险化学品产营储项目，已有企业限期迁出 -/
def ecologicalZoneHazardousProjectBan (insideEcologicalZone hazardousChemicalBusinessProject newConstruction alteration expansion fuelOrGasStation : Bool) : Bool :=
  insideEcologicalZone && hazardousChemicalBusinessProject && (newConstruction || alteration || expansion) && !fuelOrGasStation

theorem ecologicalZoneHazardousProjectBanBoundary :
    ecologicalZoneHazardousProjectBan true true true true true false = true ∧ ecologicalZoneHazardousProjectBan true true true true true true = false := by decide

example : ecologicalZoneHazardousProjectBan true true true true true false = true := by decide
example : ecologicalZoneHazardousProjectBan true true true true true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市环城生态区保护条例»
