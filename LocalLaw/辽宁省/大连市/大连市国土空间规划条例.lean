import Std

/- 《大连市国土空间规划条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市国土空间规划条例»

/- 原文
第六十一条　房屋所有权人申请对禁建区、历史文化保护区以及年度土地储备计划范围外国有建设用地房屋进行危房改造的，按照不超过证载建筑面积、不改变原建筑使用功能、不突破原建筑基底和高度的原则进行控制，不涉及风貌保护等相关要求的，由市、区（市）县人民政府住房和城乡建设主管部门依照程序核发施工许可证。
-/

/- 危房改造施工许可证条款的适用。所有权人申请、范围符合规定、四项改造控制全部合格，且无风貌保护等相关要求时，适用住建主管部门按程序核发的规定 -/
def renovationRoute (ownerApplied coveredSite areaWithinCertificate useUnchanged
    footprintWithinOriginal heightWithinOriginal heritageRequirements : Bool) : Bool :=
  ownerApplied && coveredSite && (areaWithinCertificate && useUnchanged &&
    footprintWithinOriginal && heightWithinOriginal) && !heritageRequirements

theorem renovationRouteRequiresFourControls (owner site area use footprint height heritage : Bool)
    (eligible : renovationRoute owner site area use footprint height heritage = true) :
    (area && use && footprint && height) = true := by
  simp only [renovationRoute, Bool.and_eq_true] at eligible ⊢
  exact eligible.1.2

example : renovationRoute true true true true true true false = true := by decide
example : renovationRoute true true true true true true true = false := by decide

/- 原文
第六十八条　执法部门应当依法将当事人因违反本条例的行为受到行政处罚或者行政强制的信息归集至市公共信用信息管理平台。
-/

/- 市公共信用信息平台归集。因违反本条例受到行政处罚或行政强制时，执法部门应依法归集相应信息 -/
def creditCollection (violation penalty coercion : Bool) : Bool :=
  violation && (penalty || coercion)

theorem creditCollectionRequiresViolationAndMeasure (violation penalty coercion : Bool) :
    creditCollection violation penalty coercion = true ↔
      violation = true ∧ (penalty = true ∨ coercion = true) := by
  simp [creditCollection, Bool.and_eq_true, Bool.or_eq_true]

example : creditCollection true false true = true := by decide
example : creditCollection true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市国土空间规划条例»
