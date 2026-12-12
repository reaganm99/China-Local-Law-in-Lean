import Std

/- 《黑龙江省审计条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2002-06-13，施行日 2002-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省审计条例»

/- 原文
第二十条　审计机关对国有企业的资产、负债、损益，依法进行监督。审计机关对与国计民生有重大关系的国有企业，接受财政补贴较多或者亏损数额较大的国有企业，本级人民政府指定的其他国有企业以及国有资产占控股地位或者主导地位的企业的资产、负债、损益情况，依法有计划地进行审计监督。\
国有资产占控股地位或者主导地位的企业，包括国有资本占企业资本总额50%以上的企业和国有资本占企业资本总额不足50%但是国有资产投资者实质上拥有控制权的企业。\
-/

/- 国有资产控股或主导的认定。国有资本占资本总额至少一半，或者低于一半但国有资产投资者拥有实际控制权 -/
def stateCapitalControl (stateCapital totalCapital : Nat)
    (actualControl : Prop) : Prop :=
  0 < totalCapital ∧
    (totalCapital ≤ 2 * stateCapital ∨
      (2 * stateCapital < totalCapital ∧ actualControl))

theorem stateCapitalControlIff (stateCapital totalCapital : Nat)
    (actualControl : Prop) (positive : 0 < totalCapital) :
    stateCapitalControl stateCapital totalCapital actualControl ↔
      totalCapital ≤ 2 * stateCapital ∨ actualControl := by
  unfold stateCapitalControl
  constructor
  · rintro ⟨_, majority | ⟨_, control⟩⟩
    · exact Or.inl majority
    · exact Or.inr control
  · intro eligible
    refine ⟨positive, ?_⟩
    by_cases majority : totalCapital ≤ 2 * stateCapital
    · exact Or.inl majority
    · have below : 2 * stateCapital < totalCapital := by omega
      exact Or.inr ⟨below, eligible.resolve_left majority⟩

example : stateCapitalControl 50 100 False := by
  unfold stateCapitalControl
  decide

example : stateCapitalControl 49 100 True := by
  unfold stateCapitalControl
  decide

example : ¬ stateCapitalControl 49 100 False := by
  unfold stateCapitalControl
  decide

/- 原文
第三十六条　审计机关认为被审计单位所执行的上级主管部门的有关财政收支、财务收支的规定与法律、法规相抵触的，应当建议有关主管部门纠正;有关主管部门不予纠正的，审计机关应当提请有权处理的机关依法处理。有权处理的机关应当在接到提请书之日起10日内，将处理结果报给提请的审计机关。\
-/

/- 提请机关处理后的反馈期限。有权处理的机关从收到提请书起十日内向提请的审计机关报告处理结果 -/
def auditReferralWindow (receivedDay reportDay : Nat) : Prop :=
  receivedDay ≤ reportDay ∧ reportDay ≤ receivedDay + 10

theorem auditReferralWindowIff (receivedDay reportDay : Nat) :
    auditReferralWindow receivedDay reportDay ↔
      ∃ elapsed : Nat, elapsed ≤ 10 ∧ reportDay = receivedDay + elapsed := by
  unfold auditReferralWindow
  constructor
  · rintro ⟨_, _⟩
    exact ⟨reportDay - receivedDay, by omega, by omega⟩
  · rintro ⟨elapsed, _, rfl⟩
    omega

example : auditReferralWindow 12 22 := by
  unfold auditReferralWindow
  decide

example : ¬ auditReferralWindow 12 23 := by
  unfold auditReferralWindow
  decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省审计条例»
