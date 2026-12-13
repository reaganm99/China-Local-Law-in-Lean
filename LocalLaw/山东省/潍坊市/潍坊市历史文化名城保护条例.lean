import Std

/- 《潍坊市历史文化名城保护条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市历史文化名城保护条例»

/- 原文
第九条　本市历史文化名城的保护对象包括历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段、历史建筑、传统风貌建筑、地名文化遗产以及其他保护对象。
不可移动文物、古树名木、非物质文化遗产、工业遗产、农业文化遗产、灌溉工程遗产等保护、利用和管理，执行相关法律法规的规定。
-/

/- 历史文化名城保护对象。本条列举名城保护对象，另列应执行相关法律法规的遗产类别。 -/
inductive HeritageCategory where
  | historicUrbanArea | historicDistrict | historicTown | historicVillage
  | traditionalVillage | historicSection | historicBuilding | traditionalBuilding
  | placeNameHeritage | otherDesignated
  | immovableRelic | notableTree | intangibleHeritage | industrialHeritage
  | agriculturalHeritage | irrigationHeritage

def cityProtectionObject (category : HeritageCategory) : Bool :=
  match category with
  | .historicUrbanArea | .historicDistrict | .historicTown | .historicVillage
  | .traditionalVillage | .historicSection | .historicBuilding | .traditionalBuilding
  | .placeNameHeritage | .otherDesignated => true
  | _ => false

def specialHeritageLegislation (category : HeritageCategory) : Bool :=
  match category with
  | .immovableRelic | .notableTree | .intangibleHeritage | .industrialHeritage
  | .agriculturalHeritage | .irrigationHeritage => true
  | _ => false

theorem historicBuildingProtected : cityProtectionObject .historicBuilding = true := rfl

example : specialHeritageLegislation .notableTree = true := by decide
example : specialHeritageLegislation .placeNameHeritage = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市历史文化名城保护条例»
