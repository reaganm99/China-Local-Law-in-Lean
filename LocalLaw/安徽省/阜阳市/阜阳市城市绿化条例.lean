import Std

/- 《阜阳市城市绿化条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2018-06-29，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市城市绿化条例»

/- 原文
第八条　加强城市绿化科学研究，鼓励选育与引进适应本市自然条件的植物，优化植物配置，推广生物防治病虫害技术，促进绿化科技成果的转化。
城市绿化建设应当优先选用本地乡土植物，注重植物多样性，形成合理的种植结构，不得栽植影响居民生活的树种。
-/

/- 绿化建设选用本地植物。城市绿化建设应优先选用本地乡土植物。 -/
def prioritizeNativePlantsRule (urbanGreening nativePlantsPrioritized : Bool) : Bool :=
  !urbanGreening || nativePlantsPrioritized

theorem prioritizeNativePlants (urbanGreening nativePlantsPrioritized : Bool) : prioritizeNativePlantsRule urbanGreening nativePlantsPrioritized = (!urbanGreening || nativePlantsPrioritized) := rfl

example : prioritizeNativePlantsRule true true = true := by decide
example : prioritizeNativePlantsRule true false = false := by decide

/- 原文
第十四条　城市新区建设和旧城区改建时三百米半径内应当规划建设一处一千平方米以上的绿地，五百米半径内应当规划建设一处五千平方米以上的游园，三千米半径内应当规划建设一处综合性公园。
-/

/- 新区建设和旧城区改建的绿化配置。距离单位为米，面积单位为平方米，各参数指符合相应类型的规划设施。 -/
def greenSpacePlanRule (greenDistance greenArea gardenDistance gardenArea parkDistance : Nat) : Bool :=
  decide (greenDistance ≤ 300 ∧ 1000 ≤ greenArea ∧ gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea ∧ parkDistance ≤ 3000)

theorem greenSpacePlan (greenDistance greenArea gardenDistance gardenArea parkDistance : Nat) : greenSpacePlanRule greenDistance greenArea gardenDistance gardenArea parkDistance = (decide (greenDistance ≤ 300 ∧ 1000 ≤ greenArea ∧ gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea ∧ parkDistance ≤ 3000)) := rfl

example : greenSpacePlanRule 300 1000 500 5000 3000 = true := by decide
example : greenSpacePlanRule 300 999 500 5000 3000 = false := by decide

/- 原文
第二十七条　政府投资的城市绿地的养护，优先采取政府购买服务的方式选聘养护单位。
养护单位应当按照国家、省和市城市园林绿化养护有关标准和规范对城市绿地进行养护，遇有大风、暴雨、暴雪等灾害性天气时应当对树木采取应急安全防护措施。
占用道路进行绿化养护影响交通的，应当征得公安交通管理部门同意，公安交通管理部门应当为道路绿化养护作业提供道路交通安全保障；电力、通信等部门对有电力、通信线路的道路附属绿地的养护工作应当予以配合。
-/

/- 占用道路养护的同意要求。绿化养护占道且影响交通时，应征得公安交通管理部门同意。 -/
def trafficApprovalRule (occupiesRoad affectsTraffic approved : Bool) : Bool :=
  !(occupiesRoad && affectsTraffic) || approved

theorem trafficApproval (occupiesRoad affectsTraffic approved : Bool) : trafficApprovalRule occupiesRoad affectsTraffic approved = (!(occupiesRoad && affectsTraffic) || approved) := rfl

example : trafficApprovalRule true true true = true := by decide
example : trafficApprovalRule true true false = false := by decide

/- 原文
第三十条　符合下列条件之一的树木，经城市绿化行政主管部门同意，应当及时砍伐更新：
（一）因病虫害等已无法挽救或者已经死亡的；
（二）严重妨碍交通、电力、防洪排涝、通信、建筑物以及其他设施或者人身安全，且无移植价值的；
（三）绿化苗木已达到更新期的；
（四）严重影响居民正常生活的。
-/

/- 砍伐更新的条件。具备列明情形之一且主管部门同意时，应及时砍伐更新。 -/
def renewalRequiredRule (irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved : Bool) : Bool :=
  approved && (irrecoverableOrDead || (seriousObstruction && noTransplantValue) || renewalDue || seriousResidentialImpact)

theorem renewalRequired (irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved : Bool) : renewalRequiredRule irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved = (approved && (irrecoverableOrDead || (seriousObstruction && noTransplantValue) || renewalDue || seriousResidentialImpact)) := rfl

example : renewalRequiredRule false false false true false true = true := by decide
example : renewalRequiredRule false true false false false true = false := by decide

/- 原文
第三十七条　本条例自2016年10月1日起施行。
PAGE
— 2 —
-/

/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20161001 ≤ date)

theorem commencement : inCommencementPeriod 20161001 = true ∧
    inCommencementPeriod 20160930 = false := by decide

example : inCommencementPeriod 20161001 = true := by decide
example : inCommencementPeriod 20160930 = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市城市绿化条例»
