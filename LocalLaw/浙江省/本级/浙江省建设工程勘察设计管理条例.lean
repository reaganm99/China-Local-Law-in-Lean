import Std

/- 《浙江省建设工程勘察设计管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2017-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省建设工程勘察设计管理条例»

/- 原文
第十一条　业主对工程勘察设计项目的委托应当采取招标投标的方式。
下列建设工程的勘察设计，经有关主管部门批准，可以直接发包：
（一）采用特定的专利或者专有技术的；
（二）建筑艺术造型有特殊要求的；
（三）国务院规定的其他建设工程的勘察设计。
-/

/- 勘察设计项目委托方式。有规定列举事由且经主管部门批准的，可以直接发包，其他情形按招标投标方式委托。 -/
def mayAwardDirectly (approved patentOrKnowhow specialForm otherStateCategory : Bool) : Bool :=
  approved && (patentOrKnowhow || specialForm || otherStateCategory)

theorem directAwardException (approved patentOrKnowhow specialForm otherStateCategory : Bool) :
    mayAwardDirectly approved patentOrKnowhow specialForm otherStateCategory = true ↔
      approved = true ∧
        (patentOrKnowhow = true ∨ specialForm = true ∨ otherStateCategory = true) := by
  simp [mayAwardDirectly, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : mayAwardDirectly true false true false = true := by decide
example : mayAwardDirectly false true true true = false := by decide
example : mayAwardDirectly true false false false = false := by decide

/- 原文
第三十条　各级建设行政主管部门对工程勘察设计单位的资质实行动态管理，对资质不符合规定条件或者管理混乱、违法行为较多的工程勘察设计单位，应当按规定的权限降低其资质等级或者注销其资质证书。
-/

/- 勘察设计单位资质动态管理。资质不符规定条件，或者管理混乱且违法行为较多的，应按权限降低资质等级或注销证书。 -/
def requiresQualificationAction
    (qualificationCompliant disorderlyManagement numerousViolations : Bool) : Bool :=
  !qualificationCompliant || (disorderlyManagement && numerousViolations)

theorem qualifiedFirmThreshold (disorderlyManagement numerousViolations : Bool) :
    requiresQualificationAction true disorderlyManagement numerousViolations = true ↔
      disorderlyManagement = true ∧ numerousViolations = true := by
  simp [requiresQualificationAction, Bool.and_eq_true]

example : requiresQualificationAction true true true = true := by decide
example : requiresQualificationAction true true false = false := by decide
example : requiresQualificationAction false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省建设工程勘察设计管理条例»
