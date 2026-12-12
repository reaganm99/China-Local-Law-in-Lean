import Std

/- 《绍兴市大气污染防治条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市大气污染防治条例»

/- 原文
第八条　禁止新建、扩建严重污染大气的项目，严格控制污染大气的产业发展。
市和区、县（市）人民政府应当引导和支持印染、化工、制药等行业转型升级、绿色改造、集聚提质。
-/

/- 严重污染大气的项目。禁止新建或者扩建严重污染大气的项目 -/
def severeProjectProhibited (severeAirPollution newlyBuilt expanded : Bool) : Bool :=
  severeAirPollution && (newlyBuilt || expanded)

theorem severeNewAndExpansionProjectsProhibited :
    severeProjectProhibited true true false = true ∧
      severeProjectProhibited true false true = true := ⟨rfl, rfl⟩

example : severeProjectProhibited true false true = true := rfl
example : severeProjectProhibited false true false = false := rfl
example : severeProjectProhibited true false false = false := rfl

/- 原文
第二十五条　城市保洁应当逐步提高机械化清扫比率，推行低尘作业方式，合理安排洒水或者喷雾频次。
新建、扩建、改建或者大修城市道路，应当采用不起尘的材料铺设路面。
绿化带、隔离栏、垃圾桶应当定期清洁；绿化带、行道树池的裸露地面应当实施绿化或者铺装。
-/

/- 城市道路铺设材料。新建、扩建、改建或者大修城市道路，应采用不起尘材料铺设路面 -/
def dustFreePavingMaterialRequired
    (urbanRoad newlyBuilt expanded reconstructed majorRepair : Bool) : Bool :=
  urbanRoad && (newlyBuilt || expanded || reconstructed || majorRepair)

theorem majorUrbanRoadRepairRequiresLowDustMaterial :
    dustFreePavingMaterialRequired true false false false true = true := rfl

example : dustFreePavingMaterialRequired true false false true false = true := rfl
example : dustFreePavingMaterialRequired false false false false true = false := rfl
example : dustFreePavingMaterialRequired true false false false false = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市大气污染防治条例»
