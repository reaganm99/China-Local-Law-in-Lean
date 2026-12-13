import Std

/- 《南宁市中小学校幼儿园用地保护条例》
南宁市人民代表大会常务委员会 · 索引公布日 2019-06-07，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市中小学校幼儿园用地保护条例»

/- 原文
第三条　本市行政区域内的中小学校、幼儿园用地，包括规划用地和现有用地。
-/

/- 南宁市中小学校、幼儿园用地。本市行政区域内的规划用地及现有用地均包括在内。 -/
def coveredSchoolLand (inCity schoolOrKindergarten planned existing : Bool) : Bool :=
  inCity && schoolOrKindergarten && (planned || existing)

theorem planned_school_land_covered (existing : Bool) : coveredSchoolLand true true true existing = true := rfl

example : coveredSchoolLand true true false true = true := by decide
example : coveredSchoolLand false true true true = false := by decide

/- 原文
第十九条　不具备配套建设中小学校、幼儿园条件的住宅建设项目，建设单位应当按照与有关主管部门的约定出资，由市、县人民政府统筹安排中小学校、幼儿园建设用地或者在附近的学校增设校舍和场地。
-/

/- 不具备学校或幼儿园配套建设条件的住宅项目。建设单位按约定出资，市、县人民政府统筹安排建设用地或者在附近学校增设校舍和场地。 -/
def fulfillsResidentialFallback (residential hasSupportingConditions paidAsAgreed
    cityOrCountyArranged arrangedLand nearbyBuildings nearbyGrounds : Bool) : Bool :=
  !(residential && !hasSupportingConditions) ||
    (paidAsAgreed && cityOrCountyArranged && (arrangedLand || (nearbyBuildings && nearbyGrounds)))

theorem nearby_buildings_alone_insufficient : fulfillsResidentialFallback true false true true false true false = false := rfl

example : fulfillsResidentialFallback true false true true false true true = true := by decide
example : fulfillsResidentialFallback true false false true true false false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市中小学校幼儿园用地保护条例»
