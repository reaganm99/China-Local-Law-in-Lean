import Std

/- 《无锡市教育督导条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市教育督导条例»

/- 原文
第十七条　教育督导的基本形式为综合督导、专项督导、经常性督导和随访督导。
教育督导主管部门对被督导单位每三至五年实施一次全面系统的综合督导。学校校（园）长任期结束综合督导按照国家有关规定实施。
教育督导主管部门可以根据需要，对被督导单位的单项或者多项事项进行专项督导。
教育督导主管部门应当指派督学对学校每月至少开展一次经常性督导。
教育督导主管部门应当不定期地到被督导单位了解情况、听取意见，开展随访督导。
-/

/- 学校经常性督导与普通综合督导。学校每月至少开展一次经常性督导，普通综合督导每三至五年实施一次。 -/
def schoolSupervisionFrequencyMet (yearsBetween monthlyVisits : Nat) : Prop :=
  3 ≤ yearsBetween ∧ yearsBetween ≤ 5 ∧ 1 ≤ monthlyVisits

theorem schoolSupervisionFrequencies (yearsBetween monthlyVisits : Nat)
    (minimumGap : 3 ≤ yearsBetween) (maximumGap : yearsBetween ≤ 5)
    (monthlyMinimum : 1 ≤ monthlyVisits) :
    schoolSupervisionFrequencyMet yearsBetween monthlyVisits :=
  ⟨minimumGap, maximumGap, monthlyMinimum⟩

example : schoolSupervisionFrequencyMet 5 1 := by
  unfold schoolSupervisionFrequencyMet
  decide

example : ¬ schoolSupervisionFrequencyMet 4 0 := by
  unfold schoolSupervisionFrequencyMet
  decide

example : ¬ schoolSupervisionFrequencyMet 6 2 := by
  unfold schoolSupervisionFrequencyMet
  decide

/- 原文
第二十三条　综合督导、专项督导结束后，教育督导主管部门向本级人民政府提交督导报告，同时报上一级教育督导主管部门备案。
经常性督导、随访督导结果由督学按照有关规定报告教育督导主管部门。
督导结果应当以适当方式及时向社会公布。
-/

/- 督导结束后的报告与备案。综合督导和专项督导结束后的报告同时涉及本级政府和上一级教育督导主管部门。 -/
inductive SupervisionForm where
  | comprehensive | special | regular | followUp

def formalReportProcedureMet (form : SupervisionForm)
    (submittedToGovernment filedWithUpperDepartment : Bool) : Bool :=
  match form with
  | .comprehensive | .special => submittedToGovernment && filedWithUpperDepartment
  | .regular | .followUp => false

theorem missingUpperFiling (form : SupervisionForm) (submittedToGovernment : Bool) :
    formalReportProcedureMet form submittedToGovernment false = false := by
  cases form <;> cases submittedToGovernment <;> rfl

example : formalReportProcedureMet .comprehensive true true = true := rfl
example : formalReportProcedureMet .special true false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市教育督导条例»
