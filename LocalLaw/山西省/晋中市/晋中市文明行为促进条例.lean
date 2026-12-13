import Std

/- 《晋中市文明行为促进条例》
晋中市人民代表大会常务委员会 · 索引公布日 2019-12-03，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市文明行为促进条例»

/- 原文
第十四条　市、县（市、区）城市建成区禁止饲养大型犬、烈性犬。大型犬、烈性犬的具体目录由市公安机关会同有关部门向社会公布。
携犬出户应当由成年人用束犬链（绳）牵领，并及时清理犬只粪便。
禁止携带（工作犬和导盲犬除外）犬只出入托幼机构、中小学校、公园、医院、商场、宾馆、饭店等人员密集场所和乘坐公共交通工具。
-/

/- 携犬出入人员密集场所或乘坐公共交通工具。对普通犬只适用场所和公共交通限制，工作犬与导盲犬除外。 -/
def dogEntryProhibited (crowdedPlace publicTransit workingDog guideDog : Bool) : Bool :=
  (crowdedPlace || publicTransit) && !(workingDog || guideDog)

theorem assistanceOrWorkingDogExcepted
    (crowdedPlace publicTransit workingDog guideDog : Bool)
    (exempt : (workingDog || guideDog) = true) :
    dogEntryProhibited crowdedPlace publicTransit workingDog guideDog = false := by
  simp [dogEntryProhibited, exempt]

example : dogEntryProhibited false true false false = true := by decide
example : dogEntryProhibited true true false true = false := by decide

/- 原文
第二十四条　市、县（市、区）城市建成区内，禁止在主次干道搭设舞台、拱门、餐棚、灵棚，抛撒冥币纸钱、焚烧祭品。
-/

/- 城市建成区主次干道上的列举行为。搭设所列设施、抛撒冥币纸钱或焚烧祭品，均受城市建成区和主次干道两个地域条件约束。 -/
def roadConductProhibited (builtUp arterialRoad listedStructure scatterPaper burnOfferings : Bool) : Bool :=
  builtUp && arterialRoad && (listedStructure || scatterPaper || burnOfferings)

theorem listedRoadConductProhibited (listedStructure scatterPaper burnOfferings : Bool)
    (conduct : (listedStructure || scatterPaper || burnOfferings) = true) :
    roadConductProhibited true true listedStructure scatterPaper burnOfferings = true := by
  simp [roadConductProhibited, conduct]

example : roadConductProhibited true true false true false = true := by decide
example : roadConductProhibited true false true true true = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市文明行为促进条例»
