import Std

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国森林法》办法»

/- 原文
第九条　依法确定给单位或者个人使用的国有林地，有下列情形之一的，由县级以上人民政府林业主管部门报本级人民政府批准后，收回林地使用权：
（一）连续两年闲置、荒芜的；
（二）擅自用于非林业生产的；
（三）造成林地严重破坏，不采取补救措施的。
-/

/- 收回依法确定给单位或个人使用的国有林地使用权。有连续两年闲置荒芜、擅自用于非林业生产，或者严重破坏且未补救之一，并经本级人民政府批准，由县级以上林业主管部门收回。 -/
def stateForestUseRecovery
    (lawfullyAssigned approved idleAndBarrenTwoYears unauthorizedNonForestry severeDamage remedied : Bool) :
    Bool :=
  lawfullyAssigned && approved &&
    (idleAndBarrenTwoYears || unauthorizedNonForestry || (severeDamage && !remedied))

theorem severeUnremediedDamageTriggersRecovery (idle unauthorized : Bool) :
    stateForestUseRecovery true true idle unauthorized true false = true := by
  simp [stateForestUseRecovery]

example : stateForestUseRecovery true true false true false true = true := by decide
example : stateForestUseRecovery true true false false true true = false := by decide
example : stateForestUseRecovery true false true false false false = false := by decide

/- 原文
第二十七条　实行造林检查验收制度。各级人民政府每年应当组织对造林情况进行检查验收，核实造林面积和成活率。植树造林成活率不足百分之八十五的，不得计入本年度造林面积。经补植成活率达到百分之八十五的，可以计入下年度造林面积。
-/

/- 造林检查验收结果的年度面积计入。各级人民政府每年组织检查验收。成活率不足百分之八十五的不得计入本年度，补植后成活率达到该门槛的可计入下年度。 -/
def excludesCurrentYear (survival basis : Nat) : Prop :=
  0 < basis ∧ survival * 100 < basis * 85

def meetsNextYearReplantingCondition (replanted : Bool) (survival basis : Nat) : Prop :=
  replanted = true ∧ 0 < basis ∧ basis * 85 ≤ survival * 100

theorem replantingCanQualifyAfterCurrentYearExclusion
    (before after basis : Nat) (positive : 0 < basis)
    (below : before * 100 < basis * 85) (reached : basis * 85 ≤ after * 100) :
    excludesCurrentYear before basis ∧ meetsNextYearReplantingCondition true after basis :=
  ⟨⟨positive, below⟩, ⟨rfl, positive, reached⟩⟩

example : excludesCurrentYear 169 200 ∧ meetsNextYearReplantingCondition true 170 200 := by
  unfold excludesCurrentYear meetsNextYearReplantingCondition
  decide
example : ¬ meetsNextYearReplantingCondition true 169 200 := by
  unfold meetsNextYearReplantingCondition
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国森林法》办法»
