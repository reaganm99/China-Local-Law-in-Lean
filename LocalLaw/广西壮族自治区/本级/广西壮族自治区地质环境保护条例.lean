import Std

/- 《广西壮族自治区地质环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区地质环境保护条例»

/- 原文
第十三条　采矿权人应当向县级以上人民政府自然资源行政主管部门缴纳矿山生态环境恢复保证金。
矿山生态环境恢复保证金实行财政专户储存，不得挪作他用。
县级以上人民政府自然资源行政主管部门在采矿权人履行治理义务，并组织专家验收合格后，应当及时将保证金及其利息退还采矿权人。
矿山生态环境恢复保证金收缴、管理、使用的具体办法由自治区人民政府制定。
-/

/- 退还矿山生态环境恢复保证金及其利息。采矿权人履行治理义务且主管部门组织专家验收合格后，主管部门应及时退还保证金及利息。 -/
def refundDue (dutiesFulfilled expertAcceptancePassed : Bool) : Bool :=
  dutiesFulfilled && expertAcceptancePassed

theorem refundDue_iff (dutiesFulfilled expertAcceptancePassed : Bool) :
    refundDue dutiesFulfilled expertAcceptancePassed = true ↔
      dutiesFulfilled = true ∧ expertAcceptancePassed = true := by
  cases dutiesFulfilled <;> cases expertAcceptancePassed <;> decide

example : refundDue true true = true := rfl
example : refundDue true false = false := rfl
example : refundDue false true = false := rfl

/- 原文
第二十一条　违反本条例第十一条规定，探矿权人不及时对遗留的钻孔、探井、巷道和形成的危岩、危坡采取回填、封闭或者其他消除地质灾害隐患措施的，由县级以上人民政府自然资源行政主管部门责令限期治理；逾期不治理的，可以处1万元以上10万元以下的罚款。
-/

/- 探矿治理逾期罚款。对违反第十一条且经责令限期治理后逾期仍不治理的，可处人民币一万元以上十万元以下罚款。 -/
def finePermitted (article11Violation overdueAfterOrder : Bool) (yuan : Nat) : Prop :=
  article11Violation = true ∧ overdueAfterOrder = true ∧
    10000 ≤ yuan ∧ yuan ≤ 100000

theorem finePermitted_iff (violation overdue : Bool) (yuan : Nat) :
    finePermitted violation overdue yuan ↔
      violation = true ∧ overdue = true ∧ yuan ∈ (List.range 90001).map (10000 + ·) := by
  simp [finePermitted, List.mem_map, List.mem_range]
  intro _ _
  constructor
  · rintro ⟨hlo, hhi⟩
    exact ⟨yuan - 10000, by omega, by omega⟩
  · rintro ⟨offset, hlt, heq⟩
    exact ⟨by omega, by omega⟩

example : finePermitted true true 10000 := by unfold finePermitted; decide
example : finePermitted true true 100000 := by unfold finePermitted; decide
example : ¬ finePermitted true true 100001 := by unfold finePermitted; decide
example : ¬ finePermitted true false 50000 := by unfold finePermitted; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区地质环境保护条例»
