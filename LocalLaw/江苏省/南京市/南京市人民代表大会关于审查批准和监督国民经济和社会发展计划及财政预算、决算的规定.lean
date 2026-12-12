import Std

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
南京市人民代表大会 · 索引公布日 1999-04-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
-/

namespace LocalLaw.«江苏省».«南京市».«南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定»

/- 原文
第九条　市人民政府应当在市人民代表大会会议举行的十日前向常务委员会提交以下材料：
（一）上一期计划执行情况和本期计划草案的报告；
（二）计划草案；
（三）上年度预算执行情况和本年度预算草案的报告；
（四）预算草案。
常务委员会应当在市人民代表大会会议举行前，将前款所列材料发给市人民代表大会全体代表。
-/

/- 会议材料的报送与分发。会前至少十日向常委会提交四项材料，常委会须在会议前将所列材料发给全体代表。 -/
def meetingPacketCompliant (daysAhead : Nat)
    (planReport planDraft budgetReport budgetDraft distributedBeforeMeeting : Bool) : Prop :=
  10 ≤ daysAhead ∧ planReport = true ∧ planDraft = true ∧
    budgetReport = true ∧ budgetDraft = true ∧ distributedBeforeMeeting = true

theorem meetingPacketDeadlineAndDistribution (daysAhead : Nat)
    (planReport planDraft budgetReport budgetDraft distributedBeforeMeeting : Bool)
    (h : meetingPacketCompliant daysAhead planReport planDraft budgetReport budgetDraft
      distributedBeforeMeeting) : 10 ≤ daysAhead ∧ distributedBeforeMeeting = true :=
  ⟨h.1, h.2.2.2.2.2⟩

example : meetingPacketCompliant 10 true true true true true := by
  unfold meetingPacketCompliant
  decide

example : ¬ meetingPacketCompliant 9 true true true true true := by
  unfold meetingPacketCompliant
  decide

example : ¬ meetingPacketCompliant 10 true true false true true := by
  unfold meetingPacketCompliant
  decide

/- 原文
第二十五条　市人民政府应当在常务委员会举行会议的十五日前，向常务委员会提交下列材料：
（一）决算草案及附表；
（二）关于决算草案的报告；
（三）市审计机关对市本级预算执行和其他财政收支的审计工作报告。
-/

/- 决算审查材料的提交。常委会会议至少十五日前须提交决算草案、附表、草案报告和审计工作报告。 -/
def accountsPacketCompliant (daysAhead : Nat)
    (draft tables draftReport auditReport : Bool) : Prop :=
  15 ≤ daysAhead ∧ draft = true ∧ tables = true ∧ draftReport = true ∧ auditReport = true

theorem accountsWithoutTablesFail (daysAhead : Nat) (draft draftReport auditReport : Bool) :
    ¬ accountsPacketCompliant daysAhead draft false draftReport auditReport := by
  intro h
  cases h.2.2.1

example : accountsPacketCompliant 15 true true true true := by
  unfold accountsPacketCompliant
  decide

example : ¬ accountsPacketCompliant 14 true true true true := by
  unfold accountsPacketCompliant
  decide

example : ¬ accountsPacketCompliant 15 true false true true := by
  unfold accountsPacketCompliant
  decide

end LocalLaw.«江苏省».«南京市».«南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定»
