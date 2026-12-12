import Std

/- 《宁夏回族自治区人才资源开发条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2009-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人才资源开发条例»

/- 原文
第十七条　专业人才聚集的高等院校、科研单位，大型企业，经自治区人才工作主管部门委托，可以评审本单位的副高级以下专业技术职务任职资格，并给予被聘任人员相关待遇。
鼓励企业事业单位和其他组织制定实施本单位的专业技术职务任职资格评聘办法，被聘任人员享受本单位规定的相关待遇。
-/

/- 第一款的本单位评审权限。评审主体为专业人才聚集的高等院校或科研单位，或者大型企业，且须受自治区人才工作主管部门委托，限于本单位的副高级以下专业技术职务任职资格。 -/
def reviewAllowed (eligibleBody delegated ownUnit atMostDeputySenior : Bool) : Bool :=
  eligibleBody && delegated && ownUnit && atMostDeputySenior

theorem delegated_review (eligibleBody delegated ownUnit atMostDeputySenior : Bool) :
    reviewAllowed eligibleBody delegated ownUnit atMostDeputySenior = true ↔
      eligibleBody = true ∧ delegated = true ∧ ownUnit = true ∧
        atMostDeputySenior = true := by
  simp [reviewAllowed, Bool.and_eq_true, and_assoc]

example : reviewAllowed true true true true = true := by decide
example : reviewAllowed true false true true = false := by decide
example : reviewAllowed true true true false = false := by decide

/- 原文
第十九条　企业事业单位根据工作需要，可以聘请已经退休具有正高级职称的人才或者其他急需的人才。
-/

/- 企业事业单位按工作需要聘请人才。具备工作需要时，可聘请已退休且具有正高级职称的人才，或者其他急需人才。 -/
def mayHire (workNeed retired fullSenior otherUrgentlyNeeded : Bool) : Bool :=
  workNeed && ((retired && fullSenior) || otherUrgentlyNeeded)

theorem employment_conditions (workNeed retired fullSenior otherUrgentlyNeeded : Bool) :
    mayHire workNeed retired fullSenior otherUrgentlyNeeded = true ↔
      workNeed = true ∧ ((retired = true ∧ fullSenior = true) ∨
        otherUrgentlyNeeded = true) := by
  simp [mayHire, Bool.and_eq_true, Bool.or_eq_true]

example : mayHire true true true false = true := by decide
example : mayHire true false false true = true := by decide
example : mayHire false true true true = false := by decide
example : mayHire true true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人才资源开发条例»
