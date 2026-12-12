import Std

/- 《宁夏回族自治区创业与就业促进条例》
宁夏回族自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161283929d078a1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区创业与就业促进条例»

/- 原文
第十七条　设立职业中介机构应当具备下列条件：
（一）有明确的章程和管理制度；
（二）有开展业务必备的固定场所、办公设施和不少于三万元的开办资金；
（三）有三名以上具备相应职业资格的专职工作人员；
（四）法律、法规规定的其他条件。
-/

/- 职业中介机构设立条件。明确章程和管理制度、具备固定场所和办公设施、开办资金不少于三万元、至少三名有相应职业资格的专职工作人员，并满足其他法定条件。 -/
def AgencySetup (charter rules premises equipment other : Prop)
    (capital qualifiedStaff : Nat) : Prop :=
  charter ∧ rules ∧ premises ∧ equipment ∧
    30000 ≤ capital ∧ 3 ≤ qualifiedStaff ∧ other

theorem agency_meets_both_minima {charter rules premises equipment other : Prop}
    {capital qualifiedStaff : Nat}
    (h : AgencySetup charter rules premises equipment other capital qualifiedStaff) :
    30000 ≤ capital ∧ 3 ≤ qualifiedStaff :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1⟩

example : AgencySetup True True True True True 30000 3 := by
  unfold AgencySetup
  decide

example : ¬ AgencySetup True True True True True 29999 3 := by
  unfold AgencySetup
  decide

example : ¬ AgencySetup True True True True True 30000 2 := by
  unfold AgencySetup
  decide

/- 原文
第三十条　企业新招就业困难人员并与其签订一年以上期限劳动合同，依法缴纳社会保险费的，政府在相应期限内按实际新招人数给予社会保险补贴和岗位补贴，并可以享受贷款担保和贴息。
社会保险补贴和岗位补贴期限，除对距法定退休年龄不足五年的人员可延长至退休外，其余人员不超过三年。
-/

/- 新招就业困难人员的社会保险补贴和岗位补贴。新招就业困难人员且订立至少一年劳动合同并依法缴纳社会保险费。一般补贴不超过三年，距法定退休不足五年时可延长至退休。按整月表示期限，仅模型化资格及期限上限。 -/
def SubsidyConditions (newHire inDifficulty insurancePaid : Prop)
    (contractMonths monthsUntilRetirement subsidyMonths : Nat) : Prop :=
  newHire ∧ inDifficulty ∧ insurancePaid ∧ 12 ≤ contractMonths ∧
    (subsidyMonths ≤ 36 ∨
      (monthsUntilRetirement < 60 ∧ subsidyMonths ≤ monthsUntilRetirement))

theorem at_least_five_years_caps_subsidy
    {newHire inDifficulty insurancePaid : Prop}
    {contractMonths monthsUntilRetirement subsidyMonths : Nat}
    (h : SubsidyConditions newHire inDifficulty insurancePaid
      contractMonths monthsUntilRetirement subsidyMonths)
    (retirement : 60 ≤ monthsUntilRetirement) : subsidyMonths ≤ 36 := by
  rcases h.2.2.2.2 with ordinary | extension
  · exact ordinary
  · exact (Nat.not_lt_of_ge retirement extension.1).elim

example : SubsidyConditions True True True 59 59 59 := by
  unfold SubsidyConditions
  decide

example : ¬ SubsidyConditions True True True 60 60 37 := by
  unfold SubsidyConditions
  decide

example : ¬ SubsidyConditions True True True 11 59 10 := by
  unfold SubsidyConditions
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区创业与就业促进条例»
