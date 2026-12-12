import Std

/- 《宁波市环境污染防治规定》
宁波市人民代表大会常务委员会 · 索引公布日 2019-04-18，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市环境污染防治规定»

/- 原文
第二十七条　违反本规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
经法定程序，本市对建筑施工噪声污染、社会生活噪声污染和娱乐、饮食服务业油烟污染等污染防治事项实行综合行政执法的，相关行政处罚及相关行政监督检查、行政强制措施由综合行政执法部门实施。
-/

/- 第二款。事项经法定程序纳入本市综合行政执法时，相关处罚、监督检查和强制措施由综合行政执法部门实施 -/
def integratedDepartmentHandles (lawfulIntegration measureRelated : Bool) : Bool :=
  lawfulIntegration && measureRelated

theorem integratedDepartmentHandlesRelatedMeasure :
    integratedDepartmentHandles true true = true := by decide

example : integratedDepartmentHandles false true = false := by decide
example : integratedDepartmentHandles true false = false := by decide

/- 原文
第三十五条　企业事业单位和其他生产经营者拒不履行市和区县（市）人民政府及有关部门依法作出的责令停产、停业、关闭或者停产整顿决定，继续违法生产的，市和区县（市）人民政府可以作出停止或者限制向其供水、供电、供气的决定。供电、供水、供气企业应当予以配合。
-/

/- 市和区县（市）政府决定条件。适用主体拒不履行依法作出的列举决定并继续违法生产时，政府可以作出停止或限制供水、供电、供气的决定 -/
def mayDecideUtilityRestriction
    (coveredOperator lawfulListedDecision refuses continuedUnlawfulProduction : Bool) : Bool :=
  coveredOperator && lawfulListedDecision && refuses && continuedUnlawfulProduction

theorem utilityDecisionRequiresContinuedProduction
    (coveredOperator lawfulListedDecision refuses : Bool) :
    mayDecideUtilityRestriction coveredOperator lawfulListedDecision refuses false = false := by
  simp [mayDecideUtilityRestriction]

example : mayDecideUtilityRestriction true true true true = true := by decide
example : mayDecideUtilityRestriction true false true true = false := by decide
example : mayDecideUtilityRestriction true true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市环境污染防治规定»
