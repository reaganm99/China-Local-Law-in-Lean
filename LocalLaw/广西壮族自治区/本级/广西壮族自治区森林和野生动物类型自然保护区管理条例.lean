import Std

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区森林和野生动物类型自然保护区管理条例»

/- 原文
第三条　建立自然保护区，应当按照下列规定报请批准：
（一）国家自然保护区由自治区人民政府报国务院批准；
（二）自治区自然保护区由自治区林业主管部门报自治区人民政府批准；
（三）市、县、自治县自然保护区分别由市、县、自治县林业主管部门报本级人民政府审核后，再报自治区人民政府批准。
-/

/- 自然保护区分级设立。国家级、自治区级及市县级保护区分别适用不同报批路径。 -/
inductive ReserveLevel where
  | national | autonomousRegion | cityOrCounty

def establishmentApproved (level : ReserveLevel)
    (regionGovernmentSubmitted regionForestrySubmitted localForestrySubmitted
      localGovernmentReviewed stateCouncilApproved regionGovernmentApproved : Bool) : Bool :=
  match level with
  | .national => regionGovernmentSubmitted && stateCouncilApproved
  | .autonomousRegion => regionForestrySubmitted && regionGovernmentApproved
  | .cityOrCounty =>
      localForestrySubmitted && localGovernmentReviewed && regionGovernmentApproved

theorem localReserveRequiresReviewAndApproval
    (submitted reviewed approved : Bool)
    (h : establishmentApproved .cityOrCounty false false submitted reviewed false approved = true) :
    reviewed = true ∧ approved = true := by
  cases submitted <;> cases reviewed <;> cases approved <;> simp_all [establishmentApproved]

example : establishmentApproved .national true false false false true false = true := by decide
example : establishmentApproved .cityOrCounty false false true false false true = false := by decide

/- 原文
第九条　自然保护区的解除或者变动级别、调整范围、改变隶属关系的，必须报经原审批机关批准，并报上一级林业主管部门备案。
-/

/- 自然保护区撤销与变动手续。解除、变动级别、调整范围或者改变隶属关系，均须经原审批机关批准并向上一级林业主管部门备案。 -/
inductive ReserveChange where
  | removal | changeLevel | alterExtent | changeAffiliation

def changeProcedureComplete (change : ReserveChange)
    (originalAuthorityApproved higherForestryFiled : Bool) : Bool :=
  match change with
  | .removal | .changeLevel | .alterExtent | .changeAffiliation =>
      originalAuthorityApproved && higherForestryFiled

theorem approvalAloneDoesNotCompleteChange (change : ReserveChange) :
    changeProcedureComplete change true false = false := by
  cases change <;> rfl

example : changeProcedureComplete .alterExtent true true = true := by decide
example : changeProcedureComplete .changeAffiliation false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区森林和野生动物类型自然保护区管理条例»
