import Std

/- 《晋城市生活垃圾分类管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市生活垃圾分类管理条例»

/- 原文
第四条　生活垃圾按照可回收物、有害垃圾、厨余垃圾、其他垃圾进行分类。大件垃圾和装修垃圾单独分类。
农村地区的生活垃圾分类标准可以由县（市、区）人民政府根据本地实际适当调整。
-/

/- 生活垃圾分类标准。生活垃圾分为四类，大件垃圾和装修垃圾单独分类。县级政府可根据本地实际适当调整农村地区的标准。 -/
def localAdjustmentAllowed (rural countyGovernment basedOnLocalConditions : Bool) : Bool :=
  rural && countyGovernment && basedOnLocalConditions

theorem nonRuralAreasExcludeAdjustment (countyGovernment basedOnLocalConditions : Bool) :
    localAdjustmentAllowed false countyGovernment basedOnLocalConditions = false := by rfl

example : localAdjustmentAllowed true true true = true := by decide
example : localAdjustmentAllowed true false true = false := by decide

/- 原文
第三十四条　不得将不同种类生活垃圾混合投放。
不得将建筑垃圾、工业固体废物、医疗废物、危险废物等混入生活垃圾进行投放。
大件垃圾、装修垃圾不得投放至生活垃圾收集容器内。
动物的尸骸按照有关动物防疫法律、法规的规定处理，不得投放至生活垃圾收集容器内。
-/

/- 混合投放及收集容器禁投情形。分类后的生活垃圾不得混投。大件垃圾、装修垃圾和动物尸骸不得投放至生活垃圾收集容器。 -/
def prohibitedDisposal (mixedHouseholdKinds extraneousWasteMixedIn householdContainer
    bulkyWaste renovationWaste animalRemains : Bool) : Bool :=
  mixedHouseholdKinds || extraneousWasteMixedIn ||
    (householdContainer && (bulkyWaste || renovationWaste || animalRemains))

theorem renovationWasteAloneProhibitedInCollectionContainer :
    prohibitedDisposal false false true false true false = true := by decide

example : prohibitedDisposal true false false false false false = true := by decide
example : prohibitedDisposal false false false false true false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市生活垃圾分类管理条例»
