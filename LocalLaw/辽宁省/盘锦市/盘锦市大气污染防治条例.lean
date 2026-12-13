import Std

/- 《盘锦市大气污染防治条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市大气污染防治条例»

/- 原文
第二十三条　严格控制新建、扩建排放恶臭污染物的工业类建设项目。
现有向大气排放恶臭污染物的石化、生物发酵、饲料加工等行业的排污单位，应当采用先进技术、工艺和设备，防止恶臭污染物排放。
-/

/- 第一款的新建、扩建项目。新建或者扩建的工业类建设项目排放恶臭污染物时，纳入严格控制。 -/
inductive ProjectActivity where
  | newConstruction | expansion | other
  deriving DecidableEq

def subjectToStrictControl (activity : ProjectActivity)
    (industrial emitsOdorPollutant : Bool) : Bool :=
  industrial && emitsOdorPollutant &&
    (decide (activity = .newConstruction) || decide (activity = .expansion))

theorem odorousIndustrialExpansionIsControlled :
    subjectToStrictControl .expansion true true = true := by decide

example : subjectToStrictControl .newConstruction true true = true := by decide
example : subjectToStrictControl .expansion true false = false := by decide
example : subjectToStrictControl .other true true = false := by decide

/- 原文
第二十六条　石油、化工以及其他生产和使用有机溶剂的企业，应当采取措施对管道、设备进行日常维护、维修，减少物料泄漏，对泄漏的物料应当及时收集处理。
石油、化工企业应当推广应用新工艺、新材料、新设备，加强可燃性气体的回收，防止排放有毒有害气体及挥发性有机物造成大气污染。
-/

/- 第一款的泄漏收集处理义务。石油、化工及其他生产或使用有机溶剂的企业，对泄漏物料应当及时收集处理。模型仅判断义务触发。 -/
def timelyCollectionAndHandlingRequired (petroleum chemical producesSolvent usesSolvent
    materialLeaked : Bool) : Bool :=
  (petroleum || chemical || producesSolvent || usesSolvent) && materialLeaked

theorem solventUserLeakRequiresResponse (producesSolvent : Bool) :
    timelyCollectionAndHandlingRequired false false producesSolvent true true = true := by
  cases producesSolvent <;> decide

example : timelyCollectionAndHandlingRequired false false false true true = true := by decide
example : timelyCollectionAndHandlingRequired false false false true false = false := by decide
example : timelyCollectionAndHandlingRequired false false false false true = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市大气污染防治条例»
