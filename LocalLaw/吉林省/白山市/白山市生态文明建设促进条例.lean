import Std

/- 《白山市生态文明建设促进条例》
白山市人民代表大会常务委员会 · 索引公布日 2019-08-19，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
-/

namespace LocalLaw.«吉林省».«白山市».«白山市生态文明建设促进条例»

/- 原文
第二十二条　市、县（市、区）人民政府应当持续推进植树造林、封山育林、退耕还林还草等措施，适时探索推行国家储备林建设，加强森林防火和病虫害防治，促进森林生态系统健康。
-/

/- 森林恢复及国家储备林建设探索。市、县（市、区）人民政府应持续推进植树造林、封山育林和退耕还林还草等措施，并适时探索推行国家储备林建设。是否适时由模型输入给定。 -/
def checksForestRestoration
    (afforestation hillsideClosure croplandRestoration timely exploredReserveForest : Bool) :
    Bool :=
  afforestation && hillsideClosure && croplandRestoration &&
    (!timely || exploredReserveForest)

theorem reserveForestExplorationWhenTimely
    (afforestation hillsideClosure croplandRestoration : Bool) :
    checksForestRestoration afforestation hillsideClosure croplandRestoration
      true false = false := by
  cases afforestation <;> cases hillsideClosure <;> cases croplandRestoration <;> rfl

example : checksForestRestoration true true true false false = true := rfl
example : checksForestRestoration true true true true false = false := rfl
example : checksForestRestoration true true true true true = true := rfl

/- 原文
第二十三条　市、县（市、区）人民政府应当依法加强野生动植物保护，维护长白山物种基因库和生物多样性，防治有害生物，保障生态安全。
-/

/- 野生动植物保护及生物多样性维护。市、县（市、区）人民政府应依法加强野生动物与野生植物保护，并维护长白山生物多样性。 -/
def checksWildlifeProtection
    (wildAnimals wildPlants changbaiBiodiversity : Bool) : Bool :=
  wildAnimals && wildPlants && changbaiBiodiversity

theorem wildlifeProtectionAndBiodiversity (wildAnimals wildPlants biodiversity : Bool) :
    checksWildlifeProtection wildAnimals wildPlants biodiversity = true ↔
      wildAnimals = true ∧ wildPlants = true ∧ biodiversity = true := by
  cases wildAnimals <;> cases wildPlants <;> cases biodiversity <;> decide

example : checksWildlifeProtection true true true = true := rfl
example : checksWildlifeProtection true false true = false := rfl
example : checksWildlifeProtection true true false = false := rfl

end LocalLaw.«吉林省».«白山市».«白山市生态文明建设促进条例»
