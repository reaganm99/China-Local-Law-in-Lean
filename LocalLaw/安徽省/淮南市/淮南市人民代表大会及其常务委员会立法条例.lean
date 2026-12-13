import Std

/- 《淮南市人民代表大会及其常务委员会立法条例》
淮南市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285696fa15f0
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释法规，适用本条例。
-/

/- 适用的机关和立法活动。市人大及其常委会制定、修改、废止和解释法规，适用本条例。 -/
def legislativeScope (assembly committee enact amend repeal interpret : Bool) : Bool :=
  (assembly || committee) && (enact || amend || repeal || interpret)

theorem legislativeScopeRule : legislativeScope true false false true false false = true := rfl

example : legislativeScope false true false false false true = true := by decide
example : legislativeScope false false true false false false = false := by decide

/- 原文
第四条　市人民代表大会依照法律规定的权限，可以就下列事项制定法规：
（一）法律规定由市人民代表大会制定法规的事项；
（二）属于本市的需要制定法规的特别重大事项。
常务委员会依照法律规定的权限，可以就下列事项制定法规：
（一）法律规定由常务委员会制定法规的事项；
（二）市人民代表大会按照法定程序，授权常务委员会制定法规的事项；
（三）其他应当由常务委员会制定法规的事项。
-/

/- 常委会授权立法。市人大按法定程序授权的事项，在法定权限内可由常委会制定法规。 -/
def delegatedCommitteeLegislation (withinAuthority assemblyAuthorization lawfulProcedure : Bool) : Bool :=
  withinAuthority && assemblyAuthorization && lawfulProcedure

theorem delegatedCommitteeLegislationRule : ∀ a b, delegatedCommitteeLegislation false a b = false := by intro a b; rfl

example : delegatedCommitteeLegislation true true true = true := by decide
example : delegatedCommitteeLegislation true true false = false := by decide

/- 原文
第五条　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
-/

/- 闭会期间部分修改。闭会期间，常委会可以对市人大制定的法规作部分补充修改，且须与法规基本原则相容。 -/
def partialRevisionAllowed (recess assemblyLaw partialRevision principleConflict : Bool) : Bool :=
  recess && assemblyLaw && partialRevision && !principleConflict

theorem partialRevisionAllowedRule : partialRevisionAllowed false true true false = false := rfl

example : partialRevisionAllowed true true true false = true := by decide
example : partialRevisionAllowed true true true true = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市人民代表大会及其常务委员会立法条例»
